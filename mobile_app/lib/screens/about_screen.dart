import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('About STPA'),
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
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      width: 90,
                      height: 90,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(Icons.temple_hindu, color: AppTheme.primary, size: 60),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Shaankara Tattva Prasaara Abhiyaanam',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Under the Divine Auspices of Dakshinamnaya Sri Sharada Peetham, Sringeri',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.primary),
                    ),
                    const Divider(height: 28),
                    const Text(
                      'Dedicated to propagating the eternal philosophy of Advaita Vedanta as expounded by Jagadguru Sri Adi Shankaracharya. STPA coordinates regional study circles, congregational satsangs, youth camps, and philosophical discourses across districts and taluks.',
                      textAlign: TextAlign.justify,
                      style: TextStyle(fontSize: 13.5, color: AppTheme.textSecondary, height: 1.6),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Our Core Pillars',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 10),
            _buildPillarCard(
              icon: Icons.menu_book,
              title: 'Swadhyaya & Discourse',
              desc: 'Disseminating Sanskrit texts, bhashyams, and prakarana granthas of Sri Shankara Bhagavatpada.',
            ),
            const SizedBox(height: 10),
            _buildPillarCard(
              icon: Icons.groups,
              title: 'Community Satsangs',
              desc: 'Organizing weekly community gatherings, bhajans, parayanas, and spiritual lectures.',
            ),
            const SizedBox(height: 10),
            _buildPillarCard(
              icon: Icons.account_tree_outlined,
              title: 'Regional Sabhas',
              desc: 'Unifying taluks and districts with verified coordinators to support local volunteers.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPillarCard({required IconData icon, required String title, required String desc}) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: AppTheme.primary, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: const TextStyle(fontSize: 12.5, color: AppTheme.textSecondary, height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
