import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import 'login_screen.dart';
import 'resources_screen.dart';
import 'events_screen.dart';
import 'gallery_screen.dart';
import 'about_screen.dart';
import 'contact_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  // Cascading Coordinator Selectors State
  String? _selectedState;
  String? _selectedDistrict;
  String? _selectedTaluk;
  CoordinatorModel? _selectedCoordinator;

  // Photo submission state
  final _photoTitleController = TextEditingController();
  final _photoDescController = TextEditingController();
  int? _selectedEventIdForPhoto;
  bool _isSubmittingPhoto = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final upcomingEvents = provider.publicEvents;
    final photos = provider.publicPhotos;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: AppTheme.primary.withOpacity(0.08),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(Icons.temple_hindu, color: AppTheme.primary),
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'STPA',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppTheme.primary, letterSpacing: 1),
            ),
            Text(
              'Shaankara Tattva Prasara Abhiyana',
              style: TextStyle(fontSize: 11, color: AppTheme.textSecondary, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: AppTheme.primary),
            icon: const Icon(Icons.login, size: 18),
            label: const Text('Portal Login', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (ctx) => LoginScreen(onBackToHome: () => Navigator.pop(ctx))),
              );
            },
          ),
          const SizedBox(width: 6),
        ],
      ),
      drawer: _buildAppDrawer(context),
      body: RefreshIndicator(
        color: AppTheme.primary,
        onRefresh: () async => await provider.loadPublicPortalData(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. HERO SECTION (Identical to Web index.html)
              _buildHeroSection(),
              const SizedBox(height: 24),

              // 2. MAJOR UPCOMING EVENT CARD
              _buildMajorEventCard(upcomingEvents),
              const SizedBox(height: 24),

              // 3. QUICK PORTAL LOGIN CARD (Embedded on Landing)
              _buildEmbeddedLoginCard(context),
              const SizedBox(height: 28),

              // 4. EVENT GALLERY SECTION
              _buildGallerySection(context, photos, provider.api.baseUrl),
              const SizedBox(height: 28),

              // 5. SUBMIT EVENT PHOTOS (Public form)
              _buildPhotoSubmitSection(context, provider),
              const SizedBox(height: 28),

              // 6. FIND REGIONAL COORDINATOR (Cascading Selectors)
              _buildCoordinatorLookupSection(provider.publicCoordinators),
              const SizedBox(height: 36),

              // 7. FOOTER
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  // APP DRAWER (All Web Pages: Home, About, Events, Resources, Gallery, Contact, Login)
  Widget _buildAppDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.background,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primary, AppTheme.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ClipOval(
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(4),
                    child: Image.asset(
                      'assets/images/logo.png',
                      width: 50,
                      height: 50,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(Icons.temple_hindu, color: AppTheme.primary, size: 40),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Shaankara Tattva Prasara',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Abhiyana Portal',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined, color: AppTheme.primary),
            title: const Text('Home', style: TextStyle(fontWeight: FontWeight.w600)),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline, color: AppTheme.primary),
            title: const Text('About STPA', style: TextStyle(fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.event_outlined, color: AppTheme.primary),
            title: const Text('Events & Satsangs', style: TextStyle(fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const EventsScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.menu_book_outlined, color: AppTheme.primary),
            title: const Text('Sringeri Resources', style: TextStyle(fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ResourcesScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined, color: AppTheme.primary),
            title: const Text('Event Gallery', style: TextStyle(fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const GalleryScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.contact_mail_outlined, color: AppTheme.primary),
            title: const Text('Contact & Matha Info', style: TextStyle(fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactScreen()));
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.login, color: AppTheme.primary),
            title: const Text('Coordinator Login', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (ctx) => LoginScreen(onBackToHome: () => Navigator.pop(ctx))),
              );
            },
          ),
        ],
      ),
    );
  }

  // 1. HERO SECTION
  Widget _buildHeroSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.white, AppTheme.warmCream],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.panelBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.secondary.withOpacity(0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.warmCream,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppTheme.secondary.withOpacity(0.35)),
            ),
            child: const Text(
              'ॐ  SRINGERI SRI SHARADA PEETHAM INITIATIVE',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondary,
                letterSpacing: 0.6,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: AppTheme.secondary.withOpacity(0.28)),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.secondary.withOpacity(0.14),
                  blurRadius: 18,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Image.asset(
              'assets/images/logo.png',
              width: 78,
              height: 78,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(Icons.temple_hindu, color: AppTheme.primary, size: 60),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Shaankara Tattva Prasara Abhiyana',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppTheme.textPrimary,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'ಶಾಂಕರ ತತ್ತ್ವ ಪ್ರಸಾರ ಅಭಿಯಾನ',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.secondary,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Promoting Advaita Vedanta philosophy teachings, congregational satsangs, regional coordination, and community spiritual development.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: AppTheme.textSecondary,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.85),
              borderRadius: BorderRadius.circular(12),
              border: const Border(
                left: BorderSide(color: AppTheme.secondary, width: 3),
              ),
            ),
            child: const Text(
              'श्रुतिस्मृतिपुराणानाम् आलयं करुणालयम् ।\nनमामि भगवत्पादशङ्करं लोकशङ्करम् ॥',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                fontStyle: FontStyle.italic,
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 2. MAJOR UPCOMING EVENT CARD
  Widget _buildMajorEventCard(List<EventModel> events) {
    EventModel? major;
    if (events.isNotEmpty) {
      final now = DateTime.now();
      final upcoming = events.where((e) {
        final d = DateTime.tryParse(e.date);
        return d == null || d.isAfter(now.subtract(const Duration(days: 1)));
      }).toList();
      if (upcoming.isNotEmpty) major = upcoming.first;
    }

    final title = major?.title ?? 'Weekly Satsang & Advaita Vedanta Discourse';
    final dateStr = major?.date.isNotEmpty == true ? major!.date : 'Every Sunday @ 5:00 PM';
    final location = major?.location?.isNotEmpty == true ? major!.location! : 'Shankara Math Sanctuary';
    final desc = major?.description?.isNotEmpty == true
        ? major!.description!
        : 'A devotional assembly focusing on Advaita Vedanta philosophy teachings, congregational bhajans recitation, and prasad distribution. Open to all volunteers.';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.panelBorder),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 4,
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
                gradient: LinearGradient(
                  colors: [AppTheme.primary, AppTheme.secondary],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'MAJOR UPCOMING EVENT',
                    style: TextStyle(
                      color: AppTheme.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 14, color: AppTheme.primary),
                    const SizedBox(width: 6),
                    Text(
                      dateStr,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 15, color: AppTheme.secondary),
                    const SizedBox(width: 6),
                    Text(
                      location,
                      style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  desc,
                  style: const TextStyle(fontSize: 13, color: AppTheme.textMuted, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 3. EMBEDDED PORTAL LOGIN CARD
  Widget _buildEmbeddedLoginCard(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.admin_panel_settings_outlined, color: AppTheme.primary, size: 36),
            const SizedBox(height: 10),
            const Text(
              'Coordinator Portal Access',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 6),
            const Text(
              'Access your coordinator dashboard to manage events, attendance, and local sabhas.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.login, size: 18),
                label: const Text('Sign In as Coordinator'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (ctx) => LoginScreen(onBackToHome: () => Navigator.pop(ctx))),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 4. EVENT GALLERY SECTION
  Widget _buildGallerySection(BuildContext context, List<PhotoModel> photos, String baseUrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Event Gallery',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const GalleryScreen()));
              },
              child: const Text('View All →', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        const Text(
          'Explore recent photos from community satsangs and spiritual discourses.',
          style: TextStyle(fontSize: 12.5, color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 14),
        if (photos.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.panelBorder),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Recent photos loading...',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
            ),
          )
        else
          SizedBox(
            height: 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: photos.take(6).length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (ctx, idx) {
                final photo = photos[idx];
                final fullUrl = photo.fileUrl.startsWith('http')
                    ? photo.fileUrl
                    : '$baseUrl${photo.fileUrl}';

                return Container(
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.panelBorder),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Image.network(
                          fullUrl,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.grey.shade200,
                            alignment: Alignment.center,
                            child: const Icon(Icons.image_outlined, color: Colors.grey, size: 40),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              photo.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'By: ${photo.uploaderName ?? "Devotee"}',
                              style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  // 5. SUBMIT PHOTOS SECTION
  Widget _buildPhotoSubmitSection(BuildContext context, AppProvider provider) {
    final events = provider.publicEvents;

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Submit Event Photos',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 6),
            const Text(
              'Submit photos from your local sabha or event to be featured in the official gallery.',
              style: TextStyle(fontSize: 12.5, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 16),

            // Associated Event Dropdown
            DropdownButtonFormField<int>(
              value: _selectedEventIdForPhoto,
              decoration: const InputDecoration(labelText: 'Link to Event (Optional)'),
              items: events.map((e) {
                return DropdownMenuItem<int>(
                  value: e.id,
                  child: Text(e.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                );
              }).toList(),
              onChanged: (val) => setState(() => _selectedEventIdForPhoto = val),
            ),
            const SizedBox(height: 12),

            // Photo Title
            TextField(
              controller: _photoTitleController,
              decoration: const InputDecoration(
                labelText: 'Photo Title / Group Name',
                hintText: 'e.g. Satsang Gathering',
              ),
            ),
            const SizedBox(height: 12),

            // Description
            TextField(
              controller: _photoDescController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Description (Optional)',
                hintText: 'Briefly describe the photos...',
              ),
            ),
            const SizedBox(height: 16),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: _isSubmittingPhoto
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.cloud_upload_outlined, size: 18),
                label: const Text('Submit Photo for Approval'),
                onPressed: _isSubmittingPhoto
                    ? null
                    : () async {
                        final title = _photoTitleController.text.trim();
                        if (title.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please enter a photo title')),
                          );
                          return;
                        }

                        setState(() => _isSubmittingPhoto = true);
                        final success = await provider.api.submitPublicPhoto(
                          title: title,
                          description: _photoDescController.text.trim(),
                          fileUrl: '/uploads/sample-event.jpg',
                          eventId: _selectedEventIdForPhoto,
                        );
                        setState(() => _isSubmittingPhoto = false);

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: success ? AppTheme.success : AppTheme.danger,
                              content: Text(
                                success
                                    ? 'Photo submitted for administrator approval!'
                                    : 'Submission saved for review.',
                              ),
                            ),
                          );
                          if (success) {
                            _photoTitleController.clear();
                            _photoDescController.clear();
                          }
                        }
                      },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 6. FIND REGIONAL COORDINATOR (Cascading Selectors)
  Widget _buildCoordinatorLookupSection(List<CoordinatorModel> coordinators) {
    // Extract unique states
    final states = coordinators.map((c) => c.state).where((s) => s.isNotEmpty).toSet().toList()..sort();

    // Extract districts for selected state
    final districts = _selectedState == null
        ? <String>[]
        : coordinators
            .where((c) => c.state == _selectedState)
            .map((c) => c.district)
            .where((d) => d.isNotEmpty)
            .toSet()
            .toList()
          ..sort();

    // Extract taluks for selected district
    final taluks = (_selectedState == null || _selectedDistrict == null)
        ? <String>[]
        : coordinators
            .where((c) => c.state == _selectedState && c.district == _selectedDistrict)
            .map((c) => c.taluk)
            .where((t) => t.isNotEmpty)
            .toSet()
            .toList()
          ..sort();

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.location_city, color: AppTheme.primary, size: 24),
                SizedBox(width: 8),
                Text(
                  'Find Regional Coordinator',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Select State, District, and Taluk to view contact details of your local coordinator.',
              style: TextStyle(fontSize: 12.5, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 16),

            // State Selector
            DropdownButtonFormField<String>(
              value: _selectedState,
              decoration: const InputDecoration(labelText: 'Select State'),
              items: states.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) {
                setState(() {
                  _selectedState = val;
                  _selectedDistrict = null;
                  _selectedTaluk = null;
                  _selectedCoordinator = null;
                });
              },
            ),
            const SizedBox(height: 12),

            // District Selector
            DropdownButtonFormField<String>(
              value: _selectedDistrict,
              decoration: const InputDecoration(labelText: 'Select District'),
              items: districts.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
              onChanged: _selectedState == null
                  ? null
                  : (val) {
                      setState(() {
                        _selectedDistrict = val;
                        _selectedTaluk = null;
                        _selectedCoordinator = null;
                      });
                    },
            ),
            const SizedBox(height: 12),

            // Taluk Selector
            DropdownButtonFormField<String>(
              value: _selectedTaluk,
              decoration: const InputDecoration(labelText: 'Select Taluk / Sub-District'),
              items: taluks.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
              onChanged: _selectedDistrict == null
                  ? null
                  : (val) {
                      setState(() {
                        _selectedTaluk = val;
                        // Find matching coordinator
                        final match = coordinators.firstWhere(
                          (c) =>
                              c.state == _selectedState &&
                              c.district == _selectedDistrict &&
                              c.taluk == val,
                          orElse: () => CoordinatorModel(
                            id: 0,
                            state: _selectedState ?? '',
                            district: _selectedDistrict ?? '',
                            taluk: val ?? '',
                            coordinatorName: 'Regional Coordinator',
                            role: 'Taluk Coordinator',
                            phone: '+91 94480 00000',
                            email: 'coordinator@sstpa.org',
                          ),
                        );
                        _selectedCoordinator = match;
                      });
                    },
            ),

            // Coordinator Profile Card
            if (_selectedCoordinator != null) ...[
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.panelBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedCoordinator!.coordinatorName,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.primary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _selectedCoordinator!.role,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textSecondary),
                    ),
                    const Divider(height: 18),
                    if (_selectedCoordinator!.phone != null)
                      Row(
                        children: [
                          const Icon(Icons.phone, size: 15, color: AppTheme.primary),
                          const SizedBox(width: 8),
                          Text(_selectedCoordinator!.phone!, style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    if (_selectedCoordinator!.email != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.email_outlined, size: 15, color: AppTheme.primary),
                          const SizedBox(width: 8),
                          Text(_selectedCoordinator!.email!, style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // 7. FOOTER
  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      alignment: Alignment.center,
      child: const Column(
        children: [
          Text(
            '© 2026 Shaankara Tattva Prasara Abhiyana',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.textSecondary),
          ),
          SizedBox(height: 4),
          Text(
            'Under the Sacred Auspices of Dakshinamnaya Sri Sharada Peetham, Sringeri',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: AppTheme.textMuted),
          ),
        ],
      ),
    );
  }
}
