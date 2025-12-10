
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import '../model/github_pull_model.dart';
import '../model/login_model.dart';



@immutable
abstract class DashboardState extends Equatable {}

class DashboardInitialState extends DashboardState {
  @override
  List<Object?> get props => [];
}

class LoginLoadingState extends DashboardState {
  @override
  List<Object?> get props => [];
}

class LoginLoadedState extends DashboardState {
  final LoginModel loginModel;
  LoginLoadedState(this.loginModel);
  @override
  List<Object?> get props => [loginModel];
}

class LoginErrorState extends DashboardState {
  final String error;
  LoginErrorState(this.error);
  @override
  List<Object?> get props => [error];
}




class GithubPullLoadingState extends DashboardState {
  @override
  List<Object?> get props => [];
}

class GithubPullLoadedState extends DashboardState {
  final List<GithubPullModel> githubPullModel;
  GithubPullLoadedState(this.githubPullModel);
  @override
  List<Object?> get props => [githubPullModel];
}

class GithubPullErrorState extends DashboardState {
  final String error;
  GithubPullErrorState(this.error);
  @override
  List<Object?> get props => [error];
}

