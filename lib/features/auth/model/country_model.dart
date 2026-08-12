class CountryModel {
  final String name;
  final String isoCode;

  CountryModel({required this.name, required this.isoCode});

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
        name: json['name'],
        isoCode: json['isoCode']
    );
  }
}
