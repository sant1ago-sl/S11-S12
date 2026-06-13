import 'package:flutter/cupertino.dart';

class Registro extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Nuevo Producto'),
        backgroundColor: CupertinoColors.white.withOpacity(0.8),
      ),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: CupertinoColors.systemGrey5, blurRadius: 10, offset: Offset(0, 5))],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.camera_fill, size: 50, color: CupertinoColors.activeBlue),
                  SizedBox(height: 10),
                  Text('Toca para añadir foto', style: TextStyle(color: CupertinoColors.activeBlue, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            SizedBox(height: 30),
            
            Text(' DETALLES DEL PRODUCTO', style: TextStyle(fontSize: 13, color: CupertinoColors.systemGrey, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  CupertinoTextField(
                    placeholder: 'Nombre',
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: CupertinoColors.systemGrey5))),
                  ),
                  CupertinoTextField(
                    keyboardType: TextInputType.number,
                    placeholder: 'Precio (S/)',
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(border: Border(bottom: BorderSide(color: CupertinoColors.systemGrey5))),
                  ),
                  CupertinoTextField(
                    placeholder: 'Categoría',
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            
            SizedBox(
              width: double.infinity,
              child: CupertinoButton.filled(
                borderRadius: BorderRadius.circular(15),
                onPressed: () {},
                child: Text('Publicar', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
