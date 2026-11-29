import 'package:flutter/material.dart';
import '../screens/free_preview_screens.dart';
import '../theme/vault_theme.dart';
import '../widgets/bento_components.dart';

class VaultScreenMeta {
  const VaultScreenMeta({
    required this.route,
    required this.code,
    required this.title,
    required this.category,
    required this.isFree,
    required this.builder,
  });

  final String route;
  final String code;
  final String title;
  final String category;
  final bool isFree;
  final WidgetBuilder builder;
}

class VaultRouter {
  VaultRouter._();

  static final Map<String, WidgetBuilder> _freeBuilders = {
    '001': (_) => const Screen001Splash(),
    '002': (_) => const Screen002OnboardingStorage(),
    '003': (_) => const Screen003OnboardingEncryption(),
    '004': (_) => const Screen004OnboardingVoiceLock(),
    '005': (_) => const Screen005AuthHub(),
    '006': (_) => const Screen006VoiceLockAuth(),
    '008': (_) => const Screen008PasswordLogin(),
    '015': (_) => const Screen015StorageHomeLight(),
    '016': (_) => const Screen016StorageHomeDark(),
    '017': (_) => const Screen017QuickActions(),
    '018': (_) => const Screen018AiSemanticSearch(),
    '019': (_) => const Screen019AiSearchResults(),
    '020': (_) => const Screen020ManageFoldersHub(),
    '021': (_) => const Screen021FolderGridView(),
    '022': (_) => const Screen022FolderListView(),
    '025': (_) => const Screen025FileInspector(),
    '029': (_) => const Screen029RecentFiles(),
    '031': (_) => const Screen031UploadQueue(),
    '033': (_) => const Screen033PhotoViewer(),
    '034': (_) => const Screen034VideoPlayer(),
    '035': (_) => const Screen035AudioPlayer(),
    '036': (_) => const Screen036PdfViewer(),
    '037': (_) => const Screen037CodeViewer(),
    '040': (_) => const Screen040DocumentScanner(),
    '047': (_) => const Screen047EmptyState(),
    '048': (_) => const Screen048OfflineState(),
    '049': (_) => const Screen049UserProfile(),
    '120': (_) => const Screen120ThemeSwitcher(),
    '134': (_) => const Screen134DesktopWorkspace(),
    '150': (_) => const Screen150DesignSystemShowcase(),
  };

