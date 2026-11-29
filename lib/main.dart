import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'navigation/vault_router.dart';
import 'theme/vault_theme.dart';
import 'utils/url_opener.dart';

const String kGumroadBundleUrl =
    'https://ndroidhub.gumroad.com/l/vaultos-ai-cloud-storage-vault-ui-kit';

void main() {
  runApp(const VaultOSApp());
}

class _VaultRouteObserver extends NavigatorObserver {
  _VaultRouteObserver(this.onRouteChanged);
  final ValueChanged<String> onRouteChanged;

  void _notify(Route<dynamic>? route) {
    final name = route?.settings.name;
    if (name != null && name.isNotEmpty) {
      onRouteChanged(name);
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _notify(route);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _notify(newRoute);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _notify(previousRoute);
}

/// VaultOS 30-Free + 120-Pro Live Preview by NdroidHub (ndroidhub@tuta.io).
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
            title: 'VaultOS Live Preview — NdroidHub Studio',
            debugShowCheckedModeBanner: false,
            theme: VaultTheme.lightTheme,
            darkTheme: VaultTheme.darkTheme,
            themeMode: _themeController.themeMode,
            home: const _FreePreviewHome(initialRoute: '/gallery'),
          );
        },
      ),
    );
  }
}

class _FreePreviewHome extends StatefulWidget {
  const _FreePreviewHome({required this.initialRoute});
  final String initialRoute;

  @override
  State<_FreePreviewHome> createState() => _FreePreviewHomeState();
}

class _FreePreviewHomeState extends State<_FreePreviewHome> {
  final GlobalKey<NavigatorState> _phoneNavKey = GlobalKey<NavigatorState>();
  late final ValueNotifier<String> _currentRoute;
  late final _VaultRouteObserver _observer;

  Timer? _upsellTimer;
  bool _showConversionModal = false;
  bool _dismissedOnce = false;
  int _screensSinceDismiss = 0;
  int _activeBatch = 0;

