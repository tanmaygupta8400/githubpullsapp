
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:github_pull_request_viewer/bloc/states.dart';
import '../model/github_pull_model.dart';
import '../model/login_model.dart';
import '../repository/api_repo.dart';
import 'events.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardRepository dashboardRepository;

  DashboardState get initialState => DashboardInitialState();

  DashboardBloc({required this.dashboardRepository})
      : super(LoginLoadingState()) {
    on<LoadLoginEvent>((event, emit) async {
      emit(LoginLoadingState());
      try {
        LoginModel loginModel =
        await dashboardRepository.login(
          event.email,
          event.password,
        );
        emit(LoginLoadedState(loginModel));
      } catch (e) {
        emit(LoginErrorState(e.toString()));
        throw Exception(e.toString());
      }
    });


    on<LoadGithubPullEvent>((event, emit) async {
      emit(GithubPullLoadingState());
      try {
       List<GithubPullModel> githubPullModel =
        await dashboardRepository.getGithubPullRequest();
        emit(GithubPullLoadedState(githubPullModel));
      } catch (e) {
        emit(GithubPullErrorState(e.toString()));
        throw Exception(e.toString());
      }
    });
  }
}
