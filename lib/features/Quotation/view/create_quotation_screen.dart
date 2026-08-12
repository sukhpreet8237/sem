import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/Quotation/quotation_model.dart';
import 'package:sem_group_new/features/Quotation/quotation_provider.dart';
import 'package:sem_group_new/features/Quotation/view/quotation_pdf_preview_screen.dart';

class _C {
  static const primary = Color(0xFF0D9488);
  static const background = Color(0xFFF0FDFA);
  static const textPrimary = Color(0xFF134E4A);
  static const textSec = Color(0xFF64748B);
  static const border = Color(0xFF99F6E4);
}

final _moneyFmt = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

class _ItemForm {
  final titleController = TextEditingController(text: 'Stall Fabrication');
  final sizeController = TextEditingController();
  final costController = TextEditingController();
  final Map<String, bool> checklist = {
    for (final line in kDefaultQuotationDescriptionLines) line: true,
  };
  final List<TextEditingController> customLines = [];

  _ItemForm();

  factory _ItemForm.fromItem(QuotationItem item) {
    final form = _ItemForm();
    form.titleController.text = item.title;
    form.sizeController.text = item.size;
    form.costController.text = item.cost % 1 == 0 ? item.cost.toStringAsFixed(0) : item.cost.toString();
    form.checklist.updateAll((key, value) => false);
    for (final line in item.description) {
      if (form.checklist.containsKey(line)) {
        form.checklist[line] = true;
      } else {
        form.customLines.add(TextEditingController(text: line));
      }
    }
    return form;
  }

  double get cost => double.tryParse(costController.text.trim()) ?? 0;

  List<String> get description => [
        for (final entry in checklist.entries)
          if (entry.value) entry.key,
        for (final c in customLines)
          if (c.text.trim().isNotEmpty) c.text.trim(),
      ];

  void dispose() {
    titleController.dispose();
    sizeController.dispose();
    costController.dispose();
    for (final c in customLines) {
      c.dispose();
    }
  }
}

class CreateQuotationScreen extends ConsumerStatefulWidget {
  final Quotation? existing;

  const CreateQuotationScreen({super.key, this.existing});

  @override
  ConsumerState<CreateQuotationScreen> createState() => _CreateQuotationScreenState();
}

class _CreateQuotationScreenState extends ConsumerState<CreateQuotationScreen> {
  final _formKey = GlobalKey<FormState>();

  late final _companyNameController = TextEditingController(text: widget.existing?.companyName ?? '');
  late final _exhibitionNameController = TextEditingController(text: widget.existing?.exhibitionName ?? '');
  late final _venueController = TextEditingController(text: widget.existing?.venue ?? '');
  late final _exhibitionDateController = TextEditingController(text: widget.existing?.exhibitionDate ?? '');
  late final _gstController = TextEditingController(
    text: widget.existing != null
        ? (widget.existing!.gstPercent % 1 == 0
            ? widget.existing!.gstPercent.toStringAsFixed(0)
            : widget.existing!.gstPercent.toString())
        : '18',
  );

  bool get _isEditing => widget.existing != null;

  late DateTime _selectedDate = widget.existing?.date ?? DateTime.now();
  late final List<_ItemForm> _items = widget.existing != null && widget.existing!.items.isNotEmpty
      ? widget.existing!.items.map((i) => _ItemForm.fromItem(i)).toList()
      : [_ItemForm()];

  @override
  void dispose() {
    _companyNameController.dispose();
    _exhibitionNameController.dispose();
    _venueController.dispose();
    _exhibitionDateController.dispose();
    _gstController.dispose();
    for (final item in _items) {
      item.dispose();
    }
    super.dispose();
  }

  double get _subtotal => _items.fold(0.0, (sum, item) => sum + item.cost);

  double get _gstPercent => double.tryParse(_gstController.text.trim()) ?? 0;

  double get _gstAmount => _subtotal * _gstPercent / 100;

  double get _grandTotal => _subtotal + _gstAmount;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _addItem() => setState(() => _items.add(_ItemForm()));

