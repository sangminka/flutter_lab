import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String baseUrl = "http://192.168.0.99:5000";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchImages();
  }

  Future<void> fetchImages() async {
    final uri = Uri.parse("${baseUrl}/images");
    final response = await http.get(uri);

    debugPrint("statusCode: ${response.statusCode}");
    debugPrint("body: ${response.body}");
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
