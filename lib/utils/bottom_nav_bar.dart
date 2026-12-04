import 'package:enchant/constants/colors.dart';
import 'package:enchant/pages/dischant.dart';
import 'package:enchant/pages/enchant.dart';
import 'package:material_ui/material_ui.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentIndex = 0;
  List pages = const [Enchant(), Disenchant()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: background,
        selectedItemColor: primary,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        currentIndex: currentIndex,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.lock),
            label: "TXT->MC",
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.lock_open),
            label: "MC->TXT",
          ),
        ],
      ),
      body: pages[currentIndex],
    );
  }
}