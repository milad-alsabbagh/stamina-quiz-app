import 'package:flutter/material.dart';
import 'package:stamina_quiz/core/games_enum.dart';
import 'package:stamina_quiz/core/models/user_model.dart';
import 'package:stamina_quiz/features/card_flip/views/flip_card_view.dart';
import 'package:stamina_quiz/features/quiz/quiz_level/quiz_level_view.dart';
import 'package:stamina_quiz/features/spinning_wheel/views/spinning_wheel_view.dart';
import 'package:stamina_quiz/features/user_info/views/widgets/custom_forn_field.dart';
import 'package:stamina_quiz/features/user_info/views/widgets/custom_sumbit_button.dart';

class UserInfoView extends StatelessWidget {
  UserInfoView({super.key, required this.game});
  final GamesEnum game;
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                  height: MediaQuery.of(context).size.height / 3,
                  child: Image.asset(
                    'assets/images/logo.png',
                  )),
              Form(
                  key: formKey,
                  child: Column(
                    children: [
                      CustomTextFormField(
                        controller: nameController,
                        labelText: 'Enter Your Name',
                        errorText: '* Please Enter your name',
                        keyboardType: TextInputType.text,
                      ),
                      CustomTextFormField(
                        controller: emailController,
                        labelText: 'Enter Your email',
                        errorText: '* Please Enter your Email',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            if (phoneController.text.isEmpty) {
                              return '* please enter either email or phone';
                            }
                          } else {
                            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                .hasMatch(value)) {
                              return '* please enter valid email';
                            }
                          }
                          return null;
                        },
                      ),
                      // CustomTextFormField(
                      //   controller: phoneController,
                      //   labelText: 'Enter Your phone',
                      //   errorText: '* Please Enter your phone',
                      //   keyboardType: TextInputType.phone,
                      //   validator: (value) {
                      //     if (value == null || value.trim().isEmpty) {
                      //       if (emailController.text.isEmpty) {
                      //         return '* please enter either email or phone';
                      //       }
                      //     } else {
                      //       if (value.length != 10) {
                      //         return '* please enter a valid 10-digit phone number';
                      //       }
                      //     }
                      //     return null;
                      //   },
                      // ),
                      CustomSubmitButton(
                        text: 'GO',
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            UserModel().name = nameController.text;
                            UserModel().email = emailController.text;
                            UserModel().phone = phoneController.text;
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        game == GamesEnum.luckWheel
                                            ? SpinningWheelView()
                                            : game == GamesEnum.flipCard
                                                ? FlipCardView()
                                                : const QuizLevelsView()));
                          }
                        },
                      ),
                    ],
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
