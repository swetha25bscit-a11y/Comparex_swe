import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Welcome screen introducing CompareX with logo, illustration, description,
/// and a Get Started action.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.onGetStarted,
  });

  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              // CompareX Logo Header
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppTheme.obsidianBlack,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.gold, width: 1.5),
                    ),
                    child: const Icon(
                      Icons.compare_arrows_rounded,
                      color: AppTheme.gold,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'CompareX',
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Minimalist Black & Gold Illustration Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 132,
                            height: 132,
                            decoration: const BoxDecoration(
                              color: AppTheme.softGold,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 92,
                            height: 92,
                            decoration: BoxDecoration(
                              color: AppTheme.obsidianBlack,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: AppTheme.gold, width: 2),
                            ),
                            child: const Icon(
                              Icons.balance_rounded,
                              color: AppTheme.gold,
                              size: 46,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          _FeatureChip(icon: Icons.speed_rounded, label: 'Fast'),
                          SizedBox(width: 10),
                          _FeatureChip(icon: Icons.verified_outlined, label: 'Clear'),
                          SizedBox(width: 10),
                          _FeatureChip(icon: Icons.auto_awesome_outlined, label: 'Smart'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              // Title & Description
              Text(
                'Compare Smarter,\nDecide Faster',
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'Evaluate options side by side with clear metrics, clean insights, and effortless comparisons.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 28),
              // Get Started Button
              FilledButton.icon(
                onPressed: onGetStarted,
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text('Get Started'),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  const _FeatureChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.lightBackground,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.subtleBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppTheme.obsidianBlack),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
