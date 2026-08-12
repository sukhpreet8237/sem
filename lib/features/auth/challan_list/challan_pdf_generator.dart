import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:sem_group_new/features/auth/challan_list/challan_model.dart';

// ── App teal palette (mirrors AppColors) ─────────────────────────────────────
const _kPrimary   = PdfColor.fromInt(0xFF0D9488);
const _kBg        = PdfColor.fromInt(0xFFF0FDFA);
const _kTextPri   = PdfColor.fromInt(0xFF134E4A);
const _kTextSec   = PdfColor.fromInt(0xFF64748B);
const _kBorder    = PdfColor.fromInt(0xFF99F6E4);

class ChallanPdfGenerator {

  // ── Static text ──────────────────────────────────────────────────────────────
  static const _outgoingSubject =
      'Permission for the carrying Exhibition Material to ';
  static const _outgoingFirstPara =
      'You are requested to permit the carrying used /Exhibition/Conference '
      'Material & Display such as for the Exhibition named ';
  static const _outgoingBody =
      'The material will be back after Exhibition is over and all these '
      'materials are ONLY for display basis, NOT FOR SALE & as such it does '
      'not attract sales tax, octroi duty or any such other applicable duty. '
      'Kindly permit this materials and oblige.';

  static const _incomingSubject =
      'Intimation for return of Exhibition Material after exhibition of ';
  static const _incomingFirstPara =
      'This is to inform you that the exhibition material, display items, '
      'and conference goods which were earlier transported for display purpose to';
  static const _incomingBody =
      'The inward movement of goods is only a return of the same material '
      'sent earlier for exhibition purposes. These goods were not sold, not '
      'transferred, and no supply has taken place during the exhibition all '
      'these materials are ONLY for display. Hence, this movement does not '
      'attract GST, in accordance with Rule 55 of the CGST Rules, 2017, and '
      'is being carried under Delivery Challan. We kindly request you to '
      'allow the inward movement of the above-mentioned goods.';

  // ── FIX 1: Safe filename — replace '/' with '-' ──────────────────────────────
  // "SEM/4/25-26" → "SEM-4-25-26"  so Android doesn't treat it as a path.
  static String safeFilename(ChallanModel challan, {required bool isIncoming}) {
    final safe = challan.documentNumber
        .replaceAll('/', '-')
        .replaceAll('\\', '-')
        .trim();
    final prefix = isIncoming ? 'Incoming' : 'Outgoing';
    return '${prefix}_$safe.pdf';
  }

  // ── Entry point ──────────────────────────────────────────────────────────────
  static Future<pw.Document> generate(
      ChallanModel challan, {
        required bool isIncoming,
      }) async {
    final pdf = pw.Document();

    // FIX 2: Use Unicode-capable Google Fonts via the printing package.
    // Helvetica has NO Unicode support → always use NotoSans or similar.
    final regularFont = await PdfGoogleFonts.notoSansRegular();
    final boldFont    = await PdfGoogleFonts.notoSansBold();
    final italicFont  = await PdfGoogleFonts.notoSansItalic();
    final fonts = _Fonts(regular: regularFont, bold: boldFont, italic: italicFont);

    // Load image assets
    final header = pw.MemoryImage(
      (await rootBundle.load('assets/images/sem_pdf_header.png'))
          .buffer.asUint8List(),
    );
    final signature = pw.MemoryImage(
      (await rootBundle.load('assets/images/pdf_signature.png'))
          .buffer.asUint8List(),
    );
    final footer = pw.MemoryImage(
      (await rootBundle.load('assets/images/footer_pdf.png'))
          .buffer.asUint8List(),
    );

    // Page 1 – letter
    pdf.addPage(_letterPage(
      challan: challan, isIncoming: isIncoming,
      header: header, signature: signature, footer: footer, fonts: fonts,
    ));

    // Page 2+ – item tables
    final chunks = _split(challan.items, 15);
    for (int i = 0; i < chunks.length; i++) {
      pdf.addPage(_itemPage(
        challan: challan, items: chunks[i],
        pageIndex: i, totalPages: chunks.length,
        header: header, signature: signature, footer: footer, fonts: fonts,
      ));
    }

    return pdf;
  }

