import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Home screen featuring a welcome message, search bar, quick actions,
/// featured schemes, and a compare schemes section.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onCompareTap,
    required this.onHistoryTap,
  });

  final VoidCallback onCompareTap;
  final VoidCallback onHistoryTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  static const List<_SchemeItem> _featuredSchemes = [
    _SchemeItem(
      title: 'Gold Saver Plus',
      category: 'Savings',
      rate: '7.8% p.a.',
      tag: 'Top Pick',
      icon: Icons.workspace_premium_outlined,
    ),
    _SchemeItem(
      title: 'Flexi Shield Plan',
      category: 'Insurance',
      rate: '99.2% Claim',
      tag: 'Popular',
      icon: Icons.shield_outlined,
    ),
    _SchemeItem(
      title: 'Smart Growth Fund',
      category: 'Investment',
      rate: '12.4% CAGR',
      tag: 'High Return',
      icon: Icons.trending_up_rounded,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filteredSchemes = _featuredSchemes
        .where((s) =>
            s.title.toLowerCase().contains(_query.toLowerCase()) ||
            s.category.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            // Welcome Message
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome back,', style: textTheme.bodyMedium),
                    const SizedBox(height: 2),
                    Text('CompareX', style: textTheme.headlineMedium),
                  ],
                ),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppTheme.obsidianBlack,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.gold, width: 1.2),
                  ),
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    color: AppTheme.gold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Search Bar
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search schemes, plans, or categories...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 22),

            // Quick Actions
            Text('Quick Actions', style: textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.compare_arrows_rounded,
                    label: 'Compare',
                    onTap: widget.onCompareTap,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.history_rounded,
                    label: 'History',
                    onTap: widget.onHistoryTap,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.bookmark_outline_rounded,
                    label: 'Saved',
                    onTap: widget.onCompareTap,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.grid_view_rounded,
                    label: 'All Plans',
                    onTap: widget.onCompareTap,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Featured Schemes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Featured Schemes', style: textTheme.titleMedium),
                Text(
                  '${filteredSchemes.length} plans',
                  style: textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (filteredSchemes.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('No matching schemes found.'),
                ),
              )
            else
              ...filteredSchemes.map(
                (scheme) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppTheme.softGold,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              scheme.icon,
                              color: AppTheme.obsidianBlack,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(scheme.title, style: textTheme.titleMedium),
                                const SizedBox(height: 4),
                                Text(
                                  '${scheme.category} • ${scheme.rate}',
                                  style: textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.obsidianBlack,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              scheme.tag,
                              style: const TextStyle(
                                color: AppTheme.gold,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 14),

            // Compare Schemes Section
            Text('Compare Schemes', style: textTheme.titleMedium),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppTheme.obsidianBlack,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.balance_rounded,
                            color: AppTheme.gold,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Side-by-Side Comparison',
                                style: textTheme.titleMedium,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Compare returns, lock-in, and benefits',
                                style: textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _ComparePreviewBox(
                            title: 'Gold Saver',
                            value: '7.8% p.a.',
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            'VS',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppTheme.gold,
                            ),
                          ),
                        ),
                        Expanded(
                          child: _ComparePreviewBox(
                            title: 'Smart Growth',
                            value: '12.4% CAGR',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: widget.onCompareTap,
                        child: const Text('Start Comparing'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
          child: Column(
            children: [
              Icon(icon, color: AppTheme.obsidianBlack, size: 22),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ComparePreviewBox extends StatelessWidget {
  const _ComparePreviewBox({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.lightBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.subtleBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _SchemeItem {
  const _SchemeItem({
    required this.title,
    required this.category,
    required this.rate,
    required this.tag,
    required this.icon,
  });

  final String title;
  final String category;
  final String rate;
  final String tag;
  final IconData icon;
}
