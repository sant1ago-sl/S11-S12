import 'package:flutter/cupertino.dart';
import 'menu.dart';

class Login extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Container(
              padding: EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: CupertinoColors.systemGrey4, blurRadius: 20, offset: Offset(0, 10))
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.bag_fill, size: 80, color: CupertinoColors.activeBlue),
                  SizedBox(height: 20),
                  Text('AppShop', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                  Text('Inicia sesión para continuar', style: TextStyle(fontSize: 15, color: CupertinoColors.systemGrey)),
                  SizedBox(height: 40),
                  
                  CupertinoTextField(
                    padding: EdgeInsets.all(16),
                    placeholder: 'Correo',
                    prefix: Padding(padding: EdgeInsets.only(left: 15), child: Icon(CupertinoIcons.mail, color: CupertinoColors.systemGrey)),
                    decoration: BoxDecoration(color: CupertinoColors.systemGrey6, borderRadius: BorderRadius.circular(12)),
                  ),
                  SizedBox(height: 15),
                  
                  CupertinoTextField(
                    obscureText: true,
                    padding: EdgeInsets.all(16),
                    placeholder: 'Contraseña',
                    prefix: Padding(padding: EdgeInsets.only(left: 15), child: Icon(CupertinoIcons.lock, color: CupertinoColors.systemGrey)),
                    decoration: BoxDecoration(color: CupertinoColors.systemGrey6, borderRadius: BorderRadius.circular(12)),
                  ),
                  SizedBox(height: 30),
                  
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoButton.filled(
                      borderRadius: BorderRadius.circular(12),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          CupertinoPageRoute(builder: (context) => Menu()),
                        );
                      },
                      child: Text('Entrar', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
