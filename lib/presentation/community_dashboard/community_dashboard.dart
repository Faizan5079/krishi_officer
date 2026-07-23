import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_export.dart';

class CommunityDashboard extends StatelessWidget {
  CommunityDashboard({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> posts = [
    {
      "farmer": "Ramesh (Jodhpur)",
      "question": "Best pesticide for Bajra pest?",
      "replies": 5,
      "likes": 12
    },
    {
      "farmer": "Suresh (Bikaner)",
      "question": "When to irrigate mustard crop?",
      "replies": 3,
      "likes": 7
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        return Card(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(post["farmer"],
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 1.h),
                Text(post["question"]),
                SizedBox(height: 1.h),
                Row(
                  children: [
                    Icon(Icons.chat_bubble_outline, size: 16),
                    SizedBox(width: 1.w),
                    Text("${post["replies"]}"),
                    SizedBox(width: 4.w),
                    Icon(Icons.favorite_border, size: 16),
                    SizedBox(width: 1.w),
                    Text("${post["likes"]}"),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}