import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeModeProvider = StateProvider<bool>((ref) {
  return false; 
});

final isDarkModeProvider = Provider<bool>((ref) {
  return ref.watch(themeModeProvider);
});
