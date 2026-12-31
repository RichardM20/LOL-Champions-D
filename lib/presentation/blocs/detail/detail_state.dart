import 'package:equatable/equatable.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/domain/models/data_state.dart';

sealed class DetailState extends Equatable {
  const DetailState();

  @override
  List<Object?> get props => [];
}

final class DetailLoading extends DetailState {
  const DetailLoading();
}

final class DetailLoaded extends DetailState {
  const DetailLoaded(this.champion);

  final ChampionDetail champion;

  @override
  List<Object?> get props => [champion];
}

final class DetailError extends DetailState {
  const DetailError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
