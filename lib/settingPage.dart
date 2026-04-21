import 'package:flutter/material.dart';



class SettingPage extends StatelessWidget{
  const SettingPage({super.key});
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text("Setting"),
    ),
    body: Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.settings,size: 100,),
        SizedBox(height: 20,),
        Text("Page de setting",style: TextStyle(fontSize: 24),),
        SizedBox(height: 20,),
        ElevatedButton(onPressed: (){
          Navigator.pop(context);
        },
        child: Text("Retour"),
        )
      ],
    ),
    ),
  );
  }
}