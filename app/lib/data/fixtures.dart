import 'models.dart';

const demoRoutes = <RouteOption>[
  RouteOption(
    id: 'westminster',
    title: 'Step-free via Westminster',
    timeMinutes: 18,
    distanceKm: 1.4,
    lifts: 1,
    benches: 2,
    score: 94,
    tags: ['No stairs', 'Working lift', 'Accessible toilet'],
    note: 'Quietest before 15:30. Pavement wide throughout.',
    mapRoute: MapRoute.a,
    recommended: true,
  ),
  RouteOption(
    id: 'blackfriars',
    title: 'Quietest via Blackfriars',
    timeMinutes: 21,
    distanceKm: 1.7,
    lifts: 2,
    benches: 3,
    score: 88,
    tags: ['Low sensory', '2 lifts', 'Toilet'],
    note: 'Adds 3 minutes. 42% quieter at this hour.',
    mapRoute: MapRoute.b,
    verifiedDaysAgo: 5,
  ),
  RouteOption(
    id: 'waterloo',
    title: 'Fewest crossings via Waterloo',
    timeMinutes: 24,
    distanceKm: 1.9,
    lifts: 2,
    benches: 2,
    score: 81,
    tags: ['No stairs', '2 lifts', 'Step-free'],
    note: 'Longer, but only two road crossings.',
    mapRoute: MapRoute.c,
    verifiedDaysAgo: 8,
  ),
];

const tateTrip = Trip(
  from: 'Bankside, SE1',
  to: 'Tate Modern',
  fromDetail: 'Current location',
  toDetail: 'Bankside, London SE1 9TG',
);

const demoAlerts = <BarrierAlert>[
  BarrierAlert(
    id: 'green-park',
    type: AlertType.lift,
    status: VerificationStatus.verified,
    title: 'Green Park — lift 3',
    body:
        'Use the Piccadilly north entrance. The step-free route adds 6 minutes.',
    distance: '420 m away',
    updated: 'Reported 12 min ago',
    confirmations: 3,
    action: 'See alternative',
  ),
  BarrierAlert(
    id: 'blackfriars-road',
    type: AlertType.works,
    status: VerificationStatus.unverified,
    title: 'Blackfriars Road',
    body:
        'Barrier across the eastern pavement. Road crossing is step-free but unsignalled.',
    distance: '780 m away',
    updated: 'Reported 34 min ago',
    confirmations: 1,
    action: 'Route around',
  ),
  BarrierAlert(
    id: 'south-bank',
    type: AlertType.sensory,
    status: VerificationStatus.verified,
    title: 'South Bank undercroft',
    body:
        'High crowd noise and strobe lighting until 18:00. Quieter route via Upper Ground.',
    distance: '1.1 km away',
    updated: 'Updated 48 min ago',
    confirmations: 5,
    action: 'See quiet route',
  ),
];

const nearbyPlaces = <PlaceSummary>[
  PlaceSummary(
    id: 'tate',
    name: 'Tate Modern',
    subtitle: 'Step-free · Access 92 · 6 min',
    detail: 'Gallery · Bankside',
    score: 92,
    verified: 'Audited 14 Nov',
    iconKey: 'gallery',
  ),
  PlaceSummary(
    id: 'bankside-toilet',
    name: 'Bankside toilet',
    subtitle: 'Accessible · 4 min · Open 24h',
    detail: 'Toilet · Bankside',
    score: 96,
    verified: 'Verified today',
    iconKey: 'toilet',
  ),
  PlaceSummary(
    id: 'quiet-cafe',
    name: 'Quiet café',
    subtitle: 'Low sensory · 5 min · Seating',
    detail: 'Café · Bankside',
    score: 89,
    verified: 'Verified 2 days ago',
    iconKey: 'quiet',
  ),
];

const homePlaces = <PlaceSummary>[
  PlaceSummary(
    id: 'home-toilet',
    name: 'Accessible toilet',
    subtitle: 'Bankside · 4 min',
    detail: 'Open 24h · Verified today',
    score: 96,
    verified: 'Verified today',
    iconKey: 'toilet',
  ),
  PlaceSummary(
    id: 'home-cafe',
    name: 'Quiet café',
    subtitle: 'Low sensory · 5 min',
    detail: 'Seating · Verified 2 days ago',
    score: 89,
    verified: 'Verified 2 days ago',
    iconKey: 'quiet',
  ),
];

const reportCategories = <ReportCategory>[
  ReportCategory(
    id: 'lift',
    title: 'Lift',
    subtitle: 'Broken or closed',
    iconKey: 'lift',
  ),
  ReportCategory(
    id: 'stairs',
    title: 'Stairs',
    subtitle: 'No step-free way',
    iconKey: 'stairs',
  ),
  ReportCategory(
    id: 'works',
    title: 'Works',
    subtitle: 'Construction',
    iconKey: 'works',
  ),
  ReportCategory(
    id: 'surface',
    title: 'Surface',
    subtitle: 'Rough or steep',
    iconKey: 'surface',
  ),
  ReportCategory(
    id: 'entrance',
    title: 'Entrance',
    subtitle: 'Blocked or narrow',
    iconKey: 'entrance',
  ),
  ReportCategory(
    id: 'noise',
    title: 'Noise',
    subtitle: 'Sensory load',
    iconKey: 'noise',
  ),
  ReportCategory(
    id: 'lighting',
    title: 'Lighting',
    subtitle: 'Dark or glare',
    iconKey: 'lighting',
  ),
  ReportCategory(
    id: 'other',
    title: 'Other',
    subtitle: 'Something else',
    iconKey: 'other',
  ),
];

const recentReports = <PlaceSummary>[
  PlaceSummary(
    id: 'recent-lift',
    name: 'Lift working again',
    subtitle: 'Green Park · 12 min ago',
    detail: 'Verified today',
    score: 0,
    verified: 'Verified',
    iconKey: 'check',
  ),
  PlaceSummary(
    id: 'recent-pavement',
    name: 'Pavement clear',
    subtitle: 'Blackfriars · 28 min ago',
    detail: 'Verified today',
    score: 0,
    verified: 'Verified',
    iconKey: 'surface',
  ),
];
