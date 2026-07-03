import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


class ProfilePage extends StatefulWidget {

  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();

}

class _ProfilePageState extends State<ProfilePage> {

  String name = 'NUR FAIZ ROMADHANI';
  String nim = '241011700525';
  String kelas = '04SIFE007';
  String bio = 'Mahasiswa UNIVERSITAS PAMULANG';

  File? imageFile;

  final picker = ImagePicker();

  Future pickImage() async {

  final picked = await picker.pickImage(

    source: ImageSource.gallery,

  );

  if (picked != null) {

    setState(() {

      imageFile = File(picked.path);

    });

  }

}

  void editProfile() {

    TextEditingController nameController =
        TextEditingController(text: name);

    TextEditingController nimController =
        TextEditingController(text: nim);

    TextEditingController kelasController =
        TextEditingController(text: kelas);

    TextEditingController bioController =
        TextEditingController(text: bio);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),

      builder: (context) {

        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [

                Text(
                  'Edit Profile',

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                TextField(
                  controller: nameController,

                  decoration: InputDecoration(
                    labelText: 'Nama',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                TextField(
                  controller: nimController,

                  decoration: InputDecoration(
                    labelText: 'NIM',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                TextField(
                  controller: kelasController,

                  decoration: InputDecoration(
                    labelText: 'Kelas',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                TextField(
                  controller: bioController,
                  maxLines: 3,

                  decoration: InputDecoration(
                    labelText: 'Bio',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),

                SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    onPressed: () {

                      setState(() {
                        name = nameController.text;
                        nim = nimController.text;
                        kelas = kelasController.text;
                        bio = bioController.text;
                      });

                      Navigator.pop(context);
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: EdgeInsets.symmetric(vertical: 15),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    child: Text(
                      'Simpan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xffF5F7FA),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // HEADER
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: 60,
                bottom: 30,
              ),

              decoration: BoxDecoration(
                color: Colors.indigo,

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),

              child: Column(
                children: [

                  GestureDetector(
                    onTap: pickImage,

                    child: CircleAvatar(
                      radius: 60,

                      backgroundColor: Colors.white,

                      backgroundImage: imageFile != null
                          ? FileImage(imageFile!)
                          : NetworkImage(
                              'https://i.pravatar.cc/300',
                            ) as ImageProvider,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    name,

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    nim,

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),

            // CARD PROFILE
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  profileItem(
                    Icons.badge,
                    'NIM',
                    nim,
                  ),

                  SizedBox(height: 20),

                  profileItem(
                    Icons.school,
                    'Kelas',
                    kelas,
                  ),

                  SizedBox(height: 20),

                  profileItem(
                    Icons.person,
                    'Bio',
                    bio,
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),

            // SKILLS
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),

              child: Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Skills',

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children: [

                skillChip('Flutter'),
                skillChip('Dart'),
                skillChip('Firebase'),
                skillChip('UI Design'),
              ],
            ),

            SizedBox(height: 30),

            // BUTTON
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),

              child: SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  onPressed: editProfile,

                  icon: Icon(Icons.edit),

                  label: Text('Edit Profile'),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,

                    padding: EdgeInsets.symmetric(vertical: 15),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // PROFILE ITEM
  Widget profileItem(
    IconData icon,
    String title,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Container(
          padding: EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: Colors.indigo.withOpacity(0.1),

            borderRadius: BorderRadius.circular(12),
          ),

          child: Icon(
            icon,
            color: Colors.indigo,
          ),
        ),

        SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                title,

                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),

              SizedBox(height: 5),

              Text(
                value,

                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // SKILL CHIP
  Widget skillChip(String title) {

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(0.1),

        borderRadius: BorderRadius.circular(30),
      ),

      child: Text(
        title,

        style: TextStyle(
          color: Colors.indigo,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}