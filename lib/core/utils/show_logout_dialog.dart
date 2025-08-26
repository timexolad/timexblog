import 'package:flutter/material.dart';
import 'package:timexblog/features/auth/presentation/pages/login_page.dart';

Future<bool> showLogoutDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('sign out'),
        content: Text('are you sure you want to signout?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            child: Text('cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => LoginPage()));
            },
            child: Text('yes'),
          ),
        ],
      );
    },
  ).then((value) => value ?? false);
}
