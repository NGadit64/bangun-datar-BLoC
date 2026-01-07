import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ro_blog/bloc/bangun_datar_bloc.dart';
import 'package:ro_blog/pages/bangun_datar_page.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BangunDatarBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BangunDatarPage(),
      ),
    );
  }
}
