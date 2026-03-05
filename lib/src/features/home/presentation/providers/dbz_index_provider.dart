import 'package:flutter_riverpod/flutter_riverpod.dart';

class DbzIndexNotifier extends Notifier<int> {
  
  @override
  int build() => 0;

  void changeIndex(int index) => state = index;
  void resetIndex() => state = 0;
  void dispose() {
    resetIndex();
  }

 
} 
final dbzIndexProvider = NotifierProvider<DbzIndexNotifier, int>(
    DbzIndexNotifier.new,
  );
