import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'My Test App', color: Colors.blue, home: Body());
  }
}

class Body extends StatelessWidget {
  List<String> list = List.generate(10, (index) => 'item $index');

  String? query = '', selectedResult = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 82, 184, 158),
        title: const Center(
          child: Text(
            strutStyle: StrutStyle(height: 1.2),
            style: TextStyle(fontSize: 20),
            'Fastest Food Delivery',
          ),
        ),
        leading: IconButton(
          style: ButtonStyle(
            foregroundColor: MaterialStateProperty.all(Colors.white),
          ),
          icon: const Icon(Icons.search),
          onPressed: () {
            showSearch(context: context, delegate: DataSearchDelegate(list));
          },
        ),
      ),

      body: Center(
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            return Card(
              color: const Color.fromARGB(255, 37, 175, 46),
              shape: Border.all(),
              margin: const EdgeInsets.all(9.0),
              child: ElevatedButton(
                onPressed: () {
                  AlertDialog(
                    icon: Icon(Icons.account_box_sharp),
                    iconColor: Colors.deepOrange,
                    iconPadding: EdgeInsets.all(8.0),
                    title: Text('want to see'),
                  );
                },
                child: const Text('Item'),
              ),
            );
          },
        ),
      ),
    );
  }
}

class DataSearchDelegate extends SearchDelegate {
  DataSearchDelegate(this.item);

  final List<String> item;

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Center(child: Text(query));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = item
        .where((item) => item.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = suggestions[index];
        return ListTile(
          title: Text(suggestion),
          onTap: () {
            query = suggestion;
            showResults(context);
          },
        );
      },
    );
  }
}

// DataSearchDelegate(this.items);

// final List<String> items;

// List<String> get _matches => items
//     .where((item) => item.toLowerCase().contains(query.toLowerCase()))
//     .toList();

//   @override
//   List<Widget> buildActions(BuildContext context) => [
//     IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
//   ];

//   @override
//   Widget buildLeading(BuildContext context) => IconButton(
//     icon: const Icon(Icons.arrow_back),
//     onPressed: () => close(context, ''),
//   );

//   @override
//   Widget buildResults(BuildContext context) => _buildItemList(context);

//   @override
//   Widget buildSuggestions(BuildContext context) => _buildItemList(context);

//   Widget _buildItemList(BuildContext context) {
//     final suggested = _matches;
//     return ListView.builder(
//       itemCount: suggested.length,
//       itemBuilder: (context, index) {
//         final item = suggested[index];
//         return ListTile(title: Text(item), onTap: () => close(context, item));
//       },
//     );
//   }
// }
