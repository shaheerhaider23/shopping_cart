import 'package:cart/cart_provider.dart';
import 'package:cart/productlist.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      // ignore: avoid_types_as_parameter_names, non_constant_identifier_names
      child: Builder(builder: (BuildContext) {
        return const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: ProductListScreen(),
        );
      }),
    );
  }
}
