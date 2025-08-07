import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FutureBuilderPage extends StatelessWidget {
  const FutureBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Future Builder"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: FutureBuilder(
          future: getFutureBuilder(),
          builder: (context, snapshot) {
            if(snapshot.connectionState== ConnectionState.waiting){
             return Center(child: CircularProgressIndicator(),);
            }
            else{
             return Text("Future: - ${snapshot.data}");
            }
            
              
          },
        ),
      ),
    );
  }
}

Future<String> getFutureBuilder() async {
  var result=await Future.delayed(Duration(seconds: 3),() {
    return "This is a future builder result";
  },);
  return result;
}
