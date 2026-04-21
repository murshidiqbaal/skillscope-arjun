import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skill_scope/features/profile/providers/profile_provider.dart';

// ─── Design Tokens (identical to EditProfileScreen) ──────────────────────────
class _DS {
  static const bg = Color(0xFF080B14);
  static const surface = Color(0xFF0F1320);
  static const surfaceCard = Color(0xFF141828);
  static const surfaceHigh = Color(0xFF1A2035);
  static const border = Color(0xFF1E2440);
  static const gold = Color(0xFFD4A853);
  static const goldLight = Color(0xFFF5C96A);
  static const goldDim = Color(0x33D4A853);
  static const textPrimary = Color(0xFFF0EEE8);
  static const textSecondary = Color(0xFF8A8FA8);
  static const textMuted = Color(0xFF444C6A);
  static const accent = Color(0xFF3D6EF5);
  static const success = Color(0xFF2DB87F);
  static const error = Color(0xFFFF4D6D);

  static const goldGradient = LinearGradient(
    colors: [Color(0xFFD4A853), Color(0xFFF5C96A), Color(0xFFD4A853)],
    stops: [0.0, 0.5, 1.0],
  );
  static const cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF161B2E), Color(0xFF0F1320)],
  );

  static TextStyle display(double size) => GoogleFonts.cormorantGaramond(
    fontSize: size,
    color: textPrimary,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
  );

  static TextStyle heading(double size) => GoogleFonts.dmSans(
    fontSize: size,
    color: textPrimary,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );

  static TextStyle body(double size, {Color? color}) => GoogleFonts.dmSans(
    fontSize: size,
    color: color ?? textSecondary,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  static TextStyle label(double size) => GoogleFonts.dmMono(
    fontSize: size,
    color: gold,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.8,
  );
}

// ─── Screen ───────────────────────────────────────────────────────────────────

class CreateProfileScreen extends ConsumerStatefulWidget {
  const CreateProfileScreen({super.key});

  @override
  ConsumerState<CreateProfileScreen> createState() =>
      _CreateProfileScreenState();
}

