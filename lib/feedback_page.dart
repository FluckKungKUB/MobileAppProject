import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FeedbackPage extends StatefulWidget {
  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final TextEditingController _msgController = TextEditingController();
  bool _isLoading = false;

  
  Future<void> sendFeedback() async {
    if (_msgController.text.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      
      final response = await http.post(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        
        body: jsonEncode(<String, String>{
          'title': 'Feedback from App',
          'body': _msgController.text,
          'userId': '1',
        }),
      );

      if (response.statusCode == 201) {
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('ส่งข้อเสนอแนะเรียบร้อยแล้ว! (POST Success)'),
          ),
        );
        _msgController.clear();
      } else {
        throw Exception('Failed to send feedback');
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('เกิดข้อผิดพลาด: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ข้อเสนอแนะ (POST Demo)"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              "พบปัญหาการใช้งาน หรือมีข้อเสนอแนะ?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _msgController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "พิมพ์ข้อความของคุณที่นี่...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: _isLoading ? null : sendFeedback,
                icon: _isLoading
                    ? Container(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Icon(Icons.send, color: Colors.white),
                label: Text(
                  _isLoading ? "กำลังส่ง..." : "ส่งข้อมูล (POST)",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
