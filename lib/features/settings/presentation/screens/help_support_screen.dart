import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../../routing/app_routes.dart';
import '../../../../theme/forest_theme.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  static const _faqs = <({String question, String answer})>[
    (
      question: 'How does buyer protection work?',
      answer:
          'Funds are held in escrow until you confirm the item matches its '
          'listing. If it does not, open a dispute within 72 hours of '
          'delivery and our team reviews the evidence from both sides.',
    ),
    (
      question: 'When am I charged for a service booking?',
      answer:
          'Your card is authorised when a provider accepts the job and '
          'charged once the work is marked complete. Cancellations more than '
          '24 hours ahead are free.',
    ),
    (
      question: 'How do I get the verified badge?',
      answer:
          'Complete the provider application, pass the background check and '
          'finish three jobs rated four stars or higher.',
    ),
    (
      question: 'Can I list on behalf of a company?',
      answer:
          'Yes. Switch your account to a business profile in Settings and add '
          'your registration details for a company badge.',
    ),
  ];

  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<({String question, String answer})> get _visibleFaqs {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return _faqs;
    return _faqs
        .where((f) =>
            f.question.toLowerCase().contains(query) ||
            f.answer.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final faqs = _visibleFaqs;

    return AppScaffold(
      title: 'Help & Support',
      padded: false,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          ForestSpacing.gutter,
          0,
          ForestSpacing.gutter,
          ForestSpacing.section,
        ),
        children: [
          ForestInput(
            hintText: 'Search help articles',
            controller: _searchController,
            prefixIcon: Icons.search_rounded,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: ForestSpacing.gutter),

          Row(
            children: [
              Expanded(
                child: _ContactTile(
                  icon: Icons.chat_bubble_outline_rounded,
                  title: 'Live chat',
                  subtitle: 'Replies in ~2 min',
                  onTap: () => context.go(AppRoutes.chat),
                ),
              ),
              const SizedBox(width: ForestSpacing.md),
              Expanded(
                child: _ContactTile(
                  icon: Icons.mail_outline_rounded,
                  title: 'Email us',
                  subtitle: 'Within 24 hours',
                  onTap: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: ForestSpacing.section),

          Text('Frequently asked', style: text.headlineSmall),
          const SizedBox(height: ForestSpacing.lg),
          if (faqs.isEmpty)
            const EmptyState(
              icon: Icons.search_off_rounded,
              title: 'No articles found',
              message:
                  'Try a different phrase, or start a live chat with our team.',
            )
          else
            SectionCard(
              padding: EdgeInsets.zero,
              children: [
                for (final faq in faqs)
                  Theme(
                    // Remove the default expansion tile dividers.
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      title: Text(faq.question, style: text.titleMedium),
                      iconColor: ForestColors.forestMid,
                      collapsedIconColor: ForestColors.textSecondary,
                      childrenPadding: const EdgeInsets.fromLTRB(
                        ForestSpacing.lg,
                        0,
                        ForestSpacing.lg,
                        ForestSpacing.lg,
                      ),
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: ForestSpacing.lg,
                      ),
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(faq.answer, style: text.bodyMedium),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          const SizedBox(height: ForestSpacing.gutter),

          SectionCard(
            title: 'More',
            children: [
              ForestListTile(
                icon: Icons.report_outlined,
                title: 'Report a problem',
                onTap: () {},
              ),
              const Divider(),
              ForestListTile(
                icon: Icons.gavel_rounded,
                title: 'Dispute resolution',
                onTap: () {},
              ),
              const Divider(),
              ForestListTile(
                icon: Icons.info_outline_rounded,
                title: 'About Mandobly',
                subtitle: 'Version 1.0.0 (build 1)',
                showChevron: false,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Material(
      color: ForestColors.cardWhite,
      borderRadius: ForestRadii.brTile,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: ForestRadii.brTile,
            border: Border.all(color: ForestColors.borderStrongAlpha),
          ),
          padding: const EdgeInsets.all(ForestSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: ForestColors.mint,
                  borderRadius: BorderRadius.circular(ForestRadii.icon),
                ),
                child: Icon(icon, size: 18, color: ForestColors.forestMid),
              ),
              const SizedBox(height: ForestSpacing.md),
              Text(title, style: text.titleMedium),
              Text(subtitle, style: text.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
