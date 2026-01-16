import 'package:flutter/material.dart';
import 'package:statefulwidget_practice/users.dart';

class ListViewCustom extends StatelessWidget {
  const ListViewCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 200,
              child: ListView.custom(
                //Instance of SliverChildBuilderDelegate(),
                  childrenDelegate: SliverChildListDelegate([
                    _getItem(0),
                    _getItem(1),_getItem(2),_getItem(3),_getItem(4),_getItem(5),_getItem(6),
                  ])
              ),
            ),
            SizedBox(height: 20,),
            Scrollbar(
              trackVisibility: true,
              thickness: 5,
              radius:const Radius.circular(10),
              interactive: true,
              child: SizedBox(
                height: 200,
                child: ListView.custom(
                  //Instance of SliverChildBuilderDelegate(),
                    childrenDelegate: SliverChildBuilderDelegate(
                        (BuildContext context, int index){
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: AssetImage(users[index].image),
                            ),
                            title: Text(users[index].name),
                            subtitle: Text(users[index].profession),
                          );
                        },
                      childCount: users.length
                    )
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

Widget _getItem(int index) {
    return  Container(
      alignment: Alignment.center,
      height: 120,
      color: Colors.blue.shade100,
      margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
      child: Text('Item No $index',style:const TextStyle(
        fontSize: 18
      ),),
    );
}
}
