import 'package:equatable/equatable.dart';
import 'package:spacex_launches/api/models/launch.dart';
import 'package:spacex_launches/api/models/rocket.dart';

class RocketsState extends Equatable {
  final List<Rocket> rockets;
  final List<Launch> launches;
  final int currentIndex;
  final bool isLoading;
  final String? error;

  const RocketsState({
    this.rockets = const [],
    this.launches = const [],
    this.currentIndex = 0,
    this.isLoading = false,
    this.error,
  });

  RocketsState copyWith({
    List<Rocket>? rockets,
    List<Launch>? launches,
    int? currentIndex,
    bool? isLoading,
    String? error,
  }) {
    return RocketsState(
      rockets: rockets ?? this.rockets,
      launches: launches ?? this.launches,
      currentIndex: currentIndex ?? this.currentIndex,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
    rockets,
    launches,
    currentIndex,
    isLoading,
    error,
  ];
}
