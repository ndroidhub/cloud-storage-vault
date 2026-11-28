import 'package:flutter/material.dart';
import '../theme/vault_theme.dart';

/// Circular top-right arrow badge (↗) signature of VaultOS Bento cards.
class ArrowBadge extends StatelessWidget {
  const ArrowBadge({
    super.key,
    this.size = 34,
    this.inverted = false,
  });

  final double size;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    final bg = inverted
        ? VaultColors.electricLemon
        : (context.isDarkMode ? VaultColors.electricLemon : VaultColors.obsidian);
    final fg = inverted
        ? VaultColors.obsidian
        : (context.isDarkMode ? VaultColors.obsidian : VaultColors.electricLemon);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: Border.all(
          color: VaultColors.obsidian,
          width: 1.5,
        ),
      ),
      child: Icon(
        Icons.north_east_rounded,
        size: size * 0.5,
        color: fg,
      ),
    );
  }
}

/// Modular 24px-28px rounded Neo-Brutalist Swiss Bento Card.
class BentoCard extends StatelessWidget {
  const BentoCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.borderColor,
    this.padding = const EdgeInsets.all(18),
    this.radius = 26,
    this.showArrow = false,
    this.invertedArrow = false,
    this.onTap,
  });

  final Widget child;
  final Color? backgroundColor;
  final Color? borderColor;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool showArrow;
  final bool invertedArrow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? context.vaultCard;
    final border = borderColor ??
        (context.isDarkMode ? VaultColors.darkBorder : VaultColors.obsidian);

    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: border, width: 1.5),
      ),
      child: showArrow
          ? Stack(
              children: [
                child,
                Positioned(
                  top: 0,
                  right: 0,
                  child: ArrowBadge(inverted: invertedArrow),
                ),
              ],
            )
          : child,
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onTap,
        child: content,
      ),
    );
  }
}

/// High-contrast tactile pill button.
class TactilePillButton extends StatelessWidget {
  const TactilePillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = TactileButtonVariant.primary,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final TactileButtonVariant variant;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    Color border;

    switch (variant) {
      case TactileButtonVariant.primary:
        bg = VaultColors.electricLemon;
        fg = VaultColors.obsidian;
        border = VaultColors.obsidian;
        break;
      case TactileButtonVariant.obsidian:
        bg = VaultColors.obsidian;
        fg = VaultColors.pure;
        border = context.isDarkMode ? VaultColors.darkBorder : VaultColors.obsidian;
        break;
      case TactileButtonVariant.outlined:
        bg = Colors.transparent;
        fg = context.vaultText;
        border = context.vaultBorder;
        break;
    }

    final btn = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        shape: StadiumBorder(
          side: BorderSide(color: border, width: 1.6),
        ),
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(color: fg),
            ),
          ),
        ],
      ),
    );

    return expand ? SizedBox(width: double.infinity, child: btn) : btn;
  }
}

enum TactileButtonVariant { primary, obsidian, outlined }

/// Tactile status / filter pill chip.
class VaultPillChip extends StatelessWidget {
  const VaultPillChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final bg = selected
        ? VaultColors.electricLemon
        : (context.isDarkMode ? VaultColors.obsidianElevated : VaultColors.pure);
    final fg = selected ? VaultColors.obsidian : context.vaultText;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? VaultColors.obsidian : context.vaultBorder,
            width: 1.3,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Top header bar with screen badge, title, optional theme toggle & back button.
class VaultTopBar extends StatelessWidget {
  const VaultTopBar({
    super.key,
    required this.title,
    this.subtitle,
    this.screenCode,
    this.showBack = true,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final String? screenCode;
  final bool showBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final themeCtrl = VaultThemeScope.of(context);
    return Row(
      children: [
        if (showBack && Navigator.of(context).canPop()) ...[
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.vaultCard,
                shape: BoxShape.circle,
                border: Border.all(color: context.vaultBorder, width: 1.4),
              ),
              child: Icon(
                Icons.arrow_back_rounded,
                size: 18,
                color: context.vaultText,
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (screenCode != null)
                Text(
                  screenCode!,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 1.0,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 8),
          trailing!,
        ],
        const SizedBox(width: 8),
        GestureDetector(
          onTap: themeCtrl.toggle,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.vaultCard,
              shape: BoxShape.circle,
              border: Border.all(color: context.vaultBorder, width: 1.4),
            ),
            child: Icon(
              context.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              size: 18,
              color: context.isDarkMode
                  ? VaultColors.electricLemon
                  : VaultColors.obsidian,
            ),
          ),
        ),
      ],
    );
  }
}

/// Responsive SafeArea + Scrollable container guaranteeing zero RenderFlex overflow.
class VaultScreenShell extends StatelessWidget {
  const VaultScreenShell({
    super.key,
    required this.child,
    this.bottomNav,
    this.backgroundColor,
    this.padding = const EdgeInsets.fromLTRB(16, 12, 16, 24),
  });

  final Widget child;
  final Widget? bottomNav;
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor ?? context.vaultBg,
      bottomNavigationBar: bottomNav,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: padding,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 36).clamp(0, double.infinity),
                ),
                child: child,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Signature floating Neo-Brutalist bottom navigation bar.
class VaultBottomNav extends StatelessWidget {
  const VaultBottomNav({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.grid_view_rounded, 'Home', '/015'),
      (Icons.folder_rounded, 'Folders', '/020'),
      (Icons.document_scanner_rounded, 'Scan', '/040'),
      (Icons.auto_awesome_rounded, 'AI Search', '/018'),
      (Icons.person_rounded, 'Profile', '/049'),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: VaultColors.obsidian,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: VaultColors.darkBorder, width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (idx) {
              final item = items[idx];
              final selected = idx == currentIndex;
              return GestureDetector(
                onTap: () {
                  if (onTap != null) {
                    onTap!(idx);
                  } else {
                    Navigator.of(context).pushReplacementNamed(item.$3);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? VaultColors.electricLemon
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.$1,
                        size: 17,
                        color: selected ? VaultColors.obsidian : VaultColors.pure,
                      ),
                      if (selected) ...[
                        const SizedBox(width: 4),
                        Text(
                          item.$2,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: VaultColors.obsidian,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
