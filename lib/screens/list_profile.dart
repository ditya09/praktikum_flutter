import 'package:flutter/material.dart';
import 'detail_profile.dart';
import '../models/profile.dart';

class ListProfile extends StatefulWidget {
  const ListProfile({super.key});

  @override
  State<ListProfile> createState() => _ListProfileState();
}

class _ListProfileState extends State<ListProfile> {

  List<Profile> profiles = [];

void addItem() {
  setState(() {
    profiles.add(
      Profile(
        id: profiles.length + 1,  
        name: "Profile ${profiles.length + 1}",
        bio: "Bio ${profiles.length + 1}",
        phone: "0812345678 ${profiles.length + 1}",
        photo: "assets/image/profile.jpg",
        cover: "assets/image/background1.jpg",
        desc29: "Deskripsi ${profiles.length + 1}",
      ),
    );
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List Profile"),
        backgroundColor: Colors.blue,
      ),

body: ListView.builder(
  itemCount: profiles.length,
  itemBuilder: (context, index) {

    final item = profiles[index];

    return Dismissible(
      key: ValueKey(item.id),

      background: Container(
        color: Colors.grey,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      secondaryBackground: Container(
        color: Colors.grey,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      onDismissed: (direction) {
        setState(() {
          profiles.removeAt(index);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${item.name} dihapus")),
        );
      },

      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: AssetImage(item.photo),
        ),
        title: Text(item.name),
        subtitle: Text(item.bio),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailProfile(
                profile: item,
              ),
            ),
          );
        },
      ),
    );
  },
),

      floatingActionButton: FloatingActionButton(
        onPressed: addItem,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
      ),
    );
  }
}