  void _removeItem(int index) {
    setState(() {
      _items[index].dispose();
      _items.removeAt(index);
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final validItems = _items.where((i) => i.titleController.text.trim().isNotEmpty && i.cost > 0).toList();
    if (validItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one item with a title and cost.'), backgroundColor: Colors.red),
      );
      return;
    }

    final companyName = _companyNameController.text.trim();
    final exhibitionName = _exhibitionNameController.text.trim();

    final quotation = Quotation(
      id: widget.existing?.id ?? '',
      title: [companyName, exhibitionName].where((s) => s.isNotEmpty).join(' - '),
      companyName: companyName,
      exhibitionName: exhibitionName,
      venue: _venueController.text.trim(),
      exhibitionDate: _exhibitionDateController.text.trim(),
      date: _selectedDate,
      gstPercent: _gstPercent,
      items: validItems
          .map((i) => QuotationItem(
                title: i.titleController.text.trim(),
                size: i.sizeController.text.trim(),
                description: i.description,
                cost: i.cost,
              ))
          .toList(),
    );

    final success = _isEditing
        ? await ref.read(quotationProvider.notifier).update(widget.existing!.id, quotation)
        : await ref.read(quotationProvider.notifier).submit(quotation);
    if (!mounted) return;

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => QuotationPdfPreviewScreen(quotation: quotation)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(quotationProvider).isLoading;

    return Scaffold(
      backgroundColor: _C.background,
      appBar: AppBar(
        backgroundColor: _C.primary,
        foregroundColor: Colors.white,
        title: Text(_isEditing ? 'Edit Quotation' : 'Create Quotation'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _SectionCard(
              title: 'Client Details',
              icon: Icons.description_outlined,
              child: Column(
                children: [
                  _textField(_companyNameController, 'Company Name', required: true),
                  const SizedBox(height: 12),
                  _textField(_exhibitionNameController, 'Exhibition Name', required: true),
                  const SizedBox(height: 12),
                  _textField(_venueController, 'Venue', required: true),
                  const SizedBox(height: 12),
                  _textField(_exhibitionDateController, 'Exhibition Date', hint: 'e.g. 14 to 17 July', required: true),
                  const SizedBox(height: 12),
                  InkWell(
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Dated',
                        border: OutlineInputBorder(),
                        suffixIcon: Icon(Icons.calendar_today_outlined, size: 18),
                      ),
                      child: Text(DateFormat('dd-MMM-yyyy').format(_selectedDate)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _textField(_gstController, 'GST %', keyboardType: TextInputType.number, required: true),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Items', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _C.textPrimary)),
                TextButton.icon(
                  onPressed: _addItem,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add Item'),
                ),
              ],
            ),
            for (int i = 0; i < _items.length; i++)
              _ItemCard(
                index: i,
                item: _items[i],
                canRemove: _items.length > 1,
                onRemove: () => _removeItem(i),
                onChanged: () => setState(() {}),
              ),
            const SizedBox(height: 8),
            _SectionCard(
              title: 'Totals',
              icon: Icons.summarize_outlined,
              child: Column(
                children: [
                  _totalRow('Subtotal', _moneyFmt.format(_subtotal)),
                  _totalRow('GST (${_gstPercent.toStringAsFixed(_gstPercent % 1 == 0 ? 0 : 2)}%)',
                      _moneyFmt.format(_gstAmount)),
                  const Divider(color: _C.border, height: 20),
                  _totalRow('Grand Total', _moneyFmt.format(_grandTotal), bold: true),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _C.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : Text(_isEditing ? 'Update & Generate PDF' : 'Save & Generate PDF',
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    String? hint,
    bool required = false,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(labelText: label, hintText: hint, border: const OutlineInputBorder()),
      validator: required
          ? (v) => (v == null || v.trim().isEmpty) ? '$label is required' : null
          : null,
    );
  }

  Widget _totalRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.w800 : FontWeight.w500, fontSize: bold ? 15 : 13, color: _C.textPrimary)),
          Text(value,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                  fontSize: bold ? 15 : 13,
                  color: bold ? _C.primary : _C.textPrimary)),
        ],
      ),
    );
  }
}

class _ItemCard extends StatefulWidget {
  final int index;
  final _ItemForm item;
  final bool canRemove;
  final VoidCallback onRemove;
  final VoidCallback onChanged;

  const _ItemCard({
    required this.index,
    required this.item,
    required this.canRemove,
    required this.onRemove,
    required this.onChanged,
  });

  @override
  State<_ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<_ItemCard> {
  void _addCustomLine() {
    setState(() => widget.item.customLines.add(TextEditingController()));
  }

  void _removeCustomLine(int i) {
    setState(() {
      widget.item.customLines[i].dispose();
      widget.item.customLines.removeAt(i);
    });
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              color: _C.background,
              borderRadius: BorderRadius.vertical(top: Radius.circular(13)),
            ),
            child: Row(
              children: [
                Text('Item ${widget.index + 1}',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: _C.primary)),
                const Spacer(),
                if (widget.canRemove)
                  IconButton(
                    icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
                    onPressed: widget.onRemove,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: item.titleController,
                  decoration: const InputDecoration(labelText: 'Item Title', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: item.sizeController,
                        decoration: const InputDecoration(
                            labelText: 'Size', hintText: 'e.g. 4x8 sqmtr (2 side open)', border: OutlineInputBorder()),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: item.costController,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => widget.onChanged(),
                        decoration: const InputDecoration(labelText: 'Cost (₹)', border: OutlineInputBorder()),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Include (Description)',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5, color: _C.textSec)),
                ...kDefaultQuotationDescriptionLines.map(
                  (line) => CheckboxListTile(
                    value: item.checklist[line],
                    onChanged: (v) => setState(() => item.checklist[line] = v ?? false),
                    title: Text(line, style: const TextStyle(fontSize: 12.5)),
                    dense: true,
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    activeColor: _C.primary,
                  ),
                ),
                for (int i = 0; i < item.customLines.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: item.customLines[i],
                            decoration: const InputDecoration(
                                labelText: 'Custom line', border: OutlineInputBorder(), isDense: true),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18, color: Colors.red),
                          onPressed: () => _removeCustomLine(i),
                        ),
                      ],
                    ),
                  ),
                TextButton.icon(
                  onPressed: _addCustomLine,
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Add custom line'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  const _SectionCard({required this.title, required this.icon, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
        boxShadow: [BoxShadow(color: _C.primary.withOpacity(0.07), blurRadius: 14, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            decoration: const BoxDecoration(
              color: _C.background,
              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Row(
              children: [
                Icon(icon, size: 17, color: _C.primary),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _C.primary)),
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.all(16), child: child),
        ],
      ),
    );
  }
}
