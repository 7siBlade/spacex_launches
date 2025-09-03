import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spacex_launches/api/api.dart';
import 'package:spacex_launches/features/launches/bloc/rockets_bloc.dart';
import 'package:spacex_launches/features/launches/bloc/rockets_event.dart';
import 'package:spacex_launches/features/launches/bloc/rockets_state.dart';
import 'package:spacex_launches/features/launches/widgets/carousel_slider.dart';
import 'package:dio/dio.dart';
import 'package:spacex_launches/features/launches/widgets/launch_card.dart';

class LaunchesPage extends StatelessWidget {
  const LaunchesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          RocketsBloc(ApiClient(Dio()))..add(LoadRocketsAndLaunches()),
      child: Scaffold(
        appBar: AppBar(centerTitle: true, title: const Text("SpaceX Launches")),
        body: BlocBuilder<RocketsBloc, RocketsState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.error != null) {
              return Center(child: Text("Ошибка: ${state.error}"));
            }
            if (state.rockets.isEmpty) {
              return const Center(child: Text("Нет данных"));
            }

            final rocketNames = state.rockets.map((r) => r.rocketName).toList();
            final rocketImages = state.rockets
                .where((r) => r.flickrImages.isNotEmpty)
                .map((r) => r.flickrImages.first)
                .toList();

            final filteredLaunches = state.launches
                .where(
                  (l) => l.rocket.rocketName == rocketNames[state.currentIndex],
                )
                .toList();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ImageCarousel(
                  images: rocketImages,
                  onPageChanged: (index) {
                    context.read<RocketsBloc>().add(RocketSelected(index));
                  },
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, bottom: 18, top: 25),
                  child: Text(
                    "Missions",
                    textAlign: TextAlign.start,

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    key: ValueKey(rocketNames[state.currentIndex]),
                    itemCount: filteredLaunches.length,
                    itemBuilder: (context, index) {
                      final launchtmp = filteredLaunches[index];
                      return LaunchCard(
                        dateTime: launchtmp.launchDateUtc,
                        missionName: launchtmp.missionName,
                        siteName: launchtmp.launchSite.siteNameLong,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
