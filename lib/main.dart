import 'package:flutter/material.dart';
import 'package:tp_flutter/profilePage.dart';
import 'package:tp_flutter/settingPage.dart';

void main() {
   runApp(const MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      title: "tp Exame",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.greenAccent),useMaterial3: true
      ),home: const MyhomePage(title: 'Ma Carte'),
    );
  }
}
class MyhomePage extends StatefulWidget{
  const MyhomePage({super.key,required this.title});
  final String title;
  
  
  @override 
  State<StatefulWidget> createState()=> _MyHomePageState() ;

}
class _MyHomePageState extends State<MyhomePage>{


  int likes=0;
  bool isLiked=false;
  bool isRserver=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer:_buildDrawer(context) ,
      body: Padding(
         padding: const EdgeInsets.all(16.0),
       child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        
        children: [
          Container(
            height: 200,
            width: double.infinity,
              decoration: BoxDecoration(
              image: DecorationImage(
              image: AssetImage("assets/images/kesh.jpg"),
              fit: BoxFit.cover,
              )         ,
            ),

          ),
          SizedBox(height: 10,),
          Text(
            "Marrakech",
            style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),
            ),
          Text(
            "Ville touristique magnifique au Maroc."
            ),
            Text(
              "Prix: 500 DH",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 15,),
            Row(
              children: [
                Row(
                    children: [
                      IconButton(icon: Icon(
                        isLiked ?Icons.favorite:Icons.favorite_border,
                        color: isLiked ? Colors.red:Colors.black,
                      ),
                      onPressed: (){
                        setState(() {
                          isLiked=!isLiked;
                          likes+=isLiked?1:-1;
                        });
                      },),Text("$likes"),
                    ],
                )
              ],
            ),
            ElevatedButton(
                  onPressed: () {
                    setState(() {
                      isRserver = !isRserver;
                    });
                  },
                  child: Text(isRserver?"Réservé":"Réserver"),
                ),
        ],
       ),
       
      ),

    );
  }
}
Widget _buildDrawer(BuildContext context) { 
  return Drawer( 
    child: ListView( 
      padding: EdgeInsets.zero,  // Supprime le padding par défaut 
      children: [ 
        // Drawer Header sera ajouté ici 
        DrawerHeader(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Icon(Icons.person,
                size: 40,
                color: Theme.of(context).colorScheme.primary,),
              ),

              SizedBox(height: 10,),
              Text("Menu de Navigation",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24
              ),
              ),

              Text("Application flutter",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16
              ),
              )
            ],
          ),
        ),
        ListTile(
          leading: Icon(Icons.home),
          title: Text("Accueil"),
          onTap:(){
            Navigator.pop(context);

          } ,
        ),
        ListTile(
          leading: Icon(Icons.person),
          title: Text("Profil"),
          onTap:(){
            Navigator.push(context,
            MaterialPageRoute(builder: (context) => ProfilePage())
            );

          } ,
        ),
        ListTile(
          leading: Icon(Icons.settings),
          title: Text("Parametres"),
          trailing: Icon(Icons.arrow_forward_ios),
          onTap:(){
            Navigator.push(context,
            MaterialPageRoute(builder: (context)=> SettingPage()));

          } ,
        ),
        ListTile(
          leading: Icon(Icons.help),
          title: Text("Aide"),
          onTap:(){
            Navigator.pop(context);

          } ,
        ),
        ListTile(
          leading: Icon(Icons.logout,color:  Colors.red),
          title: Text("Déconnexion",style: TextStyle(color: Colors.red),),
          onTap:(){
            Navigator.pop(context);

          } ,
        )
      // ListTiles seront ajoutés ici 
      ], 
      ),
       ); 
} 