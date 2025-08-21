import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Galería de Imágenes',
      home: Scaffold(
        appBar: AppBar(title: const Text('Galería')),
        body: Center(child: _buildImageColumn()),
      ),
    );
  }

  Widget _buildImageColumn() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.black26,
      ),
      child: Column(
        children: [
          _buildImageRow('pic1.jpg'),
          _buildImageRow('pic2.jpg'),
          _buildImageRow('pic3.jpg'),
        ],
      ),
    );
  }

  Widget _buildImageRow(String filename) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Image.asset(
        'images/$filename',
        width: 150,
        height: 150,
        fit: BoxFit.cover,
      ),
    );
  }
}