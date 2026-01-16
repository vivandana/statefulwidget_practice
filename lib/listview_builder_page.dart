import 'package:flutter/material.dart';

class ListviewBuilderPage extends StatelessWidget {
  const ListviewBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 50,
          itemBuilder: (BuildContext context, int index){
            return Card(
              child: ListTile(
                title: Text('Item $index'),
                // title: Text('Item ${index+1}'),
              ),
            );
          },
      )
    );
  }
}
