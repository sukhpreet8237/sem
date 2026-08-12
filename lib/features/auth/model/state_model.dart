class StateModel {
  final String name;
  final String isoCode;

  StateModel({
    required this.name,
    required this.isoCode, required String countryCode
});

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
        name: json['name'],
        isoCode: json['isoCode'], countryCode: json['countryCode']
    );
  }
}
