import 'package:flutter/material.dart';
import 'checkbox_page.dart';
import 'radiobutton_page.dart';
import 'autocomplete_spinner_page.dart';
import 'datetimepicker_page.dart';
import 'pertemuan10_page.dart';

class DetailPage extends StatelessWidget {
  final String title;
  final String subtitle;

  const DetailPage({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {

    // PERTEMUAN 1
    if (title == 'Pertemuan 1') {
      return androidPage();
    }

    // PERTEMUAN 2
    if (title == 'Pertemuan 2') {
      return WidgetButtonPage();
    }
    // PERTEMUAN 3
    if (title == 'Pertemuan 3') {
      return ActivityIntentPage();
    }

    // PERTEMUAN 4
    if (title == 'Pertemuan 4') {
      return ToastDialogPage();
    }

    if (title == 'Pertemuan 5') {
      return ListViewPage();
    }

    // PERTEMUAN 6
    if (title == 'Pertemuan 6') {
      return CheckboxPage();
}

    // PERTEMUAN 7
    if (title == 'Pertemuan 7') {
      return RadiobuttonPage();
}

    // PERTEMUAN 8
    if (title == 'Pertemuan 8') {
      return const AutocompletespinPage();
}

    // PERTEMUAN 9
    if (title == 'Pertemuan 9') {
      return const Pertemuan9Page();
}

    // PERTEMUAN 10
    if (title == 'Pertemuan 10') {
      return const Pertemuan10Page();

}

    // DEFAULT PAGE
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),

      body: Center(
        child: Text(
          'Halaman $title',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }

  // =========================================
  // PERTEMUAN 1
  // =========================================

  Widget androidPage() {

    return Scaffold(
      appBar: AppBar(
        title: Text('Pengenalan Android'),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              'Pengenalan Android',

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Text(
              'Android adalah sistem operasi mobile '
              'yang dikembangkan oleh Google.',

              style: TextStyle(
                fontSize: 16,
                height: 1.7,
              ),
            ),

            SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.green,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  Icon(
                    Icons.android,
                    color: Colors.white,
                    size: 80,
                  ),

                  SizedBox(height: 15),

                  Text(
                    'Android Studio & Flutter',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================
// PERTEMUAN 2
// =========================================

class WidgetButtonPage extends StatefulWidget {
  @override
  State<WidgetButtonPage> createState() =>
      _WidgetButtonPageState();
}

class _WidgetButtonPageState
    extends State<WidgetButtonPage> {

  int counter = 0;

  String text = 'Belum ada aksi';

  Color boxColor = Colors.blue;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Widget dan Button'),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // TITLE
            Text(
              'Demo Widget Flutter',

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Contoh penggunaan widget dan button '
              'yang bisa berinteraksi.',

              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 16,
              ),
            ),

            SizedBox(height: 30),

            // CONTAINER
            Container(
              width: double.infinity,
              height: 150,

              decoration: BoxDecoration(
                color: boxColor,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Center(
                child: Text(
                  text,

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),

            // BUTTONS
            Text(
              'Contoh Button',

              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            // ELEVATED BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {

                  setState(() {
                    text = 'Elevated Button Ditekan';
                    boxColor = Colors.indigo;
                  });
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,

                  padding: EdgeInsets.symmetric(
                    vertical: 15,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                child: Text(
                  'Elevated Button',
                ),
              ),
            ),

            SizedBox(height: 15),

            // TEXT BUTTON
            SizedBox(
              width: double.infinity,

              child: TextButton(
                onPressed: () {

                  setState(() {
                    text = 'Text Button Ditekan';
                    boxColor = Colors.green;
                  });
                },

                child: Text(
                  'Text Button',

                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            SizedBox(height: 15),

            // ICON BUTTON
            Center(
              child: IconButton(
                onPressed: () {

                  setState(() {
                    text = 'Icon Button Ditekan';
                    boxColor = Colors.orange;
                  });
                },

                icon: Icon(
                  Icons.favorite,
                  color: Colors.red,
                  size: 40,
                ),
              ),
            ),

            SizedBox(height: 30),

            // COUNTER
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 5,
                  ),
                ],
              ),

              child: Column(
                children: [

                  Text(
                    'Counter Button',

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    '$counter',

                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),

                  SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: () {

                      setState(() {
                        counter++;
                      });
                    },

                    icon: Icon(Icons.add),

                    label: Text('Tambah Counter'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,

                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
class ActivityIntentPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Activity dan Intent'),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // TITLE
            Text(
              'Activity dan Intent',

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Contoh perpindahan halaman menggunakan Navigator.',

              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 16,
              ),
            ),

            SizedBox(height: 30),

            // CARD
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.deepPurple,
                    Colors.purpleAccent,
                  ],
                ),

                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  Icon(
                    Icons.swap_horizontal_circle,
                    color: Colors.white,
                    size: 80,
                  ),

                  SizedBox(height: 15),

                  Text(
                    'Intent Navigation',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Klik tombol di bawah untuk berpindah halaman.',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),

            // BUTTON PINDAH
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: () {

                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (context) =>
                          SecondActivityPage(),
                    ),
                  );
                },

                icon: Icon(Icons.arrow_forward),

                label: Text(
                  'Pindah Activity',
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,

                  padding: EdgeInsets.symmetric(
                    vertical: 15,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            // PENJELASAN
            Container(
              padding: EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 5,
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(
                    'Penjelasan',

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    '• Activity adalah halaman pada aplikasi.\n\n'
                    '• Intent digunakan untuk berpindah activity.\n\n'
                    '• Di Flutter perpindahan halaman menggunakan Navigator.',

                    style: TextStyle(
                      fontSize: 16,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================
// HALAMAN KEDUA
// ======================================

class SecondActivityPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.deepPurple,

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(
              Icons.check_circle,
              color: Colors.white,
              size: 100,
            ),

            SizedBox(height: 20),

            Text(
              'Berhasil Pindah Activity',

              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            Text(
              'Ini adalah halaman kedua.',

              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),

            SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: () {

                Navigator.pop(context);
              },

              icon: Icon(Icons.arrow_back),

              label: Text('Kembali'),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.deepPurple,

                padding: EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 15,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class ToastDialogPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Toast dan AlertDialog'),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // TITLE
              Text(
                'Toast dan AlertDialog',

                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text(
                'Contoh penggunaan Toast dan AlertDialog di Flutter.',

                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 30),

              // CARD
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.orange,
                      Colors.deepOrange,
                    ],
                  ),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [

                    Icon(
                      Icons.notifications_active,
                      color: Colors.white,
                      size: 80,
                    ),

                    SizedBox(height: 15),

                    Text(
                      'Toast & Dialog Demo',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      'Klik tombol di bawah untuk mencoba.',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // TOAST BUTTON
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  onPressed: () {

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(
                        content: Text(
                          'Ini contoh Toast / SnackBar',
                        ),

                        backgroundColor: Colors.green,
                      ),
                    );
                  },

                  icon: Icon(Icons.message),

                  label: Text('Tampilkan Toast'),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,

                    padding: EdgeInsets.symmetric(
                      vertical: 15,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // ALERT DIALOG BUTTON
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(
                  onPressed: () {

                    showDialog(
                      context: context,

                      builder: (context) {

                        return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),

                          title: Row(
                            children: [

                              Icon(
                                Icons.warning,
                                color: Colors.orange,
                              ),

                              SizedBox(width: 10),

                              Text('Alert Dialog'),
                            ],
                          ),

                          content: Text(
                            'Ini contoh AlertDialog pada Flutter.',
                          ),

                          actions: [

                            TextButton(
                              onPressed: () {

                                Navigator.pop(context);
                              },

                              child: Text('Tutup'),
                            ),

                            ElevatedButton(
                              onPressed: () {

                                Navigator.pop(context);

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(

                                  SnackBar(
                                    content: Text(
                                      'Anda menekan OK',
                                    ),
                                  ),
                                );
                              },

                              child: Text('OK'),
                            ),
                          ],
                        );
                      },
                    );
                  },

                  icon: Icon(Icons.warning_amber),

                  label: Text('Tampilkan AlertDialog'),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,

                    padding: EdgeInsets.symmetric(
                      vertical: 15,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),

              // PENJELASAN
              Container(
                padding: EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      'Penjelasan',

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(
                      '• Toast/SnackBar digunakan untuk '
                      'menampilkan pesan singkat.\n\n'

                      '• AlertDialog digunakan untuk '
                      'menampilkan popup dialog.',

                      style: TextStyle(
                        fontSize: 16,
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
class ListViewPage extends StatelessWidget {

  final List<Map<String, dynamic>> mahasiswa = [

    {
      'nama': 'Andi Saputra',
      'nim': '221011400001',
      'icon': Icons.person,
    },

    {
      'nama': 'Budi Santoso',
      'nim': '221011400002',
      'icon': Icons.person,
    },

    {
      'nama': 'Citra Lestari',
      'nim': '221011400003',
      'icon': Icons.person,
    },

    {
      'nama': 'Dewi Anggraini',
      'nim': '221011400004',
      'icon': Icons.person,
    },

    {
      'nama': 'Eko Prasetyo',
      'nim': '221011400005',
      'icon': Icons.person,
    },

    {
      'nama': 'Fajar Ramadhan',
      'nim': '221011400006',
      'icon': Icons.person,
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Demo ListView'),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // TITLE
            Text(
              'Demo ListView',

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text(
              'Contoh penggunaan ListView di Flutter.',

              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 16,
              ),
            ),

            SizedBox(height: 30),

            // CARD INFO
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.teal,
                    Colors.cyan,
                  ],
                ),

                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  Icon(
                    Icons.list_alt,
                    color: Colors.white,
                    size: 80,
                  ),

                  SizedBox(height: 15),

                  Text(
                    'List Mahasiswa',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Menampilkan data menggunakan ListView.builder',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            // LISTVIEW
            Expanded(
              child: ListView.builder(

                itemCount: mahasiswa.length,

                itemBuilder: (context, index) {

                  final item = mahasiswa[index];

                  return Container(
                    margin: EdgeInsets.only(bottom: 15),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                        ),
                      ],
                    ),

                    child: ListTile(

                      leading: CircleAvatar(
                        backgroundColor: Colors.teal,

                        child: Icon(
                          item['icon'],
                          color: Colors.white,
                        ),
                      ),

                      title: Text(
                        item['nama'],

                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Text(
                        item['nim'],
                      ),

                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                      ),

                      onTap: () {

                        ScaffoldMessenger.of(context)
                            .showSnackBar(

                          SnackBar(
                            content: Text(
                              'Anda memilih ${item['nama']}',
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}