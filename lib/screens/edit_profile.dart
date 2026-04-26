import 'package:flutter/material.dart';
import 'package:aplikasi_pertama/models/profile.dart';

class EditProfile extends StatefulWidget {
  final Profile profile;

  const EditProfile({super.key, required this.profile});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late TextEditingController nameController;
  late TextEditingController bioController;
  late TextEditingController phoneController;
  late TextEditingController descController;

  @override
  void initState() {
    super.initState();

    // isi nilai awal dari data lama
    nameController = TextEditingController(text: widget.profile.name);
    bioController = TextEditingController(text: widget.profile.bio);
    phoneController = TextEditingController(text: widget.profile.phone);
    descController = TextEditingController(text: widget.profile.desc29);
  }

  @override
  void dispose() {
    // bersihkan controller
    nameController.dispose();
    bioController.dispose();
    phoneController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // INPUT NAMA
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Nama",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // INPUT BIO
            TextFormField(
              controller: bioController,
              decoration: const InputDecoration(
                labelText: "Bio",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // INPUT PHONE
            TextFormField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: "Phone",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),
            TextFormField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: "Deskripsi",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // BUTTON SIMPAN
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  Profile(
                    id: widget.profile.id,
                    name: nameController.text,
                    bio: bioController.text,
                    phone: phoneController.text,
                    photo: widget.profile.photo,
                    cover: widget.profile.cover,
                    desc29: descController.text,

                  ),
                );
              },
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}