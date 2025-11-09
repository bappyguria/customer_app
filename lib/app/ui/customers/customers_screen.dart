import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

class CustomersTab extends StatefulWidget {
  const CustomersTab({Key? key}) : super(key: key);

  @override
  State<CustomersTab> createState() => _CustomersTabState();
}

Future<void> getCustomer() async {
  var box = Hive.box('userBox');
  final String token = box.get('token');
  final url =
      'https://www.pqstec.com/InvoiceApps/Values/GetCustomerList?searchquery&pageNo=1&pageSize=20&SortyBy=Balance';
  print("Url : $url");
  final response = await http.get(
    Uri.parse(url),
    headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token', // 👈 এখানে টোকেন পাঠানো হচ্ছে
    },
  );
  final decoData = jsonDecode(response.body);
  final CustomerList = decoData['CustomerList'];
  if (response.statusCode == 200) {
    print("Get Customer List $CustomerList");
  } else {
    print("Error $decoData");
  }
}

class _CustomersTabState extends State<CustomersTab> {
  @override
  void initState() {
    super.initState();
    getCustomer();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "👥 Customer List Screen",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
