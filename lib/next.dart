import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecondPage extends StatelessWidget {
  SecondPage({super.key});

  // ThemeController yahi page me define
  final ThemeController themeController = Get.put(ThemeController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: themeController.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,
        home: Scaffold(
          appBar: AppBar(title: const Text("Second Page")),
          body: Center(
            child: IconButton(
              iconSize: 60,
              onPressed: () {
                themeController.toggleTheme();
              },
              icon: Obx(
                () => Icon(
                  themeController.isDarkMode.value
                      ? Icons.wb_sunny
                      : Icons.nights_stay,
                  color: themeController.isDarkMode.value
                      ? Colors.yellow
                      : Colors.blueGrey,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ThemeController yahi define kiya
class ThemeController extends GetxController {
  RxBool isDarkMode = false.obs;

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
  }
}
