import 'package:flutter/cupertino.dart';
import 'login.dart';

class Perfil extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Perfil'),
        backgroundColor: CupertinoColors.white.withOpacity(0.8),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: CupertinoColors.activeBlue,
                      image: DecorationImage(
                        image: NetworkImage('https://ui-avatars.com/api/?name=Santiago+Salas&background=0D8ABC&color=fff&size=200'),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text('Santiago Salas', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('santiago@correo.com', style: TextStyle(color: CupertinoColors.systemGrey)),
                ],
              ),
            ),
            SizedBox(height: 20),
            
            CupertinoListSection.insetGrouped(
              header: Text('COMPRAS'),
              children: [
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.cube_box_fill, color: CupertinoColors.activeBlue),
                  title: Text('Mis Pedidos'),
                  trailing: const CupertinoListTileChevron(),
                ),
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.heart_fill, color: CupertinoColors.systemRed),
                  title: Text('Favoritos'),
                  trailing: const CupertinoListTileChevron(),
                ),
              ],
            ),
            
            CupertinoListSection.insetGrouped(
              header: Text('CUENTA'),
              children: [
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.location_solid, color: CupertinoColors.systemGreen),
                  title: Text('Direcciones'),
                  trailing: const CupertinoListTileChevron(),
                ),
                CupertinoListTile(
                  leading: Icon(CupertinoIcons.creditcard_fill, color: CupertinoColors.systemOrange),
                  title: Text('Métodos de pago'),
                  trailing: const CupertinoListTileChevron(),
                ),
              ],
            ),
            
            CupertinoListSection.insetGrouped(
              children: [
                CupertinoListTile(
                  title: Center(child: Text('Cerrar Sesión', style: TextStyle(color: CupertinoColors.destructiveRed, fontWeight: FontWeight.bold))),
                  onTap: () {
                    Navigator.of(context, rootNavigator: true).pushReplacement(
                      CupertinoPageRoute(builder: (context) => Login()),
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
