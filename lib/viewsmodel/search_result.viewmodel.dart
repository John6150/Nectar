import 'package:test/utils/db.dart';

class Search {
  static List<Map<String, dynamic>> searchResult(key) {
    List<Map<String, dynamic>> result = [];

    for (var e in productDB) {
      for (var element in e['products']) {
        if (element['name']
            .toString()
            .toLowerCase()
            .split(" ")
            .contains(key.toString().toLowerCase())) {
          result.add(element);
        }
      }
    }

    return result;
  }
}
