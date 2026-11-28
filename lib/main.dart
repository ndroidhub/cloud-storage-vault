import 'package:flutter/material.dart';
import 'navigation/vault_router.dart';
import 'theme/vault_theme.dart';
import 'utils/url_opener.dart';

const String kGumroadBundleUrl =
    'https://ndroidhub.gumroad.com/l/vaultos-ai-cloud-storage-vault-ui-kit';

void main() {
  runApp(const VaultOSApp());
}

/// VaultOS 15-Screen Open-Source Freemium Preview by NdroidHub (ndroidhub@tuta.io).
class VaultOSApp extends StatefulWidget {
  const VaultOSApp({super.key});

  @override
  State<VaultOSApp> createState() => _VaultOSAppState();
}

class _VaultOSAppState extends State<VaultOSApp> {
  final VaultThemeController _themeController = VaultThemeController();

  @override
  void dispose() {
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VaultThemeScope(
      controller: _themeController,
      child: AnimatedBuilder(
        animation: _themeController,
        builder: (context, _) {
          return MaterialApp(
            title: 'VaultOS Free Preview — NdroidHub Studio',
            debugShowCheckedModeBanner: false,
            theme: VaultTheme.lightTheme,
            darkTheme: VaultTheme.darkTheme,
            themeMode: _themeController.themeMode,
            initialRoute: '/gallery',
            onGenerateRoute: VaultRouter.onGenerateRoute,
            builder: (context, child) {
              if (child == null) return const SizedBox.shrink();
              return _FreePreviewWrapper(child: child);
            },
          );
        },
      ),
    );
  }
}

class _FreePreviewWrapper extends StatelessWidget {
  const _FreePreviewWrapper({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final banner = Container(
      width: double.infinity,
      color: VaultColors.electricLemon,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 10,
        runSpacing: 8,
        children: [
          const Text(
            'VaultOS Open-Source 15-Screen Preview (100% Free) — NdroidHub',
            style: TextStyle(
              color: VaultColors.obsidian,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
          ElevatedButton(
            onPressed: () => openExternalUrl(kGumroadBundleUrl),
            style: ElevatedButton.styleFrom(
              backgroundColor: VaultColors.obsidian,
              foregroundColor: VaultColors.electricLemon,
              shape: const StadiumBorder(),
            ),
            child: const Text('Buy Full 150-Screen Bundle on Gumroad ↗'),
          ),
        ],
      ),
    );

    if (width <= 520) {
      return Column(
        children: [
          banner,
          Expanded(child: child),
        ],
      );
    }

    return Scaffold(
      backgroundColor: VaultColors.obsidian,
      body: Column(
        children: [
          banner,
          Expanded(
            child: Center(
              child: Container(
                width: 412,
                height: 850,
                decoration: BoxDecoration(
                  color: VaultColors.obsidian,
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(color: const Color(0xFF2B2B2B), width: 8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: child,
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            color: VaultColors.obsidianCard,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Center(
              child: TextButton(
                onPressed: () => openExternalUrl(kGumroadBundleUrl),
                child: const Text(
                  'Unlock All 150 Flutter + React Screens & Figma Kit (\$24–\$59) →',
                  style: TextStyle(
                      color: VaultColors.electricLemon,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
