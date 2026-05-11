import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(ModNetworking());
}

class ModNetworking extends StatefulWidget {
  ModNetworking({Key? key}) : super(key: key);

  @override
  _ModNetworkingState createState() => _ModNetworkingState();
}

class _ModNetworkingState extends State<ModNetworking> {
  List data = [];

  Future<void> getData() async {
    final response = await http.get(
      Uri.parse(
        "https://data.bmkg.go.id/DataMKG/TEWS/gempaterkini.json",
      ),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      setState(() {
        data = jsonData["Infogempa"]["gempa"];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Gempa',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Data Gempa"),
          backgroundColor: Colors.blue,
        ),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Card(
                color: Colors.green,
                child: Container(
                  padding: const EdgeInsets.only(
                    bottom: 25,
                    top: 20,
                    left: 10,
                    right: 10,
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    crossAxisAlignment:
                        CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 120,
                        child: Text(
                          data[index]["Wilayah"],
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 20,
                          ),
                        ),
                      ),

                      Container(
                        width: 120,
                        child: Text(
                          data[index]["Magnitude"],
                          style: const TextStyle(
                            color: Colors.black45,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}