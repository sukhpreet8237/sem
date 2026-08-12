import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sem_group_new/features/Quotation/quotation_model.dart';
import 'package:sem_group_new/features/Quotation/quotation_pdf_generator.dart';
import 'package:sem_group_new/features/auth/view/dashboard_screen.dart';

class _C {
  static const primary = Color(0xFF0D9488);
  static const background = Color(0xFFF0FDFA);
  static const textPrimary = Color(0xFF134E4A);
  static const textSec = Color(0xFF64748B);
  static const border = Color(0xFF99F6E4);
}

final _moneyFmt = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);

class QuotationPdfPreviewScreen extends StatefulWidget {
  final Quotation quotation;

  const QuotationPdfPreviewScreen({super.key, required this.quotation});

  @override
  State<QuotationPdfPreviewScreen> createState() => _QuotationPdfPreviewScreenState();
}

class _QuotationPdfPreviewScreenState extends State<QuotationPdfPreviewScreen> {
  bool _downloading = false;
  bool _sharing = false;
  bool _printing = false;

  Future<void> _download() async {
    setState(() => _downloading = true);
    try {
      final pdf = await QuotationPdfGenerator.generate(widget.quotation);
      await Printing.sharePdf(
        bytes: await pdf.save(),
        filename: QuotationPdfGenerator.safeFilename(widget.quotation),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Download failed: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _downloading = false);
    }
  }

  Future<void> _share() async {
    setState(() => _sharing = true);
    try {
      final pdf = await QuotationPdfGenerator.generate(widget.quotation);
      final directory = await getTemporaryDirectory();
      final path = '${directory.path}/${QuotationPdfGenerator.safeFilename(widget.quotation)}';
      final file = File(path);
      await file.writeAsBytes(await pdf.save());

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(path)],
          text: 'Quotation${widget.quotation.title.isEmpty ? '' : ' - ${widget.quotation.title}'}',
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Share failed: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  Future<void> _print() async {
    setState(() => _printing = true);
    try {
      final pdf = await QuotationPdfGenerator.generate(widget.quotation);
      await Printing.layoutPdf(onLayout: (_) => pdf.save());
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Print failed: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _printing = false);
    }
  }

  void _done() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final quotation = widget.quotation;
    return Scaffold(
      backgroundColor: _C.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: _C.primary,
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(quotation.title.isEmpty ? 'Quotation' : quotation.title,
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
            const Text('Quotation Preview', style: TextStyle(fontSize: 11, color: Colors.white70)),
          ],
        ),
        actions: [
          _AppBarBtn(icon: Icons.download_rounded, label: 'Save', loading: _downloading, onTap: _download),
          const SizedBox(width: 4),
          _AppBarBtn(icon: Icons.share_rounded, label: 'Share', loading: _sharing, onTap: _share),
          const SizedBox(width: 4),
          _AppBarBtn(icon: Icons.print_rounded, label: 'Print', loading: _printing, onTap: _print),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(18, 18, 18, 18 + MediaQuery.of(context).padding.bottom),
        child: Column(
          children: [
            _PreviewCard(
              title: 'Quotation Details',
              icon: Icons.description_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Row('Title', quotation.title),
                  _Row('Company Name', quotation.companyName),
                  _Row('Exhibition Name', quotation.exhibitionName),
                  _Row('Venue', quotation.venue),
                  _Row('Exhibition Date', quotation.exhibitionDate),
                  _Row('Dated', DateFormat('dd-MMM-yyyy').format(quotation.date)),
                  _Row('GST', '${quotation.gstPercent.toStringAsFixed(quotation.gstPercent % 1 == 0 ? 0 : 2)}%'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _PreviewCard(
              title: 'Items (${quotation.items.length})',
              icon: Icons.table_chart_outlined,
              child: Column(
                children: quotation.items.asMap().entries.map((e) => _ItemTile(index: e.key + 1, item: e.value)).toList(),
              ),
            ),
            const SizedBox(height: 14),
            _PreviewCard(
              title: 'Totals',
              icon: Icons.summarize_outlined,
              child: Column(
                children: [
                  _TotalRow('Subtotal', _moneyFmt.format(quotation.subtotal)),
                  _TotalRow('GST (${quotation.gstPercent.toStringAsFixed(quotation.gstPercent % 1 == 0 ? 0 : 2)}%)',
                      _moneyFmt.format(quotation.gstAmount)),
                  const Divider(color: _C.border, height: 20),
                  _TotalRow('Grand Total', _moneyFmt.format(quotation.grandTotal), bold: true),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _BigButton(icon: Icons.download_rounded, label: 'Download', loading: _downloading, onTap: _download),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _BigButton(
                      icon: Icons.share_rounded, label: 'Share', loading: _sharing, outlined: true, onTap: _share),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _BigButton(
                      icon: Icons.print_rounded, label: 'Print', loading: _printing, outlined: true, onTap: _print),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: _BigButton(icon: Icons.check_circle_outline, label: 'Done', loading: false, onTap: _done),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _ItemTile extends StatelessWidget {
  final int index;
  final QuotationItem item;
  const _ItemTile({required this.index, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: index.isOdd ? _C.background : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _C.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('$index. ${item.title}',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: _C.primary)),
              ),
              Text(item.size, style: const TextStyle(fontSize: 11, color: _C.textSec)),
              const SizedBox(width: 10),
              Text(_moneyFmt.format(item.cost),
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: _C.textPrimary)),
            ],
          ),
          if (item.description.isNotEmpty) const SizedBox(height: 6),
          ...item.description.map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  ', style: TextStyle(fontSize: 12, color: _C.textSec)),
                  Expanded(child: Text(line, style: const TextStyle(fontSize: 12, color: _C.textSec))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: _C.primary)),
          ),
          const Text(': ', style: TextStyle(fontSize: 12, color: _C.textSec)),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 12, color: _C.textPrimary))),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  const _TotalRow(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
                  fontSize: bold ? 15 : 13,
                  color: _C.textPrimary)),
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

class _PreviewCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  const _PreviewCard({required this.title, required this.icon, required this.child});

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

class _BigButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool loading;
  final bool outlined;
  final VoidCallback onTap;

  const _BigButton({
    required this.icon,
    required this.label,
    required this.loading,
    required this.onTap,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: outlined ? Colors.transparent : _C.primary,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: loading ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: outlined
              ? BoxDecoration(border: Border.all(color: _C.primary, width: 1.5), borderRadius: BorderRadius.circular(12))
              : null,
          child: loading
              ? Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: outlined ? _C.primary : Colors.white),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: outlined ? _C.primary : Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(label,
                        style: TextStyle(
                            color: outlined ? _C.primary : Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
                  ],
                ),
        ),
      ),
    );
  }
}

class _AppBarBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool loading;
  final VoidCallback onTap;
  const _AppBarBtn({required this.icon, required this.label, required this.loading, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: loading ? null : onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: loading
            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: Colors.white, size: 20),
                  Text(label, style: const TextStyle(color: Colors.white, fontSize: 9)),
                ],
              ),
      ),
    );
  }
}
