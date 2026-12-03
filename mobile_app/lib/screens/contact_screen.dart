import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Contact & Matha Info'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Central Secretariat',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.location_on, color: AppTheme.primary, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Dakshinamnaya Sri Sharada Peetham\nSringeri, Chikkamagaluru District\nKarnataka, India - 577139',
                            style: TextStyle(fontSize: 13.5, color: AppTheme.textPrimary, height: 1.5),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    const Row(
                      children: [
                        Icon(Icons.phone, color: AppTheme.secondary, size: 20),
                        SizedBox(width: 10),
                        Text(
                          '+91 (08265) 250123 / 250192',
                          style: TextStyle(fontSize: 13.5, color: AppTheme.textPrimary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Icon(Icons.email, color: AppTheme.secondary, size: 20),
                        SizedBox(width: 10),
                        Text(
                          'info@sringeri.net / coordinator@sstpa.org',
                          style: TextStyle(fontSize: 13.5, color: AppTheme.textPrimary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
