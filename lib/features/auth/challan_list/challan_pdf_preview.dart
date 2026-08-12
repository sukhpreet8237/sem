import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import 'package:sem_group_new/features/auth/challan_list/challan_model.dart';
import 'package:sem_group_new/features/auth/challan_list/challan_pdf_generator.dart';

// ── AppColors (teal palette) ─────────────────────────────────────────────────
class _C {
  static const primary     = Color(0xFF0D9488);
  static const secondary   = Color(0xFF5EEAD4);
  static const background  = Color(0xFFF0FDFA);
  static const surface     = Colors.white;
  static const textPrimary = Color(0xFF134E4A);
  static const textSec     = Color(0xFF64748B);
  static const border      = Color(0xFF99F6E4);
}

class ChallanPdfPreviewScreen extends ConsumerStatefulWidget {
  final ChallanModel challan;
  final bool isIncoming;

  const ChallanPdfPreviewScreen({
    super.key,
    required this.challan,
    required this.isIncoming,
  });

  @override
  ConsumerState<ChallanPdfPreviewScreen> createState() =>
      _ChallanPdfPreviewScreenState();
}

class _ChallanPdfPreviewScreenState
    extends ConsumerState<ChallanPdfPreviewScreen> {

  bool _downloading = false;
  bool _printing    = false;

  // FIX: Use safeFilename so '/' in document number doesn't break Android paths
  Future<void> _download() async {
    setState(() => _downloading = true);
    try {
      final pdf = await ChallanPdfGenerator.generate(
        widget.challan, isIncoming: widget.isIncoming,
      );
      await Printing.sharePdf(
        bytes: await pdf.save(),
        filename: ChallanPdfGenerator.safeFilename(   // ← safe filename
          widget.challan, isIncoming: widget.isIncoming,
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Download failed: $e'),
              backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _downloading = false);
    }
  }

  Future<void> _print() async {
    setState(() => _printing = true);
    try {
      final pdf = await ChallanPdfGenerator.generate(
        widget.challan, isIncoming: widget.isIncoming,
      );
      await Printing.layoutPdf(onLayout: (_) => pdf.save());
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Print failed: $e'),
              backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _printing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: _C.primary,
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.challan.documentNumber,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 15)),
            Text(
              widget.isIncoming ? 'Incoming Challan' : 'Outgoing Challan',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          _AppBarBtn(
            icon: Icons.download_rounded,
            label: 'Save',
            loading: _downloading,
            onTap: _download,
          ),
          const SizedBox(width: 4),
          _AppBarBtn(
            icon: Icons.print_rounded,
            label: 'Print',
            loading: _printing,
            onTap: _print,
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: Column(
        children: [

          // ── Exhibition summary strip ──────────────────────────────────
          Container(
            color: _C.primary,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            child: Row(
              children: [
                _Chip(
                    icon: Icons.celebration_outlined,
                    text: widget.challan.exhibitionName),
                const SizedBox(width: 8),
                _Chip(
                    icon: Icons.inventory_2_outlined,
                    text: '${widget.challan.items.length} item type(s)'),
              ],
            ),
          ),

          // ── Scrollable content ────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(18, 18, 18, 18 + MediaQuery.of(context).padding.bottom),
              child: Column(
                children: [

                  // Letter card
                  _PreviewCard(
                    title: 'Challan Letter',
                    icon: Icons.description_outlined,
                    child: _LetterBody(
                      challan: widget.challan,
                      isIncoming: widget.isIncoming,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Items card
                  _PreviewCard(
                    title: 'Delivery Challan — Items',
                    icon: Icons.table_chart_outlined,
                    child: _ItemsTable(challan: widget.challan),
                  ),

                  const SizedBox(height: 24),

                  // Bottom action buttons
                  Row(
                    children: [
                      Expanded(
                        child: _BigButton(
                          icon: Icons.download_rounded,
                          label: 'Download PDF',
                          loading: _downloading,
                          onTap: _download,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _BigButton(
                          icon: Icons.print_rounded,
                          label: 'Print PDF',
                          loading: _printing,
                          outlined: true,
                          onTap: _print,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Letter preview body ───────────────────────────────────────────────────────
class _LetterBody extends StatelessWidget {
  final ChallanModel challan;
  final bool isIncoming;
  const _LetterBody({required this.challan, required this.isIncoming});

  @override
  Widget build(BuildContext context) {
    final subject = isIncoming
        ? 'Intimation for return of Exhibition Material after exhibition of ${challan.exhibitionName}'
        : 'Permission for the carrying Exhibition Material to ${challan.exhibitionName}';

    final firstPara = isIncoming
        ? 'This is to inform you that the exhibition material, display items, and conference goods which were earlier transported for display purpose to ${challan.exhibitionName}, scheduled to be held ${challan.exhibitionVenue} are now being returned back after completion of the exhibition.'
        : 'You are requested to permit the carrying used /Exhibition/Conference Material & Display such as for the Exhibition named ${challan.exhibitionName}, scheduled to be held ${challan.exhibitionVenue}.';

    final bodyText = isIncoming
        ? 'The inward movement of goods is only a return of the same material sent earlier for exhibition purposes. These goods were not sold, not transferred, and no supply has taken place during the exhibition. Hence, this movement does not attract GST, in accordance with Rule 55 of the CGST Rules, 2017.'
        : 'The material will be back after Exhibition is over and all these materials are ONLY for display basis, NOT FOR SALE & as such it does not attract sales tax, octroi duty or any other applicable duty. Kindly permit these materials and oblige.';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Row('Date',    challan.date),
        _divider(),
        _Row('Subject', subject),
        _divider(),
        const Text('Respected Sir/Madam,',
            style: TextStyle(fontWeight: FontWeight.w700,
                color: _C.primary, fontSize: 13)),
        const SizedBox(height: 10),
        Text(firstPara,
            style: const TextStyle(fontSize: 12.5, height: 1.7,
                color: _C.textPrimary)),
        const SizedBox(height: 8),
        Text(bodyText,
            style: const TextStyle(fontSize: 12, height: 1.7,
                color: _C.textSec)),
        _divider(),
        _Row('Exhibition', challan.exhibitionName),
        _Row('Venue',      challan.exhibitionVenue),
        _Row('Dates',
            '${challan.exhibitionDate} → ${challan.exhibitionEndDate}'),
        _Row('GST No',   challan.gstNumber),
        _Row('Vehicle',  challan.vehicleNo),
        if (isIncoming && challan.returnAddress != null)
          _Row('Return Address', challan.returnAddress!),
      ],
    );
  }

  Widget _divider() => const Padding(
    padding: EdgeInsets.symmetric(vertical: 10),
    child: Divider(color: _C.border, height: 1),
  );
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
            width: 96,
            child: Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12, color: _C.primary)),
          ),
          const Text(': ',
              style: TextStyle(fontSize: 12, color: _C.textSec)),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                    fontSize: 12, color: _C.textPrimary)),
          ),
        ],
      ),
    );
  }
}

// ── Items table ───────────────────────────────────────────────────────────────
class _ItemsTable extends StatelessWidget {
  final ChallanModel challan;
  const _ItemsTable({required this.challan});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: _C.primary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Row(
            children: [
              SizedBox(width: 36,
                  child: Text('S.No', style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w700,
                      fontSize: 12))),
              Expanded(child: Text('Item Name', style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w700,
                  fontSize: 12))),
              SizedBox(width: 50,
                  child: Text('Qty', textAlign: TextAlign.right,
                      style: TextStyle(color: Colors.white,
                          fontWeight: FontWeight.w700, fontSize: 12))),
            ],
          ),
        ),
        const SizedBox(height: 4),
        ...challan.items.asMap().entries.map((e) {
          final even = e.key % 2 == 0;
          return Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: even ? _C.background : Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 36,
                  child: Text('${e.key + 1}',
                      style: const TextStyle(
                          fontSize: 12, color: _C.textSec)),
                ),
                Expanded(
                  child: Text(e.value.itemName,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w500,
                          color: _C.textPrimary)),
                ),
                SizedBox(
                  width: 50,
                  child: Text('${e.value.quantity}',
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w700,
                          color: _C.primary)),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

// ── Shared sub-widgets ────────────────────────────────────────────────────────

class _PreviewCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  const _PreviewCard(
      {required this.title, required this.icon, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
        boxShadow: [
          BoxShadow(
              color: _C.primary.withOpacity(0.07),
              blurRadius: 14, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            decoration: const BoxDecoration(
              color: _C.background,
              borderRadius:
              BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Row(
              children: [
                Icon(icon, size: 17, color: _C.primary),
                const SizedBox(width: 8),
                Text(title,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w700,
                        color: _C.primary)),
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
              ? BoxDecoration(
            border: Border.all(color: _C.primary, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          )
              : null,
          child: loading
              ? Center(
            child: SizedBox(
              width: 20, height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: outlined ? _C.primary : Colors.white,
              ),
            ),
          )
              : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  color: outlined ? _C.primary : Colors.white,
                  size: 18),
              const SizedBox(width: 8),
              Text(label,
                  style: TextStyle(
                    color: outlined ? _C.primary : Colors.white,
                    fontWeight: FontWeight.w700, fontSize: 14,
                  )),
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
  const _AppBarBtn(
      {required this.icon, required this.label,
        required this.loading, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: loading ? null : onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: loading
            ? const SizedBox(
            width: 20, height: 20,
            child: CircularProgressIndicator(
                strokeWidth: 2, color: Colors.white))
            : Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            Text(label,
                style: const TextStyle(
                    color: Colors.white, fontSize: 9)),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Chip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.white),
          const SizedBox(width: 5),
          Text(text,
              style: const TextStyle(
                  color: Colors.white, fontSize: 11,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}