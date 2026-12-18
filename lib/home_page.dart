import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "The current value of counter is",
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
              Text("$counter", style: TextStyle(fontSize: 30)),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          FloatingActionButton(
            onPressed: (){
              if(counter>0){
                counter--;
                print(counter);
                setState(() {

                });
              }
            },
            child: Icon(CupertinoIcons.minus),
            backgroundColor: Colors.amber,
          ),
          FloatingActionButton(
            onPressed: (){
              counter++;
              print(counter);
              setState(() {

              });
            },
            child: Icon(Icons.add),
            backgroundColor: Colors.amber,
          ),
        ],
      ),
    );
  }
}
