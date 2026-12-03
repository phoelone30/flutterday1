import 'package:flutter/material.dart';

class Secondpage extends StatelessWidget {
  const Secondpage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Card(
            color: Colors.deepOrange,
            shape: Border.all(),
            margin: EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){}, child: Text('data')),
          ),
        ],
      ),
    );
  }
}
