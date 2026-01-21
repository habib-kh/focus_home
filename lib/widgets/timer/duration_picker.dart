import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

class DurationPicker extends StatelessWidget {
  final int selectedMinutes;
  final ValueChanged<int> onDurationSelected;

  const DurationPicker({
    super.key,
    required this.selectedMinutes,
    required this.onDurationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Focus Duration',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ...AppConstants.timerPresets.map((minutes) => _DurationChip(
                  minutes: minutes,
                  isSelected: selectedMinutes == minutes,
                  onTap: () => onDurationSelected(minutes),
                )),
            _CustomDurationChip(
              currentMinutes: selectedMinutes,
              isSelected:
                  !AppConstants.timerPresets.contains(selectedMinutes),
              onDurationSelected: onDurationSelected,
            ),
          ],
        ),
      ],
    );
  }
}

class _DurationChip extends StatelessWidget {
  final int minutes;
  final bool isSelected;
  final VoidCallback onTap;

  const _DurationChip({
    required this.minutes,
    required this.isSelected,
    required this.onTap,
  });

  String get label {
    if (minutes >= 60) {
      final hours = minutes ~/ 60;
      final mins = minutes % 60;
      return mins > 0 ? '${hours}h ${mins}m' : '${hours}h';
    }
    return '${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
        ),
      ),
    );
  }
}

class _CustomDurationChip extends StatelessWidget {
  final int currentMinutes;
  final bool isSelected;
  final ValueChanged<int> onDurationSelected;

  const _CustomDurationChip({
    required this.currentMinutes,
    required this.isSelected,
    required this.onDurationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showCustomDurationDialog(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondary : AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isSelected ? AppColors.secondary : AppColors.surfaceVariant,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.edit,
              size: 16,
              color: isSelected ? Colors.white : AppColors.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              isSelected ? '${currentMinutes}m' : 'Custom',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCustomDurationDialog(BuildContext context) {
    int tempMinutes = isSelected ? currentMinutes : 30;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Custom Duration'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$tempMinutes minutes',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Slider(
                value: tempMinutes.toDouble(),
                min: AppConstants.minCustomMinutes.toDouble(),
                max: AppConstants.maxCustomMinutes.toDouble(),
                divisions: (AppConstants.maxCustomMinutes -
                        AppConstants.minCustomMinutes) ~/
                    5,
                onChanged: (value) {
                  setState(() => tempMinutes = value.round());
                },
              ),
              Text(
                '${AppConstants.minCustomMinutes} - ${AppConstants.maxCustomMinutes} minutes',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                onDurationSelected(tempMinutes);
                Navigator.pop(context);
              },
              child: const Text('Set'),
            ),
          ],
        ),
      ),
    );
  }
}
