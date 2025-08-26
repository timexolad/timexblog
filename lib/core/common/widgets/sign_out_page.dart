import 'package:flutter/material.dart';
import 'package:timexblog/core/utils/show_logout_dialog.dart';

enum MenuAction { logout }

class SignOut extends StatefulWidget {

  const SignOut({super.key, });

  @override
  State<SignOut> createState() => _SignOutState();
}

class _SignOutState extends State<SignOut> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<MenuAction>(
      icon: Icon(Icons.menu),
      onSelected: (value) async {
        switch (value) {
          case MenuAction.logout:
       await showLogoutDialog(context);
           
        }
      },
      itemBuilder: (context) {
        return [
          PopupMenuItem<MenuAction>(
            value: MenuAction.logout,
            child: Text('Log out'),
          ),
        ];
      },
    );
  }
}
