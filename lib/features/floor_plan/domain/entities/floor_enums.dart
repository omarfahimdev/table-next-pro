import '../../../../core/l10n/app_l10n.dart';

/// What a floor element represents.
enum ElementKind { table, structure }

/// Table footprint.
enum TableShape {
  round,
  rectangle,
  square;
  String get label => switch (this) {
    TableShape.round => appL10n.round,
    TableShape.rectangle => appL10n.rectangle,
    TableShape.square => appL10n.square,
  };

}

/// Non-seating structures used to describe the restaurant layout.
enum StructureType {
  kitchen(220, 160),
  bar(240, 70),
  register(120, 70),
  hostStand(96, 60),
  entrance(130, 24),
  restroom(120, 100),
  stage(260, 140),
  buffet(220, 70),
  storage(140, 100),
  stairs(110, 120),
  wall(260, 12),
  window(200, 10),
  pillar(40, 40),
  plant(48, 48),
  zone(320, 220);
  String get label => switch (this) {
    StructureType.kitchen => appL10n.kitchen,
    StructureType.bar => appL10n.barCounter,
    StructureType.register => appL10n.register,
    StructureType.hostStand => appL10n.hostStand,
    StructureType.entrance => appL10n.entrance,
    StructureType.restroom => appL10n.restroom,
    StructureType.stage => appL10n.stage,
    StructureType.buffet => appL10n.buffet,
    StructureType.storage => appL10n.storage,
    StructureType.stairs => appL10n.stairs,
    StructureType.wall => appL10n.wall,
    StructureType.window => appL10n.window,
    StructureType.pillar => appL10n.pillar,
    StructureType.plant => appL10n.plant,
    StructureType.zone => appL10n.zoneArea,
  };


  const StructureType(this.defaultWidth, this.defaultHeight);
  final double defaultWidth;
  final double defaultHeight;

  /// Thin elements (walls / windows) keep a fixed thickness while resizing.
  bool get isLinear => this == StructureType.wall || this == StructureType.window;

  /// Zones are painted behind everything else.
  bool get isBackground => this == StructureType.zone;

  bool get isRound => this == StructureType.plant || this == StructureType.pillar;
}
