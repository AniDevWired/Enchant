import 'package:enchant/constants/colors.dart';
import 'package:enchant/utils/bottom_nav_bar.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Minecraft",
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
      ),
      home: BottomNavBar(),
    );
  }
}