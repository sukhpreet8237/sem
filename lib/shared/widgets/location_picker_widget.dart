import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/city_model.dart';
import 'package:sem_group_new/features/auth/model/country_model.dart';
import 'package:sem_group_new/features/auth/model/state_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/locations_viewmodel.dart';

class StyledLocationPicker
    extends ConsumerStatefulWidget {

  final void Function(
      CountryModel country,
      StateModel state,
      CityModel city,
      ) onSelected;

  final String? initialCountry;
  final String? initialState;
  final String? initialCity;

  const StyledLocationPicker({
    super.key,
    required this.onSelected,
    this.initialCountry,
    this.initialState,
    this.initialCity,
  });

  @override
  ConsumerState<StyledLocationPicker>
  createState() =>
      _StyledLocationPickerState();
}

class _StyledLocationPickerState
    extends ConsumerState<StyledLocationPicker> {

  CountryModel? selectedCountry;
  StateModel? selectedState;
  CityModel? selectedCity;

  static const _primary = Color(0xFF0D9488);

  @override


  @override
  Widget build(BuildContext context) {

    final countriesAsync =
    ref.watch(countriesProvider);

    return Column(
      children: [

        /// COUNTRY

        countriesAsync.when(
          data: (countries) {

            /// AUTO SELECT EXISTING COUNTRY
            if (selectedCountry == null &&
                widget.initialCountry != null) {

              try {
                selectedCountry = countries.firstWhere(
                      (e) =>
                  e.name.toLowerCase() ==
                      widget.initialCountry!
                          .toLowerCase(),
                );
              } catch (_) {}
            }

            return _buildDropdown(
              label: "Country",
              value: selectedCountry?.name,
              icon: Icons.public_rounded,
              onTap: () => _showSearchSheet(
                title: "Select Country",
                items: countries,
                labelBuilder:
                    (CountryModel c) => c.name,
                onSelected:
                    (CountryModel value) {

                  setState(() {
                    selectedCountry = value;

                    selectedState = null;
                    selectedCity = null;
                  });

                  widget.onSelected(
                    selectedCountry!,
                    StateModel(
                      name: '',
                      isoCode: '',
                      countryCode: '',
                    ),
                    CityModel(
                      name: '',
                    ),
                  );
                },
              ),
            );
          },

          loading: () => _loading("Country"),

          error: (_, __) =>
              _error("Failed to load countries"),
        ),

        // countriesAsync.when(
        //   data: (countries) => _buildDropdown(
        //     label: "Country",
        //     value: selectedCountry?.name,
        //     icon: Icons.public_rounded,
        //     onTap: () => _showSearchSheet(
        //       title: "Select Country",
        //       items: countries,
        //       labelBuilder:
        //           (CountryModel c) => c.name,
        //       onSelected:
        //           (CountryModel value) {
        //
        //         setState(() {
        //           selectedCountry = value;
        //
        //           selectedState = null;
        //           selectedCity = null;
        //         });
        //       },
        //     ),
        //   ),
        //
        //   loading: () => _loading("Country"),
        //
        //   error: (_, __) =>
        //       _error("Failed to load countries"),
        // ),

        const SizedBox(height: 14),

        /// STATE
        if (selectedCountry != null)
          ref
              .watch(
            statesProvider(
              selectedCountry!.isoCode,
            ),
          )
              .when(
            data: (states) {

              /// AUTO SELECT EXISTING STATE
              if (selectedState == null &&
                  widget.initialState != null) {

                try {
                  selectedState = states.firstWhere(
                        (e) =>
                    e.name.toLowerCase() ==
                        widget.initialState!
                            .toLowerCase(),
                  );
                } catch (_) {}
              }

              return _buildDropdown(
                label: "State",
                value: selectedState?.name,
                icon: Icons.map_rounded,
                onTap: () => _showSearchSheet(
                  title: "Select State",
                  items: states,
                  labelBuilder:
                      (StateModel s) => s.name,
                  onSelected:
                      (StateModel value) {

                    setState(() {
                      selectedState = value;

                      selectedCity = null;
                    });

                    widget.onSelected(
                      selectedCountry!,
                      selectedState!,
                      CityModel(
                        name: '',
                      ),
                    );
                  },
                ),
              );
            },

            loading: () => _loading("State"),

            error: (_, __) =>
                _error("Failed to load states"),
          )
        else
          _disabled("Select country first"),

        const SizedBox(height: 14),

        /// CITY
        if (selectedCountry != null &&
            selectedState != null)
          ref
              .watch(
            citiesProvider(
              "${selectedCountry!.isoCode}|${selectedState!.isoCode}",
            ),
          )
              .when(
            data: (cities) {

              /// AUTO SELECT EXISTING CITY
              if (selectedCity == null &&
                  widget.initialCity != null) {

                try {
                  selectedCity = cities.firstWhere(
                        (e) =>
                    e.name.toLowerCase() ==
                        widget.initialCity!
                            .toLowerCase(),
                  );
                } catch (_) {}
              }

              return _buildDropdown(
                label: "City",
                value: selectedCity?.name,
                icon: Icons.location_city,
                onTap: () => _showSearchSheet(
                  title: "Select City",
                  items: cities,
                  labelBuilder:
                      (CityModel c) => c.name,
                  onSelected:
                      (CityModel value) {

                    setState(() {
                      selectedCity = value;
                    });

                    widget.onSelected(
                      selectedCountry!,
                      selectedState!,
                      selectedCity!,
                    );
                  },
                ),
              );
            },

            loading: () => _loading("City"),

            error: (_, __) =>
                _error("Failed to load cities"),
          )
        else
          _disabled("Select state first"),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),

        decoration: BoxDecoration(
          color: Colors.grey.shade50,

          borderRadius:
          BorderRadius.circular(16),

          border: Border.all(
            color: value != null
                ? _primary.withOpacity(0.4)
                : Colors.grey.shade300,
          ),
        ),

        child: Row(
          children: [

            Icon(
              icon,
              size: 20,
              color: value != null
                  ? _primary
                  : Colors.grey.shade500,
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                value ?? label,

                style: TextStyle(
                  fontSize: 14,

                  fontWeight:
                  value != null
                      ? FontWeight.w600
                      : FontWeight.w400,

                  color: value != null
                      ? const Color(
                    0xFF1A1A2E,
                  )
                      : Colors.grey.shade500,
                ),
              ),
            ),

            Icon(
              Icons.keyboard_arrow_down,
              color: Colors.grey.shade500,
            ),
          ],
        ),
      ),
    );
  }

  Widget _disabled(String text) {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 16,
      ),

      decoration: BoxDecoration(
        color: Colors.grey.shade100,

        borderRadius:
        BorderRadius.circular(16),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: Colors.grey.shade400,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _loading(String label) {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 16,
      ),

      decoration: BoxDecoration(
        color: Colors.grey.shade50,

        borderRadius:
        BorderRadius.circular(16),
      ),

      child: Row(
        children: [

          const SizedBox(
            width: 18,
            height: 18,

            child:
            CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),

          const SizedBox(width: 12),

          Text(
            "Loading $label...",
          ),
        ],
      ),
    );
  }

  Widget _error(String msg) {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 16,
      ),

      decoration: BoxDecoration(
        color: Colors.red.shade50,

        borderRadius:
        BorderRadius.circular(16),
      ),

      child: Text(
        msg,

        style: TextStyle(
          color: Colors.red.shade400,
        ),
      ),
    );
  }

  void _showSearchSheet<T>({
    required String title,
    required List<T> items,
    required String Function(T)
    labelBuilder,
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

/// SEARCH SHEET

class _SearchSheet<T>
    extends StatefulWidget {

  final String title;
  final List<T> items;

  final String Function(T)
  labelBuilder;

  final void Function(T) onSelected;

  const _SearchSheet({
    required this.title,
    required this.items,
    required this.labelBuilder,
    required this.onSelected,
  });

  @override
  State<_SearchSheet<T>> createState() =>
      _SearchSheetState<T>();
}

class _SearchSheetState<T>
    extends State<_SearchSheet<T>> {

  final _search =
  TextEditingController();

  List<T> _filtered = [];

  @override
  void initState() {
    super.initState();

    _filtered = widget.items;

    _search.addListener(() {

      final q =
      _search.text.toLowerCase();

      setState(() {

        _filtered = q.isEmpty
            ? widget.items
            : widget.items
            .where(
              (i) => widget
              .labelBuilder(i)
              .toLowerCase()
              .contains(q),
        )
            .toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {

    return DraggableScrollableSheet(
      initialChildSize: 0.75,

      builder: (_, controller) {

        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,

            borderRadius:
            BorderRadius.vertical(
              top: Radius.circular(28),
            ),
          ),

          child: Column(
            children: [

              const SizedBox(height: 12),

              Container(
                width: 42,
                height: 5,

                decoration: BoxDecoration(
                  color: Colors.grey.shade300,

                  borderRadius:
                  BorderRadius.circular(20),
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.all(18),

                child: Text(
                  widget.title,

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight:
                    FontWeight.w700,
                  ),
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 16,
                ),

                child: TextField(
                  controller: _search,

                  decoration: InputDecoration(
                    hintText: "Search...",

                    prefixIcon:
                    const Icon(Icons.search),

                    filled: true,

                    fillColor:
                    Colors.grey.shade100,

                    border: OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(
                        16,
                      ),

                      borderSide:
                      BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              Expanded(
                child: ListView.builder(
                  controller: controller,

                  itemCount: _filtered.length,

                  itemBuilder: (_, i) {

                    final item =
                    _filtered[i];

                    return ListTile(
                      title: Text(
                        widget.labelBuilder(
                          item,
                        ),
                      ),

                      onTap: () =>
                          widget.onSelected(
                            item,
                          ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/country_model.dart';
// import 'package:sem_group_new/features/auth/model/state_model.dart';
// import 'package:sem_group_new/features/auth/model/city_model.dart';
// import 'package:sem_group_new/features/auth/viewmodel/locations_viewmodel.dart';
//
// class StyledLocationPicker extends ConsumerStatefulWidget {
//   final void Function(
//       CountryModel country,
//       StateModel state,
//       CityModel city,
//       ) onSelected;
//
//   const StyledLocationPicker({super.key, required this.onSelected,
//     String? initialCountry, String? initialCity, String? initialState});
//
//   @override
//   ConsumerState<StyledLocationPicker> createState() =>
//       _StyledLocationPickerState();
// }
//
// class _StyledLocationPickerState
//     extends ConsumerState<StyledLocationPicker> {
//
//   CountryModel? selectedCountry;
//   StateModel? selectedState;
//   CityModel? selectedCity;
//
//   static const _primary = Color(0xFF0D9488);
//
//   @override
//   Widget build(BuildContext context) {
//     final countriesAsync = ref.watch(countriesProvider);
//
//     return Column(
//       children: [
//
//         /// COUNTRY
//         countriesAsync.when(
//           data: (countries) => _buildDropdown(
//             label: "Country",
//             value: selectedCountry?.name,
//             icon: Icons.public,
//             onTap: () => _showSearchSheet(
//               title: "Select Country",
//               items: countries,
//               labelBuilder: (CountryModel c) => c.name,
//               onSelected: (CountryModel v) {
//                 setState(() {
//                   selectedCountry = v;
//                   selectedState = null;
//                   selectedCity = null;
//                 });
//               },
//             ),
//           ),
//           loading: () => _loading("Country"),
//           error: (_, __) => _error("Failed to load countries"),
//         ),
//
//         const SizedBox(height: 12),
//
//         /// STATE
//         if (selectedCountry != null)
//           ref.watch(statesProvider(selectedCountry!.isoCode)).when(
//             data: (states) => _buildDropdown(
//               label: "State",
//               value: selectedState?.name,
//               icon: Icons.map,
//               onTap: () => _showSearchSheet(
//                 title: "Select State",
//                 items: states,
//                 labelBuilder: (StateModel s) => s.name,
//                 onSelected: (StateModel v) {
//                   setState(() {
//                     selectedState = v;
//                     selectedCity = null;
//                   });
//                 },
//               ),
//             ),
//             loading: () => _loading("State"),
//             error: (_, __) => _error("Failed to load states"),
//           )
//         else
//           _disabled("Select country first"),
//
//         const SizedBox(height: 12),
//
//         /// CITY
//         if (selectedCountry != null && selectedState != null)
//           ref.watch(
//               citiesProvider("${selectedCountry!.isoCode}|${selectedState!.isoCode}"))
//               .when(
//             data: (cities) => _buildDropdown(
//               label: "City",
//               value: selectedCity?.name,
//               icon: Icons.location_city,
//               onTap: () => _showSearchSheet(
//                 title: "Select City",
//                 items: cities,
//                 labelBuilder: (CityModel c) => c.name,
//                 onSelected: (CityModel v) {
//                   setState(() => selectedCity = v);
//                   widget.onSelected(
//                     selectedCountry!,
//                     selectedState!,
//                     selectedCity!,
//                   );
//                 },
//               ),
//             ),
//             loading: () => _loading("City"),
//             error: (_, __) => _error("Failed to load cities"),
//           )
//         else
//           _disabled("Select state first"),
//       ],
//     );
//   }
//
//   Widget _buildDropdown({
//     required String label,
//     required String? value,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//         decoration: BoxDecoration(
//           color: Colors.grey.shade50,
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: value != null
//                 ? _primary.withOpacity(0.4)
//                 : Colors.grey.shade200,
//           ),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, size: 18, color: Colors.grey.shade500),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Text(
//                 value ?? label,
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight:
//                   value != null ? FontWeight.w600 : FontWeight.w400,
//                   color: value != null
//                       ? const Color(0xFF1A1A2E)
//                       : Colors.grey.shade500,
//                 ),
//               ),
//             ),
//             const Icon(Icons.keyboard_arrow_down),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _disabled(String text) => Container(
//     padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//     decoration: BoxDecoration(
//       color: Colors.grey.shade100,
//       borderRadius: BorderRadius.circular(14),
//     ),
//     child: Text(text,
//         style: TextStyle(color: Colors.grey.shade400)),
//   );
//
//   Widget _loading(String label) => Container(
//     padding: const EdgeInsets.all(14),
//     child: Row(
//       children: [
//         const SizedBox(
//           width: 16,
//           height: 16,
//           child: CircularProgressIndicator(strokeWidth: 2),
//         ),
//         const SizedBox(width: 8),
//         Text("Loading $label..."),
//       ],
//     ),
//   );
//
//   Widget _error(String msg) => Text(msg);
//
//   void _showSearchSheet<T>({
//     required String title,
//     required List<T> items,
//     required String Function(T) labelBuilder,
//     required void Function(T) onSelected,
//   }) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _SearchSheet<T>(
//         title: title,
//         items: items,
//         labelBuilder: labelBuilder,
//         onSelected: (v) {
//           onSelected(v);
//           Navigator.pop(context);
//         },
//       ),
//     );
//   }
// }
//
// /// 🔥 SEARCH SHEET (REQUIRED)
// class _SearchSheet<T> extends StatefulWidget {
//   final String title;
//   final List<T> items;
//   final String Function(T) labelBuilder;
//   final void Function(T) onSelected;
//
//   const _SearchSheet({
//     required this.title,
//     required this.items,
//     required this.labelBuilder,
//     required this.onSelected,
//   });
//
//   @override
//   State<_SearchSheet<T>> createState() => _SearchSheetState<T>();
// }
//
// class _SearchSheetState<T> extends State<_SearchSheet<T>> {
//   final _search = TextEditingController();
//   List<T> _filtered = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _filtered = widget.items;
//
//     _search.addListener(() {
//       final q = _search.text.toLowerCase();
//       setState(() {
//         _filtered = q.isEmpty
//             ? widget.items
//             : widget.items
//             .where((i) =>
//             widget.labelBuilder(i).toLowerCase().contains(q))
//             .toList();
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DraggableScrollableSheet(
//       initialChildSize: 0.75,
//       builder: (_, controller) => Container(
//         decoration: const BoxDecoration(
//           color: Colors.white,
//           borderRadius:
//           BorderRadius.vertical(top: Radius.circular(24)),
//         ),
//         child: Column(
//           children: [
//             const SizedBox(height: 12),
//             Container(
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade300,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Text(widget.title,
//                   style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600)),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: TextField(
//                 controller: _search,
//                 decoration: const InputDecoration(
//                   hintText: "Search...",
//                   prefixIcon: Icon(Icons.search),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//             Expanded(
//               child: ListView.builder(
//                 controller: controller,
//                 itemCount: _filtered.length,
//                 itemBuilder: (_, i) {
//                   final item = _filtered[i];
//                   return ListTile(
//                     title: Text(widget.labelBuilder(item)),
//                     onTap: () => widget.onSelected(item),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }