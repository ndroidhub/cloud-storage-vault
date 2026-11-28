import 'package:flutter/material.dart';
import '../data/vault_mock_data.dart';
import '../painters/vault_painters.dart';
import '../theme/vault_theme.dart';
import '../widgets/bento_components.dart';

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
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              const VaultPillChip(label: 'VAULTOS v1.0', selected: true),
              Text(
                'US-WEST-2 • SOC 2',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: VaultColors.mutedDark),
              ),
            ],
          ),
          const SizedBox(height: 36),
          Center(
            child: SizedBox(
              width: 210,
              height: 210,
              child: CustomPaint(
                painter: const SlashedRadialRingPainter(
                  progress: 0.72,
                  isDark: true,
                  strokeWidth: 20,
                ),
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
      nextRoute: '/008',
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

/// 008 — Master Password & Voice Vault Login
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
            subtitle: VaultMockData.userEmail,
          ),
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

/// 015 — Storage Home Light
class Screen015StorageHomeLight extends StatelessWidget {
  const Screen015StorageHomeLight({super.key});
  @override
  Widget build(BuildContext context) =>
      const _FreeStorageHome(code: '015 • LIGHT', forceDark: false);
}

/// 016 — Storage Home Dark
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
            subtitle: '${VaultMockData.userName} • ${VaultMockData.userCity}',
          ),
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

/// 017 — Quick Actions Sheet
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
            subtitle: 'Instant encrypted workflows',
          ),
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
              title: Text('Global Instant Search'),
              subtitle: Text('On-device vector index'),
            ),
          ),
        ],
      ),
    );
  }
}

/// 018 — Global Instant Search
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
            title: 'Global Search',
            screenCode: 'SCREEN 018',
            subtitle: 'Local vector index • Zero cloud leak',
          ),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.electricLemon,
            borderColor: VaultColors.obsidian,
            child: TextFormField(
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
          ),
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
            subtitle: '6 encrypted containers • 63% Indexed',
          ),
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
                            onTap: () => Navigator.of(context).pushNamed('/022'),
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

/// 022 — Folder Grid View
class Screen022FolderGridView extends StatelessWidget {
  const Screen022FolderGridView({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
            title: 'Folder Grid View',
            screenCode: 'SCREEN 022',
            subtitle: 'Gallery • 4,910 encrypted items',
          ),
          const SizedBox(height: 14),
          ...VaultMockData.recentFiles.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: BentoCard(
                  showArrow: true,
                  onTap: () => Navigator.of(context).pushNamed('/037'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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

/// 033 — Photo Gallery Grid
class Screen033PhotoGallery extends StatelessWidget {
  const Screen033PhotoGallery({super.key});
  @override
  Widget build(BuildContext context) {
    return const VaultScreenShell(
      backgroundColor: VaultColors.obsidian,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VaultTopBar(
            title: 'Photo Gallery',
            screenCode: 'SCREEN 033',
            subtitle: 'SF_Studio_01.heic • 4032 × 3024',
          ),
          SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.warmButter,
            child: SizedBox(
              height: 220,
              child: Center(
                child: Icon(Icons.panorama_rounded,
                    size: 64, color: VaultColors.obsidian),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 037 — PDF Document Reader
class Screen037PdfReader extends StatelessWidget {
  const Screen037PdfReader({super.key});
  @override
  Widget build(BuildContext context) {
    return VaultScreenShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
            title: 'PDF Reader',
            screenCode: 'SCREEN 037',
            subtitle: 'Chase_Q3_Treasury_Statement.pdf',
          ),
          const SizedBox(height: 16),
          BentoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VaultPillChip(label: 'SOC 2 • PAGE 1/6', selected: true),
                const SizedBox(height: 14),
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

/// 040 — Document Scanner Camera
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
            subtitle: 'Auto-edge detection active',
          ),
          const SizedBox(height: 16),
          BentoCard(
            backgroundColor: VaultColors.obsidianCard,
            borderColor: VaultColors.electricLemon,
            child: SizedBox(
              height: 240,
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

/// 050 — User Profile Overview
class Screen050UserProfileOverview extends StatelessWidget {
  const Screen050UserProfileOverview({super.key});
  @override
  Widget build(BuildContext context) {
    final themeCtrl = VaultThemeScope.of(context);
    return VaultScreenShell(
      bottomNav: const VaultBottomNav(currentIndex: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const VaultTopBar(
            title: 'User Profile',
            screenCode: 'SCREEN 050',
            subtitle: VaultMockData.studioName,
          ),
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
          const SizedBox(height: 12),
          BentoCard(
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Obsidian Dark Mode'),
              value: themeCtrl.isDark,
              activeThumbColor: VaultColors.electricLemon,
              onChanged: (_) => themeCtrl.toggle(),
            ),
          ),
        ],
      ),
    );
  }
}
