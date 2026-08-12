import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:sem_group_new/features/Quotation/quotation_model.dart';

const _kBorder = PdfColor.fromInt(0xFF000000);

final _dateFmt = DateFormat('dd-MMM-yyyy');

// ── Static issuer boilerplate (same on every quotation) ─────────────────────
class _BoilerLine {
  final String text;
  final bool bold;
  const _BoilerLine(this.text, {this.bold = false});
}

const _boilerplate = [
  _BoilerLine('50% Advance required to start the work and balance should be paid on the day of event.'),
  _BoilerLine(
      'Any type of charges like electricity charges or any other type of charges which are levied by organizer is not included above, it will be paid by exhibitors.'),
  _BoilerLine(
      'All items provided are on rental basis, all items belong to Sportz Entertainment Media, when the event is over all items will be repossessed.'),
  _BoilerLine('If any additional Item required, cost needs to pay in cash at time of delivery.'),
  _BoilerLine('Payment Should be made in favor of Sportz Entertainment Media'),
  _BoilerLine('TDS 1% should be deducted'),
  _BoilerLine('PAN No. CAQPK9502D'),
  _BoilerLine('GST IN : 03CAQPK9502D1ZU'),
  _BoilerLine('Bank details:', bold: true),
  _BoilerLine('Name: Sportz Entertainment Media', bold: true),
  _BoilerLine('Account Number: 030400000163', bold: true),
  _BoilerLine('IFSC Code: CLBL0000030', bold: true),
  _BoilerLine('Branch: Capital Small Finance Bank LTD. Gurdev Nagar, Ferozepur Road, Ludhiana- 141001', bold: true),
];

const _closingNote =
    'We trust that you will find our quote satisfactory and look forward to working with us, Please feel '
    'free to contact us in case of any clarifications required.';

class QuotationPdfGenerator {
  static String safeFilename(Quotation quotation) {
    final safe = quotation.title.replaceAll('/', '-').replaceAll('\\', '-').trim();
    return 'Quotation_${safe.isEmpty ? 'Untitled' : safe}.pdf';
  }

  static String _money(double v) =>
      '${v % 1 == 0 ? v.toStringAsFixed(0) : v.toStringAsFixed(2)}/-';

  static String _num(double v) => v % 1 == 0 ? v.toStringAsFixed(0) : v.toStringAsFixed(2);

  static Future<pw.Document> generate(Quotation quotation) async {
    final pdf = pw.Document();

    final regularFont = await PdfGoogleFonts.notoSansRegular();
    final boldFont = await PdfGoogleFonts.notoSansBold();
    final fonts = _Fonts(regular: regularFont, bold: boldFont);

    final header = pw.MemoryImage(
      (await rootBundle.load('assets/images/sem_pdf_header.png')).buffer.asUint8List(),
    );
    final footer = pw.MemoryImage(
      (await rootBundle.load('assets/images/footer_pdf.png')).buffer.asUint8List(),
    );

    pw.TextStyle reg(double s) => pw.TextStyle(font: fonts.regular, fontSize: s, color: PdfColors.black);
    pw.TextStyle bld(double s) => pw.TextStyle(font: fonts.bold, fontSize: s, color: PdfColors.black);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(32, 24, 32, 0),
        footer: (context) => pw.Padding(
          padding: const pw.EdgeInsets.only(top: 10, bottom: 10),
          child: pw.Image(footer, width: PdfPageFormat.a4.availableWidth, height: 42, fit: pw.BoxFit.fill),
        ),
        build: (context) => [
          pw.Image(header, height: 55),
          pw.SizedBox(height: 14),

          // Company / exhibition / date block
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                flex: 3,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    _label('Company Name : ', quotation.companyName, fonts),
                    pw.SizedBox(height: 3),
                    _label('Exhibition Name : ', quotation.exhibitionName, fonts),
                  ],
                ),
              ),
              pw.Expanded(
                flex: 2,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    _label('Date: ', _dateFmt.format(quotation.date), fonts),
                    pw.SizedBox(height: 3),
                    _label('Exhibition Date: ', quotation.exhibitionDate, fonts),
                  ],
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 10),
          _label('Venue: ', quotation.venue, fonts),
          pw.SizedBox(height: 10),
          pw.Text('As per your requirement we would like to quote:', style: reg(10)),
          pw.SizedBox(height: 10),

          // Items + totals table
          pw.Table(
            border: pw.TableBorder.all(color: _kBorder, width: 0.8),
            columnWidths: const {0: pw.FlexColumnWidth(4), 1: pw.FlexColumnWidth(1)},
            defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,
            children: [
              pw.TableRow(children: [
                _cell(pw.Center(child: pw.Text('ITEM', style: bld(10)))),
                _cell(pw.Center(child: pw.Text('COST', style: bld(10)))),
              ]),
              for (final item in quotation.items)
                pw.TableRow(children: [
                  _cell(_itemContent(item, fonts)),
                  _cell(pw.Text(_money(item.cost), style: reg(9.5))),
                ]),
              pw.TableRow(children: [
                _cell(pw.Text('GST @ ${_num(quotation.gstPercent)}%', style: bld(10))),
                _cell(pw.Text(_money(quotation.gstAmount), style: bld(10))),
              ]),
              pw.TableRow(children: [
                _cell(pw.Text('Total', style: bld(10))),
                _cell(pw.Text(_money(quotation.grandTotal), style: bld(10))),
              ]),
            ],
          ),

          pw.SizedBox(height: 14),

          for (final line in _boilerplate)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 3),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('•  ', style: reg(9.5)),
                  pw.Expanded(
                    child: pw.Text(line.text, style: line.bold ? bld(9.5) : reg(9.5)),
                  ),
                ],
              ),
            ),

          pw.SizedBox(height: 10),
          pw.Text(_closingNote, style: reg(9.5)),
          pw.SizedBox(height: 16),
        ],
      ),
    );

    return pdf;
  }

  static pw.Widget _itemContent(QuotationItem item, _Fonts fonts) {
    pw.TextStyle reg(double s) => pw.TextStyle(font: fonts.regular, fontSize: s, color: PdfColors.black);
    pw.TextStyle bld(double s) => pw.TextStyle(font: fonts.bold, fontSize: s, color: PdfColors.black);

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(item.title, style: bld(10)),
        if (item.size.trim().isNotEmpty) ...[
          pw.SizedBox(height: 2),
          pw.Text('Area: ${item.size}', style: bld(9.5)),
        ],
        if (item.description.isNotEmpty) ...[
          pw.SizedBox(height: 2),
          pw.Text('Include:', style: reg(9.5)),
          for (final line in item.description)
            pw.Padding(
              padding: const pw.EdgeInsets.only(left: 4, top: 1),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('•  ', style: reg(9)),
                  pw.Expanded(child: pw.Text(line, style: reg(9))),
                ],
              ),
            ),
        ],
      ],
    );
  }

  static pw.Widget _cell(pw.Widget child) => pw.Padding(
        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: child,
      );

  static pw.Widget _label(String label, String value, _Fonts fonts) => pw.RichText(
        text: pw.TextSpan(children: [
          pw.TextSpan(text: label, style: pw.TextStyle(font: fonts.bold, fontSize: 10, color: PdfColors.black)),
          pw.TextSpan(text: value, style: pw.TextStyle(font: fonts.regular, fontSize: 10, color: PdfColors.black)),
        ]),
      );
}

class _Fonts {
  final pw.Font regular;
  final pw.Font bold;
  const _Fonts({required this.regular, required this.bold});
}
