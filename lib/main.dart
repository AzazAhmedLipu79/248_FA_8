import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const profileData = {
  'name': 'John Doe',
  'imageUrl': 'https://avatars.githubusercontent.com/u/79096707',
  'batch': '62th',
  'department': 'CSE',
  'info': [
    {'icon': Icons.person_outline, 'text': 'ID: 0182320012101248'},
    {'icon': Icons.email, 'text': 'Email: lipuahmedazaz79@gmail.com'},
    {'icon': Icons.phone, 'text': 'Phone: +880 1755 123456'}
  ],
};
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
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      home: Scaffold(
        appBar: AppBar(
          title: Text('Digital ID Card'),
          centerTitle: true,
            backgroundColor: Color.fromRGBO(96, 125, 139, 1),
            titleTextStyle: TextStyle(

            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        body: Center(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            height:450,
            constraints: BoxConstraints(maxWidth: 400), 
            // add background color and border radius
            decoration: BoxDecoration(
                color: Color.fromRGBO(247, 242, 250, 1),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(0, 3), // changes position of shadow
                ),
              ],
            ),  
            child: Column( 
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(profileData['imageUrl']! as String),
                ),
                SizedBox(height: 10),
                Text(
                  '${profileData['name']}',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Batch: ${profileData['batch']}, Department of ${profileData['department']}',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[700],
                  ),   
                ), 
                Divider(
                  height: 30,
                  thickness: 2,
                  color: Colors.grey,
                ),

              Padding(padding:  EdgeInsets.symmetric(horizontal: 15),
              child:
              Column(
                children: [
                  for (var item in profileData['info'] as List<Map<String, dynamic>>) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        children: [
                                 
                          Icon(item['icon'] as IconData, color: Colors.grey[800]),
                          SizedBox(width: 10),
                          Expanded( // <-- important to prevent overflow
                            child: Text(
                              item['text'] as String,
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                  ],
                ],
              )
  
              )
              ],
            
            ),
          )
        )
      ),
    );
  }
}
 