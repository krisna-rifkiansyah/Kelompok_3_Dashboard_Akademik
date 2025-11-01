import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/jadwal_page.dart';
import 'pages/detail_page.dart';
import 'pages/detail_page_ipk.dart';
import 'pages/detail_page_sks.dart';

void main() {
  runApp(const AkademikApp());
}

class AkademikApp extends StatelessWidget {
  const AkademikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard Akademik',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardPage(),
        '/jadwal': (context) => const JadwalPage(),
        '/detail': (context) => const DetailPage(),
        '/detail_ipk': (context) => const DetailPageIPK(), 
        '/detail_sks': (context) => const DetailPageSKS(),
      },
    );
  }
}
