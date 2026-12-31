import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lol_app/domain/models/data_state.dart';
import 'package:lol_app/domain/usecases/get_champions.dart';
import 'package:lol_app/presentation/blocs/home/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getChampions) : super(const HomeState());

  final GetChampions _getChampions;

  Future<void> loadChampions() async {
    emit(const HomeState());
    final result = await _getChampions();
    if (isClosed) return;
    emit(switch (result) {
      DataSuccess(:final data) => HomeState(
        status: HomeStatus.success,
        champions: data,
      ),
      DataFailed(:final failure) => HomeState(
        status: HomeStatus.error,
        failure: failure,
      ),
    });
  }

  void searchChampion(String query) => emit(state.copyWith(query: query));
}
