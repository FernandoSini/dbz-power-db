import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/presentation/providers/home_providers.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/state/dragon_ball_ui_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TransformationsPage extends ConsumerWidget {
  const TransformationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dbzTransformationsProvider = ref.watch(
      dbzCharacterTransformationsViewModelProvider,
    );
    return Scaffold(
      appBar: AppBar(
        
        title: Text(
          "Transformations",
          style: TextStyle(
            color: Colors.black,
            fontSize: 35,
            fontWeight: FontWeight.bold,
            fontFamily: "Saiyan",
          ),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.orange,
        centerTitle: true,
        leading: IconButton(
          color: Colors.black,
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        child: DecoratedBox(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("./assets/kame_house_background.png"),
              colorFilter: dbzTransformationsProvider.when(
                data: (data) => data.result is ApiError
                    ? ColorFilter.mode(Colors.indigo[900]!, BlendMode.color)
                    : null,
                error: (error, s) =>
                    ColorFilter.mode(Colors.indigo[900]!, BlendMode.color),
                loading: () => null,
              ),
              opacity: dbzTransformationsProvider.when(
                data: (data) => data.result is ApiError ? 0.3 : 1.0,
                error: (error, stack) => 0.3,
                loading: () => 1.0,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: dbzTransformationsProvider.when(
            data: (DragonBallUIState<List<Transformation>> data) {
              if (data.result is ApiError) {
                return Center(
                  child: Text(
                    "Error to fetch transformations: ${data.result?.error}",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Saiyan",
                    ),
                  ),
                );
              } else {
                return SafeArea(
                  top: true,
                  bottom: true,
                  child: NotificationListener<OverscrollNotification>(
                    onNotification: (notification){
                      final isAtEnd = notification.metrics.pixels >= notification.metrics.maxScrollExtent-1;
                      if(isAtEnd && notification.overscroll>15){
                        ref.read(dbzCharacterTransformationsViewModelProvider.notifier).loadMorePages();
                      }
                      return false;
                    },
                    child: PageView.builder(
                      key: PageStorageKey("Transformations_key"),
                      itemCount: data.result?.items?.length ?? 0,
                      onPageChanged: (index) {
                       /*  final items = data.result?.items ?? [];
                        final limit = 10;
                        if (index == items.length - 1) {
                          final nextPage = (items.length ~/ limit) + 1;
                         /*  ref
                              .read(dbzPlanetsViewModelProvider.notifier)
                              .getPlanets(nextPage, limit); */
                        } */
                      },
                      itemBuilder: (context, index) {
                        return RefreshIndicator(
                          onRefresh: ()async=> await ref.read(dbzCharacterTransformationsViewModelProvider.notifier).refreshData(),
                          child: SingleChildScrollView(
                            physics: BouncingScrollPhysics(),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                const SizedBox(height: 50),
                                Container(
                                  height: MediaQuery.sizeOf(context).height * 0.2,
                                  child: Text(
                                    data.result?.items?[index].name ?? "",
                                      textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 60,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Saiyan",
                                    ),
                                  ),
                                ),
                                Container(
                                  height: MediaQuery.sizeOf(context).height * 0.6,
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  width: MediaQuery.sizeOf(context).width,
                                  child: Stack(
                                    fit: StackFit.passthrough,
                                    children: [
                                      Center(
                                        child: Container(
                                          margin: EdgeInsets.only(bottom: 20),
                                          child: Image.network(
                                            data.result?.items?[index].image ?? "",
                                            fit: BoxFit.cover,
                                            loadingBuilder:
                                                (context, child, loadingProgress) {
                                                  if (loadingProgress == null) {
                                                    return child;
                                                  }
                                                  return Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                          color: Colors.indigo[900],
                                                        ),
                                                  );
                                                },
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        left: 0,
                                        right: 0,
                                        child: SizedBox(
                                          child: Card(
                                            borderOnForeground: true,
                                            color: Colors.indigo[900],
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(
                                                10,
                                              ),
                                              side: BorderSide(
                                                color: Colors.orange,
                                                width: 1,
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10.0,
                                                      ),
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        "Ki: ",
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: "Saiyan",
                                                        ),
                                                      ),
                                                      Text(
                                                        data
                                                                .result
                                                                ?.items?[index]
                                                                .ki
                                                                .toString() ??
                                                            "",
                                                        style: TextStyle(
                                                          color: Colors.orange,
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontFamily: "Saiyan",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: MediaQuery.sizeOf(context).height * 0.2,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              }
            },
            error: (error, stack) {
              return Center(child: Text(error.toString()));
            },
            loading: () {
              return Center(
                child: CircularProgressIndicator(color: Colors.indigo[900]),
              );
            },
          ),
        ),
      ),
    );
  }
}
