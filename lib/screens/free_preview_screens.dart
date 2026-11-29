import 'package:flutter/material.dart';
import '../data/vault_mock_data.dart';
import '../painters/vault_painters.dart';
import '../theme/vault_theme.dart';
import '../utils/url_opener.dart';
import '../widgets/bento_components.dart';

const String kStagingGumroadUrl =
    'https://ndroidhub.gumroad.com/l/vaultos-ai-cloud-storage-vault-ui-kit';

/// Reusable Pro Locked Preview Card for the 120 Commercial Screens (Zero Paid Code Leak).
class ProLockedPreviewScreen extends StatelessWidget {
  const ProLockedPreviewScreen({
    super.key,
    required this.code,
    required this.title,
    required this.category,
  });

  final String code;
  final String title;
  final String category;

  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      backgroundColor: VaultColors.obsidian,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VaultTopBar(
            title: title,
            screenCode: 'SCREEN $code • PRO LOCKED',
            subtitle: '$category • Commercial Bundle Only',
          ),
          const SizedBox(height: 18),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            showArrow: true,
            onTap: () => openExternalUrl(kStagingGumroadUrl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VaultPillChip(label: 'PRO EDITION • 120 LOCKED SCREENS'),
                const SizedBox(height: 14),
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(color: VaultColors.obsidian),
                ),
                const SizedBox(height: 6),
                Text(
                  'Screen $code ($category) is part of the 120-screen commercial VaultOS suite.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: VaultColors.obsidian),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          BentoCard(
            backgroundColor: VaultColors.obsidianCard,
            borderColor: VaultColors.electricLemon,
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: VaultColors.electricLemon,
                    shape: BoxShape.circle,
                    border: Border.all(color: VaultColors.obsidian, width: 2),
                  ),
                  child: const Icon(Icons.lock_rounded,
                      size: 36, color: VaultColors.obsidian),
                ),
                const SizedBox(height: 14),
                Text(
                  'Frosted Pro Preview',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(color: VaultColors.pure),
                ),
                const SizedBox(height: 6),
                Text(
                  'Includes full Flutter 3.x source, React + Tailwind kit, and 6-Page Figma Design System.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: VaultColors.mutedDark),
                ),
                const SizedBox(height: 18),
                TactilePillButton(
                  label: 'Unlock All 150 Screens on Gumroad (\$24–\$59) ↗',
                  onPressed: () => openExternalUrl(kStagingGumroadUrl),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 001 — Splash VaultOS
class Screen001Splash extends StatelessWidget {
  const Screen001Splash({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      backgroundColor: VaultColors.obsidian,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 8,
            runSpacing: 8,
            children: [
              const VaultPillChip(label: 'VAULTOS v1.0', selected: true),
              Text('US-WEST-2 • SOC 2',
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: VaultColors.mutedDark)),
            ],
          ),
          const SizedBox(height: 36),
          Center(
            child: SizedBox(
              width: 210,
              height: 210,
              child: CustomPaint(
                painter: const SlashedRadialRingPainter(
                    progress: 0.72, isDark: true, strokeWidth: 20),
                child: Center(
                  child: Container(
                    width: 108,
                    height: 108,
                    decoration: BoxDecoration(
                      color: VaultColors.electricLemon,
                      shape: BoxShape.circle,
                      border: Border.all(color: VaultColors.obsidian, width: 2),
                    ),
                    child: const Icon(Icons.shield_rounded,
                        size: 48, color: VaultColors.obsidian),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 36),
          BentoCard(
            backgroundColor: VaultColors.obsidianCard,
            borderColor: VaultColors.darkBorder,
            showArrow: true,
            invertedArrow: true,
            onTap: () => Navigator.of(context).pushNamed('/002'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('VaultOS',
                    style: Theme.of(context)
                        .textTheme
                        .displayLarge
                        ?.copyWith(color: VaultColors.pure)),
                const SizedBox(height: 8),
                Text(
                  'Zero-knowledge cloud storage engineered by NdroidHub Studio.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: VaultColors.mutedDark),
                ),
                const SizedBox(height: 18),
                TactilePillButton(
                  label: 'Initialize Vault',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () => Navigator.of(context).pushNamed('/002'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 002 — Onboarding Storage
class Screen002OnboardingStorage extends StatelessWidget {
  const Screen002OnboardingStorage({super.key});
  @override
  Widget build(BuildContext context) {
    return _FreeOnboarding(
      step: '01 / 03',
      badge: '47% OPTIMIZED',
      title: 'New level in managing your storage',
      subtitle:
          'Organize 254 GB of encrypted media, Chase tax PDFs, and AWS backups in tactile Swiss bento blocks.',
      nextRoute: '/003',
      visual: SizedBox(
        width: 180,
        height: 180,
        child: CustomPaint(
          painter: SlashedRadialRingPainter(
              progress: 0.47, isDark: context.isDarkMode, strokeWidth: 16),
          child: Center(
              child: Text('47%',
                  style: Theme.of(context).textTheme.displayMedium)),
        ),
      ),
    );
  }
}

/// 003 — Onboarding Encryption
class Screen003OnboardingEncryption extends StatelessWidget {
  const Screen003OnboardingEncryption({super.key});
  @override
  Widget build(BuildContext context) {
    return const _FreeOnboarding(
      step: '02 / 03',
      badge: 'AES-256-GCM',
      title: 'Zero-knowledge AES-256 vault',
      subtitle:
          'Client-side key derivation ensures only Alex Morgan holds decryption keys. SOC 2 & HIPAA ready.',
      nextRoute: '/004',
      visual: Icon(Icons.enhanced_encryption_rounded,
          size: 72, color: VaultColors.obsidian),
    );
  }
}

/// 004 — Onboarding Voice Lock
class Screen004OnboardingVoiceLock extends StatelessWidget {
  const Screen004OnboardingVoiceLock({super.key});
  @override
  Widget build(BuildContext context) {
    return _FreeOnboarding(
      step: '03 / 03',
      badge: 'VOICE LOCK',
      title: 'Unlock with your voiceprint',
      subtitle:
          'Speak your San Francisco passphrase to verify acoustic harmonics and unlock encrypted folders.',
      nextRoute: '/005',
      visual: SizedBox(
        width: 180,
        height: 180,
        child: CustomPaint(
          painter: VoiceWaveformPainter(isDark: context.isDarkMode),
          child: const Center(
              child:
                  Icon(Icons.mic_rounded, size: 36, color: VaultColors.obsidian)),
        ),
      ),
    );
  }
}

class _FreeOnboarding extends StatelessWidget {
  const _FreeOnboarding({
    required this.step,
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.nextRoute,
    required this.visual,
  });
  final String step, badge, title, subtitle, nextRoute;
  final Widget visual;

  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VaultTopBar(
            title: 'VaultOS Tour',
            screenCode: step,
            trailing: VaultPillChip(label: badge, selected: true),
          ),
          const SizedBox(height: 20),
          BentoCard(
            showArrow: true,
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
            child: Center(child: visual),
          ),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: Theme.of(context)
                        .textTheme
                        .displayMedium
                        ?.copyWith(color: VaultColors.obsidian)),
                const SizedBox(height: 10),
                Text(subtitle,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: VaultColors.obsidian)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TactilePillButton(
            label: 'Continue',
            variant: TactileButtonVariant.obsidian,
            icon: Icons.arrow_forward_rounded,
            onPressed: () => Navigator.of(context).pushNamed(nextRoute),
          ),
        ],
      ),
    );
  }
}

/// 005 — Auth Hub
class Screen005AuthHub extends StatelessWidget {
  const Screen005AuthHub({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Vault Access',
              screenCode: 'SCREEN 005',
              subtitle: 'Choose authentication method'),
          const SizedBox(height: 18),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            showArrow: true,
            onTap: () => Navigator.of(context).pushNamed('/006'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VaultPillChip(label: 'RECOMMENDED'),
                const SizedBox(height: 12),
                Text('Voice Lock Auth',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(color: VaultColors.obsidian)),
                Text('Acoustic harmonic verification for Alex Morgan.',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: VaultColors.obsidian)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TactilePillButton(
            label: 'Use Master Password',
            variant: TactileButtonVariant.obsidian,
            onPressed: () => Navigator.of(context).pushNamed('/008'),
          ),
        ],
      ),
    );
  }
}

/// 006 — Voice Lock Auth
class Screen006VoiceLockAuth extends StatelessWidget {
  const Screen006VoiceLockAuth({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Voice Lock',
              screenCode: 'SCREEN 006',
              subtitle: 'Speak passphrase to unlock'),
          const SizedBox(height: 20),
          BentoCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const VaultPillChip(
                    label: 'LISTENING • 98% MATCH', selected: true),
                const SizedBox(height: 20),
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CustomPaint(
                    painter: VoiceWaveformPainter(isDark: context.isDarkMode),
                    child: const Center(
                        child: Icon(Icons.mic_rounded,
                            size: 40, color: VaultColors.obsidian)),
                  ),
                ),
                const SizedBox(height: 16),
                Text('"San Francisco Vault Seven"',
                    style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TactilePillButton(
            label: 'Verify & Unlock Vault',
            onPressed: () => Navigator.of(context).pushNamed('/015'),
          ),
        ],
      ),
    );
  }
}

