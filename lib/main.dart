import 'package:flutter/material.dart';
import 'package:statefulwidget_practice/ListView.dart';
import 'package:statefulwidget_practice/car_slider.dart';
import 'package:statefulwidget_practice/seperator.dart';
import 'package:statefulwidget_practice/tap_num_to_scroll.dart';

import 'ScrollControllerPage.dart';
import 'forms/text_field_page.dart';
import 'grid_view_page.dart';
import 'hori_list_inside_ver_list.dart';
import 'interactivescrollindicator.dart';
import 'lazy_ondemand_loading.dart';
import 'list_view_custom.dart';
import 'listview_builder_page.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      title: "First Stateful App",
      color: Colors.grey,
      darkTheme: ThemeData.dark(),
      // initialRoute: '/',
      home: Demo(),
    );
  }
}


class Demo extends StatefulWidget{
 @override
  State<Demo> createState() => _DemoState();
}
class _DemoState extends State<Demo>{

  int counter = 0;

  void increment(){
    setState(() {
      counter++;
    });
  }

  void decrement(){
    setState(() {
      counter--;
    });
  }

  void reset(){
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
               mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                          Wrap(
                            spacing: 10,runSpacing: 10,
              children: [

                ElevatedButton(
                    onPressed: increment,
                    child: Text('Increment')
                ),
                Text("$counter",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                ElevatedButton(
                    onPressed: decrement,
                    child: Text('Decrement')
                ),
                ElevatedButton(
                    onPressed: reset,
                    child: Text('Reset')
                ),
              ],
            ),
                          SizedBox(height: 50,),
                          Wrap(
              runSpacing: 10,
              spacing: 20,
              children: [
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ListviewPage()));
                    },
                    child: Text('ListView')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ListviewBuilderPage()));
                    },
                    child: Text('Listview.builder')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LazyOndemandLoading()));
                    },
                    child: Text('OnDemand & lazyLoading')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Seperator()));
                    },
                    child: Text('ListView.seperated')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ListViewCustom()));
                    },
                    child: Text('ListView.custom')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>TapNumToScroll()));
                    },
                    child: Text('Tap Number To Scroll')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Scrollcontrollerpage()));
                    },
                    child: Text('ScrollController')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Interactivescrollindicator()));
                    },
                    child: Text('InterActive Scroll Indicator')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HoriListInsideVerList()));
                    },
                    child: Text('Horizontal List Inside Vertical List')
                ),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>GridViewPage()));
                    },
                    child: Text('GridView')
                ),

              ],
            ),
                          SizedBox(height: 50,),
                          Wrap(
                          runSpacing: 10,
                          spacing: 20,
                          children: [
                            ElevatedButton(
                                onPressed: (){
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>TextFieldPage()));
                                },
                                child: Text('TextField')
                            ),
                            ElevatedButton(
                                onPressed: (){
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MyCarousel()));
                                },
                                child: Text('Carosel')
                            ),
                          ],
                        ),
                          SizedBox(height: 50,),

                      ],
                    ),
          )),
    );
  }
}

