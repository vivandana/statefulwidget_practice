import 'package:flutter/material.dart';

class Interactivescrollindicator extends StatefulWidget {
  const Interactivescrollindicator({super.key});

  @override
  State<Interactivescrollindicator> createState() => _InteractivescrollindicatorState();
}

class _InteractivescrollindicatorState extends State<Interactivescrollindicator> {

  final List<Color> _colors = const [
    Color(0xFF1ABC9C),
    Color(0xFF50BC1A),
    Color(0xFFEF3A22),
    Color(0xFF941ABC),
    Color(0xFF1A4DBC),
    Color(0xFF1AA4BC),
    Color(0xFFEDBF28),
    Color(0xFFBC1A9C),
    Color(0xFF1A4DBC),
    Color(0xFF5FB5F1),
    Color(0xFF000000),
    Color(0xFFB8E1E6),
    Color(0xFF28F309),
    Color(0xFF6E11D2),
    Color(0xFF1182D2),
  ];
  
  final _containerHeight = 700.0;
  final ScrollController _scrollController = ScrollController();
  int _currentScrollIndex = 0;

  @override @override
  void initState() {
    super.initState();

  //   add interactiveity
    _scrollController.addListener(_updateScrollIndex);
  }

  void _updateScrollIndex(){
    setState(() {
      _currentScrollIndex = _scrollController.offset ~/ _containerHeight;
    });
  }

  void _onNumberTap(int index){
    _scrollController.animateTo(
        index * _containerHeight,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeIn
    );

    setState(() {
      _currentScrollIndex = index;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose(); // ✅ MUST
    super.dispose();
  }
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 80,
            width: double.infinity,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
                 itemBuilder: (BuildContext context, int index) {
                   return InkWell(
                     onTap: (){
                       _onNumberTap(index);
                     },
                     child: Container(
                       alignment: Alignment.center,
                       height: 30,
                       width: 60,
                       margin: EdgeInsets.all(10),
                       decoration: index == _currentScrollIndex ? BoxDecoration(
                         border: Border(
                           bottom: BorderSide(
                             color: _colors[index],
                             width: 2,
                           )
                         )
                       ) : null ,
                       child: Text("${index+1}",style: TextStyle(fontSize: 20,color: Colors.black,fontWeight: FontWeight.bold),),
                     ),
                   );
                 },
              itemCount: _colors.length,

            ),
          ),
          Expanded(
              child: ListView.builder(
                controller: _scrollController,
                itemCount: _colors.length,
                  itemBuilder: (context,index){
                    return Container(
                      alignment: Alignment.center,
                      height: _containerHeight,
                      color: _colors[index],
                      child: Text("${index+1}",style: TextStyle(fontSize: 100,color: Colors.white,fontWeight: FontWeight.bold),),
                    );
                  }
              )
          )
        ],
      ),
    );
  }
}