/// 008 — Master Password Login
class Screen008PasswordLogin extends StatelessWidget {
  const Screen008PasswordLogin({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Master Password',
              screenCode: 'SCREEN 008',
              subtitle: VaultMockData.userEmail),
          const SizedBox(height: 18),
          BentoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Email Address',
                    style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(height: 6),
                TextFormField(
                  initialValue: VaultMockData.userEmail,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: context.vaultBg,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),
                Text('Master Passphrase',
                    style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(height: 6),
                TextFormField(
                  initialValue: '••••••••••••••',
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: context.vaultBg,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          TactilePillButton(
            label: 'Sign In to VaultOS',
            onPressed: () => Navigator.of(context).pushNamed('/015'),
          ),
        ],
      ),
    );
  }
}

/// 015 & 016 — Storage Home Light & Dark
class Screen015StorageHomeLight extends StatelessWidget {
  const Screen015StorageHomeLight({super.key});
  @override
  Widget build(BuildContext context) =>
      const _FreeStorageHome(code: '015 • LIGHT', forceDark: false);
}

class Screen016StorageHomeDark extends StatelessWidget {
  const Screen016StorageHomeDark({super.key});
  @override
  Widget build(BuildContext context) => Theme(
      data: VaultTheme.darkTheme,
      child: const _FreeStorageHome(code: '016 • DARK', forceDark: true));
}

