import 'package:flutter/material.dart';

class StackLayoutImage extends StatelessWidget {
  const StackLayoutImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stack Layout Image"),
        centerTitle: true,
      ),
      body: SafeArea(child: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            color: Colors.green,
          ),
          Positioned(            
            child: Container(
              height: 400,
              width: 600,
              child: Image.network('https://upload.wikimedia.org/wikipedia/commons/thumb/5/52/Spider-Man.jpg/3840px-Spider-Man.jpg'),
            ),
          ),
        ],
      )),
    );
  }
}