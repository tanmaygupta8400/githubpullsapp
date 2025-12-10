import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:github_pull_request_viewer/repository/api_repo.dart';
import 'package:github_pull_request_viewer/screens/login_screen.dart';
import 'package:github_pull_request_viewer/utils/colour_utils.dart';
import 'package:github_pull_request_viewer/utils/shared_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bloc/blocs.dart';
import 'screens/dashboard_screen.dart';

double buildHeight(BuildContext context) => MediaQuery.of(context).size.height;
double buildWidth(BuildContext context) => MediaQuery.of(context).size.width;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // color: Colors.white,
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
          // colorScheme: ColorScheme.fromSeed(seedColor: ColorUtils.appBaseColor),
          // useMaterial3: true,
        ),
        home: SplashScreen()
    );
  }
}


class SplashScreen extends StatefulWidget {


  SplashScreen( {Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isLogin = false;

  Future<void> checkLoginAndNavigate() async {
    bool hasToken = await SharedPrefHelper.hasToken();

    setState(() {
      isLogin = hasToken;
    });
  }


  @override
  void initState() {
    super.initState();
    checkLoginAndNavigate();
    Timer(Duration(seconds: 2), () {
      if(!isLogin)
      {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => BlocProvider<DashboardBloc>(
                    create: (BuildContext context) => DashboardBloc(
                        dashboardRepository: DashboardRepositoryImpl()),
                    child:
                    LoginScreen()
                )));
      }

      else {
          Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                  builder: (context) =>
                      BlocProvider<DashboardBloc>(
                          create: (BuildContext context) =>
                              DashboardBloc(
                                  dashboardRepository: DashboardRepositoryImpl()),
                          child:
                          DashBoardScreen()

                      )),
                  (Route<dynamic> route) => false);

      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text("Welcome",style: TextStyle(fontSize: 20,color: ColorUtils.appBaseColor,fontWeight: FontWeight.bold),)
      ),
    );
  }
}


