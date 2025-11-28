import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  CounterCubit() : super(1); // nilai awal 1

  void add(int value) => emit(state + value);
  void subtract(int value) => emit(state - value);
  void multiply(int value) => emit(state * value);
}
