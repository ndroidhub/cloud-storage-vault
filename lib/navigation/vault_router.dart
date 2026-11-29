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
    required this.builder,
  });

  final String route;
  final String code;
  final String title;
  final String category;
  final WidgetBuilder builder;
}

/// Open-Source 30-Screen Router (20% of the 150-Screen VaultOS Bundle).
class VaultRouter {
  VaultRouter._();

  static final List<VaultScreenMeta> screens = [
    VaultScreenMeta(route: '/001', code: '001', title: 'Splash VaultOS', category: 'Onboarding', builder: (_) => const Screen001Splash()),
    VaultScreenMeta(route: '/002', code: '002', title: 'Onboarding Storage', category: 'Onboarding', builder: (_) => const Screen002OnboardingStorage()),
    VaultScreenMeta(route: '/003', code: '003', title: 'Onboarding Encryption', category: 'Onboarding', builder: (_) => const Screen003OnboardingEncryption()),
    VaultScreenMeta(route: '/004', code: '004', title: 'Onboarding Voice Lock', category: 'Onboarding', builder: (_) => const Screen004OnboardingVoiceLock()),
    VaultScreenMeta(route: '/005', code: '005', title: 'Auth Hub', category: 'Auth', builder: (_) => const Screen005AuthHub()),
    VaultScreenMeta(route: '/006', code: '006', title: 'Voice Lock Auth', category: 'Auth', builder: (_) => const Screen006VoiceLockAuth()),
    VaultScreenMeta(route: '/008', code: '008', title: 'Master Password', category: 'Auth', builder: (_) => const Screen008PasswordLogin()),
    VaultScreenMeta(route: '/015', code: '015', title: 'Storage Home (Light)', category: 'Home', builder: (_) => const Screen015StorageHomeLight()),
    VaultScreenMeta(route: '/016', code: '016', title: 'Storage Home (Dark)', category: 'Home', builder: (_) => const Screen016StorageHomeDark()),
    VaultScreenMeta(route: '/017', code: '017', title: 'Quick Actions', category: 'Home', builder: (_) => const Screen017QuickActions()),
    VaultScreenMeta(route: '/018', code: '018', title: 'AI Semantic Search', category: 'Search', builder: (_) => const Screen018AiSemanticSearch()),
    VaultScreenMeta(route: '/019', code: '019', title: 'AI Search Results', category: 'Search', builder: (_) => const Screen019AiSearchResults()),
    VaultScreenMeta(route: '/020', code: '020', title: 'Manage Folders Hub', category: 'Folders', builder: (_) => const Screen020ManageFoldersHub()),
    VaultScreenMeta(route: '/021', code: '021', title: 'Folder Grid View', category: 'Folders', builder: (_) => const Screen021FolderGridView()),
    VaultScreenMeta(route: '/022', code: '022', title: 'Folder List View', category: 'Folders', builder: (_) => const Screen022FolderListView()),
    VaultScreenMeta(route: '/025', code: '025', title: 'File Inspector', category: 'Folders', builder: (_) => const Screen025FileInspector()),
    VaultScreenMeta(route: '/029', code: '029', title: 'Recent Activity', category: 'Files', builder: (_) => const Screen029RecentFiles()),
    VaultScreenMeta(route: '/031', code: '031', title: 'Upload Queue', category: 'Files', builder: (_) => const Screen031UploadQueue()),
    VaultScreenMeta(route: '/033', code: '033', title: 'Photo Viewer', category: 'Viewers', builder: (_) => const Screen033PhotoViewer()),
    VaultScreenMeta(route: '/034', code: '034', title: '4K Video Player', category: 'Viewers', builder: (_) => const Screen034VideoPlayer()),
    VaultScreenMeta(route: '/035', code: '035', title: 'Lossless Audio Player', category: 'Viewers', builder: (_) => const Screen035AudioPlayer()),
    VaultScreenMeta(route: '/036', code: '036', title: 'PDF Viewer', category: 'Viewers', builder: (_) => const Screen036PdfViewer()),
    VaultScreenMeta(route: '/037', code: '037', title: 'Code Viewer', category: 'Viewers', builder: (_) => const Screen037CodeViewer()),
    VaultScreenMeta(route: '/040', code: '040', title: 'Document Scanner', category: 'Scanner', builder: (_) => const Screen040DocumentScanner()),
    VaultScreenMeta(route: '/047', code: '047', title: 'Empty State', category: 'System', builder: (_) => const Screen047EmptyState()),
    VaultScreenMeta(route: '/048', code: '048', title: 'Offline State', category: 'System', builder: (_) => const Screen048OfflineState()),
    VaultScreenMeta(route: '/049', code: '049', title: 'User Profile', category: 'Profile', builder: (_) => const Screen049UserProfile()),
    VaultScreenMeta(route: '/120', code: '120', title: 'Theme Switcher', category: 'Settings', builder: (_) => const Screen120ThemeSwitcher()),
    VaultScreenMeta(route: '/134', code: '134', title: 'Desktop Workspace', category: 'Desktop', builder: (_) => const Screen134DesktopWorkspace()),
    VaultScreenMeta(route: '/150', code: '150', title: 'Design System Specimen', category: 'Specimen', builder: (_) => const Screen150DesignSystemShowcase()),
  ];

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

class ScreenGalleryHub extends StatelessWidget {
  const ScreenGalleryHub({super.key});

  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
            title: 'VaultOS Free Source',
            screenCode: 'NDROIDHUB • 30 FREE SCREENS',
            subtitle: 'Open-Source 20% Core Subset',
            showBack: false,
          ),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('30 Core Open-Source Screens',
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
          const SizedBox(height: 14),
          ...VaultRouter.screens.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: BentoCard(
                showArrow: true,
                onTap: () => Navigator.of(context).pushNamed(s.route),
                child: Row(
                  children: [
                    VaultPillChip(label: s.code, selected: true),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.title,
                              style: Theme.of(context).textTheme.titleMedium),
                          Text(s.category,
                              style: Theme.of(context).textTheme.bodyMedium),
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
