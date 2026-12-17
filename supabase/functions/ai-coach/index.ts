// Single action-routed Edge Function backing lib/shared/ai/ai_workout_coach.dart
// and lib/shared/ai/ai_food_parser.dart. One function/one deploy/one secret
// instead of five, since every action just differs in prompt + JSON schema.
//
// Uses Google Gemini (genuinely free tier — no Cloud Billing account linked,
// so requests are rate-limited rather than charged if the quota is hit).
// GEMINI_API_KEY is a Supabase secret, never shipped in the Flutter client.

// flash-lite: free tier is 15 requests/minute and 500/day for the whole
// project (all users and actions share it), per AI Studio's rate-limit page.
const GEMINI_MODEL = "gemini-3.1-flash-lite";
const GEMINI_URL =
  `https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_MODEL}:generateContent`;

const CORS_HEADERS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

function jsonResponse(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...CORS_HEADERS, "Content-Type": "application/json" },
  });
}

/** Decodes the `sub` (user id) claim from the already-platform-verified JWT
 * on the Authorization header — Supabase verifies the signature before this
 * function even runs, so a raw payload decode here is enough. */
function userIdFromAuthHeader(authHeader: string | null): string | null {
  if (!authHeader?.startsWith("Bearer ")) return null;
  try {
    const token = authHeader.slice("Bearer ".length);
    const payload = token.split(".")[1];
    const decoded = JSON.parse(atob(payload.replace(/-/g, "+").replace(/_/g, "/")));
    return decoded.sub ?? null;
  } catch {
    return null;
  }
}

/** Off by default: with no working subscription system yet (see project
 * plan, Phase 4), every authenticated caller is allowed. Setting this env
 * var to 'true' later turns on real gating without a code rewrite. */
async function checkEntitlement(userId: string | null): Promise<boolean> {
  if (Deno.env.get("REQUIRE_SUBSCRIPTION") !== "true") return true;
  if (!userId) return false;

  const supabaseUrl = Deno.env.get("SUPABASE_URL");
  const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  const res = await fetch(
    `${supabaseUrl}/rest/v1/subscriptions?user_id=eq.${userId}&select=is_premium`,
    { headers: { apikey: serviceRoleKey!, Authorization: `Bearer ${serviceRoleKey}` } },
  );
  const rows = await res.json();
  return rows[0]?.is_premium === true;
}

type InlineImage = { mimeType: string; data: string };

async function callGemini(prompt: string, schema: Record<string, unknown>, image?: InlineImage) {
  const apiKey = Deno.env.get("GEMINI_API_KEY");
  if (!apiKey) throw new Error("GEMINI_API_KEY not configured");

  const parts: Record<string, unknown>[] = [];
  if (image) parts.push({ inline_data: { mime_type: image.mimeType, data: image.data } });
  parts.push({ text: prompt });

  const res = await fetch(`${GEMINI_URL}?key=${apiKey}`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      contents: [{ parts }],
      generationConfig: {
        responseMimeType: "application/json",
        responseSchema: schema,
      },
    }),
  });

  if (!res.ok) {
    throw new Error(`Gemini request failed: ${res.status} ${await res.text()}`);
  }
  const data = await res.json();
  const text = data.candidates?.[0]?.content?.parts?.[0]?.text;
  if (!text) throw new Error("Gemini returned no content");
  return JSON.parse(text);
}

/** Exercises per training day for a session of [minutes]: about three
 * working sets each plus rest. Mirrors exercisesForDuration() in
 * lib/features/workouts/data/exercise_library.dart so AI and starter
 * programs agree. */
function exercisesForDuration(minutes: number): number {
  if (minutes <= 35) return 5;
  if (minutes <= 50) return 6;
  if (minutes <= 65) return 7;
  return 8;
}

// ---- Per-action prompt + schema -------------------------------------------

const EXERCISE_SET_SCHEMA = {
  type: "OBJECT",
  properties: {
    setNumber: { type: "INTEGER" },
    targetReps: { type: "INTEGER" },
    targetWeightKg: { type: "NUMBER" },
    isWarmup: { type: "BOOLEAN" },
  },
  required: ["setNumber", "targetReps", "targetWeightKg", "isWarmup"],
};

const WORKOUT_PLAN_SCHEMA = {
  type: "OBJECT",
  properties: {
    name: { type: "STRING" },
    days: {
      type: "ARRAY",
      items: {
        type: "OBJECT",
        properties: {
          name: { type: "STRING" },
          dayOfWeek: { type: "INTEGER", description: "1 = Monday .. 7 = Sunday" },
          isRestDay: { type: "BOOLEAN" },
          estimatedDurationMinutes: { type: "INTEGER" },
          exercises: {
            type: "ARRAY",
            items: {
              type: "OBJECT",
              properties: {
                name: { type: "STRING" },
                muscleGroup: {
                  type: "STRING",
                  enum: ["chest", "back", "shoulders", "biceps", "triceps", "legs", "glutes", "core", "cardio", "fullBody"],
                },
                equipment: {
                  type: "ARRAY",
                  items: {
                    type: "STRING",
                    enum: ["barbell", "dumbbell", "bench", "cable", "machine", "resistanceBand", "bodyweight", "kettlebell"],
                  },
                },
                instructions: { type: "STRING" },
                restDurationSeconds: { type: "INTEGER" },
                sets: { type: "ARRAY", items: EXERCISE_SET_SCHEMA },
              },
              required: ["name", "muscleGroup", "equipment", "instructions", "restDurationSeconds", "sets"],
            },
          },
        },
        required: ["name", "dayOfWeek", "isRestDay", "estimatedDurationMinutes", "exercises"],
      },
    },
  },
  required: ["name", "days"],
};

const MEAL_ENTRIES_SCHEMA = {
  type: "OBJECT",
  properties: {
    entries: {
      type: "ARRAY",
      items: {
        type: "OBJECT",
        properties: {
          name: { type: "STRING" },
          quantityGrams: { type: "NUMBER" },
          calories: { type: "NUMBER" },
          proteinG: { type: "NUMBER" },
          carbsG: { type: "NUMBER" },
          fatG: { type: "NUMBER" },
        },
        required: ["name", "quantityGrams", "calories", "proteinG", "carbsG", "fatG"],
      },
    },
  },
  required: ["entries"],
};

const MEAL_PLAN_SCHEMA = {
  type: "OBJECT",
  properties: {
    name: { type: "STRING" },
    days: {
      type: "ARRAY",
      items: {
        type: "OBJECT",
        properties: {
          dayOfWeek: { type: "INTEGER", description: "1 = Monday .. 7 = Sunday" },
          meals: {
            type: "ARRAY",
            items: {
              type: "OBJECT",
              properties: {
                type: { type: "STRING", enum: ["breakfast", "lunch", "dinner", "snack"] },
                name: { type: "STRING" },
                items: MEAL_ENTRIES_SCHEMA.properties.entries,
              },
              required: ["type", "name", "items"],
            },
          },
        },
        required: ["dayOfWeek", "meals"],
      },
    },
  },
  required: ["name", "days"],
};

const TEXT_SCHEMA = {
  type: "OBJECT",
  properties: { text: { type: "STRING" } },
  required: ["text"],
};

/** All prompts take an explicit locale instead of asking Gemini to guess
 * from profile data (which has no language field) — that previously
 * defaulted to Turkish regardless of the app's actual display language. */
const LANGUAGES: Record<string, string> = {
  en: "English",
  tr: "Turkish",
  de: "German",
  es: "Spanish",
  fr: "French",
};

function languageInstruction(payload: Record<string, unknown>): string {
  const locale = typeof payload.locale === "string" ? payload.locale : "en";
  return `Respond in ${LANGUAGES[locale] ?? "English"}.`;
}

// Mirrored in lib/features/subscription/domain/premium_limits.dart.
const CHAT_DAILY_LIMIT_FREE = 3;
const CHAT_DAILY_LIMIT_PREMIUM = 15;
// A free user can watch up to CHAT_AD_REWARDS_PER_DAY rewarded videos a day,
// each unlocking CHAT_MESSAGES_PER_AD more messages.
const CHAT_AD_REWARDS_PER_DAY = 2;
const CHAT_MESSAGES_PER_AD = 3;

function serviceDb() {
  const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
  const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  const headers = {
    apikey: serviceRoleKey!,
    Authorization: `Bearer ${serviceRoleKey}`,
    "Content-Type": "application/json",
  };
  return { supabaseUrl, headers };
}

function utcDayStart(): string {
  const todayStart = new Date();
  todayStart.setUTCHours(0, 0, 0, 0);
  return todayStart.toISOString();
}

/** Rows of [table] the user created today (UTC), counted server-side. */
async function countToday(table: string, userId: string, filter = ""): Promise<number> {
  const { supabaseUrl, headers } = serviceDb();
  const res = await fetch(
    `${supabaseUrl}/rest/v1/${table}?user_id=eq.${userId}${filter}&created_at=gte.${utcDayStart()}&select=id`,
    { headers: { ...headers, Prefer: "count=exact" } },
  );
  const range = res.headers.get("content-range"); // "0-4/5"
  return range ? Number(range.split("/")[1] ?? 0) : 0;
}

