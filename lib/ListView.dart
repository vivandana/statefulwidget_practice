import 'package:flutter/material.dart';

class ListviewPage extends StatelessWidget {
  const ListviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text("Normal ListView",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 250,
              child: ListView(
                children: [
                  Container(height: 100,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(height: 100,color: Colors.red,alignment: Alignment.center,child: Text("Item 2")),
                  Container(height: 100,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3")),
                  Container(height: 100,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4")),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with horizontal scrolling",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(width: 200,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(width: 200,color: Colors.red,alignment: Alignment.center,child: Text("Item 2"),),
                  Container(width: 200,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3"),),
                  Container(width: 200,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4"),),
                  Container(width: 200,color: Colors.lightGreen,alignment: Alignment.center,child: Text("Item 5"),),
                  Container(width: 200,color: Colors.lightBlueAccent,alignment: Alignment.center,child: Text("Item 6"),),
                  Container(width: 200,color: Colors.purple,alignment: Alignment.center,child: Text("Item 7"),),
                  Container(width: 200,color: Colors.orangeAccent,alignment: Alignment.center,child: Text("Item 8"),),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with vertical reverse",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 250,
              child: ListView(
                reverse: true,
                children: [
                  Container(height: 100,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(height: 100,color: Colors.red,alignment: Alignment.center,child: Text("Item 2")),
                  Container(height: 100,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3")),
                  Container(height: 100,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4")),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with horizontal reverse",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 110,
              child: ListView(
                reverse: true,
                scrollDirection: Axis.horizontal,
                children: [
                  Container(width: 200,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(width: 200,color: Colors.red,alignment: Alignment.center,child: Text("Item 2"),),
                  Container(width: 200,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3"),),
                  Container(width: 200,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4"),),
                  Container(width: 200,color: Colors.lightGreen,alignment: Alignment.center,child: Text("Item 5"),),
                  Container(width: 200,color: Colors.lightBlueAccent,alignment: Alignment.center,child: Text("Item 6"),),
                  Container(width: 200,color: Colors.purple,alignment: Alignment.center,child: Text("Item 7"),),
                  Container(width: 200,color: Colors.orangeAccent,alignment: Alignment.center,child: Text("Item 8"),),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with bouncing effect & Never Scrollable Effect",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 250,
              child: ListView(
                physics: BouncingScrollPhysics(),
                // physics: NeverScrollableScrollPhysics(),
                children: [
                  Container(height: 100,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(height: 100,color: Colors.red,alignment: Alignment.center,child: Text("Item 2")),
                  Container(height: 100,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3")),
                  Container(height: 100,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4")),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with Padding",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 250,
              child: ListView(
                padding: EdgeInsets.all(10),
                children: [
                  Container(height: 100,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(height: 100,color: Colors.red,alignment: Alignment.center,child: Text("Item 2")),
                  Container(height: 100,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3")),
                  Container(height: 100,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4")),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with Shrinkwrap",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            Container(
              margin: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black)
              ),
              height: 300,
              width: 1500,
              // height: 250,
              child: ListView(
                shrinkWrap: true,
                children: [
                  Container(height: 100,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(height: 100,color: Colors.red,alignment: Alignment.center,child: Text("Item 2")),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with itemExtent(every element height same as itemExtent value)",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 200,
              child: ListView(
                itemExtent: 150,
                children: [
                  Container(height: 50,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(height: 20,color: Colors.red,alignment: Alignment.center,child: Text("Item 2")),
                  Container(height: 30,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3")),
                  Container(height: 70,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4")),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with itemExtent(every element width same as itemExtent value(when it's scrolling axis is horizontal))",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                itemExtent: 250,
                children: [
                  Container(width: 170,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(width: 140,color: Colors.red,alignment: Alignment.center,child: Text("Item 2"),),
                  Container(width: 120,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3"),),
                  Container(width: 90,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4"),),
                  Container(width: 100,color: Colors.lightGreen,alignment: Alignment.center,child: Text("Item 5"),),
                  Container(width: 67,color: Colors.lightBlueAccent,alignment: Alignment.center,child: Text("Item 6"),),
                  Container(width: 80,color: Colors.purple,alignment: Alignment.center,child: Text("Item 7"),),
                  Container(width: 100,color: Colors.orangeAccent,alignment: Alignment.center,child: Text("Item 8"),),
                ],
              ),
            ),
            SizedBox(height: 10,),
            Text("ListView with prototypeItem: SizedBox(width:200,height:300))",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            Divider(thickness: 2,),
            SizedBox(height: 10,),
            Text("ListView with primary,keyboardDismissBehaviour)",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            SizedBox(height: 10,),
            SizedBox(
              height: 250,
              child: ListView(
                primary: true,
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                children: [
                  Padding(padding: EdgeInsets.all(18),child: TextField(),),
                  Container(height: 100,color: Colors.green,alignment: Alignment.center,child: Text("Item 1"),),
                  Container(height: 100,color: Colors.red,alignment: Alignment.center,child: Text("Item 2")),
                  Container(height: 100,color: Colors.yellow,alignment: Alignment.center,child: Text("Item 3")),
                  Container(height: 100,color: Colors.pink,alignment: Alignment.center,child: Text("Item 4")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
