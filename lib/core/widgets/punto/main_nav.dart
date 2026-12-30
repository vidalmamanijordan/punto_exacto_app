import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'brand.dart';
import 'punto_icons.dart';
import 'punto_text.dart';

const _destinations = [
  (label: 'Asistente', icon: PuntoIcons.chat),
  (label: 'Favoritos', icon: PuntoIcons.heart),
  (label: 'Historial', icon: PuntoIcons.clock),
  (label: 'Solicitudes', icon: PuntoIcons.request),
];

/// Barra inferior: 64 de alto más el margen inferior del sistema.
class MainBottomNav extends StatelessWidget {
  const MainBottomNav({super.key, required this.index, required this.onSelected});

  final int index;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  for (final (i, item) in _destinations.indexed)
                    Expanded(
                      child: _NavItem(
                        label: item.label,
                        icon: item.icon,
                        selected: i == index,
                        onTap: () => onSelected(i),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Riel lateral de 96 para anchos desde 600.
class MainRail extends StatelessWidget {
  const MainRail({
    super.key,
    required this.index,
    required this.onSelected,
    required this.account,
  });

  final int index;
  final ValueChanged<int> onSelected;
  final Widget account;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(right: BorderSide(color: AppColors.line)),
        ),
        child: SafeArea(
          right: false,
          child: SizedBox(
            width: 96,
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      const BrandMark(),
                      const SizedBox(height: 32),
                      for (final (i, item) in _destinations.indexed)
                        SizedBox(
                          height: 76,
                          width: 96,
                          child: _NavItem(
                            label: item.label,
                            icon: item.icon,
                            selected: i == index,
                            onTap: () => onSelected(i),
                          ),
                        ),
                      const Spacer(),
                      account,
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.navy : AppColors.muted;

    return Semantics(
      selected: selected,
      button: true,
      child: InkResponse(
        onTap: onTap,
        radius: 40,
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            children: [
              Container(
                width: 60,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? AppColors.blueSoft : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, size: 22, color: color),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                textScaler: MediaQuery.textScalerOf(context)
                    .clamp(maxScaleFactor: 1.15),
                style: puntoText(
                  13,
                  16,
                  weight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
