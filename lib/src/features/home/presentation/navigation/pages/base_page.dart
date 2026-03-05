import 'package:dbz_power_database/src/features/home/presentation/navigation/pages/home_page.dart';
import 'package:dbz_power_database/src/features/home/presentation/navigation/pages/planets_page.dart';
import 'package:dbz_power_database/src/features/home/presentation/providers/dbz_index_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BasePage extends ConsumerStatefulWidget {
  const BasePage({super.key});

  @override
  ConsumerState<BasePage> createState() => _BasePageState();
}

class _BasePageState extends ConsumerState<BasePage> {

  final List<Widget> _pages = [const HomePage(), PlanetsPage()];
  late final PageController _pageController;
  @override
  void initState() {
    _pageController = PageController(initialPage: ref.read(dbzIndexProvider));
    super.initState();
  }
  @override
  void dispose() {
    _pageController.dispose();
    ref.read(dbzIndexProvider.notifier).resetIndex();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final indexNotifier = ref.watch(dbzIndexProvider.notifier);
    final currentIndex = ref.watch(dbzIndexProvider);
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(systemNavigationBarColor: Colors.transparent),
      child: Scaffold(
        body: PageView.builder(
          itemBuilder: (context, index) => _pages[index],
     //     controller: PageController(initialPage: currentIndex),
          onPageChanged: (index)=> indexNotifier.changeIndex(index),
          controller: _pageController,
        
        ),

        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.indigo[900],
          enableFeedback: false,
          fixedColor: Colors.orange,

          unselectedItemColor: Colors.white,
          currentIndex: currentIndex,

          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Characters'),
            BottomNavigationBarItem(
              icon: Icon(Icons.public),
              label: 'Planets',
              backgroundColor: Colors.transparent,
            ),
          ],
          onTap: (index) {
            indexNotifier.changeIndex(index);
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          shape: CircleBorder(),
          onPressed: () {
            Navigator.of(context).pushNamed("/transformations");
          },
          backgroundColor: Colors.orange,
          foregroundColor: Colors.indigo[900],
          child: Icon(Icons.fitness_center),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }
}
