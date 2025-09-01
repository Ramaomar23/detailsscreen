import 'package:flutter/material.dart';

 class Profilepage extends StatelessWidget
 {
   const Profilepage ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Profile"),
        backgroundColor:  Colors.orange,
        elevation: 0,
      ),
      body: Padding(padding: const EdgeInsets.all(25),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage(
                "assets/images/NtSJGbxVeP9lJdmNwN8WClhqi2kQa0GcC7x2nyUW.jpg"),
          ),
          SizedBox(height: 15,),
          const Text("Rama Hijazi" ,style: TextStyle(fontSize: 22,
          fontWeight:FontWeight.bold),
          ),
          const Text("ramahijazi@gmail.com",style: TextStyle(fontSize: 17, color: Colors.grey),
          ),
          SizedBox(height: 20,),
          ListTile(
            leading: Icon(Icons.person,
            color: Colors.orange,),
            title: Text("My Account",),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: (){},
          ),
          SizedBox(height: 20,),

          ListTile(
            leading: Icon(Icons.notifications,
              color: Colors.orange,),
            title: Text("Notification"),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: (){},
          ),
          SizedBox(height: 20,),
          ListTile(
            leading: Icon(Icons.settings,
              color: Colors.orange,),
            title: Text("settings"),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: (){},
          ),
          SizedBox(height: 20,),
          ListTile(
            leading: Icon(Icons.logout,
              color: Colors.orange,),
            title: Text("Logout"),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: (){},
          ),
        ],
      ),
      ),
    );
  }
 }
 