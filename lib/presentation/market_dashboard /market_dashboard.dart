import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class MarketDashboard extends StatelessWidget {
  const MarketDashboard({Key? key}) : super(key: key);

  final List<Map<String, String>> mandiData = const [
    {"crop": "Wheat", "price": "₹2,300/qtl", "mandi": "Jaipur"},
    {"crop": "Mustard", "price": "₹5,800/qtl", "mandi": "Kota"},
    {"crop": "Bajra", "price": "₹2,100/qtl", "mandi": "Bikaner"},
    {"crop": "Moong", "price": "₹7,200/qtl", "mandi": "Jodhpur"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: mandiData.length,
      itemBuilder: (context, index) {
        final item = mandiData[index];
        return Card(
          margin: EdgeInsets.only(bottom: 2.h),
          child: ListTile(
            leading: Icon(Icons.trending_up, color: Colors.green),
            title: Text(item["crop"]!),
            subtitle: Text("Mandi: ${item["mandi"]}"),
            trailing: Text(
              item["price"]!,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ),
        );
      },
    );
  }
}