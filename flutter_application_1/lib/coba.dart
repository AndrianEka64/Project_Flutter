import 'package:flutter/material.dart';

void main() {
  runApp(const BelajarFlutter());
}
class BelajarFlutter extends StatelessWidget {
  const BelajarFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belajar Flutter',
      debugShowCheckedModeBanner:false,
      home: Scaffold(
        backgroundColor: Colors.yellow[200],
        appBar: AppBar(
          title: Center(
            child: Text(
              'Ini AppBar',
              style: TextStyle(
                color: Colors.white,
              ),
              ),
            ),
          backgroundColor: Colors.red[700],  
          leading: Icon(Icons.home, size:40, color: Colors.white,),
          actions: [Icon(Icons.search, size: 40, color: Colors.white,), SizedBox(width: 10,)],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Center(
              //   child: Text(
              //     'Hello World!!', 
              //     style: TextStyle(
              //       fontSize: 50, color: Colors.blue[200],
              //     ),
              //     ),
              // ),
              // Icon(Icons.settings, size: 150, color: Colors.green[300],),
                SizedBox(height: 10,),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                    SizedBox(width: 10,),
                    Container(width: 100, height: 100,color: Colors.amber,child: Text('Row'),),
                  ],
                                ),
                ),  
              SizedBox(height: 10,),
              Container(width: 430, height: 100,color: Colors.amber, child: Text('Ikut Column'),),
              SizedBox(height: 10,),
              Container(width: 430, height: 100,color: Colors.amber,child: Text('Ikut Column'),),
              SizedBox(height: 10,),
              Container(
                width: MediaQuery.of(context).size.width*0.9,
                height: MediaQuery.of(context).size.height*0.2,
                color: Colors.amber,
                child: Text('Ikut Column'),
                ),
              SizedBox(height: 10,),
              Container(
                width: MediaQuery.of(context).size.width*0.9,
                height: MediaQuery.of(context).size.height*0.2,
                color: Colors.amber,
                child: Text('Ikut Column'),
                ),
                // SizedBox(height: 10,),
                // Card(
                //   child: Column(
                //   crossAxisAlignment: CrossAxisAlignment.stretch,
                //     children: [
                //       Icon(Icons.home, size: 50, color: Colors.black,),
                //       Text('Home',style: TextStyle(fontSize: 20),),
                //     ],
                //   )
                // )
            ],
          ),
        ),
      ),
    );
  }
}