  static const List<(String, String, String)> _all150Specs = [
    ('001', 'Splash VaultOS', 'Onboarding'),
    ('002', 'Onboarding Storage', 'Onboarding'),
    ('003', 'Onboarding Encryption', 'Onboarding'),
    ('004', 'Onboarding Voice Lock', 'Onboarding'),
    ('005', 'Auth Hub', 'Auth'),
    ('006', 'Voice Lock Auth', 'Auth'),
    ('007', 'Voice Enrollment', 'Auth'),
    ('008', 'Master Password', 'Auth'),
    ('009', 'Create Vault Account', 'Auth'),
    ('010', 'Biometric Gate', 'Auth'),
    ('011', '2FA Verification', 'Auth'),
    ('012', 'Recovery Seed Vault', 'Auth'),
    ('013', 'Seed Verify Quiz', 'Auth'),
    ('014', 'Vault Unlocking', 'Auth'),
    ('015', 'Storage Home (Light)', 'Home'),
    ('016', 'Storage Home (Dark)', 'Home'),
    ('017', 'Quick Actions', 'Home'),
    ('018', 'AI Semantic Search', 'Search'),
    ('019', 'AI Search Results', 'Search'),
    ('020', 'Manage Folders Hub', 'Folders'),
    ('021', 'Folder Grid View', 'Folders'),
    ('022', 'Folder List View', 'Folders'),
    ('023', 'Multi-Select Batch', 'Folders'),
    ('024', 'Move / Copy Picker', 'Folders'),
    ('025', 'File Inspector', 'Folders'),
    ('026', 'Create Folder', 'Folders'),
    ('027', 'Folder Permissions', 'Folders'),
    ('028', 'Storage Breakdown', 'Folders'),
    ('029', 'Recent Activity', 'Files'),
    ('030', 'Starred Items', 'Files'),
    ('031', 'Upload Queue', 'Files'),
    ('032', 'Download Queue', 'Files'),
    ('033', 'Photo Viewer', 'Viewers'),
    ('034', '4K Video Player', 'Viewers'),
    ('035', 'Lossless Audio Player', 'Viewers'),
    ('036', 'PDF Viewer', 'Viewers'),
    ('037', 'Code Viewer', 'Viewers'),
    ('038', 'Archive Explorer', 'Viewers'),
    ('039', 'Secure Notes', 'Viewers'),
    ('040', 'Document Scanner', 'Scanner'),
    ('041', 'AI OCR & Redact', 'Scanner'),
    ('042', 'Scan Stitcher', 'Scanner'),
    ('043', 'Trash Shredder', 'System'),
    ('044', 'Offline Sync', 'System'),
    ('045', 'Cloud Connectors', 'System'),
    ('046', 'Security Feed', 'System'),
    ('047', 'Empty State', 'System'),
    ('048', 'Offline State', 'System'),
    ('049', 'User Profile', 'Profile'),
    ('050', 'Vault Settings', 'Profile'),
    ('051', 'Deep Storage Analytics', 'Analytics'),
    ('052', 'Bandwidth Telemetry', 'Analytics'),
    ('053', 'AI Smart Cleaner (18.4 GB)', 'Analytics'),
    ('054', 'Duplicate Merger', 'Analytics'),
    ('055', 'Cold Storage Archiver', 'Analytics'),
    ('056', 'Heavy Files Leaderboard', 'Analytics'),
    ('057', 'Quota Forecast', 'Analytics'),
    ('058', 'Zero-Knowledge Private Safe', 'Security'),
    ('059', 'Decoy Duress Vault', 'Security'),
    ('060', 'Burn-After-Reading', 'Security'),
    ('061', 'PGP / AES-256 Key Manager', 'Security'),
    ('062', 'Built-in Password Vault', 'Security'),
    ('063', 'Entropy Generator', 'Security'),
    ('064', 'Encrypted Notes Vault', 'Security'),
    ('065', 'US Tax & ID Locker', 'Security'),
    ('066', 'Granular Share Permissions', 'Collab'),
    ('067', 'Password-Protected Links', 'Collab'),
    ('068', 'QR / Wi-Fi Peer Share', 'Collab'),
    ('069', 'Shared With Me Hub', 'Collab'),
    ('070', 'Shared By Me Hub', 'Collab'),
    ('071', 'Team Directory', 'Collab'),
    ('072', 'RBAC Matrix', 'Collab'),
    ('073', 'File Comment Threads', 'Collab'),
    ('074', 'Time-Machine History', 'Collab'),
    ('075', 'File Request Portal', 'Collab'),
    ('076', 'Dynamic Watermarking', 'Compliance'),
    ('077', 'Immutable Audit Trail', 'Compliance'),
    ('078', 'SOC 2 Type II Dashboard', 'Compliance'),
    ('079', 'HIPAA BAA Dashboard', 'Compliance'),
    ('080', 'VaultAI Copilot Chat', 'VaultAI'),
    ('081', 'PDF Executive Summary', 'VaultAI'),
    ('082', 'Auto-Tagging Rules', 'VaultAI'),
    ('083', 'Speech-to-Text Transcript', 'VaultAI'),
    ('084', 'Visual OCR Search', 'VaultAI'),
    ('085', 'Multi-Device Sync', 'Sync'),
    ('086', 'Selective Folder Sync', 'Sync'),
    ('087', 'Auto Camera Backup', 'Sync'),
    ('088', 'Encrypted Chat Backup', 'Sync'),
    ('089', 'US Contacts Backup', 'Sync'),
    ('090', 'WebDAV / SFTP Credentials', 'Developer'),
    ('091', 'Developer API & Webhooks', 'Developer'),
    ('092', 'Bandwidth Throttle', 'Sync'),
    ('093', 'Scheduled Backups', 'Sync'),
    ('094', 'Ransomware Rollback Shield', 'Security'),
    ('095', 'Geo-IP Sessions Map', 'Security'),
    ('096', 'Hardware FIDO2 Keys', 'Security'),
    ('097', 'Digital Legacy Contacts', 'Security'),
    ('098', 'Zero-Telemetry Privacy', 'Security'),
    ('099', 'Account Export', 'System'),
    ('100', 'Security Score (96/100)', 'Security'),
    ('101', 'SaaS Subscription Tiers', 'Billing'),
    ('102', 'Annual / Monthly Toggle', 'Billing'),
    ('103', 'Interactive Storage Slider', 'Billing'),
    ('104', 'Plan Feature Matrix', 'Billing'),
    ('105', 'US Checkout & State Tax', 'Billing'),
    ('106', 'Saved Cards (Chase)', 'Billing'),
    ('107', 'ACH Bank Debit (BofA)', 'Billing'),
    ('108', 'Promo Code (VAULT25)', 'Billing'),
    ('109', 'Payment Processing', 'Billing'),
    ('110', 'Unlock Confirmation', 'Billing'),
    ('111', 'Active Subscription Hub', 'Billing'),
    ('112', 'PDF Invoices', 'Billing'),
    ('113', 'Retention Offer', 'Billing'),
    ('114', '+50 GB Referral Program', 'Billing'),
    ('115', 'Referral Leaderboard', 'Billing'),
    ('116', 'Digital Gift Voucher', 'Billing'),
    ('117', 'Enterprise Seat Billing', 'Billing'),
    ('118', 'US Tax & W-9', 'Billing'),
    ('119', 'General Settings', 'Settings'),
    ('120', 'Theme Switcher', 'Settings'),
    ('121', 'Accent Switcher', 'Settings'),
    ('122', 'US Region & Timezone', 'Settings'),
    ('123', 'Notification Toggles', 'Settings'),
    ('124', 'Cache Cleaner', 'Settings'),
    ('125', 'Accessibility', 'Settings'),
    ('126', 'Keyboard Shortcuts', 'Settings'),
    ('127', 'Help Center', 'Support'),
    ('128', '24/7 Concierge Chat', 'Support'),
    ('129', 'Bug Ticket', 'Support'),
    ('130', '99.999% Server Uptime', 'Support'),
    ('131', 'v1.0.0 Changelog', 'Support'),
    ('132', 'Rating Modal', 'Support'),
    ('133', 'Legal Whitepaper', 'Support'),
    ('134', 'Desktop 3-Col Workspace', 'Desktop'),
    ('135', 'Dual-Pane Explorer', 'Desktop'),
    ('136', 'Enterprise Admin Telemetry', 'Desktop'),
    ('137', 'Desktop Audit Table', 'Desktop'),
    ('138', 'iPad Pro Landscape Split', 'Tablet'),
    ('139', 'iOS Home Storage Widgets', 'Widgets'),
    ('140', 'watchOS 2FA Companion', 'Watch'),
    ('141', 'Custom 404 Missing File', 'Edge'),
    ('142', '100% Quota Exceeded', 'Edge'),
    ('143', 'Network Retry Card', 'Edge'),
    ('144', 'Camera/Mic Permissions', 'Edge'),
    ('145', 'Biometric Cooldown', 'Edge'),
    ('146', 'Account Wipe Warning', 'Edge'),
    ('147', 'Interactive Coachmark', 'Edge'),
    ('148', 'Wireless Print Configurator', 'Edge'),
    ('149', 'Bulk Watermark Export', 'Edge'),
    ('150', 'Design System Specimen', 'DesignSystem'),
  ];

