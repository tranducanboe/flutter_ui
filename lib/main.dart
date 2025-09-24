import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:test_1/GradientCircularPercent.dart';
import 'package:test_1/onboarding.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<bool> selectedItems = List.generate(15, (index) => false);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showWelcomeDialog();
    });
  }

  void _showWelcomeDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Color(0xFF393939),

          titlePadding: EdgeInsets.zero,
          contentPadding: EdgeInsets.zero,
          actionsPadding: EdgeInsets.zero,
          buttonPadding: EdgeInsets.zero,

          title: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 20),
            child: Text(
              'No Internet!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFFF9F9F9), fontSize: 18),
            ),
          ),
          content: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
            child: Text(
              textAlign: TextAlign.center,
              'Oop! No internet connection found\n  Check your connection',
              style: TextStyle(color: Color(0xFFA5A5A5), fontSize: 16),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom:20, top: 28 ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff1cFFFFFF),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        child: Text('Cancel', style: TextStyle(fontSize: 20)),
                      ),
                    ),
                  ),

                  SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffFB993C),
                        foregroundColor: Color(0xffFFFFFF),
                        padding: EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      child: Text('Settings', style: TextStyle(fontSize: 20)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  final List<Map<String, String>> items = [
    {
      'text': 'Understand myself better',
      'icon': 'assets/icons/ic_understand.png',
    },
    {
      'text': 'Improve my relationships',
      'icon': 'assets/icons/ic_relationship.png',
    },
    {'text': 'Manage stress better', 'icon': 'assets/icons/ic_stress.png'},
    {'text': 'Build healthy habits', 'icon': 'assets/icons/ic_habits.png'},
    {'text': 'Boost my confidence', 'icon': 'assets/icons/ic_confidence.png'},
    {'text': 'Find life purpose', 'icon': 'assets/icons/ic_purpose.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
    {'text': 'Sleep better', 'icon': 'assets/icons/ic_sleep.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ).copyWith(top: 60),
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(
                      bottom: index == items.length - 1 ? 24 : 12,
                    ),
                    child: _buildSelectableItem(index),
                  );
                },
              ),
            ),
          ),
          _btnNext(), // nút dính dưới
          view()
        ],
      ),
    );
  }

  Widget _buildSelectableItem(int index) {
    final isSelected = selectedItems[index];

    return Container(
      height: 60,
      decoration: BoxDecoration(
        // Đổi màu background tùy theo trạng thái
        color: isSelected ? Color(0x1AFFFFFF) : Color(0x05FFFFFF),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(
          // Đổi màu border tùy theo trạng thái
          color: isSelected ? Color(0x4AFFFFFF) : Color(0x2BFFFFFF),
          width: 1,
        ),
      ),
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            selectedItems[index] = !selectedItems[index];
          });
        },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(items[index]['icon']!),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Text(
                items[index]['text']!,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  // Hiển thị icon check khác nhau tùy theo trạng thái
                  color: isSelected ? Colors.blue : Colors.transparent,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: isSelected ? Colors.blue : Color(0x4AFFFFFF),
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? Icon(Icons.check, color: Colors.white, size: 16)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _btnNext() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Onboarding()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFFB993C),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          child: Text(
            'Next',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget view(){
    const bg = Color(0xFF1A1A1A);
    return Container(
      color: bg,
      alignment: Alignment.center,
      child: const GradientCircularPercent(
        percent: 0.5,
        size: 160,
        strokeWidth: 12,
        colors: [Color(0xFFB15EFB), Color(0xFFFFB057)], // tím -> cam
        backgroundColor: Color(0x33FFFFFF),
      ),
    );
  }
}