class _CreateProfileScreenState extends ConsumerState<CreateProfileScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late final TabController _tabController;

  // Controllers
  final _nameController = TextEditingController();
  final _jobTitleController = TextEditingController();
  final _bioController = TextEditingController();
  final _locationController = TextEditingController();
  final _skillsController = TextEditingController();
  final _educationController = TextEditingController();
  final _experienceController = TextEditingController();
  final _projectsController = TextEditingController();
  final _githubController = TextEditingController();
  final _linkedinController = TextEditingController();
  final _portfolioController = TextEditingController();

  File? _imageFile;
  final _picker = ImagePicker();
  int _currentSection = 0;

  static const _tabs = ['Identity', 'Skills', 'Background', 'Links'];
  static const _tabIcons = [
    Icons.person_outline_rounded,
    Icons.code_rounded,
    Icons.school_outlined,
    Icons.link_rounded,
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(
      () => setState(() => _currentSection = _tabController.index),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    for (final c in [
      _nameController,
      _jobTitleController,
      _bioController,
      _locationController,
      _skillsController,
      _educationController,
      _experienceController,
      _projectsController,
      _githubController,
      _linkedinController,
      _portfolioController,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (pickedFile != null) {
      setState(() => _imageFile = File(pickedFile.path));
    }
  }

  List<dynamic> _parseList(String text) {
    if (text.trim().isEmpty) return [];
    return text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(profileProvider.notifier)
        .createProfile(
          name: _nameController.text,
          bio: _bioController.text,
          skills: _parseList(_skillsController.text),
          education: _parseList(_educationController.text),
          experience: _parseList(_experienceController.text),
          projects: _parseList(_projectsController.text),
          githubUrl: _githubController.text.isNotEmpty
              ? _githubController.text
              : null,
          linkedinUrl: _linkedinController.text.isNotEmpty
              ? _linkedinController.text
              : null,
          portfolioUrl: _portfolioController.text.isNotEmpty
              ? _portfolioController.text
              : null,
          imageFile: _imageFile,
          jobTitle: _jobTitleController.text.isNotEmpty
              ? _jobTitleController.text
              : null,
          location: _locationController.text.isNotEmpty
              ? _locationController.text
              : null,
          targetRole: null,
        );

    if (mounted) {
      final state = ref.read(profileProvider);
      if (state.hasError) {
        _showSnack('Error: ${state.error}', isError: true);
      } else {
        _showSnack('Profile created successfully!');
      }
    }
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: isError ? _DS.error : _DS.success,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(msg, style: _DS.body(14, color: _DS.textPrimary)),
            ),
          ],
        ),
        backgroundColor: _DS.surfaceCard,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: isError ? _DS.error : _DS.success),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  int _countFilledSections() {
    int c = 0;
    if (_nameController.text.isNotEmpty) c++;
    if (_skillsController.text.isNotEmpty) c++;
    if (_educationController.text.isNotEmpty ||
        _experienceController.text.isNotEmpty)
      c++;
    if (_githubController.text.isNotEmpty ||
        _linkedinController.text.isNotEmpty ||
        _portfolioController.text.isNotEmpty)
      c++;
    return c;
  }

  // ─── Build ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: _DS.bg,
      body: Stack(
        children: [
          // Subtle grid background
          Positioned.fill(child: CustomPaint(painter: _GridPainter())),

          // Gold glow top-right
          Positioned(
            top: -80,
            right: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [_DS.gold.withOpacity(0.10), Colors.transparent],
                ),
              ),
            ),
          ),

          Column(
            children: [
              _buildAppBar(),
              _buildTabBar(),
              Expanded(
                child: profileState.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 1.5,
                          valueColor: const AlwaysStoppedAnimation(_DS.gold),
                        ),
                      )
                    : Form(
                        key: _formKey,
                        child: TabBarView(
                          controller: _tabController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _buildIdentityTab(),
                            _buildSkillsTab(),
                            _buildBackgroundTab(),
                            _buildLinksTab(),
                          ],
                        ),
                      ),
              ),
              _buildSaveBar(),
            ],
          ),
        ],
      ),
    );
  }

  // ─── App Bar ──────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 8, 16, 0),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              color: _DS.textSecondary,
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(width: 2),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShaderMask(
                  shaderCallback: (b) => _DS.goldGradient.createShader(b),
                  child: Text('Create Profile', style: _DS.display(22)),
                ),
                Text(
                  _tabs[_currentSection],
                  style: _DS.label(9).copyWith(letterSpacing: 1.4),
                ),
              ],
            ),
            const Spacer(),
            _buildCompletionRing(),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletionRing() {
    final filled = _countFilledSections();
    final pct = filled / _tabs.length;
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: pct,
            strokeWidth: 2.5,
            backgroundColor: _DS.goldDim,
            valueColor: const AlwaysStoppedAnimation(_DS.gold),
          ),
          ShaderMask(
            shaderCallback: (b) => _DS.goldGradient.createShader(b),
            child: Text(
              '${(pct * 100).round()}%',
              style: GoogleFonts.dmMono(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: _DS.gold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Tab Bar ──────────────────────────────────────────────────────────────
  Widget _buildTabBar() {
    return Container(
      height: 68,
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 4),
      decoration: BoxDecoration(
        gradient: _DS.cardGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _DS.border),
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: false,
        dividerColor: Colors.transparent,
        indicator: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              _DS.gold.withOpacity(0.18),
              _DS.goldLight.withOpacity(0.10),
            ],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _DS.gold.withOpacity(0.45)),
        ),
        indicatorPadding: const EdgeInsets.all(5),
        labelPadding: EdgeInsets.zero,
        tabs: List.generate(
          _tabs.length,
          (i) => Tab(
            height: 56,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _tabIcons[i],
                  size: 18,
                  color: _currentSection == i ? _DS.gold : _DS.textMuted,
                ),
                const SizedBox(height: 4),
                Text(
                  _tabs[i],
                  style: _DS
                      .label(8)
                      .copyWith(
                        color: _currentSection == i ? _DS.gold : _DS.textMuted,
                        letterSpacing: 0.8,
                        fontWeight: _currentSection == i
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Save / Next Bar ──────────────────────────────────────────────────────
  Widget _buildSaveBar() {
    final isLast = _currentSection == _tabs.length - 1;
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: _DS.bg,
        border: Border(top: BorderSide(color: _DS.border)),
      ),
      child: Row(
        children: [
          if (_currentSection > 0) ...[
            GestureDetector(
              onTap: () => _tabController.animateTo(_currentSection - 1),
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: _DS.surfaceCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _DS.border),
                ),
                child: const Icon(
                  Icons.arrow_back_rounded,
                  color: _DS.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: GestureDetector(
              onTap: isLast
                  ? _saveProfile
                  : () => _tabController.animateTo(_currentSection + 1),
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFD4A853), Color(0xFFF5C96A)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: _DS.gold.withOpacity(0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isLast
                          ? Icons.check_rounded
                          : Icons.arrow_forward_rounded,
                      color: _DS.bg,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isLast ? 'Create Profile' : 'Next',
                      style: _DS.heading(14).copyWith(color: _DS.bg),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 1 — Identity
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildIdentityTab() {
    return _TabScroll(
      children: [
        // Avatar picker
        _AvatarPicker(imageFile: _imageFile, onPick: _pickImage)
            .animate()
            .fadeIn(duration: 500.ms)
            .scale(begin: const Offset(0.9, 0.9)),
        const SizedBox(height: 28),

        _SectionLabel(label: 'IDENTITY'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _nameController,
          label: 'Full Name',
          icon: Icons.badge_outlined,
          validator: (v) => v == null || v.isEmpty ? 'Name is required' : null,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _jobTitleController,
          label: 'Job Title / Role',
          hint: 'e.g. Flutter Developer, ML Engineer',
          icon: Icons.work_outline_rounded,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _locationController,
          label: 'Location',
          hint: 'City, Country',
          icon: Icons.location_on_outlined,
        ),
        const SizedBox(height: 24),

        _SectionLabel(label: 'ABOUT YOU'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _bioController,
          label: 'Professional Bio',
          hint: 'Tell the world what you build and care about...',
          icon: Icons.edit_note_rounded,
          maxLines: 5,
          validator: (v) => v == null || v.isEmpty ? 'Bio is required' : null,
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 2 — Skills
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildSkillsTab() {
    return _TabScroll(
      children: [
        _SectionLabel(label: 'SKILL ARSENAL'),
        const SizedBox(height: 4),
        Text('Enter skills separated by commas', style: _DS.body(12)),
        const SizedBox(height: 12),
        _GoldField(
          controller: _skillsController,
          label: 'Skills',
          hint: 'Flutter, Dart, Python, UI/UX...',
          icon: Icons.bolt_outlined,
          maxLines: 3,
          validator: (v) =>
              v == null || v.isEmpty ? 'Add at least one skill' : null,
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 3 — Background
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildBackgroundTab() {
    return _TabScroll(
      children: [
        _SectionLabel(label: 'EDUCATION'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _educationController,
          label: 'Education',
          hint: 'B.Tech Computer Science – NIT Calicut (2020–2024)...',
          icon: Icons.school_outlined,
          maxLines: 3,
        ),
        const SizedBox(height: 24),

        _SectionLabel(label: 'EXPERIENCE'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _experienceController,
          label: 'Experience',
          hint: 'Flutter Developer – Acme Corp (Jun 2023 – Present)...',
          icon: Icons.work_history_outlined,
          maxLines: 3,
        ),
        const SizedBox(height: 24),

        _SectionLabel(label: 'PROJECTS'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _projectsController,
          label: 'Projects',
          hint: 'SkillScope – AI-powered portfolio app (Flutter, Supabase)...',
          icon: Icons.rocket_launch_outlined,
          maxLines: 3,
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 4 — Links
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildLinksTab() {
    return _TabScroll(
      children: [
        _SectionLabel(label: 'CODE & PORTFOLIO'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _githubController,
          label: 'GitHub',
          hint: 'https://github.com/username',
          icon: Icons.code_rounded,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _portfolioController,
          label: 'Portfolio Website',
          hint: 'https://yourname.dev',
          icon: Icons.language_rounded,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 24),

        _SectionLabel(label: 'PROFESSIONAL'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _linkedinController,
          label: 'LinkedIn',
          hint: 'https://linkedin.com/in/username',
          icon: Icons.people_outline_rounded,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 16),

        // Live links preview
        _LinksPreview(
          github: _githubController.text,
          linkedin: _linkedinController.text,
          portfolio: _portfolioController.text,
        ),
      ],
    );
  }
}

// ─── Shared Widgets (mirror EditProfileScreen exactly) ───────────────────────

class _TabScroll extends StatelessWidget {
  final List<Widget> children;
  const _TabScroll({required this.children});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
    physics: const BouncingScrollPhysics(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    ),
  );
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 3,
        height: 14,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_DS.gold, Colors.transparent],
          ),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      const SizedBox(width: 10),
      Text(label, style: _DS.label(11)),
    ],
  );
}

class _GoldField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData icon;
  final int maxLines;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  const _GoldField({
    required this.controller,
    required this.label,
    this.hint,
    required this.icon,
    this.maxLines = 1,
    this.validator,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: _DS.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _DS.border),
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: validator,
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: _DS.body(14, color: _DS.textPrimary),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          hintStyle: _DS.body(12, color: _DS.textMuted),
          labelStyle: _DS.body(13, color: _DS.textSecondary),
          floatingLabelStyle: _DS.label(10).copyWith(letterSpacing: 1),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Icon(icon, color: _DS.gold.withOpacity(0.7), size: 20),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          errorStyle: _DS.body(11, color: _DS.error),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: _DS.gold.withOpacity(0.5),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Avatar Picker ────────────────────────────────────────────────────────────

class _AvatarPicker extends StatelessWidget {
  final File? imageFile;
  final VoidCallback onPick;

  const _AvatarPicker({this.imageFile, required this.onPick});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onPick,
        child: Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFFD4A853), Color(0xFFF5C96A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _DS.gold.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(2.5),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: _DS.surfaceCard,
                  ),
                  child: CircleAvatar(
                    radius: 54,
                    backgroundColor: _DS.surfaceCard,
                    backgroundImage: imageFile != null
                        ? FileImage(imageFile!)
                        : null,
                    child: imageFile == null
                        ? Icon(
                            Icons.person_outline_rounded,
                            size: 40,
                            color: _DS.gold.withOpacity(0.5),
                          )
                        : null,
                  ),
                ),
              ),
            ),
            Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFD4A853), Color(0xFFF5C96A)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _DS.gold.withOpacity(0.4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    color: Color(0xFF080B14),
                    size: 16,
                  ),
                )
                .animate(onPlay: (c) => c.repeat())
                .shimmer(duration: 1800.ms, color: _DS.goldLight),
          ],
        ),
      ),
    );
  }
}

// ─── Links Preview ────────────────────────────────────────────────────────────

class _LinksPreview extends StatelessWidget {
  final String github, linkedin, portfolio;
  const _LinksPreview({
    required this.github,
    required this.linkedin,
    required this.portfolio,
  });

  @override
  Widget build(BuildContext context) {
    final filled = [
      github,
      linkedin,
      portfolio,
    ].where((s) => s.isNotEmpty).length;
    if (filled == 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _DS.goldDim,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _DS.gold.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: _DS.gold, size: 18),
          const SizedBox(width: 10),
          Text(
            '$filled link${filled > 1 ? 's' : ''} added to your profile',
            style: _DS.body(13, color: _DS.gold),
          ),
        ],
      ),
    );
  }
}

// ─── Grid Painter ─────────────────────────────────────────────────────────────

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1E2440).withOpacity(0.4)
      ..strokeWidth = 0.5;
    const step = 40.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
