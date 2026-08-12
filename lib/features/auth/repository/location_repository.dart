 import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/city_model.dart';
import 'package:sem_group_new/features/auth/model/country_model.dart';
import 'package:sem_group_new/features/auth/model/state_model.dart';

class LocationRepository {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: "https://api.semgroup.in"),
  );

  Future<List<CountryModel>> getCountries() async {
    final res = await _dio.get("/location/countries");
    return (res.data as List).map((e) => CountryModel.fromJson(e)).toList();
  }


 Future<List<StateModel>> getStates(String countryCode) async {
  final res = await _dio.get("/location/states/$countryCode");
  return (res.data as List).map((e) => StateModel.fromJson(e)).toList();
 }

  Future<List<CityModel>> getCities(
      String countryCode,
      String stateCode,
      ) async {
    debugPrint("🌍 CITY API: /location/cities/$countryCode/$stateCode");

    final res = await _dio.get(
      "/location/cities/$countryCode/$stateCode",
    );

    return (res.data as List)
        .map((e) => CityModel.fromJson(e))
        .toList();
  }

}
