import 'package:flutter/material.dart';

BottomNavigationBar buildBottomNavigationBar(
  BuildContext context,
  int currentIndex,
) {
  return BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    showUnselectedLabels: true,
    selectedItemColor: Theme.of(context).colorScheme.secondary,
    unselectedItemColor: Theme.of(
      context,
    ).textTheme.bodyMedium!.color?.withAlpha(230),
    currentIndex: currentIndex,
    onTap: (index) {
      if (index == 0) {
        Navigator.pushReplacementNamed(context, '/');
        currentIndex = index;
      } else if (index == 1) {
        Navigator.pushReplacementNamed(context, '/createService');
        currentIndex = index;
      } else if (index == 2) {
        Navigator.pushReplacementNamed(context, '/savedServices');
        currentIndex = index;
      } else if (index == 3) {
        Navigator.pushReplacementNamed(context, '/settings');
        currentIndex = index;
      }
    },
    items: [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      BottomNavigationBarItem(
        icon: Icon(Icons.add_circle_outline),
        label: "Create",
      ),
      BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Saved"),
      BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
    ],
  );
}
