import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/presentation/providers/home_providers.dart';
import 'package:dbz_power_database/src/features/home/presentation/ui/state/dragon_ball_ui_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PlanetsPage extends ConsumerStatefulWidget {
  const PlanetsPage({super.key});
  
  @override
  ConsumerState<PlanetsPage> createState() => _PlanetsPage();
}

  


class _PlanetsPage extends ConsumerState<PlanetsPage>{
  bool _loadMoreTriggeredThisGesture = false;

  void _tryLoadMore(ScrollMetrics metrics ,double overscroll)async{
    if(_loadMoreTriggeredThisGesture) return;
    final  isAtEnd = metrics.pixels >= metrics.maxScrollExtent-1;
    final hasOverscroll = overscroll>15 || metrics.outOfRange;
    if(isAtEnd && hasOverscroll){
      _loadMoreTriggeredThisGesture = true;
      await ref.read(dbzPlanetsViewModelProvider.notifier).loadMorePages();
    }

  }

  @override
  Widget build(BuildContext context) {
    
    final dbzPlanetsProvider = ref.watch(dbzPlanetsViewModelProvider);
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        child: DecoratedBox(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("./assets/kame_house_background.png"),
              colorFilter: dbzPlanetsProvider.when(
                data: (data) => data.result is ApiError
                    ? ColorFilter.mode(Colors.indigo[900]!, BlendMode.color)
                    : null,
                error: (error, s) =>
                    ColorFilter.mode(Colors.indigo[900]!, BlendMode.color),
                loading: () => null,
              ),
              opacity: dbzPlanetsProvider.when(
                data: (data) => data.result is ApiError ? 0.3 : 1.0,
                error: (error, stack) => 0.3,
                loading: () => 1.0,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: dbzPlanetsProvider.when(
            data: (DragonBallUIState<List<OriginPlanet>> data) {
              if (data.result is ApiError) {
                return Center(
                  child: Text(
                    data.result?.error ?? "",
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
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (notification){
                      if(notification is ScrollEndNotification){
                        _loadMoreTriggeredThisGesture = false;
                      }else if(notification is OverscrollNotification){
                        _tryLoadMore(notification.metrics, notification.overscroll);
                      }else if(notification is ScrollUpdateNotification){
                        _tryLoadMore(notification.metrics, 0);
                      }
                    
                      return false;
                      
                    },
                    child: PageView.builder(
                      key: PageStorageKey("Planets_key"),
                      itemCount: data.result?.items?.length ?? 0,
                      onPageChanged: (index) {
                       /*  final items = data.result?.items ?? [];
                        final limit = 10;
                        if (index == items.length - 1) {
                          final nextPage = (items.length ~/ limit) + 1;
                          ref
                              .read(dbzPlanetsViewModelProvider.notifier)
                              .getPlanets(nextPage, limit);
                        } */
                      },
                      itemBuilder: (context, index) {
                        return RefreshIndicator(
                          onRefresh: ()=> ref.read(dbzPlanetsViewModelProvider.notifier).refreshData(),
                          child: SingleChildScrollView(
                            physics: BouncingScrollPhysics(),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                               const  SizedBox(height: 30),
                                Container(
                                  height: MediaQuery.sizeOf(context).height * 0.2,
                                  child: Text(
                                    textAlign: TextAlign.center,
                                    data.result?.items?[index].name ?? "",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 50,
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
                                      Positioned(
                                        child: Container(
                                      
                                          child: Image.network(
                                            data.result?.items?[index].image ?? "",
                                            fit: BoxFit.cover,
                                            loadingBuilder:
                                                (context, child, loadingProgress) {
                                                  if (loadingProgress == null) {
                                                    return child;
                                                  }
                                                  return Center(
                                                    child: CircularProgressIndicator(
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
                                              borderRadius: BorderRadius.circular(10),
                                              side: BorderSide(
                                                color: Colors.orange,
                                                width: 1,
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                                  child: Row(
                                                    children: [
                                                        Text("Affiliation: ",
                                                         style: TextStyle(
                                                          color: Colors.white, 
                                                         fontSize: 16,
                                                          fontWeight: FontWeight.normal,
                                                           fontFamily: "Saiyan"
                                                           ),),
                                                      Text(
                                                        data.result ?.items?[index].name ??"",
                                                        style: TextStyle(
                                                          color: Colors.orange,
                                                          fontSize: 20,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "Saiyan",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                                  child: Row(
                                                    children: [
                                                      Text("Description: ", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.normal, fontFamily: "Saiyan"),),
                                                      Expanded(
                                                        child: Text(
                                                          data.result?.items?[index].description ?? "",
                                                          softWrap: true,
                                                          style: TextStyle(
                                                            color: Colors.orange,
                                                            fontSize: 16,
                                                            fontWeight: FontWeight.normal,
                                                            fontFamily: "Saiyan",
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                 Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                                  child: Row(
                                                    children: [
                                                      Text("Is Destroyed: ", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.normal, fontFamily: "Saiyan"),),
                                                      Text(
                                                        data.result?.items?[index].isDestroyed.toString() =="true"?"yes":"No"  ?? "",
                                                        style: TextStyle(
                                                          color: Colors.orange,
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.normal,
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
