import 'package:aplikasi_pertama/models/profile.dart';
import 'package:flutter/material.dart';
import 'package:aplikasi_pertama/screens/edit_profile.dart';

class DetailProfile extends StatefulWidget {
    const DetailProfile({
    super.key,
    required this.profile,
  });

 final Profile profile;

  @override
  State<DetailProfile> createState() => _DetailProfileState();
}

class _DetailProfileState extends State<DetailProfile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Profile'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            SizedBox(
              height: 280,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(widget.profile.cover),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 120,
                    child: CircleAvatar(
                      radius: 80,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 75,
                        backgroundImage: AssetImage(
                          widget.profile.photo
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 60),
            Text(
              widget.profile.name,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),
            Text(
              "Flutter Developer",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.profile.bio,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),

            SizedBox(height: 10),

            Text(
              widget.profile.phone,
              style: TextStyle(
                fontSize: 16,
                color: Colors.blue,
              ),
            ),

            SizedBox(height: 10),

            Text(
              widget.profile.desc29,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
            onPressed: () async {
              final updatedProfile = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditProfile(profile: widget.profile),
                ),
              );

              if (updatedProfile != null) {
                setState(() {
                  widget.profile.name = updatedProfile.name;
                  widget.profile.bio = updatedProfile.bio;
                  widget.profile.phone = updatedProfile.phone;
                  widget.profile.desc29 = updatedProfile.desc29;
                });
              }
            },
            child: Text("Edit"),
            ),

            SizedBox(height: 10),
            
            ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("<Back"),
            ),
          ],
        ),
      ),
    );
  }
}