  // ── Letter page ──────────────────────────────────────────────────────────────
  static pw.Page _letterPage({
    required ChallanModel challan,
    required bool isIncoming,
    required pw.MemoryImage header,
    required pw.MemoryImage signature,
    required pw.MemoryImage footer,
    required _Fonts fonts,
  }) {
    final subject   = isIncoming ? _incomingSubject   : _outgoingSubject;
    final firstPara = isIncoming ? _incomingFirstPara : _outgoingFirstPara;
    final bodyText  = isIncoming ? _incomingBody      : _outgoingBody;

    pw.TextStyle reg(double s) => pw.TextStyle(font: fonts.regular, fontSize: s, color: _kTextPri);
    pw.TextStyle bld(double s) => pw.TextStyle(font: fonts.bold,    fontSize: s, color: _kTextPri);
    pw.TextStyle wht(double s) => pw.TextStyle(font: fonts.bold,    fontSize: s, color: PdfColors.white);

    return pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(28),
      build: (_) => pw.Container(
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: _kBorder, width: 1.5),
        ),
        child: pw.Column(
          children: [

            // Teal header bar
            pw.Container(
              color: _kPrimary,
              padding: const pw.EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Image(header, height: 48),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        isIncoming ? 'INCOMING CHALLAN' : 'OUTGOING CHALLAN',
                        style: wht(11),
                      ),
                      pw.SizedBox(height: 2),
                      pw.Text(
                        challan.documentNumber,
                        style: pw.TextStyle(
                          font: fonts.regular, fontSize: 9,
                          color: PdfColor.fromInt(0xFFCCFBF1),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Body
            pw.Padding(
              padding: const pw.EdgeInsets.fromLTRB(26, 18, 26, 0),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [

                  pw.Align(
                    alignment: pw.Alignment.centerRight,
                    child: pw.Text('Date: ${challan.date}', style: bld(10)),
                  ),

                  pw.SizedBox(height: 16),

                  pw.Center(
                    child: pw.Container(
                      padding: const pw.EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                      decoration: pw.BoxDecoration(
                        color: _kBg,
                        border: pw.Border.all(color: _kBorder),
                      ),
                      child: pw.Text(
                        'TO WHOM IT MAY CONCERN',
                        style: pw.TextStyle(
                          font: fonts.bold, fontSize: 12, color: _kPrimary,
                          decoration: pw.TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),

                  pw.SizedBox(height: 16),

                  // Subject
                  pw.RichText(
                    text: pw.TextSpan(style: reg(10), children: [
                      pw.TextSpan(text: 'Subject: ', style: bld(10)),
                      pw.TextSpan(text: subject),
                      pw.TextSpan(text: challan.exhibitionName, style: bld(10)),
                    ]),
                  ),

                  pw.SizedBox(height: 12),
                  pw.Text('Respected Sir/Madam,', style: bld(11)),
                  pw.SizedBox(height: 10),

                  // First paragraph
                  pw.RichText(
                    text: pw.TextSpan(
                      style: pw.TextStyle(font: fonts.regular, fontSize: 10,
                          color: _kTextPri, height: 1.7),
                      children: [
                        pw.TextSpan(text: firstPara),
                        pw.TextSpan(text: challan.exhibitionName, style: bld(10)),
                        const pw.TextSpan(text: ', scheduled to be held '),
                        pw.TextSpan(text: challan.exhibitionVenue, style: bld(10)),
                        if (isIncoming)
                          const pw.TextSpan(
                              text: ' are now being returned back after completion of the exhibition'),
                        const pw.TextSpan(text: '.'),
                      ],
                    ),
                  ),

                  pw.SizedBox(height: 10),

                  pw.Text(bodyText,
                      style: pw.TextStyle(
                          font: fonts.regular, fontSize: 10,
                          color: _kTextSec, height: 1.7)),

                  pw.SizedBox(height: 16),

                  // Details box
                  pw.Container(
                    padding: const pw.EdgeInsets.all(12),
                    decoration: pw.BoxDecoration(
                      color: _kBg,
                      border: pw.Border.all(color: _kBorder),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        _detailRow('Exhibition',     challan.exhibitionName,  fonts),
                        _detailRow('Venue',          challan.exhibitionVenue, fonts),
                        _detailRow('Exhibition Date',
                            '${challan.exhibitionDate} to ${challan.exhibitionEndDate}', fonts),
                        _detailRow('GSTN Number',    challan.gstNumber,       fonts),
                        _detailRow('Vehicle No',     challan.vehicleNo,       fonts),
                        if (isIncoming && challan.returnAddress != null)
                          _detailRow('Return Address', challan.returnAddress!, fonts),
                      ],
                    ),
                  ),

                  pw.SizedBox(height: 26),
                  pw.Image(signature, height: 65),
                  pw.SizedBox(height: 4),
                  pw.Text('Thanks & Regards', style: reg(10)),
                ],
              ),
            ),

            pw.Spacer(),

            pw.Image(footer,
                width: PdfPageFormat.a4.availableWidth,
                height: 55, fit: pw.BoxFit.fill),
          ],
        ),
      ),
    );
  }

  // ── Item page ────────────────────────────────────────────────────────────────
  static pw.Page _itemPage({
    required ChallanModel challan,
    required List<ChallanItem> items,
    required int pageIndex,
    required int totalPages,
    required pw.MemoryImage header,
    required pw.MemoryImage signature,
    required pw.MemoryImage footer,
    required _Fonts fonts,
  }) {
    final isLast = pageIndex == totalPages - 1;

    pw.TextStyle reg(double s) => pw.TextStyle(font: fonts.regular, fontSize: s, color: _kTextPri);
    pw.TextStyle bld(double s) => pw.TextStyle(font: fonts.bold,    fontSize: s, color: _kTextPri);

    return pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(28),
      build: (_) => pw.Container(
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: _kBorder, width: 1.5),
        ),
        child: pw.Column(
          children: [

            // Teal header bar
            pw.Container(
              color: _kPrimary,
              padding: const pw.EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Image(header, height: 48),
                  pw.Text('DELIVERY CHALLAN',
                      style: pw.TextStyle(font: fonts.bold, fontSize: 11,
                          color: PdfColors.white, letterSpacing: 1.5)),
                ],
              ),
            ),

