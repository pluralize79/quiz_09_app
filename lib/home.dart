import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late int selectedDan;
  late List<int> dan;

  @override
  void initState() {
    super.initState();
    selectedDan = 0;
    dan = List.generate(8, (index) => index+2);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$selectedDan단'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 300,
              height: 250,
              child: CupertinoPicker(
                itemExtent: 50, 
                scrollController: FixedExtentScrollController(),
                onSelectedItemChanged: (value) {
                  selectedDan = value+2;
                  setState(() {});
                }, 
                children: List.generate(
                  8, 
                  (index) => Center(
                    child: Text("${dan[index]}단"),
                  )
                )
              ),
            ),
            Container(
              width: 200,
              height: 200,
              color: Colors.blueGrey,
              child: Column(
                children: List.generate(9, (index) => Text(
                    '$selectedDan X ${index+1} = ${(selectedDan*(index+1)).toString().padLeft(2,'0')}'
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );

  }
}