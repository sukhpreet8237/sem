import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/viewmodel/search_viewmodel.dart';
import 'package:sem_group_new/network/api_endpoints.dart';
import 'package:sem_group_new/features/Quotation/quotation_list_provider.dart';
import 'package:sem_group_new/features/Quotation/quotation_model.dart';
import 'package:sem_group_new/features/Quotation/view/create_quotation_screen.dart';
import 'package:sem_group_new/features/Quotation/view/quotation_pdf_preview_screen.dart';

class _C {
  static const primary = Color(0xFF0D9488);
  static const background = Color(0xFFF0FDFA);
  static const textPrimary = Color(0xFF134E4A);
  static const textSec = Color(0xFF64748B);
  static const border = Color(0xFF99F6E4);
}

final _moneyFmt = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
final _dateFmt = DateFormat('dd-MMM-yyyy');

class QuotationListScreen extends ConsumerStatefulWidget {
  const QuotationListScreen({super.key});

  @override
  ConsumerState<QuotationListScreen> createState() => _QuotationListScreenState();
}

class _QuotationListScreenState extends ConsumerState<QuotationListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(quotationListProvider.notifier).load());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openCreate() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateQuotationScreen()),
    );
    ref.read(quotationListProvider.notifier).load();
  }

  Future<void> _openEdit(Quotation quotation) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CreateQuotationScreen(existing: quotation)),
    );
    ref.read(quotationListProvider.notifier).load();
  }

  Future<void> _delete(Quotation quotation) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Quotation'),
        content: Text(
          'Are you sure you want to delete "${quotation.title.isEmpty ? 'this quotation' : quotation.title}"?',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm != true) return;
    await ref.read(quotationListProvider.notifier).delete(quotation.id);
  }

  @override
  Widget build(BuildContext context) {
    final quotations = ref.watch(quotationListProvider);
    final searchState = ref.watch(searchProvider);
    final isSearching = _searchController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: _C.background,
      appBar: AppBar(
        backgroundColor: _C.primary,
        foregroundColor: Colors.white,
        title: const Text('Quotations'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                if (value.trim().isEmpty) {
                  ref.read(searchProvider.notifier).clear();
                  setState(() {});
                  return;
                }
                setState(() {});
                ref.read(searchProvider.notifier).search(
                      endpoint: ApiEndpoints.searchQuotation,
                      keyword: value,
                    );
              },
              decoration: InputDecoration(
                hintText: 'Search quotations',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: _C.border),
                ),
              ),
            ),
          ),
          Expanded(
            child: isSearching
                ? searchState.when(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(child: Text(e.toString())),
                    data: (data) {
                      if (data.isEmpty) {
                        return const Center(child: Text('No quotations found'));
                      }
                      final result =
                          data.map((e) => Quotation.fromJson(e as Map<String, dynamic>)).toList();
                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        itemCount: result.length,
                        itemBuilder: (_, i) => _QuotationCard(
                          quotation: result[i],
                          onTap: () => _openPreview(result[i]),
                          onEdit: () => _openEdit(result[i]),
                          onDelete: () => _delete(result[i]),
                        ),
                      );
                    },
                  )
                : RefreshIndicator(
                    onRefresh: () => ref.read(quotationListProvider.notifier).load(),
                    child: quotations.isEmpty
                        ? ListView(
                            children: const [
                              SizedBox(height: 120),
                              Center(child: Text('No quotations yet')),
                            ],
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            itemCount: quotations.length,
                            itemBuilder: (_, i) => _QuotationCard(
                              quotation: quotations[i],
                              onTap: () => _openPreview(quotations[i]),
                              onEdit: () => _openEdit(quotations[i]),
                              onDelete: () => _delete(quotations[i]),
                            ),
                          ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreate,
        backgroundColor: _C.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New Quotation'),
      ),
    );
  }

  void _openPreview(Quotation quotation) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => QuotationPdfPreviewScreen(quotation: quotation)),
    );
  }
}

class _QuotationCard extends StatelessWidget {
  final Quotation quotation;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _QuotationCard({
    required this.quotation,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quotation.title.isEmpty ? 'Untitled' : quotation.title,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: _C.primary),
                    ),
                    const SizedBox(height: 4),
                    Text(quotation.companyName, style: const TextStyle(fontSize: 13, color: _C.textPrimary)),
                    if (quotation.exhibitionName.isNotEmpty)
                      Text(quotation.exhibitionName, style: const TextStyle(fontSize: 12, color: _C.textSec)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(_dateFmt.format(quotation.date), style: const TextStyle(fontSize: 11, color: _C.textSec)),
                        const SizedBox(width: 10),
                        Text(
                          _moneyFmt.format(quotation.grandTotal),
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _C.textPrimary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert, color: _C.textSec),
                onSelected: (value) {
                  if (value == 'edit') onEdit();
                  if (value == 'delete') onDelete();
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(value: 'delete', child: Text('Delete')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
