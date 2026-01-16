import 'package:flutter/material.dart';
import 'package:statefulwidget_practice/users.dart';

class Seperator extends StatelessWidget {
  const Seperator({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 300,
            child: ListView.separated(
                separatorBuilder: (BuildContext context, int index){
                  return const Divider(height: 1,);
                },
                itemBuilder: (BuildContext context, int index){
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage:  AssetImage(users[index].image),
                    ),
                    title: Text(users[index].name),
                    subtitle: Text(users[index].profession),
                  );
                },
                itemCount: users.length),
          ),
          SizedBox(height: 50,child: Text("Use Seperator for view AD between Lists",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),),
          SizedBox(
            height: 220,
            child: ListView.separated(
                separatorBuilder: (BuildContext context, int index){
                  return (index + 3)%2==0 ? ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Text(
                          "A",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                        ),
                      ),
                    ),
                    title: const Text("Advertiser"),
                    subtitle: const Text("Information About Ad"),
                    trailing: Container(
                      height: 20,
                      width: 30,
                      alignment: Alignment.center,
                      color: Colors.orange.shade400,
                      child: const Text("ad",style: TextStyle(color: Colors.white,fontSize: 11),),
                    ),
                  ): SizedBox(height: 0,width: 0,);
                },
                itemBuilder: (BuildContext context, int index){
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage:  AssetImage(users[index].image),
                    ),
                    title: Text(users[index].name),
                    subtitle: Text(users[index].profession),
                  );
                },
                itemCount: users.length),
          ),
        ],
      ),
    );
  }
}
