enum RouteVariant { westminster, blackfriars, waterloo }

enum MapRoute { a, b, c }

class RouteOption {
  const RouteOption({
    required this.id,
    required this.title,
    required this.timeMinutes,
    required this.distanceKm,
    required this.lifts,
    required this.benches,
    required this.score,
    required this.tags,
    required this.note,
    required this.mapRoute,
    this.recommended = false,
    this.verifiedDaysAgo = 2,
  });

  final String id;
  final String title;
  final int timeMinutes;
  final double distanceKm;
  final int lifts;
  final int benches;
  final int score;
  final List<String> tags;
  final String note;
  final MapRoute mapRoute;
  final bool recommended;
  final int verifiedDaysAgo;

  String get meta =>
      '$timeMinutes min · ${distanceKm.toStringAsFixed(1)} km · '
      '${lifts == 1 ? '1 lift' : '$lifts lifts'}';

  String get routeSummary => 'Via ${title.replaceFirst('Step-free via ', '').replaceFirst('Quietest via ', '').replaceFirst('Fewest crossings via ', '')}';
}

enum AlertType { lift, works, sensory, surface }

enum VerificationStatus { verified, unverified }

class BarrierAlert {
  const BarrierAlert({
    required this.id,
    required this.type,
    required this.status,
    required this.title,
    required this.body,
    required this.distance,
    required this.updated,
    required this.confirmations,
    required this.action,
  });

  final String id;
  final AlertType type;
  final VerificationStatus status;
  final String title;
  final String body;
  final String distance;
  final String updated;
  final int confirmations;
  final String action;
}

class PlaceSummary {
  const PlaceSummary({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.detail,
    required this.score,
    required this.verified,
    required this.iconKey,
  });

  final String id;
  final String name;
  final String subtitle;
  final String detail;
  final int score;
  final String verified;
  final String iconKey;
}

class ReportCategory {
  const ReportCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconKey,
  });

  final String id;
  final String title;
  final String subtitle;
  final String iconKey;
}

class Trip {
  const Trip({
    required this.from,
    required this.to,
    required this.fromDetail,
    required this.toDetail,
  });

  final String from;
  final String to;
  final String fromDetail;
  final String toDetail;
}
