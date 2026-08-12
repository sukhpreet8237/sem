import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:sem_group_new/theme/app_colors.dart';

/// A polished, searchable dropdown used across the app in place of the
/// bare Flutter [DropdownButtonFormField]. Built on `dropdown_button2` so
/// every dropdown gets an in-menu search box for free, plus a consistent,
/// branded look (rounded field, icon badge, highlighted selected item).
class AppDropdown<T> extends StatefulWidget {
  final T? value;
  final List<T> items;
  final String Function(T item) itemLabel;
  final void Function(T?) onChanged;
  final String label;
  final String? hint;
  final IconData? prefixIcon;
  final String? Function(T?)? validator;
  final bool enabled;
  final String searchHint;
  final Widget Function(T item)? itemBuilder;

  const AppDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    required this.label,
    this.hint,
    this.prefixIcon,
    this.validator,
    this.enabled = true,
    this.searchHint = 'Search...',
    this.itemBuilder,
  });

  @override
  State<AppDropdown<T>> createState() => _AppDropdownState<T>();
}

class _AppDropdownState<T> extends State<AppDropdown<T>> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<T>(
      isExpanded: true,
      value: widget.value,
      onChanged: widget.enabled ? widget.onChanged : null,
      validator: widget.validator,
      hint: Text(
        widget.hint ?? widget.label,
        style: const TextStyle(
          fontSize: 15,
          color: AppColors.textSecondary,
        ),
        overflow: TextOverflow.ellipsis,
      ),
      items: widget.items.map((item) {
        return DropdownMenuItem<T>(
          value: item,
          // Wrapped in a horizontal scroll view (instead of ellipsis) so
          // long item text can be scrolled into view rather than clipped.
          child: Align(
            alignment: Alignment.centerLeft,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const ClampingScrollPhysics(),
              child: widget.itemBuilder != null
                  ? widget.itemBuilder!(item)
                  : Text(
                      widget.itemLabel(item),
                      maxLines: 1,
                      softWrap: false,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
            ),
          ),
        );
      }).toList(),
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
        floatingLabelStyle: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
        filled: true,
        fillColor: widget.enabled
            ? AppColors.surface
            : AppColors.background,
        prefixIcon: widget.prefixIcon == null
            ? null
            : Padding(
                padding: const EdgeInsets.all(10),
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.35),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    widget.prefixIcon,
                    size: 18,
                    color: AppColors.primary,
                  ),
                ),
              ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border, width: 1.4),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border, width: 1.4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.border.withOpacity(0.6)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.error, width: 1.4),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
      ),
      buttonStyleData: ButtonStyleData(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      iconStyleData: IconStyleData(
        icon: Container(
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.primary,
          ),
        ),
        iconSize: 22,
      ),
      dropdownStyleData: DropdownStyleData(
        maxHeight: 320,
        offset: const Offset(0, -6),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 4),
      ),
      menuItemStyleData: MenuItemStyleData(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        selectedMenuItemBuilder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(0.25),
              borderRadius: BorderRadius.circular(10),
            ),
            margin: const EdgeInsets.symmetric(horizontal: 6),
            child: child,
          );
        },
      ),
      dropdownSearchData: DropdownSearchData<T>(
        searchController: _searchController,
        searchInnerWidgetHeight: 56,
        searchMatchFn: (item, searchValue) {
          return widget
              .itemLabel(item.value as T)
              .toLowerCase()
              .contains(searchValue.toLowerCase());
        },
        searchInnerWidget: Container(
          height: 56,
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: TextFormField(
            expands: true,
            maxLines: null,
            controller: _searchController,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              isDense: true,
              hintText: widget.searchHint,
              hintStyle: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppColors.primary,
                size: 20,
              ),
              filled: true,
              fillColor: AppColors.secondary.withOpacity(0.18),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ),
      onMenuStateChange: (isOpen) {
        if (!isOpen) _searchController.clear();
      },
    );
  }
}
