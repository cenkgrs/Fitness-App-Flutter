/// What free users get before the paywall. The chat numbers mirror
/// CHAT_DAILY_LIMIT_* in supabase/functions/ai-coach/index.ts, which is
/// where they're enforced.
const freeChatMessagesPerDay = 3;
const premiumChatMessagesPerDay = 15;

/// Photo meals a free user can try in total (not per day): enough to see it
/// work on their own food.
const freePhotoMeals = 3;
