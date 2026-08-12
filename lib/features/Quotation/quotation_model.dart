import 'package:intl/intl.dart';

/// The boilerplate description lines reused across stall-fabrication
/// quotations — shown as pre-checked options in the item form so the user
/// isn't retyping them for every quotation.
const List<String> kDefaultQuotationDescriptionLines = [
  "Wooden Structure (as per design) (Elements as per attached sheet)",
  "Flooring (as per design) (Elements as per attached sheet)",
  "Furniture (as per design) (Elements as per attached sheet)",
  "Electrical fitting (Elements as per attached sheet)",
  "Graphics (as per design) (Elements as per attached sheet)",
  "Manpower (Elements as per attached sheet)",
  "Additional requirement (Elements as per attached sheet)",
  "Event (Elements as per attached sheet)",
  "Flower Decoration (Elements as per attached sheet)",
  "Designed Elements (Elements as per attached sheet)",
  "Transportation",
  "Dismantling",
];

class QuotationItem {
  final String title;
  final String size;
  final List<String> description;
  final double cost;

  const QuotationItem({
    required this.title,
    required this.size,
    required this.description,
    required this.cost,
  });

  factory QuotationItem.fromJson(Map<String, dynamic> json) {
    return QuotationItem(
      title: json['title']?.toString() ?? '',
      size: json['size']?.toString() ?? '',
      description: (json['description'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      cost: (json['cost'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'size': size,
        'description': description,
        'cost': cost,
      };
}

class Quotation {
  final String id;
  final String title;
  final String companyName;
  final String exhibitionName;
  final String venue;
  final String exhibitionDate;
  final DateTime date;
  final double gstPercent;
  final List<QuotationItem> items;

  const Quotation({
    this.id = '',
    required this.title,
    required this.companyName,
    required this.exhibitionName,
    required this.venue,
    required this.exhibitionDate,
    required this.date,
    required this.gstPercent,
    required this.items,
  });

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.cost);

  double get gstAmount => subtotal * gstPercent / 100;

  double get grandTotal => subtotal + gstAmount;

  Map<String, dynamic> toJson() => {
        'company_name': companyName,
        'exhibition_name': exhibitionName,
        'venue': venue,
        'exhibition_date': exhibitionDate,
        'date': DateFormat('yyyy-MM-dd').format(date),
        'gst_percent': gstPercent,
        'items': items.map((e) => e.toJson()).toList(),
      };

  factory Quotation.fromJson(Map<String, dynamic> json) {
    return Quotation(
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      companyName: json['company_name']?.toString() ?? '',
      exhibitionName: json['exhibition_name']?.toString() ?? '',
      venue: json['venue']?.toString() ?? '',
      exhibitionDate: json['exhibition_date']?.toString() ?? '',
      date: (DateTime.tryParse(json['date']?.toString() ?? '') ?? DateTime.now()).toLocal(),
      gstPercent: (json['gst_percent'] as num?)?.toDouble() ?? 0,
      items: (json['items'] as List<dynamic>? ?? [])
          .map((e) => QuotationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
