import 'package:flutter/material.dart';

import '../models/product.dart';

class DetailProductScreen extends StatelessWidget {

  final Product product;

  const DetailProductScreen({

    super.key,

    required this.product,

  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:

      Colors.grey.shade100,

      appBar: AppBar(

        backgroundColor:

        Colors.indigo,

        centerTitle: true,

        title:

        const Text(

          'Detail Produk',

        ),

      ),

      body:

      SingleChildScrollView(

        child:

        Column(

          children: [

            Hero(

              tag:

              product.id!,

              child:

              Container(

                height:

                280,

                width:

                double.infinity,

                decoration:

                BoxDecoration(

                  color:

                  Colors.grey.shade300,

                  borderRadius:

                  const BorderRadius.only(

                    bottomLeft:

                    Radius.circular(

                      30,

                    ),

                    bottomRight:

                    Radius.circular(

                      30,

                    ),

                  ),

                ),

                child:

                product.imageUrl != null

                    ?

                Image.network(

                  product.imageUrl!,

                  fit:

                  BoxFit.cover,

                )

                    :

                Column(

                  mainAxisAlignment:

                  MainAxisAlignment.center,

                  children: [

                    CircleAvatar(

                      radius: 55,

                      backgroundColor:

                      Colors.indigo.shade100,

                      child:

                      Text(

                        product.name[0],

                        style:

                        const TextStyle(

                          fontSize: 40,

                          fontWeight:

                          FontWeight.bold,

                        ),

                      ),

                    ),

                    const SizedBox(

                      height: 15,

                    ),

                    Text(

                      product.name,

                      style:

                      const TextStyle(

                        fontSize: 20,

                        fontWeight:

                        FontWeight.bold,

                      ),

                    )

                  ],

                ),

              ),

            ),

            Padding(

              padding:

              const EdgeInsets.all(

                  20),

              child:

              Column(

                crossAxisAlignment:

                CrossAxisAlignment.start,

                children: [

                  Text(

                    product.name,

                    style:

                    const TextStyle(

                      fontSize: 30,

                      fontWeight:

                      FontWeight.bold,

                    ),

                  ),

                  const SizedBox(

                    height: 20,

                  ),

                  Container(

                    width:

                    double.infinity,

                    padding:

                    const EdgeInsets.all(

                      16,

                    ),

                    decoration:

                    BoxDecoration(

                      color:

                      Colors.green.shade50,

                      borderRadius:

                      BorderRadius.circular(

                        15,

                      ),

                    ),

                    child:

                    Text(

                      'Rp ${product.price}',

                      style:

                      const TextStyle(

                        fontSize: 26,

                        fontWeight:

                        FontWeight.bold,

                        color:

                        Colors.green,

                      ),

                    ),

                  ),

                  const SizedBox(

                    height: 20,

                  ),

                  Chip(

                    backgroundColor:

                    Colors.orange.shade100,

                    label:

                    Text(

                      'Stock ${product.stock}',

                    ),

                  ),

                  const SizedBox(

                    height: 30,

                  ),

                  Container(

                    width:

                    double.infinity,

                    padding:

                    const EdgeInsets.all(

                      20,

                    ),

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

                    Column(

                      crossAxisAlignment:

                      CrossAxisAlignment.start,

                      children: [

                        const Text(

                          'Deskripsi Produk',

                          style:

                          TextStyle(

                            fontSize: 20,

                            fontWeight:

                            FontWeight.bold,

                          ),

                        ),

                        const SizedBox(

                          height: 15,

                        ),

                        Text(

                          product.descriptions,

                          style:

                          const TextStyle(

                            fontSize: 16,

                            height: 1.6,

                          ),

                        ),

                      ],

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