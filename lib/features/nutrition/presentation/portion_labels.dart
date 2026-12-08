import '../../../l10n/app_localizations.dart';
import '../data/dish_catalog.dart';

String portionLabel(AppLocalizations l10n, PortionUnit unit) => switch (unit) {
      PortionUnit.serving => l10n.portionServing,
      PortionUnit.bowl => l10n.portionBowl,
      PortionUnit.ladle => l10n.portionLadle,
      PortionUnit.slice => l10n.portionSlice,
      PortionUnit.piece => l10n.portionPiece,
      PortionUnit.glass => l10n.portionGlass,
      PortionUnit.cup => l10n.portionCup,
      PortionUnit.tbsp => l10n.portionTbsp,
      PortionUnit.scoop => l10n.portionScoop,
      PortionUnit.handful => l10n.portionHandful,
      PortionUnit.skewer => l10n.portionSkewer,
      PortionUnit.wrap => l10n.portionWrap,
    };
