import 'package:flutter/material.dart';

class Scrollcontrollerpage extends StatefulWidget {
  Scrollcontrollerpage({Key? key}): super(key:key);

  @override
  State<Scrollcontrollerpage> createState() => _ScrollcontrollerpageState();
}



class _ScrollcontrollerpageState extends State<Scrollcontrollerpage> {
  // Basic ScrollController
  final ScrollController _scrollController = ScrollController();

  String _scrollLocation = 'Reached Start';

  @override
  void initState() {
    // Getting Current Scroll Position
    _scrollController.addListener(_listentToScrollMoments
            // (){
      // print(_scrollController.offset);
      // print(_scrollController.position.pixels);
      // print(_scrollController.offset);
    // }
    );
    super.initState();
  }

  void _listentToScrollMoments(){
    String currentLocation = '';
    if(_scrollController.offset == _scrollController.position.minScrollExtent){
      currentLocation = 'Reached Start';
    }
    else if(_scrollController.offset == _scrollController.position.maxScrollExtent){
      currentLocation = 'Reached End';
    }
    else {
      currentLocation = 'In Between List';
    }
    
    setState(() {
      _scrollLocation = currentLocation;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(_scrollLocation),
      ),
      body: ListView.builder(
        itemCount: 20,
          controller: _scrollController,
          itemBuilder: (context,index){
        return Container(
          height: 100,
          alignment: Alignment.center,
          color: index % 2 == 0? Colors.blue.shade100:Colors.orangeAccent.shade100,
          child: Text('Item $index'),
        );
      }),
      // moving to top & bottom of lists
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            child: const Icon(Icons.arrow_upward),
              onPressed: (){
                _scrollController.animateTo(
                    // _scrollController.position.minScrollExtent,
                    // item/index wise scrolling
                    _scrollController.offset - 100,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn
                );
              }
          ),
          FloatingActionButton(
              child: const Icon(Icons.arrow_downward),
              onPressed: (){
                _scrollController.animateTo(
                    // _scrollController.position.maxScrollExtent,
                    // item/index wise scrolling ----- here 100 is height of each container
                    _scrollController.offset + 100,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn
                );
                // _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
              },

          ),
        ],
      ),
    );
  }
}
