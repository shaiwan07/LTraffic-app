import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/nav_bar_scree_controller.dart';

class NavBarScreeView extends GetView<NavBarScreeController> {
  const NavBarScreeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NavBarScreeView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'NavBarScreeView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
