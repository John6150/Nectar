import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

int menuIndex = 0;
// StateProvider<int>  counterProvider = StateProvider((ref) => 0);
TextEditingController prodUnit = TextEditingController(text: '1');
TextEditingController searchController = TextEditingController();
StateProvider<int> counterProvider = StateProvider((ref) => 1);
StateProvider<bool> favouriteProvider = StateProvider((ref) => false);
StateProvider<List> cartProductProvider = StateProvider((ref) => []);
StateProvider<double> cartPriceProvider = StateProvider((ref) => 0.0);

