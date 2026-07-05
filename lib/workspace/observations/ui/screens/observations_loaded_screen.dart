import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/feedback/icon_circle_badge.dart';
import 'package:flutter_interop_fhir/app/ui/formatters/date_time_formatter.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class ObservationsLoadedScreen extends StatefulWidget {
  const ObservationsLoadedScreen({
    required this.snapshot,
    required this.observationSelection,
    required this.selectedRange,
    required this.onSelectRange,
    required this.onSelectCategory,
    required this.onCreateObservation,
    required this.onEditObservation,
    required this.onDeleteObservation,
    super.key,
  });

  final HealthSnapshot? snapshot;
  final HealthObservationSelection observationSelection;
  final HealthObservationRange selectedRange;
  final ValueChanged<HealthObservationRange> onSelectRange;
  final ValueChanged<ObservationKind?> onSelectCategory;
  final VoidCallback onCreateObservation;
  final ValueChanged<ObservationSummary> onEditObservation;
  final ValueChanged<ObservationSummary> onDeleteObservation;

  @override
  State<ObservationsLoadedScreen> createState() =>
      _ObservationsLoadedScreenState();
}

class _ObservationsLoadedScreenState extends State<ObservationsLoadedScreen> {
  late final _scrollController = ScrollController();

  @override
  void didUpdateWidget(covariant ObservationsLoadedScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.observationSelection.selectedKind !=
            widget.observationSelection.selectedKind ||
        oldWidget.selectedRange != widget.selectedRange) {
      _scrollToTop();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) {
      return;
    }
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.observationSelection.filteredObservations;

    return Column(
      children: [
        _ObservationsHeader(
          selectedRange: widget.selectedRange,
          selectedCategory: widget.observationSelection.selectedKind,
          onRangeSelected: widget.onSelectRange,
          onCategorySelected: widget.onSelectCategory,
        ),
        Expanded(
          child: Stack(
            children: [
              if (filtered.isEmpty)
                _EmptyObservationsView(
                  hasActiveFilter: widget.observationSelection.hasActiveFilter,
                )
              else
                ListView.separated(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 2),
                  itemBuilder: (context, index) {
                    final observation = filtered[index];
                    return _MinimalObservationTile(
                      observation: observation,
                      onEdit: observation.supportsEdit
                          ? () => widget.onEditObservation(observation)
                          : null,
                      onDelete: observation.supportsDelete
                          ? () => widget.onDeleteObservation(observation)
                          : null,
                    );
                  },
                ),
              Positioned(
                right: 16,
                bottom: 16,
                child: FloatingActionButton(
                  onPressed: widget.onCreateObservation,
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
    required this.selectedRange,
    required this.selectedCategory,
    required this.onRangeSelected,
    required this.onCategorySelected,
  });

  final HealthObservationRange selectedRange;
  final ObservationKind? selectedCategory;
  final ValueChanged<HealthObservationRange> onRangeSelected;
  final ValueChanged<ObservationKind?> onCategorySelected;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _RangeBar(
          selectedRange: selectedRange,
          onRangeSelected: onRangeSelected,
        ),
        const SizedBox(height: 12),
        _CategoryBar(
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
        ),
      ],
    ),
  );
}

class _RangeBar extends StatelessWidget {
  const _RangeBar({required this.selectedRange, required this.onRangeSelected});

  final HealthObservationRange selectedRange;
  final ValueChanged<HealthObservationRange> onRangeSelected;

  @override
  Widget build(BuildContext context) => SegmentedButton<HealthObservationRange>(
    segments: HealthObservationRange.values
        .map(
          (range) => ButtonSegment<HealthObservationRange>(
            value: range,
            label: Text(range.label),
          ),
        )
        .toList(growable: false),
    selected: <HealthObservationRange>{selectedRange},
    onSelectionChanged: (selection) => onRangeSelected(selection.first),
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
    required this.onCategorySelected,
  });

  final ObservationKind? selectedCategory;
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
                isSelected: cat.isSelected(selectedCategory),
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

  bool isSelected(ObservationKind? selectedCategory) => category == null
      ? selectedCategory == null
      : category == selectedCategory;
}

class _CircularCategoryButton extends StatelessWidget {
  const _CircularCategoryButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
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
