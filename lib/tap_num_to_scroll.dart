import 'package:flutter/material.dart';

class TapNumToScroll extends StatefulWidget {
  const TapNumToScroll({Key? key}) : super(key: key);

  @override
  State<TapNumToScroll> createState() => _TapNumToScrollState();
}

class _TapNumToScrollState extends State<TapNumToScroll> {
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

  final double _containerHeight = 300.0;
  final ScrollController _scrollController = ScrollController();

  void _scrollToTap(int index) {
    _scrollController.animateTo(
      index * _containerHeight,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose(); // ✅ IMPORTANT
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _colors.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () => _scrollToTap(index),
                  child: Container(
                    height: 50,
                    width: 50,
                    margin: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                    alignment: Alignment.center,
                    color: _colors[index],
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: _colors.length,
              itemBuilder: (context, index) {
                return Container(
                  height: _containerHeight,
                  color: _colors[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
