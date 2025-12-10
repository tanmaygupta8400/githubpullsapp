import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../../bloc/blocs.dart';
import '../../bloc/states.dart';
import '../../main.dart';
import '../bloc/events.dart';
import '../model/github_pull_model.dart';
import 'package:intl/intl.dart';

import '../repository/api_repo.dart';
import '../utils/colour_utils.dart';
import '../utils/shared_pref.dart';
import '../utils/shimmer.dart';
import 'login_screen.dart';


class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  TextEditingController searchController = TextEditingController();
  DashboardBloc? dashboardBloc;
  List<GithubPullModel>? githubPullModel;
  String? token;
 

  @override
  void initState() {
    super.initState();
    dashboardBloc = BlocProvider.of<DashboardBloc>(context);
    dashboardBloc!.add(LoadGithubPullEvent());
    checkUserToken();

  }

  @override
  void dispose() {
    super.dispose();
    searchController.dispose();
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

  void checkUserToken() async {
   //  final SharedPreferences prefs = await SharedPreferences.getInstance();
   // final token =  await  prefs.getString("user_token");
     token = await SharedPrefHelper.getToken();
    debugPrint("Saved Token: $token");
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
          backgroundColor: ColorUtils.appBaseColor,
        title: Text("Github Pulls App"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await SharedPrefHelper.removeToken();

              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => BlocProvider<DashboardBloc>(
                    create: (context) => DashboardBloc(
                        dashboardRepository: DashboardRepositoryImpl()),
                    child: LoginScreen(),
                  ),
                ),
                    (route) => false,
              );
            },
          ),
        ],
      ),

      body:RefreshIndicator(
        onRefresh: () async {
          setState(() {
            dashboardBloc!.add(LoadGithubPullEvent());
          });
        },
        child: blocBody(context),
      ),
    );
  }

  Widget blocBody(BuildContext context) {
    return BlocConsumer<DashboardBloc, DashboardState>(
        listener: (context, state) {}, builder: (context, state) {
      if (state is GithubPullLoadingState) {
        return ShimmerScreen();
      }

      if (state is GithubPullLoadedState) {

          githubPullModel = state.githubPullModel;


          return githubPullModel == null ||
              githubPullModel!.isEmpty
              ? Center(
            child: Text("No data available",
                style: TextStyle(fontSize: 20)),
          )
              : Column(
                children: [
                  Text("Token: "+token.toString()),
                  ListView.builder(
                    shrinkWrap: true,
                  itemCount:
                       githubPullModel!.length,
                  itemBuilder: (BuildContext context, int index) {

                    return Column(
                      children: [

                      Container(

                        decoration:BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(10)),
                        padding:EdgeInsets.symmetric(horizontal: 20,vertical: 4),
                        child: ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        childrenPadding: EdgeInsets.zero,
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Flexible(
                              child: Text(
                                githubPullModel![index].title.toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Flexible(
                              child: Text(
                                "-"+githubPullModel![index].user!.login.toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Row(
                          children: [
                            Icon(Icons.calendar_month, size: 14),
                            SizedBox(width: 4),
                            Text(
                              DateFormat('dd-MMM-yyyy hh:mm a').format(
                                DateTime.parse(githubPullModel![index].createdAt!),
                              ),
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                          children: [
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            child: Text(
                              githubPullModel![index].body.toString().isEmpty
                                  ? "No description available."
                                  : githubPullModel![index].body.toString(),
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                                                ),
                      ),

                        SizedBox(height: 5,),
                      ],
                    );

                  }),
                ],
              );

      }

      if (state is GithubPullErrorState) {
        showToast(state.error.toString(),Colors.red);

        return ListView(
          physics: AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: 300),
            Center(
              child: Text(
                "Connection is Wonky... Scroll to refresh",
                style: TextStyle(fontSize: 14,),
              ),
            ),
          ],
        );
      }
      return Container(
        // child: Text("Hello"),
      );
    });
  }
}
