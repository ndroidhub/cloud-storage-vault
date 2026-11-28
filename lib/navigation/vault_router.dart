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

class VaultRouter {
  VaultRouter._();

  static final List<VaultScreenMeta> screens = [
    VaultScreenMeta(route: '/001', code: '001', title: 'Splash VaultOS', category: 'Onboarding', builder: (_) => const Screen001Splash()),
    VaultScreenMeta(route: '/002', code: '002', title: 'Onboarding Storage', category: 'Onboarding', builder: (_) => const Screen002OnboardingStorage()),
    VaultScreenMeta(route: '/003', code: '003', title: 'Onboarding Encryption', category: 'Onboarding', builder: (_) => const Screen003OnboardingEncryption()),
    VaultScreenMeta(route: '/004', code: '004', title: 'Onboarding Voice Lock', category: 'Onboarding', builder: (_) => const Screen004OnboardingVoiceLock()),
    VaultScreenMeta(route: '/008', code: '008', title: 'Password & Voice Vault', category: 'Auth', builder: (_) => const Screen008PasswordLogin()),
    VaultScreenMeta(route: '/015', code: '015', title: 'Storage Home (Light)', category: 'Home', builder: (_) => const Screen015StorageHomeLight()),
    VaultScreenMeta(route: '/016', code: '016', title: 'Storage Home (Dark)', category: 'Home', builder: (_) => const Screen016StorageHomeDark()),
    VaultScreenMeta(route: '/017', code: '017', title: 'Quick Actions Sheet', category: 'Home', builder: (_) => const Screen017QuickActions()),
    VaultScreenMeta(route: '/018', code: '018', title: 'Global Instant Search', category: 'Search', builder: (_) => const Screen018AiSemanticSearch()),
    VaultScreenMeta(route: '/020', code: '020', title: 'Manage Folders Hub', category: 'Folders', builder: (_) => const Screen020ManageFoldersHub()),
    VaultScreenMeta(route: '/022', code: '022', title: 'Folder Grid View', category: 'Folders', builder: (_) => const Screen022FolderGridView()),
    VaultScreenMeta(route: '/033', code: '033', title: 'Photo Gallery Grid', category: 'Viewers', builder: (_) => const Screen033PhotoGallery()),
    VaultScreenMeta(route: '/037', code: '037', title: 'PDF Document Reader', category: 'Viewers', builder: (_) => const Screen037PdfReader()),
    VaultScreenMeta(route: '/040', code: '040', title: 'Document Scanner Camera', category: 'Scanner', builder: (_) => const Screen040DocumentScanner()),
    VaultScreenMeta(route: '/050', code: '050', title: 'User Profile Overview', category: 'Profile', builder: (_) => const Screen050UserProfileOverview()),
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
            title: 'VaultOS Free Preview',
            screenCode: 'NDROIDHUB • 15 FREE SCREENS',
            subtitle: 'Open-Source 10% Preview of 150-Screen Kit',
            showBack: false,
          ),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('15 Core Screens Unlocked',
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
