import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class DashboardEvent extends Equatable {
  const DashboardEvent();
}

class LoadLoginEvent extends DashboardEvent {
  final String? email, password,macAddress;

  LoadLoginEvent(
      {
        required this.email,
        required this.password,
        required this.macAddress
      });
  @override
  List<Object?> get props => [];
}

class LoadGithubPullEvent extends DashboardEvent {

  LoadGithubPullEvent();
  @override
  List<Object?> get props => [];
}
