import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/city_model.dart';
import 'package:sem_group_new/features/auth/model/country_model.dart';
import 'package:sem_group_new/features/auth/model/state_model.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/locations_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
import 'package:sem_group_new/utils/app_toast.dart';

class WarehouseFormSheet extends ConsumerStatefulWidget {
  final Warehouse? warehouse;

  const WarehouseFormSheet({
    super.key,
    this.warehouse,
  });

  @override
  ConsumerState<WarehouseFormSheet> createState() =>
      _WarehouseFormSheetState();
}
class _WarehouseFormSheetState extends ConsumerState<WarehouseFormSheet> {
  final _formKey = GlobalKey<FormState>();
  // final warehouseNo = TextEditingController();
  // final name = TextEditingController();
  // final address = TextEditingController();

  late TextEditingController warehouseNoController;
  late TextEditingController nameController;
  late TextEditingController countryController;
  late TextEditingController stateController;
  late TextEditingController cityController;
  late TextEditingController addressController;
  bool get isEdit => widget.warehouse != null;

  CountryModel? selectedCountry;
  StateModel? selectedState;
  CityModel? selectedCity;

  bool _isLoading = false;

  static const _primary = Color(0xFF0D9488);


  Future<void> _loadEditLocation() async {
    if (!isEdit) return;

    final repo = ref.read(locationRepoProvider);

    // Load countries
    final countries = await repo.getCountries();

    selectedCountry = countries.firstWhere(
          (e) => e.name == widget.warehouse!.country,
    );

    // Load states
    final states = await repo.getStates(selectedCountry!.isoCode);

    selectedState = states.firstWhere(
          (e) => e.name == widget.warehouse!.state,
    );

    // Load cities
    final cities = await repo.getCities(
      selectedCountry!.isoCode,
      selectedState!.isoCode,
    );

    selectedCity = cities.firstWhere(
          (e) => e.name == widget.warehouse!.city,
    );

    if (mounted) {
      setState(() {});
    }
  }

  @override

