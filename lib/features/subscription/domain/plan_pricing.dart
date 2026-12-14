import 'package:intl/intl.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

/// Length in days of a free trial of [value] [unit]s, or null for lengths
/// we'd rather leave to the store's own purchase sheet (a "month" isn't a
/// fixed number of days).
int? trialDaysOf(PeriodUnit unit, int value) => switch (unit) {
      PeriodUnit.day when value > 0 => value,
      PeriodUnit.week when value > 0 => value * 7,
      _ => null,
    };

/// The free trial a product offers, before checking whether this user may
/// still use it. Paid introductory prices aren't trials.
int? offeredTrialDays(StoreProduct product) {
  final intro = product.introductoryPrice;
  if (intro != null && intro.price == 0) {
    return trialDaysOf(intro.periodUnit, intro.periodNumberOfUnits * (intro.cycles < 1 ? 1 : intro.cycles));
  }
  final period = product.defaultOption?.freePhase?.billingPeriod;
  return period == null ? null : trialDaysOf(period.unit, period.value);
}

/// How much cheaper a year on [annual] is than twelve months of [monthly],
/// as a whole percentage rounded down; null if it isn't worth mentioning.
int? yearlySavingPercent(StoreProduct annual, StoreProduct? monthly) {
  if (monthly == null || monthly.price <= 0 || monthly.currencyCode != annual.currencyCode) return null;
  final percent = ((1 - annual.price / (monthly.price * 12)) * 100).floor();
  return percent >= 5 ? percent : null;
}

/// The yearly price spread over twelve months, in the store's currency.
String monthlyEquivalent(StoreProduct annual, String locale) =>
    NumberFormat.simpleCurrency(locale: locale, name: annual.currencyCode).format(annual.price / 12);

/// Yearly first (the better deal), then monthly, then anything else.
List<Package> sortPlans(List<Package> packages) {
  int rank(Package p) => switch (p.packageType) {
        PackageType.annual => 0,
        PackageType.monthly => 1,
        _ => 2,
      };
  return [...packages]..sort((a, b) => rank(a).compareTo(rank(b)));
}
