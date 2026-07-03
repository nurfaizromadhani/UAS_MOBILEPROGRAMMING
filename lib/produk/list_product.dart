import 'package:flutter/material.dart';

import '../models/product.dart';
import 'add_product.dart';
import 'detail_product.dart';

class ListProductScreen extends StatefulWidget {
  const ListProductScreen({super.key});

  @override
  State<ListProductScreen> createState() =>
      _ListProductScreenState();
}

class _ListProductScreenState
    extends State<ListProductScreen> {

  List<Product> products = [

    Product(

      id: 1,

      name: 'Laptop Gaming',

      descriptions:
      'Laptop Asus ROG Gaming',

      price: 15000000,

      stock: 5,

    ),

    Product(

      id: 2,

      name: 'Mouse Wireless',

      descriptions:
      'Mouse Logitech',

      price: 250000,

      stock: 10,

    ),

  ];

  String keyword = "";

  @override
  Widget build(BuildContext context) {

    final filteredProducts =

    products.where(

            (item) =>

            item.name

                .toLowerCase()

                .contains(

              keyword.toLowerCase(),

            )

    ).toList();

    return Scaffold(

      backgroundColor:

      Colors.grey.shade100,

      appBar: AppBar(

        backgroundColor:

        Colors.indigo,

        centerTitle: true,

        title: Text(

          'Produk (${products.length})',

        ),

      ),

      floatingActionButton:

      FloatingActionButton.extended(

        backgroundColor:

        Colors.indigo,

        icon:

        const Icon(

          Icons.add,

        ),

        label:

        const Text(

          'Tambah',

        ),

        onPressed: () {

          Navigator.push(

            context,

            MaterialPageRoute(

              builder: (_)

              =>

              const AddProductScreen(),

            ),

          );

        },

      ),

      body: Column(

        children: [

          Padding(

            padding:

            const EdgeInsets.all(

                16),

            child: TextField(

              onChanged: (value) {

                setState(() {

                  keyword = value;

                });

              },

              decoration:

              InputDecoration(

                hintText:

                'Cari Produk',

                prefixIcon:

                const Icon(

                  Icons.search,

                ),

                filled: true,

                fillColor:

                Colors.white,

                border:

                OutlineInputBorder(

                  borderRadius:

                  BorderRadius.circular(

                    15,

                  ),

                ),

              ),

            ),

          ),

          Expanded(

            child:

            filteredProducts

                .isEmpty

                ?

            Center(

              child: Column(

                mainAxisAlignment:

                MainAxisAlignment.center,

                children: [

                  Icon(

                    Icons.shopping_bag,

                    size: 100,

                    color:

                    Colors.grey,

                  ),

                  const SizedBox(

                    height: 20,

                  ),

                  const Text(

                    'Belum ada produk',

                    style:

                    TextStyle(

                      fontSize: 20,

                      fontWeight:

                      FontWeight.bold,

                    ),

                  ),

                ],

              ),

            )

                :

            ListView.builder(

              itemCount:

              filteredProducts.length,

              itemBuilder:

                  (_, index) {

                final item =

                filteredProducts[index];

                return Card(

                  elevation: 5,

                  margin:

                  const EdgeInsets.symmetric(

                    horizontal: 16,

                    vertical: 8,

                  ),

                  shape:

                  RoundedRectangleBorder(

                    borderRadius:

                    BorderRadius.circular(

                      18,

                    ),

                  ),

                  child:

                  ListTile(

                    contentPadding:

                    const EdgeInsets.all(

                        12),

                    leading:

                    Hero(

                      tag:

                      item.id!,

                      child:

                      CircleAvatar(

                        radius: 30,

                        backgroundColor:

                        Colors.indigo.shade100,

                        child: Text(

                          item.name[0],

                          style:

                          const TextStyle(

                            fontSize: 22,

                            fontWeight:

                            FontWeight.bold,

                          ),

                        ),

                      ),

                    ),

                    title:

                    Text(

                      item.name,

                      style:

                      const TextStyle(

                        fontWeight:

                        FontWeight.bold,

                      ),

                    ),

                    subtitle:

                    Column(

                      crossAxisAlignment:

                      CrossAxisAlignment.start,

                      children: [

                        Text(

                          item.descriptions,

                        ),

                        const SizedBox(

                          height: 5,

                        ),

                        Text(

                          'Rp ${item.price}',

                          style:

                          const TextStyle(

                            color:

                            Colors.green,

                            fontWeight:

                            FontWeight.bold,

                          ),

                        ),

                      ],

                    ),

                    trailing:

                    PopupMenuButton(

                      itemBuilder:

                          (_) => [

                        const PopupMenuItem(

                          value:

                          'detail',

                          child:

                          Text(

                            'Detail',

                          ),

                        ),

                        const PopupMenuItem(

                          value:

                          'edit',

                          child:

                          Text(

                            'Edit',

                          ),

                        ),

                        const PopupMenuItem(

                          value:

                          'hapus',

                          child:

                          Text(

                            'Hapus',

                          ),

                        ),

                      ],

                      onSelected:

                          (value) {

                        if (value ==

                            'detail') {

                          Navigator.push(

                            context,

                            MaterialPageRoute(

                              builder:

                                  (_) =>

                                  DetailProductScreen(

                                    product:

                                    item,

                                  ),

                            ),

                          );

                        }

                        if (value ==

                            'hapus') {

                          showDialog(

                            context:

                            context,

                            builder:

                                (_) {

                              return AlertDialog(

                                title:

                                const Text(

                                  'Hapus Produk',

                                ),

                                content:

                                const Text(

                                  'Yakin ingin menghapus produk ini?',

                                ),

                                actions: [

                                  TextButton(

                                    onPressed:

                                        () {

                                      Navigator.pop(

                                        context,

                                      );

                                    },

                                    child:

                                    const Text(

                                      'Batal',

                                    ),

                                  ),

                                  ElevatedButton(

                                    onPressed:

                                        () {

                                      setState(() {

                                        products.remove(

                                          item,

                                        );

                                      });

                                      Navigator.pop(

                                        context,

                                      );

                                    },

                                    child:

                                    const Text(

                                      'Hapus',

                                    ),

                                  )

                                ],

                              );

                            },

                          );

                        }

                      },

                    ),

                  ),

                );

              },

            ),

          ),

        ],

      ),

    );

  }

}