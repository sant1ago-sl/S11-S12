import 'package:flutter/cupertino.dart';
import 'lista.dart';
import 'registro.dart';
import 'perfil.dart';

class Menu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      backgroundColor: CupertinoColors.systemBackground,
      tabBar: CupertinoTabBar(
        backgroundColor: CupertinoColors.white.withOpacity(0.9),
        activeColor: CupertinoColors.activeBlue,
        items: [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.bag), activeIcon: Icon(CupertinoIcons.bag_fill), label: 'Tienda'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.plus_square), activeIcon: Icon(CupertinoIcons.plus_square_fill), label: 'Vender'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.person), activeIcon: Icon(CupertinoIcons.person_solid), label: 'Perfil'),
        ],
      ),
      tabBuilder: (context, index) {
        if (index == 0) return Lista();
        if (index == 1) return Registro();
        return Perfil();
      },
    );
  }
}
