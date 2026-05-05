import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/feedback/icon_circle_badge.dart';
import 'package:flutter_interop_fhir/app/ui/formatters/date_time_formatter.dart';
import 'package:flutter_interop_fhir/workspace/bloc/health_state.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class ObservationsLoadedScreen extends StatelessWidget {
  const ObservationsLoadedScreen({
    required this.snapshot,
    required this.observationSelection,
    required this.onSelectCategory,
    required this.onCreateObservation,
    required this.onEditObservation,
    required this.onDeleteObservation,
    super.key,
  });

  final HealthSnapshot? snapshot;
  final HealthObservationSelection observationSelection;
  final ValueChanged<ObservationKind?> onSelectCategory;
  final VoidCallback onCreateObservation;
  final ValueChanged<ObservationSummary> onEditObservation;
  final ValueChanged<ObservationSummary> onDeleteObservation;

  @override
  Widget build(BuildContext context) {
    final observations = snapshot?.observations ?? const <ObservationSummary>[];
    final filtered = observationSelection.filteredObservations;

    return Column(
      children: [
        _ObservationsHeader(
          observations: observations,
          selectedCategory: observationSelection.selectedKind,
          onCategorySelected: onSelectCategory,
        ),
        Expanded(
          child: Stack(
            children: [
              if (filtered.isEmpty)
                _EmptyObservationsView(
                  hasActiveFilter: observationSelection.hasActiveFilter,
                )
              else
                ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 2),
                  itemBuilder: (context, index) {
                    final observation = filtered[index];
                    return _MinimalObservationTile(
                      observation: observation,
                      onEdit: observation.supportsEdit
                          ? () => onEditObservation(observation)
                          : null,
                      onDelete: observation.supportsDelete
                          ? () => onDeleteObservation(observation)
                          : null,
                    );
                  },
                ),
              Positioned(
                right: 16,
                bottom: 16,
                child: FloatingActionButton(
                  onPressed: onCreateObservation,
                  child: const Icon(Icons.add),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ObservationsHeader extends StatelessWidget {
  const _ObservationsHeader({
    required this.observations,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<ObservationSummary> observations;
  final ObservationKind? selectedCategory;
  final ValueChanged<ObservationKind?> onCategorySelected;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
    child: _CategoryBar(
      selectedCategory: selectedCategory,
      observations: observations,
      onCategorySelected: onCategorySelected,
    ),
  );
}

class _EmptyObservationsView extends StatelessWidget {
  const _EmptyObservationsView({required this.hasActiveFilter});

  final bool hasActiveFilter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconCircleBadge(
                  size: 72,
                  backgroundColor: colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.35),
                  icon: hasActiveFilter
                      ? Icons.filter_list_off_rounded
                      : Icons.inbox_outlined,
                  iconSize: 32,
                  iconColor: colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.6,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  hasActiveFilter
                      ? 'No observations in this category'
                      : 'No observations loaded',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  hasActiveFilter
                      ? 'Try selecting a different category.'
                      : 'Pull down to refresh.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoryBar extends StatelessWidget {
  const _CategoryBar({
    required this.selectedCategory,
    required this.observations,
    required this.onCategorySelected,
  });

  final ObservationKind? selectedCategory;
  final List<ObservationSummary> observations;
  final ValueChanged<ObservationKind?> onCategorySelected;

  static const _categories = <_CategoryDef>[
    _CategoryDef(category: null, label: 'All', icon: Icons.grid_view_rounded),
    _CategoryDef(
      category: ObservationKind.vitalSigns,
      label: 'Vitals',
      icon: Icons.monitor_heart_outlined,
    ),
    _CategoryDef(
      category: ObservationKind.bodyMeasurement,
      label: 'Body',
      icon: Icons.accessibility_new_rounded,
    ),
    _CategoryDef(
      category: ObservationKind.activity,
      label: 'Activity',
      icon: Icons.directions_walk_rounded,
    ),
    _CategoryDef(
      category: ObservationKind.laboratory,
      label: 'Lab',
      icon: Icons.science_outlined,
    ),
  ];

  int _countForCategory(ObservationKind? category) => category == null
      ? observations.length
      : observations
            .where((observation) => observation.kind == category)
            .length;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: _categories
          .map(
            (cat) => Padding(
              padding: const EdgeInsets.only(right: 16),
              child: _CircularCategoryButton(
                icon: cat.icon,
                label: cat.label,
                count: _countForCategory(cat.category),
                isSelected: selectedCategory == cat.category,
                onTap: () => onCategorySelected(cat.category),
              ),
            ),
          )
          .toList(growable: false),
    ),
  );
}

class _CategoryDef {
  const _CategoryDef({
    required this.category,
    required this.label,
    required this.icon,
  });

  final ObservationKind? category;
  final String label;
  final IconData icon;
}

class _CircularCategoryButton extends StatelessWidget {
  const _CircularCategoryButton({
    required this.icon,
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
            ),
            child: Icon(
              icon,
              size: 24,
              color: isSelected
                  ? colorScheme.onPrimary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            count > 0 ? '$count' : '',
            style: theme.textTheme.labelSmall?.copyWith(
              fontSize: 10,
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _MinimalObservationTile extends StatelessWidget {
  const _MinimalObservationTile({
    required this.observation,
    required this.onEdit,
    required this.onDelete,
  });

  final ObservationSummary observation;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: InkWell(
        onTap: onEdit,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colorScheme.primaryContainer.withValues(alpha: 0.4),
                ),
                child: Icon(
                  _iconForKind(observation.kind),
                  size: 18,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      observation.title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (observation.effectiveAt != null)
                      Text(
                        formatDateTime(observation.effectiveAt!),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Text(
                observation.displayValue,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.primary,
                ),
              ),
              if (onDelete != null) ...[
                const SizedBox(width: 8),
                SizedBox(
                  width: 32,
                  height: 32,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    iconSize: 18,
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline,
                      color: colorScheme.error.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static IconData _iconForKind(ObservationKind kind) => switch (kind) {
    ObservationKind.vitalSigns => Icons.monitor_heart_outlined,
    ObservationKind.bodyMeasurement => Icons.accessibility_new_rounded,
    ObservationKind.activity => Icons.directions_walk_rounded,
    ObservationKind.laboratory => Icons.science_outlined,
  };
}
