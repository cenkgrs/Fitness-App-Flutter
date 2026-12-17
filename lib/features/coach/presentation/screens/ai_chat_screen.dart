import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/ai/ai_providers.dart';
import '../../../../shared/ai/ai_consent.dart';
import '../../../../shared/models/models.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../subscription/domain/premium_limits.dart';
import '../../../subscription/presentation/controllers/subscription_gate.dart';
import '../../../subscription/presentation/controllers/subscription_providers.dart';
import '../../../../core/services/ad_service.dart';
import '../../../../core/theme/app_icons.dart';
import '../../../../core/utils/locale_resolver.dart';
import '../../../../core/widgets/widgets.dart';

class AiChatScreen extends ConsumerStatefulWidget {
  const AiChatScreen({super.key});

  @override
  ConsumerState<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends ConsumerState<AiChatScreen> {
  final _input = TextEditingController();
  final _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _loadingHistory = true;
  bool _sending = false;
  bool _limitReached = false;
  int? _remainingToday;
  int _adRewardsLeft = 0;
  bool _watchingAd = false;
  bool _videoReady = false;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final service = ref.read(aiChatServiceProvider);
    final userId = ref.read(authStateProvider).valueOrNull?.id;
    if (service == null || userId == null) {
      setState(() => _loadingHistory = false);
      return;
    }
    try {
      final history = await service.getHistory(userId);
      if (!mounted) return;
      setState(() {
        _messages.addAll(history);
        _loadingHistory = false;
      });
      _scrollToBottom();
    } catch (_) {
      if (mounted) setState(() => _loadingHistory = false);
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  /// Premium, or no paywall configured at all.
  Future<bool> _hasFullChat() async =>
      !ref.read(premiumGateEnabledProvider) || await ref.read(subscriptionStatusProvider.future);

  Future<void> _seePremium() async {
    if (await requirePremium(context, ref) && mounted) {
      setState(() {
        _limitReached = false;
        _remainingToday = null;
      });
    }
  }

  /// Free users can watch a rewarded video for a few more messages today.
  bool get _canWatchAdForMessages => _adRewardsLeft > 0 && (_videoReady || _watchingAd);

  /// Out of messages: look for a video, and offer it once there is one.
  Future<void> _prepareVideo() async {
    if (!_limitReached || _adRewardsLeft <= 0) return;
    final ready = await ref.read(adServiceProvider).loadRewarded();
    if (mounted) setState(() => _videoReady = ready);
  }

  Future<void> _watchAdForMessages() async {
    final service = ref.read(aiChatServiceProvider);
    if (service == null || _watchingAd) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _watchingAd = true);
    try {
      final result = await ref.read(adServiceProvider).showRewarded();
      if (!mounted) return;
      if (result == RewardedResult.unavailable) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.rewardedAdUnavailable)));
      }
      if (result != RewardedResult.earned) return;
      final reward = await service.claimAdReward();
      if (!mounted) return;
      setState(() {
        _adRewardsLeft = reward.adRewardsLeft;
        _remainingToday = reward.remainingToday;
        _limitReached = reward.remainingToday <= 0;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.genericError(e.toString()))));
      }
    } finally {
      if (mounted) {
        setState(() {
          _watchingAd = false;
          _videoReady = false;
        });
        _prepareVideo();
      }
    }
  }

  Future<void> _send() async {
    final text = _input.text.trim();
    if (text.isEmpty || _sending || _limitReached) return;
    final service = ref.read(aiChatServiceProvider);
    if (service == null) return;

    final l10n = AppLocalizations.of(context)!;
    final locale = resolveLanguageCode(ref.read(settingsControllerProvider).languageCode);
    if (!await ensureAiConsent(context, ref) || !mounted || _sending) return;

    setState(() {
      _messages.add(ChatMessage(
        id: const Uuid().v4(),
        role: ChatRole.user,
        content: text,
        createdAt: DateTime.now(),
      ));
      _sending = true;
      _input.clear();
    });
    _scrollToBottom();

    try {
      final reply = await service.sendMessage(text, locale: locale, isPremium: await _hasFullChat());
      if (!mounted) return;
      setState(() {
        _remainingToday = reply.remainingToday;
        _adRewardsLeft = reply.adRewardsLeft;
        if (reply.limitReached || reply.text == null) {
          // Never sent: hand the question back instead of leaving it
          // hanging in the chat unanswered.
          _limitReached = true;
          _messages.removeLast();
          _input.text = text;
        } else {
          _limitReached = reply.remainingToday <= 0;
          _messages.add(ChatMessage(
            id: const Uuid().v4(),
            role: ChatRole.assistant,
            content: reply.text!,
            createdAt: DateTime.now(),
          ));
        }
      });
      _scrollToBottom();
      _prepareVideo();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.genericError(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  void dispose() {
    _input.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.aiChatTitle),
        bottom: _remainingToday != null && !_limitReached
            ? PreferredSize(
                preferredSize: const Size.fromHeight(24),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(
                    l10n.aiChatRemainingToday(_remainingToday!),
                    style: AppTypography.caption,
                  ),
                ),
              )
            : null,
      ),
      body: Column(
        children: [
          Expanded(
            child: _loadingHistory
                ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                : _messages.isEmpty
                    ? ListView(
                        padding: const EdgeInsets.all(AppSpacing.screenMargin),
                        children: [
                          const SizedBox(height: AppSpacing.xl),
                          Text(l10n.aiChatEmptyState, style: AppTypography.headingMd),
                          const SizedBox(height: AppSpacing.lg),
                          for (final s in [l10n.aiChatSuggestion1, l10n.aiChatSuggestion2, l10n.aiChatSuggestion3])
                            Padding(
                              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                              child: AppCard(
                                onTap: _limitReached
                                    ? null
                                    : () {
                                        _input.text = s;
                                        _send();
                                      },
                                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                                child: Row(
                                  children: [
                                    Expanded(child: Text(s, style: AppTypography.bodyLg)),
                                    const Icon(AppIcons.caretRight, size: 16, color: AppColors.textTertiary),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(AppSpacing.screenMargin),
                        itemCount: _messages.length,
                        itemBuilder: (context, index) => _ChatBubble(message: _messages[index]),
                      ),
          ),
          if (_limitReached)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin, vertical: AppSpacing.sm),
              child: ref.watch(premiumGateEnabledProvider) && ref.watch(subscriptionStatusProvider).valueOrNull == false
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.aiChatFreeLimitReached(premiumChatMessagesPerDay),
                          style: AppTypography.bodyMd,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Wrap(
                          spacing: AppSpacing.sm,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            if (_canWatchAdForMessages)
                              FilledButton.icon(
                                onPressed: _watchingAd ? null : _watchAdForMessages,
                                icon: _watchingAd
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.onPrimary),
                                      )
                                    : const Icon(AppIcons.playCircleFill, size: 18),
                                label: Text(l10n.aiChatWatchAdForMessages(chatMessagesPerAd)),
                              ),
                            TextButton(onPressed: _seePremium, child: Text(l10n.premiumSeePlans)),
                          ],
                        ),
                      ],
                    )
                  : Text(l10n.aiChatLimitReached, style: AppTypography.caption),
            ),
          DecoratedBox(
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.surfaceBorder))),
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.sm,
                AppSpacing.screenMargin,
                AppSpacing.sm,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      enabled: !_limitReached && !_sending,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      style: AppTypography.bodyLg,
                      decoration: InputDecoration(
                        hintText: l10n.aiChatInputHint,
                        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          borderSide: const BorderSide(color: AppColors.surfaceBorder),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          borderSide: const BorderSide(color: AppColors.surfaceBorder),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.full),
                          borderSide: const BorderSide(color: AppColors.textSecondary),
                        ),
                      ),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 48,
                    height: 48,
                    child: IconButton.filled(
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.onPrimary,
                        disabledBackgroundColor: AppColors.surface2,
                      ),
                      onPressed: _limitReached || _sending ? null : _send,
                      icon: _sending
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.textSecondary),
                            )
                          : const Icon(AppIcons.paperPlaneRightFill, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final ChatMessage message;
  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == ChatRole.user;
    // User turns sit in a bubble on the right; coach replies read as plain
    // full-width text, which is easier to follow for longer answers.
    if (!isUser) {
      return Padding(
        padding: const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.lg, right: AppSpacing.xl),
        child: SelectableText(message.content, style: AppTypography.bodyLg.copyWith(height: 1.5)),
      );
    }
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Text(message.content, style: AppTypography.bodyLg),
      ),
    );
  }
}
