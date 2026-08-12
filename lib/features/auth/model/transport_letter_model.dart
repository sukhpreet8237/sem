  // class TransportLetterModel {
  //   final String ExhibitionName;
  //   final String Venue;
  //   final String ExhibitionDate;
  //   final String gstNumber;
  //   final String vehicleNo;
  //   final String documnetNo;
  //   final String issuedDate;
  //
  //   TransportLetterModel({
  //     required this.ExhibitionName,
  //     required this.Venue,
  //     required this.ExhibitionDate,
  //     required this.gstNumber,
  //     required this.vehicleNo,
  //     required this.documnetNo,
  //     required this.issuedDate
  // });
  //
  // }
  //
  //


  class TransportLetterModel {
    final String ExhibitionName;
    final String Venue;
    final String ReturnVenue;
    final String ExhibitionDate;
    final String ExhibitionEndDate;
    final String ExhibitionEndingDate;
    final String gstNumber;
    final String vehicleNo;
    final String documnetNo;
    final String issuedDate;
    final List<TransportItem> items;

    TransportLetterModel({
      required this.ExhibitionName,
      required this.Venue,
      required this.ReturnVenue,
      required this.ExhibitionDate,
      required this.ExhibitionEndDate,
      required this.ExhibitionEndingDate,
      required this.gstNumber,
      required this.vehicleNo,
      required this.documnetNo,
      required this.issuedDate,
      required this.items,
    });

    // factory TransportLetterModel.fromApi(Map<String, dynamic> json) {
    //   return TransportLetterModel(
    //     ExhibitionName: json['exhibition_name'],
    //     Venue: json['exhibition_venue'],
    //     ExhibitionDate: json['exhibition_date'],
    //     ExhibitionEndDate: json['exhibition_ending'],
    //     gstNumber: json['gst_number'],
    //     vehicleNo: json['vehicle_no'],
    //     documnetNo: json['document_number'],
    //     issuedDate: json['date'].toString().split('T').first,
    //     items: (json['items'] as List)
    //         .map((e) => TransportItem.fromApi(e))
    //         .toList(),
    //   );
    // }

    factory TransportLetterModel.fromApi(Map<String, dynamic> json) {
      return TransportLetterModel(
        ExhibitionName: json['exhibition_name']   ?? '',
        Venue:          json['exhibition_venue']  ?? '',
        ReturnVenue:          json['return_address']  ?? '',
        ExhibitionDate:      _parseDate(json['exhibition_date']),
        ExhibitionEndDate:   _parseDate(json['exhibition_ending']),      // incoming
        ExhibitionEndingDate: _parseDate(json['exhibition_endingdate']),

        // ExhibitionDate: json['exhibition_date']   ?? '',
        // ExhibitionEndDate: json['exhibition_ending'] ?? '',
        // ExhibitionEndingDate: json['exhibition_endingdate'] ?? '',
        gstNumber:      json['gst_number']        ?? '',
        vehicleNo:      json['vehicle_no']        ?? '',
        documnetNo:     json['document_number']   ?? '',
        issuedDate: _parseDate(json['date']),
        // issuedDate:     (json['date'] ?? '').toString().split('T').first,
        items: (json['items'] as List? ?? [])
            .map((e) => TransportItem.fromApi(e))
            .toList(),
      );
    }

    static String _parseDate(dynamic raw) {
      if (raw == null || raw.toString().isEmpty) return '';
      try {
        final dt = DateTime.parse(raw.toString()).toLocal();
        final day   = dt.day.toString().padLeft(2, '0');
        final month = dt.month.toString().padLeft(2, '0');
        final year  = dt.year.toString();
        return '$day-$month-$year';
      } catch (_) {
        return raw.toString().split('T').first;
      }
    }

  }

  class TransportItem {
    final String name;
    final int quantity;

    TransportItem({
      required this.name,
      required this.quantity,
    });

    factory TransportItem.fromApi(Map<String, dynamic> json) {
      return TransportItem(
        name:     json['item_name'] ?? '',
        quantity: json['quantity']  ?? 0,
      );
    }

    // factory TransportItem.fromApi(Map<String, dynamic> json) {
    //   return TransportItem(
    //     name: json['item_name'],
    //     quantity: json['quantity'],
    //   );
    // }
  }
