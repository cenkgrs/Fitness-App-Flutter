import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import '../models/models.dart';

class ChatReply {
  final String? text;
  final bool limitReached;
  final int remainingToday;

  /// Rewarded videos a free user can still watch today for more messages.
  final int adRewardsLeft;
  const ChatReply({this.text, required this.limitReached, required this.remainingToday, this.adRewardsLeft = 0});
}

class ChatAdReward {
  final bool granted;
  final int remainingToday;
  final int adRewardsLeft;
  const ChatAdReward({required this.granted, required this.remainingToday, required this.adRewardsLeft});
}

/// Chat history lives server-side (ai_chat_messages, written by the
/// ai-coach Edge Function's "chat" action) — this just reads it back and
/// sends new messages. See supabase/functions/ai-coach/index.ts for the
/// daily-limit enforcement and Gemini call.
class SupabaseAiChatService {
  final sb.SupabaseClient _client;

  SupabaseAiChatService(this._client);

  Future<List<ChatMessage>> getHistory(String userId) async {
    final rows = await _client
        .from('ai_chat_messages')
        .select()
        .eq('user_id', userId)
        .order('created_at');
    return (rows as List).cast<Map<String, dynamic>>().map(ChatMessage.fromRow).toList();
  }

  /// [isPremium] picks the daily limit the Edge Function applies.
  Future<ChatReply> sendMessage(String message, {String locale = 'en', bool isPremium = false}) async {
    final res = await _client.functions.invoke('ai-coach', body: {
      'action': 'chat',
      'message': message,
      'locale': locale,
      'isPremium': isPremium,
    });
    final data = _data(res.data);
    return ChatReply(
      text: data['reply'] as String?,
      limitReached: data['limitReached'] as bool? ?? false,
      remainingToday: (data['remainingToday'] as num?)?.toInt() ?? 0,
      adRewardsLeft: (data['adRewardsLeft'] as num?)?.toInt() ?? 0,
    );
  }

  /// Unlocks more messages today after the user watched a rewarded video.
  Future<ChatAdReward> claimAdReward() async {
    final res = await _client.functions.invoke('ai-coach', body: {'action': 'chat_ad_reward'});
    final data = _data(res.data);
    return ChatAdReward(
      granted: data['granted'] as bool? ?? false,
      remainingToday: (data['remainingToday'] as num?)?.toInt() ?? 0,
      adRewardsLeft: (data['adRewardsLeft'] as num?)?.toInt() ?? 0,
    );
  }

  static Map<String, dynamic> _data(Object? raw) {
    final data = raw as Map<String, dynamic>?;
    if (data == null || data['error'] != null) {
      throw StateError(data?['error']?.toString() ?? 'Chat request failed');
    }
    return data;
  }
}
