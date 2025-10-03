import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/core/models/user_model.dart';
import 'package:stamina_quiz/features/spinning_wheel/cubit/spinning_wheel_state.dart';

class SpinningWheelCubit extends Cubit<SpinningWheelState> {
  SpinningWheelCubit() : super(SpinningWheelInitial());
  String discount = '';
  bool canSpin = true;
  void checkAnswer(String label) {
    discount = label.split('%')[0];
    UserModel().discount = discount;
    canSpin = false;
    if (discount != '0') {
      emit(DiscountState());
    } else {
      emit(GoodLuckNextTimeState());
    }

    addToFirestore();
  }

  Future<void> addToFirestore() async {
    await FirebaseFirestore.instance.collection('spinWheel').add({
      'name': UserModel().name,
      'phone': UserModel().phone,
      'email': UserModel().email,
      'discount': UserModel().discount,
      'location': UserModel().location,
    });
    UserModel().reset();
  }
}
