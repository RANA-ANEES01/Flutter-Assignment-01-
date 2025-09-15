import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
   
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BidPage(),
    );
  }
}
//BIDD PAge
class BidPage extends StatefulWidget{
  const BidPage({super.key});
  @override _BidPageState createState() => _BidPageState();
}
class _BidPageState extends State<BidPage>{
  int _currentBid = 0;
  void _increaseBid(){
    setState((){
      _currentBid += 50;
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(
        title: const Text("Biding Page"),
        backgroundColor: Colors.red,
      ),
      body:Center(child: Column(
        mainAxisAlignment:MainAxisAlignment.center,
        children: [
          Text(
            "CurrentMaxium Bid: \$$_currentBid",
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height:20),
          ElevatedButton(onPressed:_increaseBid,
           child: const Text(
            "Increase Bid by \$50",
            style: TextStyle(fontSize: 18),
           ))

        ],),)
);
  }
}

