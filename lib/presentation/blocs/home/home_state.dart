import 'package:equatable/equatable.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/domain/models/data_state.dart';
import 'package:lol_app/domain/models/lane.dart';

enum HomeStatus { loading, success, error }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.loading,
    this.champions = const [],
    this.query = '',
    this.failure,
  });

  final HomeStatus status;

  /// Every champion, before any filter.
  final List<ChampionSummary> champions;

  /// Text the user is searching for.
  final String query;

  /// Why the request failed. Only set when [status] is [HomeStatus.error].
  final Failure? failure;

  /// Champions of [lane] whose name contains [query].
  List<ChampionSummary> championsIn(Lane lane) {
    final text = query.trim().toLowerCase();
    return champions
        .where(
          (champion) =>
              champion.name.toLowerCase().contains(text) &&
              lane.accepts(champion),
        )
        .toList();
  }

  HomeState copyWith({String? query}) => HomeState(
    status: status,
    champions: champions,
    query: query ?? this.query,
    failure: failure,
  );

  @override
  List<Object?> get props => [status, champions, query, failure];
}
