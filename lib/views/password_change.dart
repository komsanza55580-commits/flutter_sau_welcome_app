import 'package:flutter/material.dart';
import 'login_ui.dart'; // 

class PasswordChangeUi extends StatelessWidget {
  const PasswordChangeUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.30,
            ),
            // ไอคอนวงกลมหยักสีเขียว มีเครื่องหมายถูกสีขาว
            Icon(
              Icons.verified,
              color: const Color(0xFF20C07F),
              size: MediaQuery.of(context).size.width * 0.25,
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.04,
            ),
            // หัวข้อ
            Text(
              'Password Changed!',
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.032,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E232C),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.012,
            ),
            // ข้อความอธิบาย
            Text(
              'Your password has been changed successfully.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.height * 0.018,
                color: const Color(0xFF8391A1),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.05,
            ),
            // ปุ่มสีเข้ม ข้อความสีขาว
            ElevatedButton(
              onPressed: () {
                // เปิดหน้า LoginUi และล้างหน้าก่อนหน้าทั้งหมด
                // กดย้อนกลับแล้วจะไม่กลับมาหน้านี้อีก
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginUi()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E232C),
                fixedSize: Size(
                  MediaQuery.of(context).size.width * 0.85,
                  55.0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: Text(
                'Back to Login',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}