  @override
  void initState() {
    super.initState();
    _currentRoute = ValueNotifier<String>(widget.initialRoute);
    _observer = _VaultRouteObserver((name) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _currentRoute.value = name;
      });
    });
    _currentRoute.addListener(_onRouteChange);
  }

  @override
  void dispose() {
    _currentRoute.removeListener(_onRouteChange);
    _currentRoute.dispose();
    _upsellTimer?.cancel();
    super.dispose();
  }

  int _screenIndexForRoute(String route) {
    return VaultRouter.screens.indexWhere((s) => s.route == route);
  }

  void _onRouteChange() {
    final idx = _screenIndexForRoute(_currentRoute.value);
    if (mounted) {
      setState(() {
        if (idx >= 0) _activeBatch = idx ~/ 50;
      });
    }
    _upsellTimer?.cancel();
    if (!kIsWeb || idx < 5) return;

    if (_dismissedOnce) {
      _screensSinceDismiss++;
      if (_screensSinceDismiss < 2) return;
      _dismissedOnce = false;
      _screensSinceDismiss = 0;
    }

    _upsellTimer = Timer(const Duration(seconds: 11), () {
      if (!mounted) return;
      setState(() => _showConversionModal = true);
    });
  }

  void _jumpToIndex(int index) {
    if (index < 0 || index >= VaultRouter.screens.length) return;
    _phoneNavKey.currentState
        ?.pushReplacementNamed(VaultRouter.screens[index].route);
  }

  void _selectBatch(int batch) {
    setState(() => _activeBatch = batch);
    _jumpToIndex(batch * 50);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final phoneNavigator = Navigator(
      key: _phoneNavKey,
      observers: [_observer],
      initialRoute: widget.initialRoute,
      onGenerateRoute: VaultRouter.onGenerateRoute,
    );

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
            'VaultOS Open-Source Preview (30 Free + 120 Pro Locked) — NdroidHub',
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

    final modalOverlay = _showConversionModal
        ? Positioned.fill(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _showConversionModal = false;
                  _dismissedOnce = true;
                  _screensSinceDismiss = 0;
                });
              },
              child: Container(
                color: Colors.black.withValues(alpha: 0.78),
                child: Center(
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 420,
                      margin: const EdgeInsets.all(20),
                      padding: const EdgeInsets.all(26),
                      decoration: BoxDecoration(
                        color: VaultColors.obsidian,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                            color: VaultColors.electricLemon, width: 2),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Unlock All 150 Production Screens',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: VaultColors.electricLemon,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Get complete Flutter 3.x + React/Tailwind source code, full Figma Design System, and Commercial Agency License.',
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.45,
                              color: VaultColors.pure,
                            ),
                          ),
                          const SizedBox(height: 22),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () =>
                                  openExternalUrl(kGumroadBundleUrl),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: VaultColors.electricLemon,
                                foregroundColor: VaultColors.obsidian,
                                shape: const StadiumBorder(),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                              ),
                              child: const Text(
                                'Buy Full Bundle Now (\$24–\$59) ↗',
                                style: TextStyle(fontWeight: FontWeight.w800),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Center(
                            child: TextButton(
                              onPressed: () {
                                setState(() {
                                  _showConversionModal = false;
                                  _dismissedOnce = true;
                                  _screensSinceDismiss = 0;
                                });
                              },
                              child: const Text(
                                'Continue Preview',
                                style: TextStyle(color: VaultColors.mutedDark),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        : const SizedBox.shrink();

    if (width <= 520) {
      return Scaffold(
        body: Stack(
          children: [
            Column(
              children: [
                banner,
                Expanded(child: phoneNavigator),
              ],
            ),
            modalOverlay,
          ],
        ),
      );
    }

    final currentIdx = _screenIndexForRoute(_currentRoute.value);
    final batchStart = _activeBatch * 50;
    final batchEnd = (batchStart + 50).clamp(0, VaultRouter.screens.length);
    final batchScreens = VaultRouter.screens.sublist(batchStart, batchEnd);
    final selectedInBatch = (currentIdx >= batchStart && currentIdx < batchEnd)
        ? VaultRouter.screens[currentIdx].route
        : batchScreens.first.route;

    return Scaffold(
      backgroundColor: VaultColors.obsidian,
      body: Stack(
        children: [
          Column(
            children: [
              banner,
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _BatchTab(
                        label: 'Batch 1 (001–050)',
                        active: _activeBatch == 0,
                        onTap: () => _selectBatch(0)),
                    _BatchTab(
                        label: 'Batch 2 (051–100)',
                        active: _activeBatch == 1,
                        onTap: () => _selectBatch(1)),
                    _BatchTab(
                        label: 'Batch 3 (101–150)',
                        active: _activeBatch == 2,
                        onTap: () => _selectBatch(2)),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  children: [
                    IconButton(
                      tooltip: 'Previous Screen',
                      onPressed: currentIdx > 0
                          ? () => _jumpToIndex(currentIdx - 1)
                          : null,
                      icon: const Icon(Icons.chevron_left_rounded,
                          color: VaultColors.pure),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: VaultColors.obsidianCard,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                            color: VaultColors.electricLemon, width: 1.2),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedInBatch,
                          dropdownColor: VaultColors.obsidianCard,
                          style: const TextStyle(
                            color: VaultColors.pure,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          items: batchScreens
                              .map((s) => DropdownMenuItem<String>(
                                    value: s.route,
                                    child: Text(
                                        '${s.code} — ${s.title}${s.isFree ? '' : ' (Pro)'}'),
                                  ))
                              .toList(),
                          onChanged: (route) {
                            if (route != null) {
                              _phoneNavKey.currentState
                                  ?.pushReplacementNamed(route);
                            }
                          },
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Next Screen',
                      onPressed: currentIdx < VaultRouter.screens.length - 1
                          ? () => _jumpToIndex(currentIdx + 1)
                          : null,
                      icon: const Icon(Icons.chevron_right_rounded,
                          color: VaultColors.pure),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Container(
                    width: 412,
                    height: 850,
                    decoration: BoxDecoration(
                      color: VaultColors.obsidian,
                      borderRadius: BorderRadius.circular(36),
                      border:
                          Border.all(color: const Color(0xFF2B2B2B), width: 8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: phoneNavigator,
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                color: VaultColors.obsidianCard,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
          modalOverlay,
        ],
      ),
    );
  }
}

class _BatchTab extends StatelessWidget {
  const _BatchTab({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? VaultColors.electricLemon : VaultColors.obsidianCard,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: active ? VaultColors.electricLemon : VaultColors.darkBorder,
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: active ? VaultColors.obsidian : VaultColors.pure,
          ),
        ),
      ),
    );
  }
}