  void initState() {
    super.initState();

    warehouseNoController = TextEditingController(
      text: widget.warehouse?.warehouseNo.toString() ?? "",
    );

    nameController = TextEditingController(
      text: widget.warehouse?.name ?? "",
    );

    countryController = TextEditingController(
      text: widget.warehouse?.country ?? "",
    );

    stateController = TextEditingController(
      text: widget.warehouse?.state ?? "",
    );

    cityController = TextEditingController(
      text: widget.warehouse?.city ?? "",
    );

    addressController = TextEditingController(
      text: widget.warehouse?.address ?? "",
    );

    if (isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadEditLocation();
      });
    }
  }

  Widget build(BuildContext context) {
    final countriesAsync = ref.watch(countriesProvider);

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Handle bar
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 20),

          /// Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.warehouse_rounded,
                      color: _primary, size: 22),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isEdit ? "Edit Warehouse" : "Add Warehouse",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      isEdit
                          ? "Update warehouse details"
                          : "Fill in the details below",
                    ),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 4),
          const Divider(height: 24),

          /// Form
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
              top: 20,
              //  bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                bottom: MediaQuery.of(context).viewInsets.bottom +
                    MediaQuery.of(context).padding.bottom +
                    32,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Row: Warehouse No + Name
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _buildField(
                            controller: warehouseNoController,
                            label: "Warehouse No",
                            icon: Icons.tag_rounded,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 3,
                          child: _buildField(
                            controller: nameController,
                            label: "Name",
                            icon: Icons.drive_file_rename_outline_rounded,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),
                    _sectionLabel("Location"),
                    const SizedBox(height: 10),

                    /// COUNTRY
                    countriesAsync.when(
                      data: (countries) => _buildLocationDropdown<CountryModel>(
                        label: "Country",
                        icon: Icons.public_rounded,
                        value: selectedCountry?.name,
                        onTap: () => _showSearchSheet<CountryModel>(
                          context: context,
                          title: "Select Country",
                          items: countries,
                          labelBuilder: (c) => c.name,
                          onSelected: (v) {
                            setState(() {
                              selectedCountry = v;
                              selectedState = null;
                              selectedCity = null;
                            });
                            ref.invalidate(statesProvider);
                            ref.invalidate(citiesProvider);
                          },
                        ),
                      ),
                      loading: () => _loadingDropdown("Country"),
                      error: (_, __) => _errorDropdown("Failed to load countries"),
                    ),

                    const SizedBox(height: 10),

                    /// STATE
                    if (selectedCountry != null)
                      ref.watch(statesProvider(selectedCountry!.isoCode)).when(
                        data: (states) =>
                            _buildLocationDropdown<StateModel>(
                              label: "State / Province",
                              icon: Icons.map_rounded,
                              value: selectedState?.name,
                              onTap: () => _showSearchSheet<StateModel>(
                                context: context,
                                title: "Select State",
                                items: states,
                                labelBuilder: (s) => s.name,
                                onSelected: (v) {
                                  setState(() {
                                    selectedState = v;
                                    selectedCity = null;
                                  });
                                  ref.invalidate(citiesProvider);
                                },
                              ),
                            ),
                        loading: () => _loadingDropdown("State"),
                        error: (_, __) =>
                            _errorDropdown("Failed to load states"),
                      )
                    else
                      _disabledDropdown("State / Province", "Select country first"),

                    const SizedBox(height: 10),

                    /// CITY
                    if (selectedCountry != null && selectedState != null)
                      ref
                          .watch(citiesProvider(
                          "${selectedCountry!.isoCode}|${selectedState!.isoCode}"))
                          .when(
                        data: (cities) => _buildLocationDropdown<CityModel>(
                          label: "City",
                          icon: Icons.location_city_rounded,
                          value: selectedCity?.name,
                          onTap: () => _showSearchSheet<CityModel>(
                            context: context,
                            title: "Select City",
                            items: cities,
                            labelBuilder: (c) => c.name,
                            onSelected: (v) =>
                                setState(() => selectedCity = v),
                          ),
                        ),
                        loading: () => _loadingDropdown("City"),
                        error: (_, __) =>
                            _errorDropdown("Failed to load cities"),
                      )
                    else
                      _disabledDropdown("City", "Select state first"),

                    const SizedBox(height: 14),
                    _sectionLabel("Address"),
                    const SizedBox(height: 10),

                    _buildField(
                      controller: addressController,
                      label: "Street address",
                      icon: Icons.home_work_rounded,
                      maxLines: 2,
                    ),

                    const SizedBox(height: 24),

                    /// SUBMIT BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: _isLoading ? null : _submit,
                        child: _isLoading
                            ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                            : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.save_rounded, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              isEdit
                                  ? "Update Warehouse"
                                  : "Save Warehouse",
                            )
                            // Text(
                            //   "Save Warehouse",
                            //   style: TextStyle(
                            //     fontSize: 15,
                            //     fontWeight: FontWeight.w700,
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Future<void> _submit() async {
  //   if (!_formKey.currentState!.validate()) return;
  //
  //   if (selectedCountry == null || selectedState == null || selectedCity == null) {
  //     AppToast.error("Please select country, state and city");
  //     return;
  //   }
  //
  //   setState(() => _isLoading = true);
  //
  //   final success = await ref.read(warehouseProvider.notifier).addWarehouse(
  //     warehouseNo: int.parse(warehouseNoController.text),
  //     name: nameController.text,
  //     country: selectedCountry!.name,
  //     state: selectedState!.name,
  //     city: selectedCity!.name,
  //     address: addressController.text,
  //   );
  //
  //   setState(() => _isLoading = false);
  //
  //   if (success) {
  //     AppToast.success("Warehouse added successfully ✓");
  //     if (mounted) Navigator.pop(context);
  //   } else {
  //     AppToast.error("Failed to add warehouse");
  //   }
  // }


  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (selectedCountry == null ||
        selectedState == null ||
        selectedCity == null) {
      AppToast.error("Please select country, state and city");
      return;
    }

    setState(() => _isLoading = true);

    bool success = false;

    if (isEdit) {
      /// UPDATE WAREHOUSE
      success = await ref.read(warehouseProvider.notifier).updateWarehouse(
        warehouseId: widget.warehouse!.id,
        warehouseNo: int.parse(warehouseNoController.text),
        name: nameController.text,
        country: selectedCountry!.name,
        state: selectedState!.name,
        city: selectedCity!.name,
        address: addressController.text,
      );
    } else {
      /// ADD WAREHOUSE
      success = await ref.read(warehouseProvider.notifier).addWarehouse(
        warehouseNo: int.parse(warehouseNoController.text),
        name: nameController.text,
        country: selectedCountry!.name,
        state: selectedState!.name,
        city: selectedCity!.name,
        address: addressController.text,
      );
    }

    setState(() => _isLoading = false);

    if (success) {
      AppToast.success(
        isEdit
            ? "Warehouse updated successfully ✓"
            : "Warehouse added successfully ✓",
      );

      if (mounted) {
        Navigator.pop(context);
      }
    } else {
      AppToast.error(
        isEdit
            ? "Failed to update warehouse"
            : "Failed to add warehouse",
      );
    }
  }

  Widget _sectionLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: Colors.grey.shade500,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: (value) {
        if (!isEdit && value!.trim().isEmpty) {
          return "Required";
        }
        return null;
      },
    //  validator: (v) => v == null || v.isEmpty ? "Required" : null,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF1A1A2E),
      ),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18, color: Colors.grey.shade400),
        filled: true,
        fillColor: Colors.grey.shade50,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: _primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.red),
        ),
        labelStyle: TextStyle(color: Colors.grey.shade500, fontSize: 13),
      ),
    );
  }

  Widget _buildLocationDropdown<T>({
    required String label,
    required IconData icon,
    required String? value,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: value != null ? _primary.withOpacity(0.4) : Colors.grey.shade200,
            width: value != null ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 18,
                color: value != null ? _primary : Colors.grey.shade400),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                value ?? label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: value != null ? FontWeight.w600 : FontWeight.w400,
                  color: value != null
                      ? const Color(0xFF1A1A2E)
                      : Colors.grey.shade500,
                ),
              ),
            ),
            Icon(Icons.keyboard_arrow_down_rounded,
                color: Colors.grey.shade400, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _disabledDropdown(String label, String hint) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.lock_outline_rounded,
              size: 16, color: Colors.grey.shade300),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              hint,
              style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade400,
                  fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  Widget _loadingDropdown(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(width: 10),
          Text("Loading $label...",
              style: TextStyle(fontSize: 13, color: Colors.grey.shade400)),
        ],
      ),
    );
  }

  Widget _errorDropdown(String msg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, size: 16, color: Colors.red.shade300),
          const SizedBox(width: 8),
          Text(msg,
              style: TextStyle(fontSize: 13, color: Colors.red.shade400)),
        ],
      ),
    );
  }

  void _showSearchSheet<T>({
    required BuildContext context,
    required String title,
    required List<T> items,
    required String Function(T) labelBuilder,
    required void Function(T) onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SearchSheet<T>(
        title: title,
        items: items,
        labelBuilder: labelBuilder,
        onSelected: (v) {
          onSelected(v);
          Navigator.pop(context);
        },
      ),
    );
  }
}

