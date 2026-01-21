import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/extensions.dart';

class CoinDisplay extends StatelessWidget {
  final int coins;
  final bool large;

  const CoinDisplay({
    super.key,
    required this.coins,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? 16 : 12,
        vertical: large ? 8 : 6,
      ),
      decoration: BoxDecoration(
        color: AppColors.coin.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.monetization_on,
            color: AppColors.coin,
            size: large ? 24 : 18,
          ),
          const SizedBox(width: 6),
          Text(
            coins.toCoinsString(),
            style: large
                ? AppTypography.coinDisplay
                : Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.coin,
                      fontWeight: FontWeight.w600,
                    ),
          ),
        ],
      ),
    );
  }
}

class EarnableCoinsIndicator extends StatelessWidget {
  final int coins;

  const EarnableCoinsIndicator({
    super.key,
    required this.coins,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.success.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.stars,
            color: AppColors.success,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'Earn ',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          Text(
            '$coins',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.coin,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.monetization_on,
            color: AppColors.coin,
            size: 18,
          ),
          Text(
            ' if completed',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}
