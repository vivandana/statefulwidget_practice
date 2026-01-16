import 'package:flutter/material.dart';

class HoriListInsideVerList extends StatefulWidget {
  const HoriListInsideVerList({super.key});

  @override
  State<HoriListInsideVerList> createState() => _HoriListInsideVerListState();
}

class _HoriListInsideVerListState extends State<HoriListInsideVerList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            height: 200,
            margin: const EdgeInsets.all(10),
            alignment: Alignment.center,
            color: Colors.orangeAccent.shade100,
            child: Text('Item 1'),
          ),
          Container(
            height: 200,
            margin: const EdgeInsets.all(10),
            alignment: Alignment.center,
            color: Colors.orangeAccent.shade100,
            child: Text('Item 2'),
          ),
          // Horizontal List
         SizedBox(
           height: 150,
           child: ListView(
             scrollDirection: Axis.horizontal,
             children: [
               Container(
                 width: 140,
                 margin: const EdgeInsets.all(10),
                 alignment: Alignment.center,
                 color: Colors.orangeAccent.shade400,
                 child: Text('Item 1'),
               ),
               Container(
                 width: 140,
                 margin: const EdgeInsets.all(10),
                 alignment: Alignment.center,
                 color: Colors.orangeAccent.shade400,
                 child: Text('Item 2'),
               ),
               // Horizontal List

               Container(
                 width: 140,
                 margin: const EdgeInsets.all(10),
                 alignment: Alignment.center,
                 color: Colors.orangeAccent.shade400,
                 child: Text('Item 3'),
               ),
               Container(
                 width: 140,
                 margin: const EdgeInsets.all(10),
                 alignment: Alignment.center,
                 color: Colors.orangeAccent.shade400,
                 child: Text('Item 4'),
               ),
               Container(
                 width: 140,
                 margin: const EdgeInsets.all(10),
                 alignment: Alignment.center,
                 color: Colors.orangeAccent.shade400,
                 child: Text('Item 5'),
               ),
             ],

           ),
         ),
          Container(
            height: 200,
            margin: const EdgeInsets.all(10),
            alignment: Alignment.center,
            color: Colors.orangeAccent.shade100,
            child: Text('Item 3'),
          ),
          Container(
            height: 200,
            margin: const EdgeInsets.all(10),
            alignment: Alignment.center,
            color: Colors.orangeAccent.shade100,
            child: Text('Item 4'),
          ),
          Container(
            height: 200,
            margin: const EdgeInsets.all(10),
            alignment: Alignment.center,
            color: Colors.orangeAccent.shade100,
            child: Text('Item 5'),
          ),
        ],

      ),
    );
  }
}