async function chatAllowance(userId: string, isPremium: boolean) {
  if (isPremium) return { dailyLimit: CHAT_DAILY_LIMIT_PREMIUM, adRewardsLeft: 0 };
  const rewards = await countToday("ai_chat_ad_rewards", userId);
  return {
    dailyLimit: CHAT_DAILY_LIMIT_FREE + rewards * CHAT_MESSAGES_PER_AD,
    adRewardsLeft: Math.max(0, CHAT_AD_REWARDS_PER_DAY - rewards),
  };
}

/** Grants extra chat messages for a rewarded video the user watched. The
 * claim comes from the app, but the daily cap keeps a tampered client to a
 * handful of extra messages. */
async function handleChatAdReward(userId: string) {
  const { supabaseUrl, headers } = serviceDb();
  const rewards = await countToday("ai_chat_ad_rewards", userId);
  if (rewards < CHAT_AD_REWARDS_PER_DAY) {
    await fetch(`${supabaseUrl}/rest/v1/ai_chat_ad_rewards`, {
      method: "POST",
      headers,
      body: JSON.stringify([{ user_id: userId }]),
    });
  }
  const granted = rewards < CHAT_AD_REWARDS_PER_DAY;
  const { dailyLimit, adRewardsLeft } = await chatAllowance(userId, false);
  const usedToday = await countToday("ai_chat_messages", userId, "&role=eq.user");
  return { granted, remainingToday: Math.max(0, dailyLimit - usedToday), adRewardsLeft };
}

/** Free-form AI chat coach. Unlike the other actions (which just call
 * Gemini and return), this one owns its own persistence: it reads/writes
 * ai_chat_messages directly via the service role, so the daily limit and
 * conversation history are both enforced server-side and can't be spoofed
 * by the client. */
async function handleChat(userId: string, payload: Record<string, unknown>) {
  const message = String(payload.message ?? "").trim();
  if (!message) throw new Error("Empty message");
  // The app says whether the user is premium. A tampered client could lie,
  // but only up to the premium limit; switch to the subscriptions table
  // once a RevenueCat webhook fills it.
  const { dailyLimit, adRewardsLeft } = await chatAllowance(userId, payload.isPremium === true);
  const { supabaseUrl, headers: dbHeaders } = serviceDb();

  const usedToday = await countToday("ai_chat_messages", userId, "&role=eq.user");
  if (usedToday >= dailyLimit) {
    return { reply: null, limitReached: true, remainingToday: 0, adRewardsLeft };
  }

  const historyRes = await fetch(
    `${supabaseUrl}/rest/v1/ai_chat_messages?user_id=eq.${userId}&select=role,content&order=created_at.desc&limit=10`,
    { headers: dbHeaders },
  );
  const recentHistory = ((await historyRes.json()) as { role: string; content: string }[]).reverse();

  const conversation = recentHistory
    .map((m) => `${m.role === "user" ? "User" : "Coach"}: ${m.content}`)
    .join("\n");
  const prompt =
    `You are a friendly, knowledgeable fitness and nutrition coach chatting ` +
    `with an app user. Keep replies conversational and concise (2-4 ` +
    `sentences unless the question genuinely needs more). Only answer ` +
    `fitness/nutrition/health questions — for anything unrelated, briefly ` +
    `redirect back to coaching topics.\n\n` +
    (conversation ? `Conversation so far:\n${conversation}\n\n` : "") +
    `User: ${message}\n\n${languageInstruction(payload)}`;

  const result = await callGemini(prompt, TEXT_SCHEMA);
  const reply = result.text as string;

  await fetch(`${supabaseUrl}/rest/v1/ai_chat_messages`, {
    method: "POST",
    headers: dbHeaders,
    body: JSON.stringify([
      { user_id: userId, role: "user", content: message },
      { user_id: userId, role: "assistant", content: reply },
    ]),
  });

  return { reply, limitReached: false, remainingToday: dailyLimit - usedToday - 1, adRewardsLeft };
}

