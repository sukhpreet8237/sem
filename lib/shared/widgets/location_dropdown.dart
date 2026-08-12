import 'package:flutter/material.dart';

class SearchableSheetDropdown<T> extends StatelessWidget {
  final String label;
  final T? value;
  final List<T> items;
  final String Function(T) labelBuilder;
  final void Function(T) onSelected;

  const SearchableSheetDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.labelBuilder,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            )),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () => _openSheet(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.teal, width: 1),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value == null
                        ? "Select $label"
                        : labelBuilder(value as T),
                    style: TextStyle(
                      color:
                      value == null ? Colors.grey : Colors.black,
                    ),
                  ),
                ),
                const Icon(
                  Icons.expand_more_rounded,
                  size: 26,
                  color: Colors.teal,
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _openSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _BottomSheetContent<T>(
        items: items,
        labelBuilder: labelBuilder,
        onSelected: onSelected,
      ),
    );
  }
}


class _BottomSheetContent<T> extends StatefulWidget {
  final List<T> items;
  final String Function(T) labelBuilder;
  final void Function(T) onSelected;

  const _BottomSheetContent({
    required this.items,
    required this.labelBuilder,
    required this.onSelected,
  });

  @override
  State<_BottomSheetContent<T>> createState() =>
      _BottomSheetContentState<T>();
}

class _BottomSheetContentState<T>
    extends State<_BottomSheetContent<T>> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    final filtered = widget.items
        .where((e) =>
        widget.labelBuilder(e).toLowerCase().contains(query.toLowerCase()))
        .toList();

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6, // ✅ not full screen
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final item = filtered[i];
                return ListTile(
                  title: Text(widget.labelBuilder(item)),
                  onTap: () {
                    widget.onSelected(item);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
