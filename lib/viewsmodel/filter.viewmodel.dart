import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test/utils/db.dart';

class FilterProvider extends StateNotifier {
  FilterProvider(super.state);
}

var filterServiceProvider = StateNotifierProvider<FilterProvider, dynamic>((
  ref,
) {
  return FilterProvider(ref);
});

class Filter {
  static List selected = [];
  static StateProvider<List> filteredListProvider = StateProvider((ref) => []);
  static List filteredList = [];

  static List fetchCat(ref) {
    List filtered = [];
    List filteredResult = [];

    filtered =
        productDB
            .map(
              (element) =>
                  element['products'].map((ele) => ele['category']).toList(),
            )
            .toList();
    for (var element in filtered) {
      for (var e in element) {
        filteredResult.contains(e) ? null : filteredResult.add(e);
      }
    }
    return filteredResult;
  }

  static List fetchBrand(ref) {
    List filtered = [];
    List filteredResult = [];

    filtered =
        productDB
            .map(
              (element) =>
                  element['products'].map((ele) => ele['brands']).toList(),
            )
            .toList();
    for (var element in filtered) {
      for (var e in element) {
        filteredResult.contains(e) ? null : filteredResult.add(e);
      }
    }
    return filteredResult;
  }

  static Map<String, dynamic> applyFilter(
    ref,
    List<Map<String, dynamic>> rawData,
    List filters,
  ) {
    List<Map<String, dynamic>> cleanData = [];
    for (var element in rawData) {
      if (filters.contains(element['category']) ||
          filters.contains(element['brands'])) {
        cleanData.add(element);
      }
    }
    filteredList.isEmpty ? filteredList = filters : null;
    return cleanData.isNotEmpty
        ? {"data": cleanData, "filters": filters}
        : {"data": <Map<String, dynamic>>[], "filters": filteredList};
  }
}
