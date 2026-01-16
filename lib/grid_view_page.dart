import 'package:flutter/material.dart';

class GridViewPage extends StatelessWidget {
  GridViewPage({super.key});

  final List<String> imageList = [
    "images/p1.jpg",
    "images/p2.jpg",
    "images/p3.jpg",
    "images/p6.jpg",
    "images/p7.jpg",
    "images/p8.jpg",
    "images/p9.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text("Grid With gridDelegate: SliverGridDelegateWithFixedCrossAxisCount()",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            SizedBox(
              height: 600,
              child: GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 16,
                  mainAxisExtent: 200,  //height
                  childAspectRatio: 0.6
                ),
                children: [
                  myBox(1),
                  myBox(2),
                  myBox(3),
                  myBox(4),
                  myBox(5),
                  myBox(6),
                  myBox(7),
                  myBox(8),
                  myBox(1),
                  myBox(1),
                  myBox(1),
                ],

              ),
            ),
            Text("Grid With gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent()",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            SizedBox(
              height:600,
              child: GridView(
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 300,

                ),
                padding: EdgeInsets.all(10),
                reverse: true,
                physics: BouncingScrollPhysics(),
                children: [
                  myBox(1),
                  myBox(2),
                  myBox(3),
                  myBox(4),
                  myBox(5),
                  myBox(6),
                  myBox(7),
                  myBox(8),
                  myBox(1),
                  myBox(1),
                  myBox(1),
                ],

              ),
            ),
            Text("Grid With GridView.count()",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            SizedBox(
              height:400,
              child: GridView.count(
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                scrollDirection: Axis.horizontal,
                physics: ClampingScrollPhysics(),
                cacheExtent: 500,
                childAspectRatio: 1.7,
                crossAxisCount: 1,
                children: [
                  Image.asset("images/p1.jpg",fit: BoxFit.cover,),
                  Image.asset("images/p2.jpg",fit: BoxFit.cover,),
                  Image.asset("images/p3.jpg",fit: BoxFit.cover,),
                  Image.asset("images/p6.jpg",fit: BoxFit.cover,),
                  Image.asset("images/p7.jpg",fit: BoxFit.cover,),
                  Image.asset("images/p8.jpg",fit: BoxFit.cover,),
                  Image.asset("images/p9.jpg",fit: BoxFit.cover,),
                ],

              ),
            ),
            Text("Grid With GridView.extent()",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            SizedBox(
              height:400,
              child: GridView.extent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: 10,
                crossAxisSpacing: 8,
                padding: const EdgeInsets.all(15),
                childAspectRatio: 1.4,
                // scrollDirection: Axis.horizontal,
                children: [
                  myContainer(), myContainer(), myContainer(), myContainer(), myContainer(),
                  myContainer(), myContainer(), myContainer(), myContainer(), myContainer(),
                  myContainer(), myContainer(), myContainer(), myContainer(), myContainer(),
                  myContainer(), myContainer(), myContainer(), myContainer(), myContainer(),
                  myContainer(), myContainer(), myContainer(), myContainer(), myContainer(),
                  myContainer(), myContainer(), myContainer(), myContainer(), myContainer(),


                ],

              ),
            ),
            Text("Grid With GridView.builder()",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            SizedBox(
              height:400,
              child: GridView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: imageList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  // mainAxisExtent: 300,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.7,
                  crossAxisSpacing: 10
                ),
                itemBuilder: (BuildContext context, int index) {
                  return Image.asset(imageList[index],fit: BoxFit.cover,);
                },

              ),
            ),
          ],
        ),
      ),
    );
  }

Widget  myBox(int index) {
    return Container(
      margin: const EdgeInsets.all(8),
      color: Colors.blue,
      alignment: Alignment.center,
      child: Text('$index'),
    );
}

  Widget  myContainer() {
    return Container(
      color: Colors.blueGrey,
      margin: const EdgeInsets.all(5),
    );
  }


}
