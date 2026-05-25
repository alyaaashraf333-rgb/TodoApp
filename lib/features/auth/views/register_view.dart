import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti6/core/components/default_btn.dart';
import 'package:flutter_nti6/core/components/default_text_field.dart';

import '../../../core/components/default_flag_image.dart';
import '../../../core/helper/app_popup.dart';
import '../../../core/helper/app_validator.dart';
import '../../../core/helper/custom_navigator.dart' as AppNavigator;
import '../cubit/register/register_cubit.dart';
import '../cubit/register/register_state.dart';
import 'login_view.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: Scaffold(

        body: BlocConsumer<RegisterCubit, RegisterState>(
            listener: (context, state) {
              if(state is RegisterErrorState){
                SnackBarPopUp().show(
                    context: context,
                    message: state.error,
                    state: PopUpState.error
                );
              }
              else if(state is RegisterSuccessState){
                SnackBarPopUp().show(
                    context: context,
                    message: 'Registered successfully',
                    state: PopUpState.success
                );

                AppNavigator.goTo(context, const LoginView());
              }
            },
            builder: (context, state) {
              return Scaffold(
                  backgroundColor: Color(0xffF3F5F4),
                  body: SingleChildScrollView(
                      child: Column(
                          children: [
                            // image
                            Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                DefaultFlagImage(),
                                Container(
                                  decoration: BoxDecoration(
                                      color: Color(0xff000000).withValues(
                                          alpha: 0.2),
                                      borderRadius: BorderRadius.circular(20)),
                                  margin: EdgeInsets.only(bottom: 10),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 25, vertical: 4),
                                  child: Text(
                                    'Pick Image',
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                            Form(
                                key: RegisterCubit
                                    .get(context)
                                    .formKey,
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      DefaultTextField(
                                        controller: RegisterCubit
                                            .get(context)
                                            .username,
                                        prefix: Icon(Icons.person),
                                        hintText: 'Username',
                                        validator: AppValidator
                                            .EmailvalidateRequired,
                                      ),
                                      SizedBox(height: 20,),
                                      DefaultTextField(
                                        controller: RegisterCubit
                                            .get(context)
                                            .password,
                                        prefix: Icon(Icons.lock),
                                        hintText: 'Password',
                                        obscureText: RegisterCubit
                                            .get(context)
                                            .passwordSecure,
                                        suffix: IconButton(
                                            onPressed: RegisterCubit
                                                .get(context)
                                                .changePasswordSecure,
                                            icon: RegisterCubit
                                                .get(context)
                                                .passwordSecure ?
                                            Icon(Icons.lock_open) :
                                            Icon(Icons.lock)
                                        ),
                                        validator: AppValidator
                                            .PasswordvalidateRequired,
                                      ),
                                      SizedBox(height: 20,),
                                      DefaultTextField(
                                        controller: RegisterCubit
                                            .get(context)
                                            .confirmPassword,
                                        prefix: Icon(Icons.lock),
                                        hintText: 'Confirm Password',
                                        obscureText: RegisterCubit
                                            .get(context)
                                            .confirmPasswordSecure,
                                        validator: AppValidator
                                            .PasswordvalidateRequired,
                                      ),
                                      SizedBox(height: 40,),
                                      state is RegisterLoadingState ?
                                      CircularProgressIndicator() :
                                      DefaultBtn(
                                        onTap: RegisterCubit
                                            .get(context)
                                            .onRegisterPressed,
                                        text: 'Register',
                                      ),
                                      SizedBox(height: 40,),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment
                                            .center,
                                        children: [
                                          const Text(
                                              'Already have an account?'),
                                          TextButton(
                                              onPressed: () =>
                                                  AppNavigator.goTo(context,
                                                      const LoginView()),
                                              child: const Text('Login'))
                                        ],
                                      )

                                    ],
                                  ),
                                )),

                          ]
                      )
                  )
              );
            },
        )
      )
    );
  }
}