async function handleAction(action: string, payload: Record<string, unknown>, userId: string | null) {
  // Signed-in users only: the app's anon key is public, and without this
  // anyone holding it could spend the Gemini quota.
  if (!userId) throw new Error("Not authenticated");

  if (action === "chat") return await handleChat(userId, payload);
  if (action === "chat_ad_reward") return await handleChatAdReward(userId);

  switch (action) {
    case "generate_workout_plan": {
      const profile = (payload.profile ?? {}) as Record<string, unknown>;
      const perDay = exercisesForDuration(Number(profile.workoutDurationMinutes) || 60);
      const basePrompt =
        `You are a certified strength & conditioning coach. Generate a 7-day ` +
        `weekly workout program (rest days included, one entry per weekday ` +
        `1-7) for this user profile: ${JSON.stringify(profile)}. Recent ` +
        `body-weight history: ${JSON.stringify(payload.recentWeightEntries ?? [])}. ` +
        `Tailor exercise selection to their available equipment, fitness ` +
        `level, workout location, days per week and session duration, and ` +
        `spread training days so rest days fall between them where possible. ` +
        `Every training day must have EXACTLY ${perDay} exercises — a real ` +
        `gym session, not a sampler. Order them compound lifts first, then ` +
        `accessories, then isolation. Cover the day's target muscles from ` +
        `different angles (a back day needs a horizontal pull like a row AND ` +
        `a vertical pull like a pulldown or pull-up; a leg day needs a squat ` +
        `pattern, a hinge, a unilateral move, hamstring and calf work). Each ` +
        `exercise has 3-4 working sets; add one warm-up set (isWarmup true) ` +
        `only to the first compound lift. Rep ranges follow the primary ` +
        `goal (strength: 4-6, build muscle / gain weight: 8-12, fat loss / ` +
        `weight loss: 12-15). Exercise "name" fields are always the standard ` +
        `English gym name (the app translates them), and should be picked ` +
        `from this list whenever one fits: ${JSON.stringify(payload.exerciseNames ?? [])}. ` +
        `The program name and day names follow the language instruction. ` +
        `Starting weights should be realistic for the user's level and body ` +
        `weight (0 for bodyweight moves). ${languageInstruction(payload)}`;

      const tooShort = (plan: { days?: { isRestDay?: boolean; exercises?: unknown[] }[] }) =>
        (plan.days ?? []).some((d) => !d.isRestDay && (d.exercises?.length ?? 0) < perDay - 1);

      let plan = await callGemini(basePrompt, WORKOUT_PLAN_SCHEMA);
      if (tooShort(plan)) {
        // The model occasionally under-fills a day; one corrective retry.
        plan = await callGemini(
          basePrompt +
            ` IMPORTANT: your previous answer had training days with fewer ` +
            `than ${perDay} exercises. Every training day needs ${perDay}.`,
          WORKOUT_PLAN_SCHEMA,
        );
      }
      return plan;
    }

    case "generate_meal_plan": {
      const mealsPerDay = Math.min(6, Math.max(3, Number(payload.mealsPerDay) || 4));
      const clip = (v: unknown) => (typeof v === "string" ? v.trim().slice(0, 300) : "");
      const avoid = clip(payload.avoid);
      const wishes = clip(payload.wishes);
      const country = clip(payload.country);
      const basePrompt =
        `You are a sports nutritionist. Write a 7-day meal plan, one entry ` +
        `per weekday 1-7, that meets these daily targets: ` +
        `${JSON.stringify(payload.targets)}. Training days get their extra ` +
        `calories from carbs, mostly around the workout. Diet: ` +
        `${payload.preference ?? "standard"}. Every day has EXACTLY ` +
        `${mealsPerDay} meals: breakfast, lunch, dinner and the rest as ` +
        `snacks, in eating order. ` +
        (avoid ? `NEVER include these foods or anything containing them: "${avoid}". ` : "") +
        (wishes ? `The user also asks: "${wishes}". ` : "") +
        (country ? `Use foods that are common in ${country}. ` : "") +
        `Use ordinary supermarket ingredients and quick home cooking, reuse ` +
        `ingredients across the week, and vary lunches and dinners while ` +
        `breakfasts may repeat. Each meal has a short dish name and 2-4 ` +
        `items. For every item give the raw or ready-to-eat weight in grams ` +
        `and realistic calories and macros for that weight. Include cooking ` +
        `oil as an item where it is used. Item names carry no amounts. The ` +
        `plan name is 2-4 words. ${languageInstruction(payload)}`;

      const complete = (plan: { days?: { meals?: unknown[] }[] }) =>
        (plan.days ?? []).length === 7 && plan.days!.every((d) => (d.meals?.length ?? 0) >= 3);
      let plan = await callGemini(basePrompt, MEAL_PLAN_SCHEMA);
      if (!complete(plan)) {
        plan = await callGemini(
          basePrompt + ` IMPORTANT: your previous answer was incomplete. Return all 7 days with ${mealsPerDay} meals each.`,
          MEAL_PLAN_SCHEMA,
        );
      }
      return plan;
    }

    case "recommend_next_weight": {
      const prompt =
        `Progressive overload coach. Given the recent completed sets ` +
        `${JSON.stringify(payload.recentSets)} and the current baseline target ` +
        `${JSON.stringify(payload.currentTarget)}, recommend the next set's ` +
        `target reps/weight. Increase load only if the lifter met or beat the ` +
        `target reps on all recent sets; otherwise repeat or slightly reduce.`;
      return await callGemini(prompt, EXERCISE_SET_SCHEMA);
    }

    case "analyze_workout": {
      const prompt =
        `Analyze this completed workout session and give a short (2-3 ` +
        `sentence), encouraging, specific summary covering load management ` +
        `and any notable personal records: ${JSON.stringify(payload.session)}. ` +
        `${languageInstruction(payload)}`;
      return await callGemini(prompt, TEXT_SCHEMA);
    }

    case "generate_nutrition_suggestion": {
      const prompt =
        `Given this user's recent daily nutrition logs vs. their targets: ` +
        `${JSON.stringify(payload.recentDays)}, give one short, actionable ` +
        `suggestion (e.g. "increase protein by 20g") in 1-2 sentences. ${languageInstruction(payload)}`;
      return await callGemini(prompt, TEXT_SCHEMA);
    }

    case "weekly_review": {
      const prompt =
        `You are the user's fitness and nutrition coach writing their weekly ` +
        `check-in. Their primary goal is "${payload.goal}". This week's data: ` +
        `${JSON.stringify(payload.summary)}. In 3-4 short sentences: say ` +
        `whether the weight trend fits the goal, comment on training ` +
        `consistency and volume (mention PRs if any), explain any suggested ` +
        `calorie change in plain words, and give one concrete focus for ` +
        `next week. Null values mean not enough data — say what to log ` +
        `instead of guessing. Be direct and encouraging, no fluff. ` +
        `${languageInstruction(payload)}`;
      return await callGemini(prompt, TEXT_SCHEMA);
    }
    case "parse_meal_text": {
      const prompt =
        `Parse this free-text meal description into structured food entries ` +
        `with estimated nutrition per item: "${payload.text}". Use reasonable ` +
        `standard nutrition estimates for the described quantities. Text may ` +
        `be in any language. Name each entry in the response language. ` +
        `${languageInstruction(payload)}`;
      return await callGemini(prompt, MEAL_ENTRIES_SCHEMA);
    }
    case "parse_meal_photo": {
      const image = typeof payload.image === "string" ? payload.image : "";
      if (!image) throw new Error("Missing image");
      // ~1.5 MB of JPEG; the app sends ~1024px images well under this.
      if (image.length > 2_000_000) throw new Error("Image too large");
      const note = typeof payload.note === "string" && payload.note.trim()
        ? ` The user adds: "${payload.note.trim()}".`
        : "";
      const prompt =
        `You are a nutritionist estimating a meal from a photo. List every ` +
        `distinct food or drink visible (e.g. each dish, bread, salad, ` +
        `drink) as a separate entry. Estimate each portion's weight in grams ` +
        `using the plate, cutlery, glasses and hands for scale, then estimate ` +
        `its calories and macros for that weight. Recognise home-style ` +
        `Turkish and Mediterranean dishes by name (e.g. mercimek çorbası, ` +
        `kuru fasulye, pilav, lahmacun, menemen) and use typical home ` +
        `recipes, including the oil they are usually cooked with. If the ` +
        `photo shows no food, return an empty list.${note} Name each entry ` +
        `in the response language. ${languageInstruction(payload)}`;
      return await callGemini(prompt, MEAL_ENTRIES_SCHEMA, { mimeType: "image/jpeg", data: image });
    }

    default:
      throw new Error(`Unknown action: ${action}`);
  }
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: CORS_HEADERS });

  try {
    const { action, ...payload } = await req.json();
    const userId = userIdFromAuthHeader(req.headers.get("Authorization"));

    if (!(await checkEntitlement(userId))) {
      return jsonResponse({ error: "Subscription required" }, 403);
    }

    const result = await handleAction(action, payload, userId);
    return jsonResponse(result);
  } catch (err) {
    return jsonResponse({ error: String(err) }, 500);
  }
});
