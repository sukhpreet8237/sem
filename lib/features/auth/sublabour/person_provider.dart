import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'person_model.dart';
import 'person_repository.dart';

final personProvider =
FutureProvider<List<Person>>(
      (ref) async {

    return PersonRepository().getPersons();
  },
);