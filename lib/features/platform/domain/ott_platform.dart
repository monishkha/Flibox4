class OttPlatform {
  const OttPlatform({
    required this.id,
    required this.name,
    required this.shortName,
    required this.apiBrand,
    required this.color,
    required this.secondaryColor,
    required this.background,
    required this.surface,
    required this.mutedText,
    required this.descriptor,
  });

  final String id;
  final String name;
  final String shortName;
  final String apiBrand;
  final int color;
  final int secondaryColor;
  final int background;
  final int surface;
  final int mutedText;
  final String descriptor;
}

const ottPlatforms = <OttPlatform>[
  OttPlatform(id: 'desiflix', name: 'FlixBox', shortName: 'FlixBox', apiBrand: 'all', color: 0xFF8B5CF6, secondaryColor: 0xFFC46BFF, background: 0xFF07060F, surface: 0xFF12141F, mutedText: 0xFF9CA3AF, descriptor: 'All OTT & Non-OTT Universes'),
  OttPlatform(id: 'netflix', name: 'Netflix', shortName: 'Netflix', apiBrand: 'netflix', color: 0xFFE50914, secondaryColor: 0xFFB20710, background: 0xFF0A0A0A, surface: 0xFF181818, mutedText: 0xFFB3B3B3, descriptor: 'Top 10 · Series & Films'),
  OttPlatform(id: 'prime', name: 'Prime Video', shortName: 'Prime', apiBrand: 'prime', color: 0xFF00A8E1, secondaryColor: 0xFF0073A8, background: 0xFF0F171E, surface: 0xFF1A242F, mutedText: 0xFF8197A4, descriptor: 'Included with Prime'),
  OttPlatform(id: 'hotstar', name: 'JioHotstar', shortName: 'Hotstar', apiBrand: 'jiohotstar', color: 0xFF1F80E0, secondaryColor: 0xFF0E56A8, background: 0xFF0B0D14, surface: 0xFF151926, mutedText: 0xFF8F98B2, descriptor: 'Specials · Sports · Disney'),
  OttPlatform(id: 'zee5', name: 'ZEE5', shortName: 'ZEE5', apiBrand: 'zee5', color: 0xFFA26BFF, secondaryColor: 0xFF7C3AED, background: 0xFF0F0617, surface: 0xFF1A1228, mutedText: 0xFFB8A9D4, descriptor: 'Premium · Free 5 · Languages'),
  OttPlatform(id: 'apple', name: 'Apple TV+', shortName: 'Apple TV+', apiBrand: 'apple', color: 0xFFFFFFFF, secondaryColor: 0xFFD4D4D8, background: 0xFF000000, surface: 0xFF1C1C1E, mutedText: 0xFF8E8E93, descriptor: 'Apple Originals in 4K HDR'),
  OttPlatform(id: 'sonyliv', name: 'SonyLIV', shortName: 'SonyLIV', apiBrand: 'sonyliv', color: 0xFFFF7A00, secondaryColor: 0xFFE11D48, background: 0xFF0A0A0E, surface: 0xFF171720, mutedText: 0xFF9CA3AF, descriptor: 'Originals · Live Sports'),
  OttPlatform(id: 'discovery', name: 'Discovery+', shortName: 'Discovery+', apiBrand: 'discovery', color: 0xFF2175D9, secondaryColor: 0xFF0F4C99, background: 0xFF07111A, surface: 0xFF101E2C, mutedText: 0xFF8AA3BA, descriptor: 'Real Life Entertainment'),
  OttPlatform(id: 'aha', name: 'aha', shortName: 'aha', apiBrand: 'aha', color: 0xFFFF5A1F, secondaryColor: 0xFFEA3800, background: 0xFF110805, surface: 0xFF1E100B, mutedText: 0xFFC29B8C, descriptor: '100% Telugu & Tamil'),
  OttPlatform(id: 'live_tv', name: 'Live TV', shortName: 'Live TV', apiBrand: 'live_tv', color: 0xFF37E0C0, secondaryColor: 0xFF0EA5E9, background: 0xFF07060F, surface: 0xFF111522, mutedText: 0xFF94A3B8, descriptor: 'Live News, Sports & Channels'),
];
