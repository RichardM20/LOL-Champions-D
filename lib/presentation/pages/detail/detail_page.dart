import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:lol_app/presentation/blocs/detail/detail_cubit.dart';
import 'package:lol_app/presentation/blocs/detail/detail_state.dart';
import 'package:lol_app/presentation/widgets/error_view.dart';
import 'package:lol_app/presentation/widgets/loading_widget.dart';
import 'package:lol_app/presentation/widgets/page_title.dart';

import 'widgets/detail_page_content.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.championId});

  final String championId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      key: ValueKey(championId),
      create: (_) => GetIt.instance<DetailCubit>()..loadChampion(championId),
      child: BlocBuilder<DetailCubit, DetailState>(
        builder:
            (context, state) => switch (state) {
              DetailLoading() => const LoadingWidget(),
              DetailError(:final failure) => ErrorView.failure(
                failure,
                onAction:
                    () => context.read<DetailCubit>().loadChampion(championId),
              ),
              DetailLoaded(:final champion) => PageTitle(
                title: champion.name,
                child: DetailPageContent(champion: champion),
              ),
            },
      ),
    );
  }
}
