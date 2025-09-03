import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spacex_launches/api/api.dart';
import 'rockets_event.dart';
import 'rockets_state.dart';

class RocketsBloc extends Bloc<RocketsEvent, RocketsState> {
  final ApiClient apiClient;

  RocketsBloc(this.apiClient) : super(const RocketsState()) {
    on<LoadRocketsAndLaunches>(_onLoadRocketsAndLaunches);
    on<RocketSelected>(_onRocketSelected);
  }

  Future<void> _onLoadRocketsAndLaunches(
    LoadRocketsAndLaunches event,
    Emitter<RocketsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final rockets = await apiClient.getRockets();
      final launches = await apiClient.getLaunches();
      emit(
        state.copyWith(rockets: rockets, launches: launches, isLoading: false),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void _onRocketSelected(RocketSelected event, Emitter<RocketsState> emit) {
    emit(state.copyWith(currentIndex: event.index));
  }
}