            pw.Padding(
              padding: const pw.EdgeInsets.fromLTRB(22, 14, 22, 0),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [

                  // Meta info box
                  pw.Container(
                    padding: const pw.EdgeInsets.all(10),
                    decoration: pw.BoxDecoration(
                      color: _kBg, border: pw.Border.all(color: _kBorder),
                    ),
                    child: pw.Column(
                      children: [
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('Document No: ${challan.documentNumber}', style: reg(9)),
                            pw.Text('Date: ${challan.date}', style: reg(9)),
                          ],
                        ),
                        pw.SizedBox(height: 5),
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('Exhibition: ${challan.exhibitionName}', style: reg(9)),
                            pw.Text('Date: ${challan.exhibitionDate}', style: reg(9)),
                          ],
                        ),
                        pw.SizedBox(height: 5),
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('GST: ${challan.gstNumber}', style: reg(9)),
                            pw.Text('Vehicle: ${challan.vehicleNo}', style: reg(9)),
                          ],
                        ),
                        pw.SizedBox(height: 5),
                        pw.Align(
                          alignment: pw.Alignment.centerLeft,
                          child: pw.Text('Venue: ${challan.exhibitionVenue}', style: bld(9)),
                        ),
                      ],
                    ),
                  ),

                  pw.SizedBox(height: 12),

                  // Items table
                  pw.Table(
                    border: pw.TableBorder.all(color: _kBorder, width: 0.8),
                    columnWidths: const {
                      0: pw.FixedColumnWidth(36),
                      1: pw.FlexColumnWidth(),
                      2: pw.FixedColumnWidth(52),
                    },
                    children: [
                      pw.TableRow(
                        decoration: const pw.BoxDecoration(color: _kPrimary),
                        children: [
                          _cell('S.No',      fonts, header: true),
                          _cell('Item Name', fonts, header: true),
                          _cell('Qty',       fonts, header: true, right: true),
                        ],
                      ),
                      ...items.asMap().entries.map((e) {
                        final serial = pageIndex * 15 + e.key + 1;
                        return pw.TableRow(
                          decoration: pw.BoxDecoration(
                            color: e.key % 2 == 0 ? _kBg : PdfColors.white,
                          ),
                          children: [
                            _cell('$serial',              fonts),
                            _cell(e.value.itemName,       fonts),
                            _cell('${e.value.quantity}',  fonts, right: true),
                          ],
                        );
                      }),
                    ],
                  ),

                  pw.SizedBox(height: 28),

                  if (isLast) ...[
                    pw.Image(signature, height: 65),
                    pw.SizedBox(height: 4),
                    pw.Text('Thanks & Regards', style: reg(10)),
                  ],
                ],
              ),
            ),

            pw.Spacer(),

            pw.Image(footer,
                width: PdfPageFormat.a4.availableWidth,
                height: 55, fit: pw.BoxFit.fill),
          ],
        ),
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────────

  static pw.Widget _detailRow(String label, String value, _Fonts fonts) =>
      pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 5),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.SizedBox(
              width: 108,
              child: pw.Text(label,
                  style: pw.TextStyle(font: fonts.bold, fontSize: 9, color: _kPrimary)),
            ),
            pw.Text(': ',
                style: pw.TextStyle(font: fonts.regular, fontSize: 9, color: _kTextSec)),
            pw.Expanded(
              child: pw.Text(value,
                  style: pw.TextStyle(font: fonts.regular, fontSize: 9, color: _kTextPri)),
            ),
          ],
        ),
      );

  static pw.Widget _cell(String text, _Fonts fonts,
      {bool header = false, bool right = false}) =>
      pw.Padding(
        padding: const pw.EdgeInsets.all(6),
        child: pw.Text(
          text,
          textAlign: right ? pw.TextAlign.right : pw.TextAlign.left,
          style: pw.TextStyle(
            font: header ? fonts.bold : fonts.regular,
            fontSize: 9,
            color: header ? PdfColors.white : _kTextPri,
          ),
        ),
      );

  static List<List<ChallanItem>> _split(List<ChallanItem> items, int size) {
    final chunks = <List<ChallanItem>>[];
    for (int i = 0; i < items.length; i += size) {
      chunks.add(items.sublist(i, (i + size).clamp(0, items.length)));
    }
    return chunks;
  }
}

class _Fonts {
  final pw.Font regular;
  final pw.Font bold;
  final pw.Font italic;
  const _Fonts({required this.regular, required this.bold, required this.italic});
}