import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test5/providers/user.dart';
import 'package:test5/screens/user_list.dart';

void main() {
  runApp(const Test());
}

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const UserListScreen(),
      ),
    );
  }
}