class _FreeStorageHome extends StatelessWidget {
  const _FreeStorageHome({required this.code, required this.forceDark});
  final String code;
  final bool forceDark;

  @override
  Widget build(BuildContext context) {
    final isDark = forceDark || context.isDarkMode;
    return VaultScreenShell(
      backgroundColor: isDark ? VaultColors.obsidian : VaultColors.mist,
      bottomNav: const VaultBottomNav(currentIndex: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VaultTopBar(
              title: 'Storage Vault',
              screenCode: 'SCREEN $code',
              subtitle: '${VaultMockData.userName} • ${VaultMockData.userCity}'),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: isDark ? VaultColors.obsidianCard : VaultColors.pure,
            showArrow: true,
            onTap: () => Navigator.of(context).pushNamed('/020'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VaultPillChip(label: 'AES-256 ACTIVE', selected: true),
                const SizedBox(height: 16),
                Row(
                  children: [
                    SizedBox(
                      width: 128,
                      height: 128,
                      child: CustomPaint(
                        painter: SlashedRadialRingPainter(
                            progress: 0.47, isDark: isDark, strokeWidth: 16),
                        child: Center(
                            child: Text('47%',
                                style: Theme.of(context)
                                    .textTheme
                                    .displayMedium)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Memory Ring',
                              style: Theme.of(context).textTheme.labelSmall),
                          Text('120.3 of 254 GB used',
                              style:
                                  Theme.of(context).textTheme.headlineMedium),
                          Text('42% Videos • 28% Music • 30% Apps',
                              style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: BentoCard(
                  backgroundColor: VaultColors.electricLemon,
                  borderColor: VaultColors.obsidian,
                  showArrow: true,
                  onTap: () => Navigator.of(context).pushNamed('/020'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.folder_copy_rounded,
                          color: VaultColors.obsidian),
                      const SizedBox(height: 14),
                      Text('Manage Folders',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(color: VaultColors.obsidian)),
                      Text('63% Synced',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: VaultColors.obsidian)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: BentoCard(
                  showArrow: true,
                  onTap: () => Navigator.of(context).pushNamed('/017'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.bolt_rounded, color: context.vaultText),
                      const SizedBox(height: 14),
                      Text('Quick Actions',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('Upload • Scan',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 017 — Quick Actions
class Screen017QuickActions extends StatelessWidget {
  const Screen017QuickActions({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Quick Actions',
              screenCode: 'SCREEN 017',
              subtitle: 'Instant encrypted workflows'),
          const SizedBox(height: 16),
          BentoCard(
            showArrow: true,
            onTap: () => Navigator.of(context).pushNamed('/040'),
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.document_scanner_rounded),
              title: Text('AI Document Scanner'),
              subtitle: Text('Auto-OCR & Redact SSN'),
            ),
          ),
          const SizedBox(height: 10),
          BentoCard(
            showArrow: true,
            onTap: () => Navigator.of(context).pushNamed('/018'),
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.auto_awesome_rounded),
              title: Text('AI Semantic Search'),
              subtitle: Text('On-device vector index'),
            ),
          ),
        ],
      ),
    );
  }
}

/// 018 — AI Semantic Search
class Screen018AiSemanticSearch extends StatelessWidget {
  const Screen018AiSemanticSearch({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      bottomNav: const VaultBottomNav(currentIndex: 3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'AI Semantic Search',
              screenCode: 'SCREEN 018',
              subtitle: 'Local vector index • Zero cloud leak'),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Column(
              children: [
                TextFormField(
                  initialValue: 'Chase Q3 treasury PDF',
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: VaultColors.pure,
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: VaultColors.obsidian),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999)),
                  ),
                ),
                const SizedBox(height: 12),
                TactilePillButton(
                  label: 'Run Semantic Query',
                  variant: TactileButtonVariant.obsidian,
                  onPressed: () => Navigator.of(context).pushNamed('/019'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 019 — AI Search Results
class Screen019AiSearchResults extends StatelessWidget {
  const Screen019AiSearchResults({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Search Results',
              screenCode: 'SCREEN 019',
              subtitle: '4 semantic matches in 18 ms'),
          const SizedBox(height: 14),
          ...VaultMockData.recentFiles.take(4).map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: BentoCard(
                  showArrow: true,
                  onTap: () => Navigator.of(context).pushNamed('/036'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      VaultPillChip(label: '${f.tag} • 99%', selected: true),
                      const SizedBox(height: 8),
                      Text(f.name,
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('${f.folder} • ${f.size}',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

/// 020 — Manage Folders Hub
class Screen020ManageFoldersHub extends StatelessWidget {
  const Screen020ManageFoldersHub({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      bottomNav: const VaultBottomNav(currentIndex: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Manage Folders',
              screenCode: 'SCREEN 020',
              subtitle: '6 encrypted containers • 63% Indexed'),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final w = (constraints.maxWidth - 12) / 2;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: VaultMockData.folders
                    .map((f) => SizedBox(
                          width: w,
                          child: BentoCard(
                            backgroundColor: f.isAccent
                                ? VaultColors.electricLemon
                                : context.vaultCard,
                            showArrow: true,
                            onTap: () => Navigator.of(context).pushNamed('/021'),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(f.icon,
                                    color: f.isAccent
                                        ? VaultColors.obsidian
                                        : context.vaultText),
                                const SizedBox(height: 16),
                                Text(f.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                            color: f.isAccent
                                                ? VaultColors.obsidian
                                                : context.vaultText)),
                                Text('${f.itemsCount} items • ${f.sizeLabel}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium),
                              ],
                            ),
                          ),
                        ))
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// 021 — Folder Grid View
class Screen021FolderGridView extends StatelessWidget {
  const Screen021FolderGridView({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Gallery Grid',
              screenCode: 'SCREEN 021',
              subtitle: '4,910 encrypted items'),
          const SizedBox(height: 14),
          ...VaultMockData.recentFiles.take(3).map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: BentoCard(
                  showArrow: true,
                  onTap: () => Navigator.of(context).pushNamed('/033'),
                  child: Text(f.name,
                      style: Theme.of(context).textTheme.titleMedium),
                ),
              )),
        ],
      ),
    );
  }
}

/// 022 — Folder List View
class Screen022FolderListView extends StatelessWidget {
  const Screen022FolderListView({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Cloud Docs List',
              screenCode: 'SCREEN 022',
              subtitle: '1,284 encrypted files'),
          const SizedBox(height: 14),
          ...VaultMockData.recentFiles.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: BentoCard(
                  showArrow: true,
                  onTap: () => Navigator.of(context).pushNamed('/025'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(f.name,
                          style: Theme.of(context).textTheme.titleMedium),
                      Text('${f.size} • ${f.updatedAt}',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

/// 025 — File Inspector
class Screen025FileInspector extends StatelessWidget {
  const Screen025FileInspector({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'File Inspector',
              screenCode: 'SCREEN 025',
              subtitle: 'Cryptographic & Audit Metadata'),
          const SizedBox(height: 16),
          BentoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Chase_Q3_Treasury_Statement.pdf',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text('Owner: Alex Morgan (San Francisco)',
                    style: Theme.of(context).textTheme.bodyMedium),
                Text('Encryption: AES-256-GCM • SOC 2 Type II',
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 029 — Recent Activity
class Screen029RecentFiles extends StatelessWidget {
  const Screen029RecentFiles({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Recent Activity',
              screenCode: 'SCREEN 029',
              subtitle: 'Chronological encrypted log'),
          const SizedBox(height: 14),
          ...VaultMockData.recentFiles.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: BentoCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      VaultPillChip(label: f.updatedAt),
                      const SizedBox(height: 6),
                      Text(f.name,
                          style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

/// 031 — Upload Queue
class Screen031UploadQueue extends StatelessWidget {
  const Screen031UploadQueue({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Upload Queue',
              screenCode: 'SCREEN 031',
              subtitle: 'Chunked AES-256-GCM stream'),
          const SizedBox(height: 16),
          BentoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('San_Francisco_HQ_4K.mov',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                const LinearProgressIndicator(
                    value: 0.74,
                    minHeight: 10,
                    valueColor:
                        AlwaysStoppedAnimation(VaultColors.electricLemon)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 033 — Photo Viewer
class Screen033PhotoViewer extends StatelessWidget {
  const Screen033PhotoViewer({super.key});
  @override
  Widget build(BuildContext context) {
    return const VaultScreenShell(
      backgroundColor: VaultColors.obsidian,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VaultTopBar(
              title: 'Photo Viewer',
              screenCode: 'SCREEN 033',
              subtitle: 'SF_Studio_01.heic • 4032 × 3024'),
          SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.warmButter,
            child: SizedBox(
              height: 220,
              child: Center(
                  child: Icon(Icons.panorama_rounded,
                      size: 64, color: VaultColors.obsidian)),
            ),
          ),
        ],
      ),
    );
  }
}

/// 034 — 4K Video Player
class Screen034VideoPlayer extends StatelessWidget {
  const Screen034VideoPlayer({super.key});
  @override
  Widget build(BuildContext context) {
    return const VaultScreenShell(
      backgroundColor: VaultColors.obsidian,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VaultTopBar(
              title: '4K Video Player',
              screenCode: 'SCREEN 034',
              subtitle: 'San_Francisco_HQ_Walkthrough.mov'),
          SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.obsidianCard,
            child: SizedBox(
              height: 200,
              child: Center(
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: VaultColors.electricLemon,
                  child: Icon(Icons.play_arrow_rounded,
                      size: 38, color: VaultColors.obsidian),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 035 — Lossless Audio Player
class Screen035AudioPlayer extends StatelessWidget {
  const Screen035AudioPlayer({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Lossless Audio',
              screenCode: 'SCREEN 035 • FLAC',
              subtitle: '24-bit / 96 kHz Studio Master'),
          const SizedBox(height: 18),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Column(
              children: [
                const Icon(Icons.album_rounded,
                    size: 64, color: VaultColors.obsidian),
                const SizedBox(height: 12),
                Text('Keynote_Master_Mix.flac',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: VaultColors.obsidian)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 036 — PDF Viewer
class Screen036PdfViewer extends StatelessWidget {
  const Screen036PdfViewer({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'PDF Viewer',
              screenCode: 'SCREEN 036 • SOC 2',
              subtitle: 'Chase_Q3_Treasury_Statement.pdf'),
          const SizedBox(height: 16),
          BentoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VaultPillChip(label: 'PAGE 1 OF 6', selected: true),
                const SizedBox(height: 12),
                Text('CHASE TREASURY SERVICES',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  'Account Holder: Alex Morgan\nBranch: San Francisco, CA\nEnding Balance: \$148,920.00',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 037 — Code & JSON Viewer
class Screen037CodeViewer extends StatelessWidget {
  const Screen037CodeViewer({super.key});
  @override
  Widget build(BuildContext context) {
    return const VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VaultTopBar(
              title: 'Code Viewer',
              screenCode: 'SCREEN 037 • JSON',
              subtitle: 'vault_config.json • 2.4 KB'),
          SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.obsidian,
            child: Text(
              '{\n  "vault": "com.ndroidhub.vaultos",\n  "region": "us-west-2",\n  "encryption": "AES-256-GCM"\n}',
              style: TextStyle(
                  fontFamily: 'monospace',
                  color: VaultColors.electricLemon,
                  fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

/// 040 — Document Scanner
class Screen040DocumentScanner extends StatelessWidget {
  const Screen040DocumentScanner({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      backgroundColor: VaultColors.obsidian,
      bottomNav: const VaultBottomNav(currentIndex: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'AI Doc Scanner',
              screenCode: 'SCREEN 040',
              subtitle: 'Auto-edge detection active'),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.obsidianCard,
            borderColor: VaultColors.electricLemon,
            child: SizedBox(
              height: 220,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.crop_free_rounded,
                        size: 72, color: VaultColors.electricLemon),
                    const SizedBox(height: 12),
                    Text('Align US Document Inside Frame',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: VaultColors.pure)),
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

/// 047 — Empty State
class Screen047EmptyState extends StatelessWidget {
  const Screen047EmptyState({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Empty Folder',
              screenCode: 'SCREEN 047',
              subtitle: 'Zero items in this container'),
          const SizedBox(height: 20),
          BentoCard(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                const Icon(Icons.folder_open_rounded, size: 64),
                const SizedBox(height: 12),
                Text('Nothing Encrypted Here Yet',
                    style: Theme.of(context).textTheme.headlineMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 048 — Offline State
class Screen048OfflineState extends StatelessWidget {
  const Screen048OfflineState({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Offline Mode',
              screenCode: 'SCREEN 048',
              subtitle: 'Local cache active'),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VaultPillChip(label: '2 UPLOADS QUEUED'),
                const SizedBox(height: 10),
                Text('Working Offline',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(color: VaultColors.obsidian)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 049 — User Profile
class Screen049UserProfile extends StatelessWidget {
  const Screen049UserProfile({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      bottomNav: const VaultBottomNav(currentIndex: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'User Profile',
              screenCode: 'SCREEN 049',
              subtitle: VaultMockData.studioName),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 26,
                  backgroundColor: VaultColors.obsidian,
                  foregroundColor: VaultColors.electricLemon,
                  child: Text('AM',
                      style: TextStyle(fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(VaultMockData.userName,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: VaultColors.obsidian)),
                      Text(
                          '${VaultMockData.userCity} • ${VaultMockData.planName}',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: VaultColors.obsidian)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 120 — Theme Switcher
class Screen120ThemeSwitcher extends StatelessWidget {
  const Screen120ThemeSwitcher({super.key});
  @override
  Widget build(BuildContext context) {
    final ctrl = VaultThemeScope.of(context);
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Theme Switcher',
              screenCode: 'SCREEN 120',
              subtitle: 'Lemon Daylight vs Obsidian Dark'),
          const SizedBox(height: 16),
          BentoCard(
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Obsidian Dark Mode'),
              value: ctrl.isDark,
              activeThumbColor: VaultColors.electricLemon,
              onChanged: (_) => ctrl.toggle(),
            ),
          ),
        ],
      ),
    );
  }
}

/// 134 — Desktop Workspace
class Screen134DesktopWorkspace extends StatelessWidget {
  const Screen134DesktopWorkspace({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
              title: 'Desktop Workspace',
              screenCode: 'SCREEN 134 • 1440×900',
              subtitle: '3-Column Swiss Bento Layout'),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Text('Main Bento Canvas • 6 Encrypted Folders',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(color: VaultColors.obsidian)),
          ),
        ],
      ),
    );
  }
}

/// 150 — Design System Specimen
class Screen150DesignSystemShowcase extends StatelessWidget {
  const Screen150DesignSystemShowcase({super.key});
  @override
  Widget build(BuildContext context) {
    return const VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VaultTopBar(
              title: 'Design System',
              screenCode: 'SCREEN 150 • SPECIMEN',
              subtitle: 'NdroidHub Studio • Tokens'),
          SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                VaultPillChip(label: '#FCEF70 Lemon', selected: true),
                VaultPillChip(label: '#FEF7B3 Butter'),
                VaultPillChip(label: '#0E0E0E Obsidian'),
                VaultPillChip(label: '#D9D9D9 Stone'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
