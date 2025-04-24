import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stamina_quiz/features/stats/cubit/stats_cubit.dart';
import 'package:stamina_quiz/features/stats/cubit/stats_state.dart';
import 'package:stamina_quiz/features/stats/views/widgets/stat_container.dart';

class StatsView extends StatelessWidget {
  const StatsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StatsCubit()..getStats(),
      child: BlocConsumer<StatsCubit, StatsState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          StatsCubit cubit = BlocProvider.of(context);
          return Scaffold(
            appBar: AppBar(),
            body: Padding(
                padding: const EdgeInsets.all(12.0),
                child: ListView.builder(
                    itemCount: cubit.allStats.length,
                    itemBuilder: (context, index) => StatContainer(
                          difficulty: cubit.allStats[index]['difficulty'],
                          allAnswers: cubit.allStats[index]['all'],
                          correctAnswers: cubit.allStats[index]['correct'],
                          wrongAnswers: cubit.allStats[index]['wrong'],
                        ))),
          );
        },
      ),
    );
  }
}
