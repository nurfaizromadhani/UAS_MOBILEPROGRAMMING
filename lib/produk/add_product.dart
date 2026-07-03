import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/product.dart';

class AddProductScreen extends StatefulWidget {

  final Product? product;

  const AddProductScreen({

    super.key,

    this.product,

  });

  @override
  State<AddProductScreen> createState() =>
      _AddProductScreenState();

}

class _AddProductScreenState
    extends State<AddProductScreen> {

  final _formKey =
      GlobalKey<FormState>();

  final name =
      TextEditingController();

  final description =
      TextEditingController();

  final price =
      TextEditingController();

  final stock =
      TextEditingController();

  File? imageFile;

  final picker = ImagePicker();

  @override
  void initState() {

    super.initState();

    if (widget.product != null) {

      name.text =
          widget.product!.name;

      description.text =
          widget.product!.descriptions;

      price.text =
          widget.product!.price
              .toString();

      stock.text =
          widget.product!.stock
              .toString();

    }

  }

  Future pickImage() async {

    final picked =

    await picker.pickImage(

      source:

      ImageSource.gallery,

    );

    if (picked != null) {

      setState(() {

        imageFile =

            File(

          picked.path,

        );

      });

    }

  }

  Widget buildField(

      TextEditingController controller,

      String label,

      IconData icon,

      ) {

    return TextFormField(

      controller:

      controller,

      validator: (value) {

        if (value!.isEmpty) {

          return

          'Wajib diisi';

        }

        return null;

      },

      decoration:

      InputDecoration(

        labelText:

        label,

        prefixIcon:

        Icon(

          icon,

        ),

        filled:

        true,

        fillColor:

        Colors.grey.shade100,

        border:

        OutlineInputBorder(

          borderRadius:

          BorderRadius.circular(

            15,

          ),

        ),

      ),

    );

  }

  @override
  Widget build(

      BuildContext context) {

    return Scaffold(

      backgroundColor:

      Colors.grey.shade100,

      appBar: AppBar(

        backgroundColor:

        Colors.indigo,

        title: Text(

          widget.product == null

              ?

          'Tambah Produk'

              :

          'Edit Produk',

        ),

      ),

      body:

      SingleChildScrollView(

        padding:

        const EdgeInsets.all(

            20),

        child:

        Form(

          key:

          _formKey,

          child:

          Column(

            children: [

              GestureDetector(

                onTap:

                pickImage,

                child:

                Container(

                  height:

                  180,

                  width:

                  double.infinity,

                  decoration:

                  BoxDecoration(

                    color:

                    Colors.white,

                    borderRadius:

                    BorderRadius.circular(

                      20,

                    ),

                  ),

                  child:

                  imageFile == null

                      ?

                  Column(

                    mainAxisAlignment:

                    MainAxisAlignment.center,

                    children: const [

                      Icon(

                        Icons.image,

                        size: 70,

                        color:

                        Colors.grey,

                      ),

                      SizedBox(

                        height: 10,

                      ),

                      Text(

                        'Pilih Gambar',

                      )

                    ],

                  )

                      :

                  ClipRRect(

                    borderRadius:

                    BorderRadius.circular(

                      20,

                    ),

                    child:

                    Image.file(

                      imageFile!,

                      fit:

                      BoxFit.cover,

                    ),

                  ),

                ),

              ),

              const SizedBox(

                  height: 25),

              buildField(

                name,

                'Nama Produk',

                Icons.shopping_bag,

              ),

              const SizedBox(

                  height: 15),

              buildField(

                description,

                'Deskripsi',

                Icons.description,

              ),

              const SizedBox(

                  height: 15),

              buildField(

                price,

                'Harga',

                Icons.sell,

              ),

              const SizedBox(

                  height: 15),

              buildField(

                stock,

                'Stock',

                Icons.inventory,

              ),

              const SizedBox(

                  height: 30),

              SizedBox(

                width:

                double.infinity,

                child:

                ElevatedButton(

                  style:

                  ElevatedButton

                      .styleFrom(

                    backgroundColor:

                    Colors.indigo,

                    foregroundColor:

                    Colors.white,

                    padding:

                    const EdgeInsets.symmetric(

                      vertical:

                      18,

                    ),

                    shape:

                    RoundedRectangleBorder(

                      borderRadius:

                      BorderRadius.circular(

                        15,

                      ),

                    ),

                  ),

                  onPressed: () {

                    if (_formKey

                        .currentState!

                        .validate()) {

                      ScaffoldMessenger

                          .of(

                          context)

                          .showSnackBar(

                        const SnackBar(

                          content:

                          Text(

                            'Produk berhasil disimpan',

                          ),

                        ),

                      );

                      Navigator.pop(

                        context,

                      );

                    }

                  },

                  child:

                  const Text(

                    'Simpan Produk',

                    style:

                    TextStyle(

                      fontSize:

                      16,

                    ),

                  ),

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

}