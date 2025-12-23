import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          const SizedBox(height: 20),
          const Stack(
            children: [
              CircleAvatar(
              radius: 50.0,
              backgroundImage: NetworkImage(
                  'https://pbs.twimg.com/media/G8xx5Hsa4AAcHtZ?format=jpg&name=medium'),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: CircleAvatar(
                radius: 15,
                backgroundColor: Colors.blue,
                child: Icon(
                  Icons.edit,
                  color: Colors.white,
                  size: 15.0,
                ),
              ),
            ),
            ]
          ),
          const SizedBox(height: 20),
          const Text(
            "User Name",
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 0, 0, 0),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
            ),
            onPressed: (){}, 
            child: const Text("Edit Profile")
            )
        ],
      ),
    ),
    
   );
  }
}