import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lol_app/domain/models/data_state.dart';
import 'package:lol_app/domain/usecases/get_champion_detail.dart';
import 'package:lol_app/presentation/blocs/detail/detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  DetailCubit(this._getChampionDetail) : super(const DetailLoading());

  final GetChampionDetail _getChampionDetail;

  Future<void> loadChampion(String championId) async {
    emit(const DetailLoading());
    final result = await _getChampionDetail(championId);
    if (isClosed) return;
    emit(switch (result) {
      DataSuccess(:final data) => DetailLoaded(data),
      DataFailed(:final failure) => DetailError(failure),
    });
  }
}
