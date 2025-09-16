// //
// //
// // import 'package:flutter/material.dart';
// //
// // import '../../utils/consts/colors/colors.dart';
// //
// //
// //
// // class BottomNavigation extends StatefulWidget {
// //   const BottomNavigation({super.key});
// //
// //   @override
// //   State<BottomNavigation> createState() => _BottomNavigationState();
// // }
// //
// // class _BottomNavigationState extends State<BottomNavigation> {
// //
// //   int _selectedIndex = 0;
// //   static const TextStyle optionStyle =
// //   TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
// //   static final List<Widget> _widgetOptions = <Widget>[
// //     Container(),
// //     Container(),
// //     Container(),
// //     Container(),
// //   ];
// //
// //   void _onItemTapped(int index) {
// //     setState(() {
// //       _selectedIndex = index;
// //     });
// //   }
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Center(
// //         child: _widgetOptions.elementAt(_selectedIndex),
// //       ),
// //       bottomNavigationBar: ClipRRect(
// //         borderRadius: const BorderRadius.only(
// //           topLeft: Radius.circular(15),
// //           topRight: Radius.circular(15),
// //         ),
// //         child: BottomNavigationBar(
// //           backgroundColor: bottomNavigationColor,
// //           type: BottomNavigationBarType.fixed,
// //           items: const <BottomNavigationBarItem>[
// //             BottomNavigationBarItem(
// //               backgroundColor: Colors.grey,
// //               icon: Icon(Icons.home_outlined),
// //               label: 'Home',
// //             ),
// //
// //             BottomNavigationBarItem(
// //               icon: Icon(Icons.collections_bookmark_outlined),
// //               label: 'Collections',
// //
// //             ),
// //
// //             BottomNavigationBarItem(
// //               icon: Icon(Icons.search_sharp),
// //               label: 'Search',
// //             ),
// //
// //             BottomNavigationBarItem(
// //               icon: Icon(Icons.man),
// //               label: 'History',
// //
// //             ),
// //
// //           ],
// //           currentIndex: _selectedIndex,
// //           // selectedItemColor: Color(0xFF0D4619),
// //           selectedItemColor: Colors.white,
// //           unselectedItemColor: Colors.white,
// //           onTap: _onItemTapped,
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
//
//
//



// import 'package:flutter/material.dart';
// import 'package:imboxo/features/dashboard/home/screen/home_screen.dart';
//
// const bottomNavigationColor = Color(0xFF191919);
//
// class BottomNavigation extends StatefulWidget {
//   const BottomNavigation({super.key});
//
//   @override
//   State<BottomNavigation> createState() => _BottomNavigationState();
// }
//
// class _BottomNavigationState extends State<BottomNavigation> {
//   int _selectedIndex = 0;
//
//   static final List<Widget> _widgetOptions = <Widget>[
//     // HomeScreen(),
//     Container(color: Colors.red),
//     Container(color: Colors.green),
//     Container(color: Colors.blue),
//     Container(color: Colors.orange),
//   ];
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: _widgetOptions.elementAt(_selectedIndex),
//       ),
//       bottomNavigationBar: ClipRRect(
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(25),
//           topRight: Radius.circular(25),
//         ),
//         child: BottomNavigationBar(
//           backgroundColor: bottomNavigationColor,
//           type: BottomNavigationBarType.fixed,
//           currentIndex: _selectedIndex,
//           selectedItemColor: Colors.white,
//           unselectedItemColor: Colors.white70,
//           onTap: _onItemTapped,
//           items: [
//             _buildNavItem(Icons.home_outlined, "Home", 0),
//             _buildNavItem(Icons.collections_bookmark_outlined, "Collections", 1),
//             _buildNavItem(Icons.search_sharp, "Search", 2),
//             _buildNavItem(Icons.man, "My Space", 3),
//           ],
//         ),
//       ),
//     );
//   }
//
//   BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
//     final isSelected = _selectedIndex == index;
//     return BottomNavigationBarItem(
//       icon: Container(
//         padding: const EdgeInsets.all(10),
//         decoration: isSelected
//             ? BoxDecoration(
//           shape: BoxShape.circle,
//           color: Colors.white24,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.3),
//               blurRadius: 6,
//               spreadRadius: 2,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         )
//             : null,
//         child: Icon(
//           icon,
//           color: isSelected ? Colors.white : Colors.white70,
//         ),
//       ),
//       label: label,
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:imboxo/features/dashboard/home/screen/home_screen.dart';

import '../../features/dashboard/collection/collections/collections_screen.dart';
import '../../features/dashboard/my_space/my_space.dart';
import '../../utils/consts/colors/colors.dart';

const bottomNavigationColor = Color(0xFF191919);

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _selectedIndex = 0;

  final List<Color> pages = [
    appBackgroundThemColor,
    appBackgroundThemColor,
    appBackgroundThemColor,
    appBackgroundThemColor,
  ];

  static final List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    CollectionsScreen(),
    Center(child: Text("Search Page", style: TextStyle(color: Colors.white, fontSize: 20))),
    MySpace(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentColor = pages[_selectedIndex];

    return Scaffold(
      backgroundColor: currentColor,
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: currentColor,
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          child: BottomNavigationBar(
            backgroundColor: bottomNavigationColor,
            type: BottomNavigationBarType.fixed,
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            onTap: _onItemTapped,
            items: [
              _buildNavItem(Icons.home_outlined, "Home", 0),
              _buildNavItem(Icons.collections_bookmark_outlined, "Collections", 1),
              _buildNavItem(Icons.search_sharp, "Search", 2),
              _buildNavItem(Icons.man, "My Space", 3),
            ],
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.all(10),
        decoration: isSelected
            ? BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white24,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 6,
              spreadRadius: 2,
              offset: const Offset(0, 3),
            ),
          ],
        )
            : null,
        child: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.white70,
        ),
      ),
      label: label,
    );
  }
}
