import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/ad_banner.dart';
import '../controllers/subscription_providers.dart';

/// A banner for free users only. Premium removes ads; while the status is
/// still loading it holds off rather than flash a banner at a subscriber.
class FreeUserAdBanner extends ConsumerWidget {
  const FreeUserAdBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(subscriptionStatusProvider).valueOrNull != false) return const SizedBox.shrink();
    return const Center(child: AdBanner());
  }
}
