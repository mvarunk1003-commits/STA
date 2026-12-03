import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  final List<Map<String, dynamic>> _resources = const [
    {
      'title': 'Stotras & Chants',
      'category': 'DEVOTIONAL',
      'icon': Icons.music_note,
      'desc': 'Collection of sacred hymns, prayers, and stotras composed by Adi Shankaracharya and Sringeri Acharyas.',
      'url': 'https://www.sringeri.net/stotras',
    },
    {
      'title': 'Benedictory Discourses',
      'category': 'ANUGRAHA BHASHANAM',
      'icon': Icons.record_voice_over,
      'desc': 'Divine benedictory messages and spiritual guidance from the Jagadgurus of Sringeri Sharada Peetham.',
      'url': 'https://www.sringeri.net/anugraha-bhashanams',
    },
    {
      'title': 'Panchangam',
      'category': 'CALENDAR',
      'icon': Icons.calendar_month,
      'desc': 'Official Sri Sharada Peetham astronomical ephemeris and festival calendar for Vedic observances.',
      'url': 'https://www.sringeri.net/gallery/downloadables/panchangam',
    },
    {
      'title': 'Sringeri E-Books Library',
      'category': 'PUBLICATIONS',
      'icon': Icons.auto_stories,
      'desc': 'Digital editions of philosophical scriptures, commentaries, bhashyams, and spiritual biographies.',
      'url': 'https://www.sringeri.net/e-books',
    },
    {
      'title': 'Devotional Bhajans',
      'category': 'AUDIO',
      'icon': Icons.headphones,
      'desc': 'Audio recordings of divine bhajans, invocations, and namavalis sung at the Matha.',
      'url': 'http://bhajan.sringeri.net/',
    },
    {
      'title': 'Sacred Veda Manuscripts',
      'category': 'ARCHIVES',
      'icon': Icons.history_edu,
      'desc': 'Digitized ancient palm-leaf and paper Vedic manuscripts preserved at the Sringeri Archives.',
      'url': 'https://sacredvedamanuscript.sringeri.net/',
    },
    {
      'title': 'Advaita Sharada',
      'category': 'RESEARCH',
      'icon': Icons.school,
      'desc': 'Comprehensive research portal containing searchable Sanskrit texts of Advaita Vedanta philosophy.',
      'url': 'https://advaitasharada.sringeri.net/',
    },
    {
      'title': 'Purana Sharada',
      'category': 'SCRIPTURES',
      'icon': Icons.menu_book,
      'desc': 'Searchable online editions of the 18 Maha Puranas, Upapuranas, and Itihasas.',
      'url': 'https://puranasharada.sringeri.net/',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Spiritual Resources'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _resources.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (ctx, idx) {
          final item = _resources[idx];
          return Card(
            elevation: 1.5,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(item['icon'] as IconData, color: AppTheme.primary, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppTheme.secondary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                item['category'],
                                style: const TextStyle(
                                  color: AppTheme.secondary,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              item['title'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item['desc'],
                    style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary, height: 1.4),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item['url'],
                        style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                      ),
                      const Icon(Icons.open_in_new, size: 16, color: AppTheme.primary),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
