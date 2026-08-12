  class Vendor {
    final String id;
    final String vendorName;
    final String organizer;
    final String category;
    final String phoneNo;
    final String email;
    final String country;
    final String state;
    final String city;
    final String zipCode;
    final String address;

    Vendor({
      required this.id,
      required this.vendorName,
      required this.organizer,
      required this.category,
      required this.phoneNo,
      required this.email,
      required this.country,
      required this.state,
      required this.city,
      required this.zipCode,
      required this.address,

  });

    factory Vendor.fromJson(Map<String, dynamic> json) {
      String safe(dynamic value) =>
          value?.toString().trim() ?? '';

      return Vendor(
        id: safe(json['_id']),
        vendorName: safe(json['vendorName']),
        organizer: safe(json['organizer']),
        category: safe(json['category']),
        phoneNo: safe(json['phoneNo']),
        email: safe(json['email']),
        country: safe(json['country']),
        state: safe(json['state']),
        city: safe(json['city']),
        zipCode: safe(json['zipCode']),
        address: safe(json['address']),
      );
    }
  }