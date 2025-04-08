import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/core/models/user_model.dart';
import 'package:stamina_quiz/feature/card_flip/cards_list.dart';
import 'package:stamina_quiz/feature/card_flip/cubit/flip_card_state.dart';

import 'package:stamina_quiz/feature/card_flip/models/card_model.dart';

class FlipCardCubit extends Cubit<FlipCardState> {
  FlipCardCubit() : super(FlipCardInitial());
  List<CardModel> cards = [];
  int? previous = null;
  int currentDiscount = 0;
  double score = 0.0;
  int cardFlipped = 0;
  bool isInPlay = false;

  void shuffleCards() {
    cards = kCards.map((card) => card.copyWith()).toList()..shuffle();
    emit(FlipCardUpdatedState());
  }

  void startTheGame() {
    Future.delayed(const Duration(seconds: 9), () {
      isInPlay = true;
      emit(FlipCardUpdatedState());
    });
  }

  void check(int value, int index) {
    log('checking');
    cardFlipped += 1;

    if (!cards[index].isFlipped) {
      cards[index].isFlipped = true;
      emit(FlipCardUpdatedState());
    }
    if (previous == null) {
      previous = value;
    } else {
      if (previous == value) {
        log('equal');
        score += 2.5;
        previous = null;
      } else {
        //finsh game and show score
        isInPlay = false;
        addToFirestore();
        if (score > 0.0) {
          emit(FlipCardDiscountState());
        } else {
          emit(FlipCardGoodLuckNextTimeState());
        }
        //add to firebase

        log('finish game navigate to home');
      }
    }
    if (cardFlipped == cards.length) {
      //finish game and show score
      isInPlay = false;
      emit(FlipCardDiscountState());
      // add to firebase
      addToFirestore();
    }
  }

  Future<void> addToFirestore() async {
    await FirebaseFirestore.instance.collection('cardFlip').add({
      'name': UserModel().name,
      'phone': UserModel().phone,
      'email': UserModel().email,
      'discount': score,
    });
    UserModel().reset();
  }
}
