import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:lol_app/presentation/blocs/home/home_cubit.dart';
import 'package:lol_app/presentation/blocs/home/home_state.dart';
import 'package:lol_app/presentation/pages/home/widgets/home_page_content.dart';
import 'package:lol_app/presentation/widgets/error_view.dart';
import 'package:lol_app/presentation/widgets/loading_widget.dart';
import 'package:lol_app/presentation/widgets/page_title.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageTitle(
      child: BlocProvider(
        create: (_) => GetIt.instance<HomeCubit>()..loadChampions(),
        child: BlocBuilder<HomeCubit, HomeState>(
          buildWhen: (previous, current) => previous.status != current.status,
          builder:
              (context, state) => switch (state.status) {
                HomeStatus.loading => const LoadingWidget(),
                HomeStatus.error => ErrorView.failure(
                  state.failure!,
                  onAction: context.read<HomeCubit>().loadChampions,
                ),
                HomeStatus.success => const HomePageContent(),
              },
        ),
      ),
    );
  }
}
