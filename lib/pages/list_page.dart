import 'package:flutter/material.dart';

import '../models/pertemuan_model.dart';
import '../widgets/custom_card.dart';
import 'detail_page.dart';
import 'checkbox_page.dart';
import 'radiobutton_page.dart';
import '../produk/list_product.dart';
import 'map_page.dart';
import '../produk/list_product.dart';



class ListPage extends StatelessWidget {
  final List<PertemuanModel> dataPertemuan = [

    PertemuanModel(
      title: 'Pertemuan 1',
      subtitle: 'Pengenalan Android',
    ),

    PertemuanModel(
      title: 'Pertemuan 2',
      subtitle: 'Widget dan Button',
    ),

    PertemuanModel(
      title: 'Pertemuan 3',
      subtitle: 'Activity',
    ),

    PertemuanModel(
      title: 'Pertemuan 4',
      subtitle: 'Toast dan AlertDialog',
    ),

    PertemuanModel(
      title: 'Pertemuan 5',
      subtitle: 'ListView',
    ),

    PertemuanModel(
      title: 'Pertemuan 6',
      subtitle: 'Form Checkbox & Validasi',
    ),

    PertemuanModel(
      title: 'Pertemuan 7',
      subtitle: 'Radio Button Form',
    ),

    PertemuanModel(
      title: 'Pertemuan 8',
      subtitle: 'AutoComplete dan Spinner',
    ),

    PertemuanModel(
      title: 'Pertemuan 9',
      subtitle: 'Date Time Picker',
    ),

    PertemuanModel(
      title: 'Pertemuan 10',
      subtitle: 'Login dan Register',
    ),

    PertemuanModel(
      title: 'Pertemuan 13',
      subtitle: 'CRUD Product',
    ),

    PertemuanModel(
      title: 'Pertemuan 14',
      subtitle: 'Maps Flutter',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: dataPertemuan.length,

      itemBuilder: (context, index) {
        final item = dataPertemuan[index];

        return CustomCard(
          title: item.title,
          subtitle: item.subtitle,

          onTap: () {

  // PERTEMUAN 6
  if (item.title == 'Pertemuan 6') {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckboxPage(),
      ),
    );

  }

  // PERTEMUAN 7
  else if (item.title == 'Pertemuan 7') {

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RadiobuttonPage(),
      ),
    );

  }

  // PERTEMUAN 13
else if(item.title=='Pertemuan 13'){

 Navigator.push(

   context,

   MaterialPageRoute(

     builder:(_)=>

     const ListProductScreen(),

   ),

 );

}

else if(item.title == 'Pertemuan 14'){

 Navigator.push(

   context,

   MaterialPageRoute(

     builder: (_) => const MapPage(),

   ),

 );

}


  

  // PERTEMUAN LAIN
  else {

    Navigator.push(
      context,

      MaterialPageRoute(
        builder: (context) => DetailPage(
          title: item.title,
          subtitle: item.subtitle,
        ),
      ),
    );
  }
},



    
        );
      },
    );
  }
}