/// ─────────────────────────────────────────────
/// SEARCH SHEET — replaces SearchableSheetDropdown
/// ─────────────────────────────────────────────
class _SearchSheet<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final String Function(T) labelBuilder;
  final void Function(T) onSelected;

  const _SearchSheet({
    required this.title,
    required this.items,
    required this.labelBuilder,
    required this.onSelected,
  });

  @override
  State<_SearchSheet<T>> createState() => _SearchSheetState<T>();
}

class _SearchSheetState<T> extends State<_SearchSheet<T>> {
  final _search = TextEditingController();
  List<T> _filtered = [];

  static const _primary = Color(0xFF6C63FF);

  @override
  void initState() {
    super.initState();
    _filtered = widget.items;
    _search.addListener(() {
      final q = _search.text.toLowerCase();
      setState(() {
        _filtered = q.isEmpty
            ? widget.items
            : widget.items
            .where((i) =>
            widget.labelBuilder(i).toLowerCase().contains(q))
            .toList();
      });
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      builder: (_, controller) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.close_rounded,
                          size: 18, color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              child: TextField(
                controller: _search,
                autofocus: true,
                style: const TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  hintText: "Search...",
                  hintStyle:
                  TextStyle(color: Colors.grey.shade400, fontSize: 14),
                  prefixIcon: Icon(Icons.search_rounded,
                      color: Colors.grey.shade400, size: 20),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                    const BorderSide(color: _primary, width: 1.5),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "${_filtered.length} results",
                    style:
                    TextStyle(fontSize: 12, color: Colors.grey.shade400),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _filtered.isEmpty
                  ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.search_off_rounded,
                        size: 40, color: Colors.grey.shade300),
                    const SizedBox(height: 8),
                    Text("No results found",
                        style: TextStyle(color: Colors.grey.shade400)),
                  ],
                ),
              )
                  : ListView.builder(
                controller: controller,
                itemCount: _filtered.length,
                itemBuilder: (_, i) {
                  final item = _filtered[i];
                  final label = widget.labelBuilder(item);
                  return ListTile(
                    onTap: () => widget.onSelected(item),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 2),
                    title: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                    trailing: Icon(Icons.chevron_right_rounded,
                        color: Colors.grey.shade300, size: 20),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/city_model.dart';
// import 'package:sem_group_new/features/auth/model/country_model.dart';
// import 'package:sem_group_new/features/auth/model/state_model.dart';
// import 'package:sem_group_new/features/auth/viewmodel/locations_viewmodel.dart';
// import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
// import 'package:sem_group_new/shared/widgets/location_dropdown.dart';
// import 'package:sem_group_new/utils/app_toast.dart';
//
// class WarehouseFormSheet extends ConsumerStatefulWidget {
//   const WarehouseFormSheet({super.key});
//
//   @override
//   ConsumerState<WarehouseFormSheet> createState() =>
//       _WarehouseFormSheetState();
// }
//
// class _WarehouseFormSheetState extends ConsumerState<WarehouseFormSheet> {
//   final _formKey = GlobalKey<FormState>();
//
//   final warehouseNo = TextEditingController();
//   final name = TextEditingController();
//   final address = TextEditingController();
//
//   CountryModel? selectedCountry;
//   StateModel? selectedState;
//   CityModel? selectedCity;
//
//   @override
//   Widget build(BuildContext context) {
//     final countriesAsync = ref.watch(countriesProvider);
//
//     return Padding(
//       padding: EdgeInsets.only(
//         left: 16,
//         right: 16,
//         bottom: MediaQuery.of(context).viewInsets.bottom + 20,
//       ),
//       child: Form(
//         key: _formKey,
//         child: ListView(
//           shrinkWrap: true,
//           children: [
//             _field(warehouseNo, "Warehouse No", TextInputType.number),
//             _field(name, "Warehouse Name"),
//
//             /// COUNTRY
//             countriesAsync.when(
//
//                 data: (countries) => SearchableSheetDropdown(
//                   label: "Country",
//                     value: selectedCountry,
//                     items: countries,
//                     labelBuilder: (c) => c.name,
//                   onSelected: (v) {
//                     setState(() {
//                       selectedCountry = v;
//                       selectedState = null;
//                       selectedCity = null;
//                     });
//
//                     // 🔥 FORCE RIVERPOD TO REFRESH
//                     ref.invalidate(statesProvider);
//                     ref.invalidate(citiesProvider);
//                   },
//
//                 ),
//
//               // data: (countries) => SearchableDropdown<CountryModel>(
//               //   label: "Country",
//               //   value: selectedCountry,
//               //   items: countries,
//               //   labelBuilder: (c) => c.name,
//               //   onSelected: (v) {
//               //     setState(() {
//               //       selectedCountry = v;
//               //       selectedState = null;
//               //       selectedCity = null;
//               //     });
//               //   },
//               // ),
//
//               loading: () => const Center(
//                 child: Padding(
//                   padding: EdgeInsets.all(8),
//                   child: CircularProgressIndicator(),
//                 ),
//               ),
//               error: (_, __) => const Text("Failed to load countries"),
//             ),
//
//             /// STATE
//             if (selectedCountry != null)
//               ref
//                   .watch(statesProvider(selectedCountry!.isoCode))
//                   .when(
//                 data: (states) => SearchableSheetDropdown<StateModel>(
//                   label: "State",
//                   value: selectedState,
//                   items: states,
//                   labelBuilder: (s) => s.name,
//                   onSelected: (v) {
//                     setState(() {
//                       selectedState = v;
//                       selectedCity = null;
//                     });
//
//                     // 🔥 FORCE CITY API TO REFRESH
//                     ref.invalidate(citiesProvider);
//                   },
//
//                 ),
//
//                 loading: () => const Center(
//                   child: Padding(
//                     padding: EdgeInsets.all(8),
//                     child: CircularProgressIndicator(),
//                   ),
//                 ),
//                 error: (_, __) => const Text("Failed to load states"),
//               ),
//
//
//             /// CITY
//             if (selectedCountry != null && selectedState != null)
//               ref
//                   .watch(
//                 citiesProvider(
//                   "${selectedCountry!.isoCode}|${selectedState!.isoCode}",
//                 ),
//               )
//                   .when(
//                 data: (cities) => SearchableSheetDropdown<CityModel>(
//                   label: "City",
//                   value: selectedCity,
//                   items: cities,
//                   labelBuilder: (c) => c.name,
//                   onSelected: (v) => setState(() => selectedCity = v),
//                 ),
//                 loading: () => const Center(
//                   child: Padding(
//                     padding: EdgeInsets.all(8),
//                     child: CircularProgressIndicator(),
//                   ),
//                 ),
//                 error: (_, __) => const Text("Failed to load countries"),
//               ),
//
//
//
//
//             /// CITY
//             // if (selectedCountry != null && selectedState != null)
//             //   ref
//             //       .watch(citiesProvider({
//             //     "country": selectedCountry!.isoCode,
//             //     "state": selectedState!.isoCode,
//             //   }))
//             //       .when(
//             //     data: (cities) => SearchableDropdown(
//             //       label: "City",
//             //       value: selectedCity,
//             //       items: cities,
//             //       labelBuilder: (c) => c.name,
//             //       onSelected: (v) => setState(() => selectedCity = v),
//             //     ),
//             //     loading: () => const CircularProgressIndicator(),
//             //     error: (_, __) => const Text("Failed to load cities"),
//             //   ),
//             const SizedBox(height: 20),
//             _field(address, "Address"),
//
//
//
//             ElevatedButton(
//               onPressed: () async {
//                 if (_formKey.currentState!.validate()) {
//                   // validate dropdowns
//                   if (selectedCountry == null || selectedState == null || selectedCity == null) {
//                     AppToast.error("Please select country, state and city");
//                     return;
//                   }
//
//                   final success = await ref.read(warehouseProvider.notifier).addWarehouse(
//                     warehouseNo: int.parse(warehouseNo.text),
//                     name: name.text,
//                     country: selectedCountry!.name,
//                     state: selectedState!.name,
//                     city: selectedCity!.name,
//                     address: address.text,
//                   );
//
//                   if (success) {
//                     AppToast.success("Warehouse added successfully");
//                     if (mounted) Navigator.pop(context); // ✅ dismiss sheet
//                   } else {
//                     AppToast.error("Failed to add warehouse");
//                   }
//                 }
//               },
//               child: const Text("Save Warehouse"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _field(
//       TextEditingController c,
//       String label, [
//         TextInputType type = TextInputType.text,
//       ]) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: TextFormField(
//         controller: c,
//         keyboardType: type,
//         validator: (v) => v == null || v.isEmpty ? "Required" : null,
//         decoration: InputDecoration(labelText: label),
//       ),
//     );
//   }
// }






