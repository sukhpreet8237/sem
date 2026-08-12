import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/vendormodule/vendor_detail_model.dart';
import 'package:sem_group_new/features/vendormodule/vendor_transaction%20screen.dart';
import 'package:sem_group_new/shared/widgets/list_screen_kit.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class VendorExhibitionScreen extends StatelessWidget {

  final VendorDetail vendor;

  const VendorExhibitionScreen({
    super.key,
    required this.vendor,
  });

  String format(DateTime date) {
    return DateFormat("dd MMM yyyy").format(date);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 130,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
              title: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vendor.vendorName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    "${vendor.exhibitions.length} exhibitions",
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 11),
                  ),
                ],
              ),
              background: const ListHeaderBackground(
                icon: Icons.event_available_rounded,
              ),
            ),
          ),

          if (vendor.exhibitions.isEmpty)
            const SliverFillRemaining(
              child: ListEmptyView(
                icon: Icons.event_busy_outlined,
                title: "No exhibitions found",
                subtitle: "This vendor has no exhibitions linked yet",
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final exhibition = vendor.exhibitions[index];
                    final accent =
                        listCardAccents[index % listCardAccents.length];

                    return _ExhibitionCard(
                      accent: accent,
                      name: exhibition.name,
                      venue: exhibition.venue,
                      dateRange:
                          "${format(exhibition.startDate)} - ${format(exhibition.endDate)}",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => VendorTransactionScreen(
                              exhibitionId: exhibition.id,
                              vendor: vendor,
                            ),
                          ),
                        );
                      },
                    );
                  },
                  childCount: vendor.exhibitions.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ExhibitionCard extends StatelessWidget {
  final Color accent;
  final String name;
  final String venue;
  final String dateRange;
  final VoidCallback onTap;

  const _ExhibitionCard({
    required this.accent,
    required this.name,
    required this.venue,
    required this.dateRange,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: accent.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Container(width: 4, color: accent),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: accent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.celebration_outlined,
                              color: accent, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              ListInfoChip(
                                icon: Icons.location_on_outlined,
                                text: venue,
                              ),
                              const SizedBox(height: 2),
                              ListInfoChip(
                                icon: Icons.calendar_today_outlined,
                                text: dateRange,
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded,
                            color: accent.withOpacity(0.5), size: 22),
                      ],
                    ),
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
