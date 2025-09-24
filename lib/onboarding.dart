import 'package:flutter/material.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  int? selectedIndex;

  // Dữ liệu cho các relationship status
  final List<Map<String, dynamic>> relationshipStatus = [
    {
      'title': 'Single',
      'icon': Icons.favorite,
      'color': Color(0xFFFF69B4), // Pink
    },
    {
      'title': 'In relationship',
      'icon': Icons.favorite,
      'color': Color(0xFFFF69B4), // Pink - 2 hearts
      'isDouble': true,
    },
    {
      'title': 'Engaged',
      'icon': Icons.radio_button_unchecked, // Ring icon placeholder
      'color': Color(0xFFFFD700), // Gold
    },
    {
      'title': 'Married',
      'icon': Icons.people, // Couple icon placeholder
      'color': Color(0xFF87CEEB), // Light blue
    },
    {
      'title': 'Separated',
      'icon': Icons.extension, // Puzzle piece placeholder
      'color': Color(0xFF4169E1), // Blue
    },
    {
      'title': 'Divorced',
      'icon': Icons.heart_broken, // Broken heart
      'color': Color(0xFFFF69B4), // Pink
    },
    {
      'title': 'Widowed',
      'icon': Icons.favorite, // Heart with halo placeholder
      'color': Color(0xFFFF69B4), // Pink
    },
    {
      'title': 'Complicated',
      'icon': Icons.help,
      'color': Color(0xFFFF8C00), // Orange
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBottomSheet(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              const SizedBox(height: 40),
              GestureDetector(
                onTap: () => _showBottomSheet(context),
                child: const Text(
                  'What\'s your relationship status?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Grid of relationship status options
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: relationshipStatus.length,
                  itemBuilder: (context, index) {
                    return _buildStatusCard(index);
                  },
                ),
              ),

              // Next button
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: selectedIndex != null
                        ? () {
                            print(
                              'Selected: ${relationshipStatus[selectedIndex!]['title']}',
                            );
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedIndex != null
                          ? Color(0xFFFB993C)
                          : Colors.grey[800],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text(
                      'Continue',
                      style: TextStyle(
                        color: selectedIndex != null
                            ? Colors.white
                            : Colors.grey[400],
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusCard(int index) {
    final status = relationshipStatus[index];
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Color(0xFFFB993C) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon container
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Color(0xFF3A3A3A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(child: _buildStatusIcon(status)),
            ),
            const SizedBox(height: 12),

            // Title
            Text(
              status['title'],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIcon(Map<String, dynamic> status) {
    switch (status['title']) {
      case 'Single':
        return Icon(Icons.favorite, color: status['color'], size: 24);

      case 'In relationship':
        return Stack(
          children: [
            Positioned(
              left: 8,
              child: Icon(Icons.favorite, color: status['color'], size: 20),
            ),
            Positioned(
              right: 8,
              top: 2,
              child: Icon(Icons.favorite, color: status['color'], size: 16),
            ),
          ],
        );

      case 'Engaged':
        return Stack(
          children: [
            Icon(
              Icons.radio_button_unchecked,
              color: status['color'],
              size: 24,
            ),
            Positioned(
              top: 0,
              left: 12,
              child: Icon(Icons.favorite, color: Colors.red, size: 8),
            ),
          ],
        );

      case 'Married':
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Color(0xFF8B4513), // Brown for person
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const SizedBox(width: 4),
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Color(0xFFFFC0CB), // Light pink for person
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ],
        );

      case 'Separated':
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.extension, color: status['color'], size: 12),
            const SizedBox(width: 4),
            Icon(Icons.extension, color: Color(0xFF87CEEB), size: 12),
          ],
        );

      case 'Divorced':
        return Icon(Icons.heart_broken, color: status['color'], size: 24);

      case 'Widowed':
        return Stack(
          children: [
            Icon(Icons.favorite, color: status['color'], size: 24),
            Positioned(
              top: -2,
              left: 8,
              child: Container(
                width: 8,
                height: 2,
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ],
        );

      case 'Complicated':
        return Icon(Icons.help, color: status['color'], size: 24);

      default:
        return Icon(status['icon'], color: status['color'], size: 24);
    }
  }

  void _showBottomSheet(context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      backgroundColor: Color(0xff39393D),
      clipBehavior: Clip.none,
      builder: (BuildContext bc) {
        return BTSheet();
      },
    );
  }
}

class BTSheet extends StatelessWidget {
  const BTSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 50),
        child: Column(
          // Make sheet height wrap its content
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(
                'Permission',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            SizedBox(height: 48),
            Image.asset(
              'assets/images/ring.png',
              width: 95,
              fit: BoxFit.fitWidth,
            ),
            // SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                textAlign: TextAlign.center,
                'Allow Match Horoscopes to send you notifications and stay connected with your cosmic journey!',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xff1c000000),
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(color: Color(0xff26FFFFFF), width: 1),
                ),
                height: 56,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Notifications',
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Image.asset(
                        'assets/icons/ic_permission.png',
                        width: 40,
                        height: 40,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 88,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xffFB993C),
                  borderRadius: BorderRadius.circular(100),
                  border: Border.all(
                  )
                ),
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      child: Image.asset(
                        'assets/images/bell.png',
                        width: 24,
                        height: 24,
                      ),
                    ),
                    SizedBox(width: 6,),
                    Text(
                      'Allow Notifications',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20,),
            Text('Maybe later', style: TextStyle(
              color: Colors.white,
              fontSize: 18
            ),)
          ],
        ),
      ),
    );
  }
}
