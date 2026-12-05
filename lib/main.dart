import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_sys/cubit/inventory_cubit.dart';
import 'package:inventory_sys/screens/inventory_screen.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => InventoryCubit(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: InventoryScreen(),
      ),
    ),
  );
}