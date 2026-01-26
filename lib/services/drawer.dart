import 'package:flutter/material.dart';
import 'package:store_app/pages/login_page.dart';
import 'package:store_app/services/auth_service.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  final auth = AuthService();
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ElevatedButton(
        onPressed: () async {
          await auth.signOut();
          await Navigator.push(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute<dynamic>(
              builder: (context) => const LoginPage(),
            ),
          );
        },
        child: const Text('Logout'),
      ),
    );
  }
}
