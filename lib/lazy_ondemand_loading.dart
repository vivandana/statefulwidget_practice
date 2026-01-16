import 'package:flutter/material.dart';
import 'package:statefulwidget_practice/users.dart';

class LazyOndemandLoading extends StatelessWidget {
  const LazyOndemandLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 500,
              child: ListView.builder(
                  itemCount: 20,
                  itemBuilder: (BuildContext context, int index){
                    return getItem(index);
                  }
              ),
            ),
            SizedBox(height: 30,),
            SizedBox(
              height: 500,
              child: ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (BuildContext context, int index){
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage:  AssetImage(users[index].image),
                      ),
                      title: Text(users[index].name),
                      subtitle: Text(users[index].profession),
                    );
                  }
              ),
            ),
          ],
        ),
      )
    );
  }

Widget getItem(int index) {
    print('getItem called $index');
    return Container(
      margin: EdgeInsets.all(16),
      alignment: Alignment.center,
      height: 200,
      color: Colors.cyan,
      child: Text("Item $index",style: const TextStyle(fontSize: 25),),
    );
}
}
