import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback? onBackToHome;
  const LoginScreen({super.key, this.onBackToHome});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController(text: 'admin');
  final _passwordController = TextEditingController(text: 'admin123');
  String _selectedRole = 'admin';
  bool _obscurePassword = true;

  final List<Map<String, String>> _roles = [
    {'value': 'admin', 'label': 'Administrator'},
    {'value': 'state_coordinator', 'label': 'State Coordinator'},
    {'value': 'district_coordinator', 'label': 'District Coordinator'},
    {'value': 'taluk_coordinator', 'label': 'Taluk Coordinator'},
  ];

  void _prefill(String u, String p, String r) {
    setState(() {
      _usernameController.text = u;
      _passwordController.text = p;
      _selectedRole = r;
    });
  }

  void _showServerSettings(BuildContext context, AppProvider provider) {
    final serverController = TextEditingController(text: provider.api.baseUrl);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Server Connection', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Configure the Node.js API server endpoint:',
              style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: serverController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Server Base URL',
                hintText: 'http://3.109.122.198',
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ActionChip(
                  label: const Text('AWS Cloud'),
                  backgroundColor: AppTheme.primary.withOpacity(0.1),
                  onPressed: () => serverController.text = 'http://3.109.122.198',
                ),
                ActionChip(
                  label: const Text('LAN (5055)'),
                  onPressed: () => serverController.text = 'http://192.168.0.56:5055',
                ),
                ActionChip(
                  label: const Text('Emulator (10.0.2.2)'),
                  onPressed: () => serverController.text = 'http://10.0.2.2:5055',
                ),
              ],
            )
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTheme.primary),
            onPressed: () async {
              final newUrl = serverController.text.trim();
              await provider.api.setBaseUrl(newUrl);
              await provider.loadPublicPortalData();
              if (ctx.mounted) Navigator.pop(ctx);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Server URL set to: $newUrl')),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleLogin(AppProvider provider) async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter both username and password'),
          backgroundColor: AppTheme.danger,
        ),
      );
      return;
    }

    final success = await provider.login(username, password, role: _selectedRole);
    if (!success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? 'Login failed. Please check credentials.'),
          backgroundColor: AppTheme.danger,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: widget.onBackToHome != null
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: AppTheme.textPrimary),
                onPressed: widget.onBackToHome,
              )
            : null,
        actions: [
          IconButton(
            icon: const Icon(Icons.dns_outlined, color: AppTheme.textSecondary),
            tooltip: 'Server Settings',
            onPressed: () => _showServerSettings(context, provider),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              elevation: 4,
              shadowColor: AppTheme.primary.withOpacity(0.12),
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: AppTheme.panelBorder, width: 1.2),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // STPA Logo Emblem
                    Image.asset(
                      'assets/images/logo.png',
                      width: 75,
                      height: 75,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.temple_hindu, color: AppTheme.primary, size: 36),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Title
                    const Text(
                      'Shaankara Tattva Prasara Abhiyana',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Portal Login',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Access your coordinator dashboard to manage events, attendance, and local units.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppTheme.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Username
                    TextField(
                      controller: _usernameController,
                      decoration: const InputDecoration(
                        labelText: 'Username or Email',
                        prefixIcon: Icon(Icons.person_outline, color: AppTheme.textSecondary),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Password
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline, color: AppTheme.textSecondary),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                            color: AppTheme.textSecondary,
                          ),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Login As Role Dropdown (Exact match with web dropdown)
                    DropdownButtonFormField<String>(
                      value: _selectedRole,
                      decoration: const InputDecoration(
                        labelText: 'Login As',
                        prefixIcon: Icon(Icons.shield_outlined, color: AppTheme.primary),
                      ),
                      dropdownColor: Colors.white,
                      items: _roles.map((r) {
                        return DropdownMenuItem<String>(
                          value: r['value'],
                          child: Text(
                            r['label']!,
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedRole = val);
                      },
                    ),
                    const SizedBox(height: 22),

                    // Sign In Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: provider.isLoading ? null : () => _handleLogin(provider),
                        child: provider.isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
                              )
                            : const Text(
                                'Sign In',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Quick Demo Credentials Selector
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withOpacity(0.04),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppTheme.panelBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Quick Role Fill (Demo):',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.textSecondary),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              ActionChip(
                                label: const Text('Admin', style: TextStyle(fontSize: 11)),
                                visualDensity: VisualDensity.compact,
                                onPressed: () => _prefill('admin', 'admin123', 'admin'),
                              ),
                              ActionChip(
                                label: const Text('State Coord', style: TextStyle(fontSize: 11)),
                                visualDensity: VisualDensity.compact,
                                onPressed: () => _prefill('state_coord', 'coord123', 'state_coordinator'),
                              ),
                              ActionChip(
                                label: const Text('District Coord', style: TextStyle(fontSize: 11)),
                                visualDensity: VisualDensity.compact,
                                onPressed: () => _prefill('district_coord', 'coord123', 'district_coordinator'),
                              ),
                              ActionChip(
                                label: const Text('Taluk Coord', style: TextStyle(fontSize: 11)),
                                visualDensity: VisualDensity.compact,
                                onPressed: () => _prefill('taluk_coord', 'coord123', 'taluk_coordinator'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    if (widget.onBackToHome != null) ...[
                      const SizedBox(height: 14),
                      TextButton(
                        onPressed: widget.onBackToHome,
                        child: const Text('← Back to Home Page', style: TextStyle(color: AppTheme.textSecondary)),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
