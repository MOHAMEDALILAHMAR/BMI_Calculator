import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('About SPORTIF'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset('assets/bmi.png', height: 150)),
            const SizedBox(height: 24),
            const Text(
              'SPORTIF',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Version 2.0.0',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            const Text(
              'About',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'SPORTIF is a comprehensive BMI Calculator application designed to help you monitor and manage your health. Calculate your BMI instantly and get personalized health recommendations based on your results.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            const SizedBox(height: 24),
            const Text(
              'Features',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildFeatureItem(
              '📊 BMI Calculation',
              'Quick and accurate BMI calculation',
            ),
            _buildFeatureItem(
              '📈 History Tracking',
              'Keep track of your BMI over time',
            ),
            _buildFeatureItem(
              '💡 Health Tips',
              'Get personalized health recommendations',
            ),
            _buildFeatureItem(
              '📊 Statistics',
              'View trends and progress charts',
            ),
            _buildFeatureItem(
              '👤 User Profile',
              'Manage your personal information',
            ),
            _buildFeatureItem(
              '🌓 Dark Mode',
              'Eye-friendly dark theme support',
            ),
            _buildFeatureItem(
              '📤 Share Results',
              'Share your BMI results with friends',
            ),
            const SizedBox(height: 24),
            const Text(
              'Contact & Support',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'For support, feedback, or inquiries:\nEmail: support@sportif.app',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            const SizedBox(height: 24),
            const Text(
              'Disclaimer',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'This application is for informational purposes only. It should not be used as a substitute for professional medical advice. Always consult with a healthcare provider for personalized health recommendations.',
              style: TextStyle(fontSize: 12, height: 1.6, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
