import 'package:equatable/equatable.dart';

abstract class RocketsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadRocketsAndLaunches extends RocketsEvent {}

class RocketSelected extends RocketsEvent {
  final int index;
  RocketSelected(this.index);

  @override
  List<Object?> get props => [index];
}
