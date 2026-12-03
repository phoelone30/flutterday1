import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.pink,
          title: Center(child: const Text('Material App Bar')),
        ),
        body: Body(),
      ),
    );
  }

}

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Text('Settings'),
                onTap: () => print('Settings tapped'),
              ),
              PopupMenuItem(
                child: Text('Item 2'),
                onTap: () => print('Item 2 tapped'),
              ),
            ],

            // child: const Text('Elevated Button'),
          ),
        ],
      ),
    );
  }
}
