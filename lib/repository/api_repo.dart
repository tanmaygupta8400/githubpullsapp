import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';

import 'package:http/http.dart';


import 'package:http/http.dart' as http;

import '../model/github_pull_model.dart';
import '../model/login_model.dart';



abstract class DashboardRepository {

  Future<LoginModel> login(email, password);
  Future<List<GithubPullModel>> getGithubPullRequest();


}

class DashboardRepositoryImpl implements DashboardRepository {
  // production
  static const String baseUrl =
      "https://api.github.com/repos/";


  static const String loginUrl =
      "";
  // tanmaygupta8400/githubpullsapp/pulls
  static const String pullRequestUrl = baseUrl + "tanmaygupta8400/githubpullsapp/pulls";

  @override
  Future<LoginModel> login(email, password) async {
    Map map = {
      "userName": email.toString().trim(),
      "password": password,
    };

    final Response response = await post(Uri.parse(loginUrl),
        headers: <String, String>{
          // 'Content-Type': 'application/json',
        },
        body: map);

    if (response.statusCode == 200) {
      print("success");
      print("apiUrl---->" + loginUrl.toString());
      print("payload----->" + map.toString());
      print("response----->" + response.body.toString());
      return LoginModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 400) {
      print("error");
      print("apiUrl---->" + response.request.toString());
      print("payload----->" + map.toString());
      print("response----->" + response.body.toString());
      return LoginModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(response.reasonPhrase);
    }
  }




  @override
  Future<List<GithubPullModel>> getGithubPullRequest() async {

    Response response = await get(
      Uri.parse(pullRequestUrl),
      headers: <String, String>{
        "content-type": "application/json"
      },
    );

    if (response.statusCode == 200) {
      print("apiUrl ----> ${response.request}");
      print("response ----> ${response.body}");

      final List<dynamic> jsonList = jsonDecode(response.body);

      return jsonList
          .map((e) => GithubPullModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed: ${response.reasonPhrase}");
    }
  }

}
