/// What free users get before the paywall. The chat numbers mirror
/// CHAT_DAILY_LIMIT_* in supabase/functions/ai-coach/index.ts, which is
/// where they're enforced.
const freeChatMessagesPerDay = 3;
const premiumChatMessagesPerDay = 15;

/// Photo meals a free user gets each day: enough to see it work on their
/// own food, not enough to log every meal with it.
const freePhotoMealsPerDay = 1;

/// Rewarded videos: a free user out of chat messages can watch up to
/// [chatAdRewardsPerDay] a day, each worth [chatMessagesPerAd] messages
/// (mirrors CHAT_AD_REWARDS_PER_DAY / CHAT_MESSAGES_PER_AD in the Edge
/// Function). Out of photo meals, each video is worth one more photo, up to
/// [photoAdRewardsPerDay] a day.
const chatAdRewardsPerDay = 2;
const chatMessagesPerAd = 3;
const photoAdRewardsPerDay = 5;
