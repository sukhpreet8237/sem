import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/vendor_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/vendor_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/list_screen_kit.dart';
import 'package:sem_group_new/shared/widgets/vendor_form_sheet.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class VendorCard extends ConsumerWidget {
  final Vendor vendor;
  final int index;
  final VoidCallback onTap;

  const VendorCard({
    required this.vendor,
    required this.index,
    required this.onTap,
    super.key,
  });

  Color get _accent => listCardAccents[index % listCardAccents.length];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
              color: _accent.withOpacity(0.06),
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
                Container(width: 4, color: _accent),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: _accent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: Text(
                              initialsFor(vendor.vendorName),
                              style: TextStyle(
                                color: _accent,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                vendor.vendorName,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              ListInfoChip(
                                icon: Icons.phone_outlined,
                                text: vendor.phoneNo,
                              ),
                              const SizedBox(height: 2),
                              ListInfoChip(
                                icon: Icons.location_on_outlined,
                                text: "${vendor.city}, ${vendor.state}",
                              ),
                              const SizedBox(height: 6),
                              if (vendor.category.isNotEmpty)
                                ListBadge(
                                  label: vendor.category,
                                  color: _accent,
                                ),
                            ],
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            PopupMenuButton<String>(
                              icon: Icon(Icons.more_vert,
                                  color: AppColors.textSecondary, size: 20),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              onSelected: (v) async {
                                if (v == 'edit') {
                                  await showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (_) =>
                                        VendorFormSheet(vendor: vendor),
                                  );
                                } else if (v == 'delete') {
                                  final ok = await showDialog<bool>(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: const Text("Delete Vendor"),
                                      content: const Text("Are you sure?"),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, false),
                                          child: const Text("No"),
                                        ),
                                        ElevatedButton(
                                          onPressed: () =>
                                              Navigator.pop(context, true),
                                          child: const Text("Yes"),
                                        ),
                                      ],
                                    ),
                                  );

                                  if (ok == true) {
                                    ref
                                        .read(vendorProvider.notifier)
                                        .deleteVendor(vendor.id);
                                  }
                                }
                              },
                              itemBuilder: (_) => [
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Row(children: [
                                    Icon(Icons.edit_outlined,
                                        size: 16, color: AppColors.primary),
                                    SizedBox(width: 8),
                                    Text("Edit"),
                                  ]),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(children: [
                                    Icon(Icons.delete_outline,
                                        size: 16, color: AppColors.error),
                                    SizedBox(width: 8),
                                    Text("Delete",
                                        style: TextStyle(
                                            color: AppColors.error)),
                                  ]),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Icon(Icons.chevron_right_rounded,
                      color: _accent.withOpacity(0.5), size: 22),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
