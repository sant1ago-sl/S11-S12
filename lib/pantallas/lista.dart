import 'package:flutter/cupertino.dart';

class Lista extends StatelessWidget {
  final List<Map<String, dynamic>> productos = [
    {'nombre': 'Zapatillas Urbanas', 'precio': 'S/ 250.00', 'cat': 'Calzado', 'icono': CupertinoIcons.bag_fill},
    {'nombre': 'Polo de Algodón', 'precio': 'S/ 45.00', 'cat': 'Ropa', 'icono': CupertinoIcons.tag_fill},
    {'nombre': 'Pantalón Jean', 'precio': 'S/ 120.00', 'cat': 'Ropa', 'icono': CupertinoIcons.scissors},
    {'nombre': 'Reloj Inteligente', 'precio': 'S/ 180.00', 'cat': 'Accesorios', 'icono': CupertinoIcons.clock_fill},
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: Text('Tienda'),
        backgroundColor: CupertinoColors.white.withOpacity(0.8),
      ),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            CupertinoSearchTextField(
              placeholder: 'Buscar en la tienda...',
              padding: EdgeInsets.all(12),
            ),
            SizedBox(height: 20),
            Text('Novedades', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.75,
              ),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final p = productos[index];
                return Container(
                  decoration: BoxDecoration(
                    color: CupertinoColors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: CupertinoColors.systemGrey5, blurRadius: 10, offset: Offset(0, 5))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: CupertinoColors.systemGrey6,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          child: Icon(p['icono'], size: 50, color: CupertinoColors.systemGrey),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p['nombre'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1),
                            SizedBox(height: 4),
                            Text(p['cat'], style: TextStyle(fontSize: 12, color: CupertinoColors.systemGrey)),
                            SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(p['precio'], style: TextStyle(color: CupertinoColors.black, fontWeight: FontWeight.bold)),
                                Icon(CupertinoIcons.add_circled_solid, color: CupertinoColors.activeBlue),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
