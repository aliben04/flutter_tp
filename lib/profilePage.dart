import 'package:flutter/material.dart';


class ProfilePage extends StatelessWidget { 
  // const ProfilePage({Key? key}) : super(key:key); 
  const ProfilePage({super.key});
  @override 
  Widget build(BuildContext context) { 
  return Scaffold( 
    appBar: AppBar( 
      title: Text('Profil'), 
    ), 
    body: Center( 
      child: Column( 
        mainAxisAlignment: MainAxisAlignment.center, 
        children: [ 
          Icon(Icons.person, size: 100), 
          SizedBox(height: 20), 
          Text( 
          'Page de Profil', 
          style: TextStyle(fontSize: 24), 
          ), 
          SizedBox(height: 20), 
          ElevatedButton( 
          onPressed: () { 
          Navigator.pop(context); 
          }, 
          child: Text('Retour'), 
          ), 
        ], 
      ), 
    ), 
  ); 
} 
} 