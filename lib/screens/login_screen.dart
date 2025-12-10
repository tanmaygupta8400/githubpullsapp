import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:github_pull_request_viewer/screens/dashboard_screen.dart';


import '../bloc/blocs.dart';
import '../bloc/states.dart';
import '../main.dart';
import '../repository/api_repo.dart';
import '../utils/colour_utils.dart';
import '../utils/contivity_utils.dart';
import '../utils/shared_pref.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  DashboardBloc? dashboardBloc;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();


  bool _passwordVisible = false;
  bool isLoginPressed = false;
  String deviceId = '';
  bool haveOtp = false;

  @override
  void initState() {
    super.initState();
    dashboardBloc = BlocProvider.of<DashboardBloc>(context);
  }


  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  showToast(String toastText, Color toastColor) {
    Fluttertoast.showToast(
        msg: toastText,
        // toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: toastColor,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.appBaseColor,
      body: blocBody(),
    );
  }

  Widget blocBody() {
    return BlocConsumer<DashboardBloc, DashboardState>(
        listener: (context, state) async {
          if (state is LoginLoadingState) {
            isLoginPressed = true;
            // await Center(
            //    child: Container(
            //      height: 500,
            //      width: 500,
            //      color: Colors.black,
            //    ),
            //  );
          }
          if (state is LoginErrorState) {
            isLoginPressed = false;
            print("stateInError---->" + state.error.toString());
            showToast("Email or password is incorrect", Colors.red[300]!);
          }
          if (state is LoginLoadedState) {
          //   if (state.loginModel.status == true) {
          //     {
          //       SharedPreferences pref = await SharedPreferences.getInstance();
          //       pref.setString(
          //           "email",
          //           state.loginModel.metaData!.userDetails!.userInformation!.email
          //               .toString());
          //       pref.setString(
          //           "userName",
          //           state
          //               .loginModel.metaData!.userDetails!.userInformation!.userName
          //               .toString());
          //       pref.setString(
          //           "userId",
          //           state.loginModel.metaData!.userDetails!.userInformation!.userId
          //               .toString());
          //       pref.setString(
          //           "accessToken",
          //           state.loginModel.metaData!.accessTokenInformation!.accessToken
          //               .toString());
          //       // pref.setInt(
          //       //     "version",currentAppVersion!);
          //
          //       if (state
          //           .loginModel
          //           .metaData!
          //           .userDetails!
          //           .permissionInformation!
          //           .moduleLevelPermissions!
          //           .mobile!
          //           .mobileScreens!
          //           .length ==
          //           1 &&
          //           state
          //               .loginModel
          //               .metaData!
          //               .userDetails!
          //               .permissionInformation!
          //               .moduleLevelPermissions!
          //               .mobile!
          //               .mobileScreens![0]
          //               .screenId! ==
          //               "MSSG000008AA") {
          //         pref.setBool("checkVisitorFlow", true);
          //
          //         Navigator.of(context).pushAndRemoveUntil(
          //             MaterialPageRoute(
          //                 builder: (context) => BlocProvider<DashboardBloc>(
          //                     create: (BuildContext context) => DashboardBloc(
          //                         dashboardRepository: DashboardRepositoryImpl()),
          //                     child: VisitorFormScreen())),
          //                 (Route<dynamic> route) => false);
          //       } else if (state
          //           .loginModel
          //           .metaData!
          //           .userDetails!
          //           .permissionInformation!
          //           .moduleLevelPermissions!
          //           .mobile!
          //           .mobileScreens!
          //           .length ==
          //           1 &&
          //           state
          //               .loginModel
          //               .metaData!
          //               .userDetails!
          //               .permissionInformation!
          //               .moduleLevelPermissions!
          //               .mobile!
          //               .mobileScreens![0]
          //               .screenId! ==
          //               "MSSG000009AA") {
          //         pref.setBool("checkVisitorFlow", false);
          //
          //         Navigator.of(context).pushAndRemoveUntil(
          //             MaterialPageRoute(
          //                 builder: (context) => BlocProvider<DashboardBloc>(
          //                     create: (BuildContext context) => DashboardBloc(
          //                         dashboardRepository: DashboardRepositoryImpl()),
          //                     child: AnprFormScreen())),
          //                 (Route<dynamic> route) => false);
          //       } else {
          //         Navigator.of(context).pushAndRemoveUntil(
          //             MaterialPageRoute(
          //                 builder: (context) => BlocProvider<DashboardBloc>(
          //                     create: (BuildContext context) => DashboardBloc(
          //                         dashboardRepository: DashboardRepositoryImpl()),
          //                     child: CheckFlowScreen())),
          //                 (Route<dynamic> route) => false);
          //       }
          //       isLoginPressed = false;
          //     }
          //   // } else if (state.loginModel.metaData != null) {
          //   //   showToast(
          //   //       state.loginModel.metaData!.message.toString(), Colors.red[300]!);
          //   //   isLoginPressed = false;
          //   // } else {
          //   //   showToast(state.loginModel.error!.toString(), Colors.red[300]!);
          //   //   isLoginPressed = false;
          //   // }
          // }
}
        }, builder: (context, state) {
      return SingleChildScrollView(
        child: Center(
          child: Padding(
            padding:  EdgeInsets.symmetric(vertical: buildHeight(context)* 0.2),
            child: Container(
                padding: EdgeInsets.only(left: buildWidth(context) * 0.04),
                // color: Colors.white,
                height: buildHeight(context) * 0.6,
                width: buildWidth(context) * 0.8,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: buildHeight(context) * 0.1,
                    ),
                    // HindTerminalLogo(),
                    SizedBox(
                      height: buildHeight(context) * 0.05,
                    ),
                    Text(
            "Welcome"     ,                 style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: ColorUtils.appBaseColor),
                    ),
                    // SizedBox(
                    //   height: buildHeight(context) * 0.02,
                    // ),
                    SizedBox(
                      height: buildHeight(context) * 0.025,
                    ),
                    SizedBox(
                      width: buildWidth(context) * 0.7,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: buildWidth(context) * 0.02),
                        child: TextField(
                          cursorColor: ColorUtils.appBaseColor,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.emailAddress,
                          controller: emailController,
                          decoration: const InputDecoration(
                            focusedBorder: UnderlineInputBorder(
                              borderSide:
                              BorderSide(color: ColorUtils.appBaseColor),
                            ),
                            labelStyle:
                            TextStyle(color: ColorUtils.appBaseColor),
                            labelText: 'Enter E-mail',
                            hintText: 'Enter your E-mail ',
                          ),
                        ),
                      ),
                    ),
                    // SizedBox(
                    //   height: buildHeight(context) * 0.02,
                    // ),
                    SizedBox(
                      width: buildWidth(context) * 0.7,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: buildWidth(context) * 0.02,
                        ),
                        child: TextFormField(
                          cursorColor: ColorUtils.appBaseColor,
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.visiblePassword,
                          controller: passwordController,
                          obscureText: !_passwordVisible,
                          //This will obscure text dynamically
                          decoration: InputDecoration(
                            // enabledBorder: UnderlineInputBorder(
                            //   borderSide: BorderSide(color: ColorUtils.appBaseColor),
                            //
                            // ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide:
                              BorderSide(color: ColorUtils.appBaseColor),
                            ),
                            labelStyle:
                            TextStyle(color: ColorUtils.appBaseColor),

                            // border: OutlineInputBorder(),
                            labelText: 'Enter Password',
                            hintText: 'Enter your password',
                            // Here is key idea
                            suffixIcon: IconButton(
                              icon: Icon(
                                _passwordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: _passwordVisible
                                    ? Colors.grey
                                    : ColorUtils.appBaseColor,
                              ),
                              onPressed: () {
                                setState(() {
                                  _passwordVisible = !_passwordVisible;
                                });
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: buildHeight(context) * 0.01,
                    ),

                    SizedBox(
                      height: buildHeight(context) * 0.06,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: buildWidth(context) * 0.05),
                      child: Container(
                        height: buildHeight(context) * 0.05,
                        width: buildWidth(context) * 0.6,
                        // color: Color.fromRGBO(72, 79, 137, 1),
                        decoration: BoxDecoration(

                          // borderRadius: BorderRadius.circular(20),
                            color: ColorUtils.appBaseColor),
                        child: isLoginPressed == false
                            ? ElevatedButton(
                          style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                  ColorUtils.appBaseColor)),
                          onPressed: () {
                            isLoginPressed = true;

                            if (emailController.text.isNotEmpty &&
                                passwordController.text.isNotEmpty) {
                              InternetUtil.isInternetAvailable(
                                      (status) async {
                                    if (await status) {
                                      await SharedPrefHelper.saveToken("abc123");

                                      Navigator.of(context).pushAndRemoveUntil(
                                                      MaterialPageRoute(
                                                          builder: (context) => BlocProvider<DashboardBloc>(
                                                              create: (BuildContext context) => DashboardBloc(
                                                                  dashboardRepository: DashboardRepositoryImpl()),
                                                              child: DashBoardScreen())),
                                                          (Route<dynamic> route) => false);



                                      // dashboardBloc!.add(LoadLoginEvent(
                                      //     email: emailController.text,
                                      //     password: passwordController.text,
                                      //     macAddress: deviceId));
                                      // Timer(Duration(seconds: 10), () {
                                      //   setState(() {
                                      //     isLoginPressed = false;
                                      //   });
                                      //
                                      //
                                      // });
                                    } else {
                                      showToast(
                                          'Check your Internet Connection',
                                          Colors.grey);

                                      isLoginPressed = false;
                                    }
                                  });
                            } else {
                              showToast(
                                "Both Email id & password are mandatory",
                                Colors.red[300]!,
                              );
                              isLoginPressed = false;
                            }
                          },
                          child: const Text(
                            'Login',
                            style: TextStyle(
                                color: Colors.white, fontSize: 25),
                          ),
                        )
                            : Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: buildWidth(context) * 0.25,
                          ),
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: buildHeight(context) * 0.05,
                    ),


                  ],
                )),
          ),
        ),
      );
    });
  }
}
