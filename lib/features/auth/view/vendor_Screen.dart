import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/role_permissions.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_vendor_screen.dart';
import 'package:sem_group_new/features/vendormodule/vendor_detail_screen.dart';
import 'package:sem_group_new/shared/widgets/list_screen_kit.dart';
import 'package:sem_group_new/theme/app_colors.dart';
import '../viewmodel/vendor_viewmodel.dart';
import '../../../shared/widgets/vendor_card.dart';
import '../../../shared/widgets/vendor_form_sheet.dart';

class VendorScreen extends ConsumerStatefulWidget {
  const VendorScreen({super.key});

  @override
  ConsumerState<VendorScreen> createState() => _VendorScreenState();
}

class _VendorScreenState extends ConsumerState<VendorScreen> {
  final searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(
            () => ref.read(vendorProvider.notifier).loadVendors());
  }

  @override
  void dispose() {
    searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    await ref.read(vendorProvider.notifier).loadVendors();
  }

  @override
  Widget build(BuildContext context) {
    final vendors = ref.watch(vendorProvider);
    final canOpenFinanceVendor =
        RolePermissions.canAccess(SessionManager.role, "Finance Vendor");

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: CustomScrollView(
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
                    const Text(
                      "Vendors",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    Text(
                      "${vendors.length} registered",
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 11),
                    ),
                  ],
                ),
                background: const ListHeaderBackground(
                  icon: Icons.storefront_rounded,
                ),
              ),
              actions: [
                if (canOpenFinanceVendor)
                  IconButton(
                    icon: const Icon(Icons.account_balance_wallet_outlined,
                        color: Colors.white),
                    tooltip: "Finance Vendor",
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const FinanceVendorScreen()),
                      );
                    },
                  ),
              ],
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: ListSearchBar(
                  controller: searchCtrl,
                  hintText: "Search by name, category or phone...",
                  onChanged: (v) =>
                      ref.read(vendorProvider.notifier).search(v),
                ),
              ),
            ),

            if (vendors.isEmpty)
              SliverFillRemaining(
                child: ListEmptyView(
                  icon: Icons.storefront_outlined,
                  title: searchCtrl.text.isEmpty
                      ? "No vendors yet"
                      : "No results for '${searchCtrl.text}'",
                  subtitle: searchCtrl.text.isEmpty
                      ? "Tap + to add your first vendor"
                      : "Try a different search term",
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => VendorCard(
                      vendor: vendors[i],
                      index: i,
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => VendorDetailScreen(
                              vendorId: vendors[i].id,
                            ),
                          ),
                        );
                        await _refresh();
                      },
                    ),
                    childCount: vendors.length,
                  ),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const VendorFormSheet(),
          );

          await _refresh();
        },
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("Add Vendor",
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}
