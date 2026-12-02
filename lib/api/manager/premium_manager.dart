import 'package:flutter/foundation.dart';

enum GhSponsorCheck { sponsor, notSponsor, notLinked, tokenRejected, unreachable }

/// Personal build: all premium features are always unlocked.
class PremiumManager {
  final ValueNotifier<bool?> hasPremiumNotifier = ValueNotifier(null);

  Future<void> init() async {
    hasPremiumNotifier.value = await _readPremiumStatus();
  }

  Future<bool> _readPremiumStatus() async => true;

  Future<GhSponsorCheck> updateGitHubSponsorPremium() async {
    hasPremiumNotifier.value = true;
    return GhSponsorCheck.sponsor;
  }

  Future<bool> cullNonPremium() async => false;

  void dispose() async {
    hasPremiumNotifier.dispose();
  }
}
