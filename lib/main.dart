import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Material App', home: Body());
  }
}

class Body extends StatelessWidget {
  List<String> list = List.generate(10, (index) => 'This is index $index');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 72, 189, 43),
        title: const Center(child: Text('Material App')),
      ),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.deepOrange,
            shape: Border.all(),
            margin: EdgeInsets.all(8.0),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(index.toString()),
              ),
              title: Text(list[index]),
              subtitle: Text('This is subtitle $index'),
            ),
          );
        },
      ),
    );
  }
}