  static final List<VaultScreenMeta> screens = _all150Specs.map((spec) {
    final code = spec.$1;
    final title = spec.$2;
    final cat = spec.$3;
    final freeBuilder = _freeBuilders[code];
    return VaultScreenMeta(
      route: '/$code',
      code: code,
      title: title,
      category: cat,
      isFree: freeBuilder != null,
      builder: freeBuilder ??
          (_) => ProLockedPreviewScreen(
                code: code,
                title: title,
                category: cat,
              ),
    );
  }).toList();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    if (settings.name == '/' || settings.name == '/gallery') {
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => const ScreenGalleryHub(),
      );
    }
    final match = screens.where((s) => s.route == settings.name).firstOrNull;
    if (match != null) {
      return MaterialPageRoute(settings: settings, builder: match.builder);
    }
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => const Screen015StorageHomeLight(),
    );
  }
}

class ScreenGalleryHub extends StatefulWidget {
  const ScreenGalleryHub({super.key});

  @override
  State<ScreenGalleryHub> createState() => _ScreenGalleryHubState();
}

class _ScreenGalleryHubState extends State<ScreenGalleryHub> {
  int _batch = 0; // 0 = Free 30, 1 = Batch 1, 2 = Batch 2, 3 = Batch 3

  List<VaultScreenMeta> get _filtered {
    if (_batch == 1) return VaultRouter.screens.sublist(0, 50);
    if (_batch == 2) return VaultRouter.screens.sublist(50, 100);
    if (_batch == 3) return VaultRouter.screens.sublist(100, 150);
    return VaultRouter.screens.where((s) => s.isFree).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
            title: 'VaultOS Preview',
            screenCode: 'NDROIDHUB • 30 FREE + 120 PRO',
            subtitle: '20% Open-Source Preview of 150-Screen Kit',
            showBack: false,
          ),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('30 Free Screens + 120 Pro Preview',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: VaultColors.obsidian)),
                Text('Full 150-Screen Bundle: ndroidhub@tuta.io',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: VaultColors.obsidian)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              VaultPillChip(
                label: 'Free (30)',
                selected: _batch == 0,
                onTap: () => setState(() => _batch = 0),
              ),
              VaultPillChip(
                label: 'Batch 1 (001–050)',
                selected: _batch == 1,
                onTap: () => setState(() => _batch = 1),
              ),
              VaultPillChip(
                label: 'Batch 2 (051–100)',
                selected: _batch == 2,
                onTap: () => setState(() => _batch = 2),
              ),
              VaultPillChip(
                label: 'Batch 3 (101–150)',
                selected: _batch == 3,
                onTap: () => setState(() => _batch = 3),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...list.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: BentoCard(
                showArrow: true,
                onTap: () => Navigator.of(context).pushNamed(s.route),
                child: Row(
                  children: [
                    VaultPillChip(
                      label: s.isFree ? s.code : '${s.code} PRO',
                      selected: s.isFree,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.title,
                              style: Theme.of(context).textTheme.titleMedium),
                          Text(
                            s.isFree ? '${s.category} • Unlocked' : '${s.category} • Pro Locked',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 36),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
