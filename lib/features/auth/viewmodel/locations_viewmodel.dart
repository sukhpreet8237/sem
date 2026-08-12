 import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/city_model.dart';
import 'package:sem_group_new/features/auth/model/country_model.dart';
import 'package:sem_group_new/features/auth/model/state_model.dart';
import 'package:sem_group_new/features/auth/repository/location_repository.dart';

final locationRepoProvider = Provider((ref) {
   return LocationRepository();
 });

final countriesProvider = FutureProvider<List<CountryModel>>((ref) {
  return ref.read(locationRepoProvider).getCountries();

});

 final statesProvider =
 FutureProvider.family<List<StateModel>, String>((ref, countryCode) {
   return ref.read(locationRepoProvider).getStates(countryCode);
 });

 final citiesProvider =
 FutureProvider.family<List<CityModel>, String>((ref, key) {
   final parts = key.split("|");
   final countryCode = parts[0];
   final stateCode = parts[1];

   return ref.read(locationRepoProvider)
       .getCities(countryCode, stateCode);
 });
//


