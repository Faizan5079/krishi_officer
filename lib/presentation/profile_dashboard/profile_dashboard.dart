import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class ProfileDashboard extends StatelessWidget {
  const ProfileDashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        margin: EdgeInsets.all(6.w),
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(6.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                child: Icon(Icons.person, size: 40),
              ),
              SizedBox(height: 2.h),
              Text("Rajesh Kumar",
                  style:
                  TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
              SizedBox(height: 1.h),
              Text("Location: Jodhpur, Rajasthan"),
              Text("Primary Crop: Bajra"),
              Text("Land Area: 5 Acres"),
            ],
          ),
        ),
      ),
    );
  }
}