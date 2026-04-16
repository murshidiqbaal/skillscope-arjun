import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skill_scope/features/profile/data/models/profile_model.dart';
import 'package:skill_scope/features/profile/providers/profile_provider.dart';

// ─── Design Tokens (mirrors ProfileScreen exactly) ───────────────────────────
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
  static const accentSoft = Color(0x203D6EF5);
  static const success = Color(0xFF2DB87F);
  static const successSoft = Color(0x202DB87F);
  static const warning = Color(0xFFE8A020);
  static const violet = Color(0xFF7C3AED);
  static const orange = Color(0xFFFF6B35);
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

// ─── JSONB Entry Models ───────────────────────────────────────────────────────

class EducationEntry {
  String institution, degree, field, startYear, endYear, grade;
  EducationEntry({
    this.institution = '',
    this.degree = '',
    this.field = '',
    this.startYear = '',
    this.endYear = '',
    this.grade = '',
  });
  factory EducationEntry.fromMap(Map<String, dynamic> m) => EducationEntry(
    institution: m['institution'] ?? '',
    degree: m['degree'] ?? '',
    field: m['field'] ?? '',
    startYear: m['startYear'] ?? '',
    endYear: m['endYear'] ?? '',
    grade: m['grade'] ?? '',
  );
  Map<String, dynamic> toMap() => {
    'institution': institution,
    'degree': degree,
    'field': field,
    'startYear': startYear,
    'endYear': endYear,
    'grade': grade,
  };
}

class ExperienceEntry {
  String company, role, startDate, endDate, description;
  bool isCurrent;
  ExperienceEntry({
    this.company = '',
    this.role = '',
    this.startDate = '',
    this.endDate = '',
    this.description = '',
    this.isCurrent = false,
  });
  factory ExperienceEntry.fromMap(Map<String, dynamic> m) => ExperienceEntry(
    company: m['company'] ?? '',
    role: m['role'] ?? '',
    startDate: m['startDate'] ?? '',
    endDate: m['endDate'] ?? '',
    description: m['description'] ?? '',
    isCurrent: m['isCurrent'] ?? false,
  );
  Map<String, dynamic> toMap() => {
    'company': company,
    'role': role,
    'startDate': startDate,
    'endDate': endDate,
    'description': description,
    'isCurrent': isCurrent,
  };
}

class SkillEntry {
  String name, level;
  SkillEntry({this.name = '', this.level = 'Intermediate'});
  factory SkillEntry.fromMap(Map<String, dynamic> m) => SkillEntry(
    name: m['name'] ?? m.toString(),
    level: m['level'] ?? 'Intermediate',
  );
  factory SkillEntry.fromString(String s) => SkillEntry(name: s);
  Map<String, dynamic> toMap() => {'name': name, 'level': level};
}

class ProjectEntry {
  String title, description, techStack, url, startDate, endDate;
  ProjectEntry({
    this.title = '',
    this.description = '',
    this.techStack = '',
    this.url = '',
    this.startDate = '',
    this.endDate = '',
  });
  factory ProjectEntry.fromMap(Map<String, dynamic> m) => ProjectEntry(
    title: m['title'] ?? '',
    description: m['description'] ?? '',
    techStack: m['techStack'] ?? '',
    url: m['url'] ?? '',
    startDate: m['startDate'] ?? '',
    endDate: m['endDate'] ?? '',
  );
  Map<String, dynamic> toMap() => {
    'title': title,
    'description': description,
    'techStack': techStack,
    'url': url,
    'startDate': startDate,
    'endDate': endDate,
  };
}

// ─── Screen ───────────────────────────────────────────────────────────────────

class EditProfileScreen extends ConsumerStatefulWidget {
  final Profile profile;
  const EditProfileScreen({super.key, required this.profile});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late final TabController _tabController;

  // ── Basic Info
  late final TextEditingController _nameCtrl;
  late final TextEditingController _jobTitleCtrl;
  late final TextEditingController _bioCtrl;
  late final TextEditingController _locationCtrl;

  // ── Career
  String _availability = 'Open to Opportunities';
  String _workPreference = 'Remote';
  late final TextEditingController _yearsExpCtrl;
  late final TextEditingController _targetRoleCtrl;
  late final TextEditingController _salaryCtrl;

  // ── Skills (jsonb array)
  late List<SkillEntry> _skills;
  late final TextEditingController _certificationsCtrl;
  late final TextEditingController _languagesCtrl;

  // ── Education (jsonb array)
  late List<EducationEntry> _education;

  // ── Experience (jsonb array)
  late List<ExperienceEntry> _experience;

  // ── Projects (jsonb array)
  late List<ProjectEntry> _projects;
  late final TextEditingController _openSourceCtrl;
  late final TextEditingController _achievementsCtrl;

  // ── Links
  late final TextEditingController _githubCtrl;
  late final TextEditingController _linkedinCtrl;
  late final TextEditingController _portfolioCtrl;
  late final TextEditingController _twitterCtrl;
  late final TextEditingController _blogCtrl;

  File? _imageFile;
  final _picker = ImagePicker();
  int _currentSection = 0;

  static const _tabs = ['Basic', 'Career', 'Skills', 'Background', 'Links'];
  static const _tabIcons = [
    Icons.person_outline_rounded,
    Icons.work_outline_rounded,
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

    final p = widget.profile;

    _nameCtrl = TextEditingController(text: p.name);
    _jobTitleCtrl = TextEditingController(text: p.jobTitle ?? '');
    _bioCtrl = TextEditingController(text: p.bio ?? '');
    _locationCtrl = TextEditingController(text: p.location ?? '');
    _availability = p.availability ?? 'Open to Opportunities';
    _workPreference = p.workPreference ?? 'Remote';
    _yearsExpCtrl = TextEditingController(text: p.yearsOfExperience ?? '');
    _targetRoleCtrl = TextEditingController(text: p.targetRole ?? '');
    _salaryCtrl = TextEditingController(text: p.salaryExpectation ?? '');

    // Parse skills — support both String list and Map list from jsonb
    _skills = (p.skills).map((s) {
      if (s is Map<String, dynamic>) return SkillEntry.fromMap(s);
      return SkillEntry.fromString(s.toString());
    }).toList();

    _certificationsCtrl = TextEditingController(text: p.certifications ?? '');
    _languagesCtrl = TextEditingController(text: p.spokenLanguages ?? '');

    // Parse education jsonb
    _education = (p.education ?? []).map((e) {
      if (e is Map<String, dynamic>) return EducationEntry.fromMap(e);
      return EducationEntry(institution: e.toString());
    }).toList();

    // Parse experience jsonb
    _experience = (p.experience ?? []).map((e) {
      if (e is Map<String, dynamic>) return ExperienceEntry.fromMap(e);
      return ExperienceEntry(company: e.toString());
    }).toList();

    // Parse projects jsonb
    _projects = (p.projects ?? []).map((e) {
      if (e is Map<String, dynamic>) return ProjectEntry.fromMap(e);
      return ProjectEntry(title: e.toString());
    }).toList();

    _openSourceCtrl = TextEditingController(
      text: p.openSourceContributions ?? '',
    );
    _achievementsCtrl = TextEditingController(text: p.achievements ?? '');
    _githubCtrl = TextEditingController(text: p.githubUrl ?? '');
    _linkedinCtrl = TextEditingController(text: p.linkedinUrl ?? '');
    _portfolioCtrl = TextEditingController(text: p.portfolioUrl ?? '');
    _twitterCtrl = TextEditingController(text: p.twitterUrl ?? '');
    _blogCtrl = TextEditingController(text: p.blogUrl ?? '');
  }

  @override
  void dispose() {
    _tabController.dispose();
    for (final c in [
      _nameCtrl,
      _jobTitleCtrl,
      _bioCtrl,
      _locationCtrl,
      _yearsExpCtrl,
      _targetRoleCtrl,
      _salaryCtrl,
      _certificationsCtrl,
      _languagesCtrl,
      _openSourceCtrl,
      _achievementsCtrl,
      _githubCtrl,
      _linkedinCtrl,
      _portfolioCtrl,
      _twitterCtrl,
      _blogCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked != null) setState(() => _imageFile = File(picked.path));
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final updated = widget.profile.copyWith(
      name: _nameCtrl.text,
      jobTitle: _jobTitleCtrl.text.isEmpty ? null : _jobTitleCtrl.text,
      bio: _bioCtrl.text,
      location: _locationCtrl.text.isEmpty ? null : _locationCtrl.text,
      availability: _availability,
      workPreference: _workPreference,
      yearsOfExperience: _yearsExpCtrl.text.isEmpty ? null : _yearsExpCtrl.text,
      targetRole: _targetRoleCtrl.text.isEmpty ? null : _targetRoleCtrl.text,
      salaryExpectation: _salaryCtrl.text.isEmpty ? null : _salaryCtrl.text,
      skills: _skills
          .where((s) => s.name.isNotEmpty)
          .map((s) => s.toMap())
          .toList(),
      certifications: _certificationsCtrl.text.isEmpty
          ? null
          : _certificationsCtrl.text,
      spokenLanguages: _languagesCtrl.text.isEmpty ? null : _languagesCtrl.text,
      education: _education
          .where((e) => e.institution.isNotEmpty)
          .map((e) => e.toMap())
          .toList(),
      experience: _experience
          .where((e) => e.company.isNotEmpty)
          .map((e) => e.toMap())
          .toList(),
      projects: _projects
          .where((p) => p.title.isNotEmpty)
          .map((p) => p.toMap())
          .toList(),
      openSourceContributions: _openSourceCtrl.text.isEmpty
          ? null
          : _openSourceCtrl.text,
      achievements: _achievementsCtrl.text.isEmpty
          ? null
          : _achievementsCtrl.text,
      githubUrl: _githubCtrl.text.isEmpty ? null : _githubCtrl.text,
      linkedinUrl: _linkedinCtrl.text.isEmpty ? null : _linkedinCtrl.text,
      portfolioUrl: _portfolioCtrl.text.isEmpty ? null : _portfolioCtrl.text,
      twitterUrl: _twitterCtrl.text.isEmpty ? null : _twitterCtrl.text,
      blogUrl: _blogCtrl.text.isEmpty ? null : _blogCtrl.text,
    );

    await ref
        .read(profileProvider.notifier)
        .updateProfile(profile: updated, newImageFile: _imageFile);

    if (mounted) {
      final state = ref.read(profileProvider);
      if (state.hasError) {
        _showSnack('Failed to update: ${state.error}', isError: true);
      } else {
        _showSnack('Profile updated successfully!');
        Navigator.pop(context);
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

  // ─── Build ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(profileProvider).isLoading;

    return Scaffold(
      backgroundColor: _DS.bg,
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _GridPainter())),
          // Gold glow top-right (mirrors ProfileScreen hero)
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
                child: isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 1.5,
                          valueColor: AlwaysStoppedAnimation(_DS.gold),
                        ),
                      )
                    : Form(
                        key: _formKey,
                        child: TabBarView(
                          controller: _tabController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _buildBasicTab(),
                            _buildCareerTab(),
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
                  child: Text('Edit Profile', style: _DS.display(22)),
                ),
                Text(
                  '${_tabs[_currentSection]}',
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

  int _countFilledSections() {
    int c = 0;
    if (_nameCtrl.text.isNotEmpty) c++;
    if (_jobTitleCtrl.text.isNotEmpty || _targetRoleCtrl.text.isNotEmpty) c++;
    if (_skills.any((s) => s.name.isNotEmpty)) c++;
    if (_education.isNotEmpty || _experience.isNotEmpty) c++;
    if (_githubCtrl.text.isNotEmpty ||
        _linkedinCtrl.text.isNotEmpty ||
        _portfolioCtrl.text.isNotEmpty)
      c++;
    return c;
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

  // ─── Save Bar ─────────────────────────────────────────────────────────────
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
                      isLast ? 'Save Profile' : 'Next',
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
  // TAB 1 — Basic Info
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildBasicTab() {
    return _TabScroll(
      children: [
        _AvatarPicker(
              imageFile: _imageFile,
              avatarUrl: widget.profile.avatarUrl,
              name: widget.profile.name!,
              onPick: _pickImage,
            )
            .animate()
            .fadeIn(duration: 500.ms)
            .scale(begin: const Offset(0.9, 0.9)),
        const SizedBox(height: 28),
        _SectionLabel(label: 'IDENTITY'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _nameCtrl,
          label: 'Full Name',
          icon: Icons.badge_outlined,
          validator: (v) => v == null || v.isEmpty ? 'Name is required' : null,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _jobTitleCtrl,
          label: 'Job Title / Role',
          hint: 'e.g. Flutter Developer, ML Engineer',
          icon: Icons.work_outline_rounded,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _locationCtrl,
          label: 'Location',
          hint: 'City, Country',
          icon: Icons.location_on_outlined,
        ),
        const SizedBox(height: 24),
        _SectionLabel(label: 'ABOUT YOU'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _bioCtrl,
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
  // TAB 2 — Career
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildCareerTab() {
    return _TabScroll(
      children: [
        _SectionLabel(label: 'AVAILABILITY'),
        const SizedBox(height: 12),
        _GoldChoiceChips(
          label: 'Status',
          icon: Icons.circle_notifications_outlined,
          options: const [
            'Available',
            'Open to Opportunities',
            'Not Available',
          ],
          colors: const [_DS.success, _DS.gold, _DS.error],
          selected: _availability,
          onSelected: (v) => setState(() => _availability = v),
        ),
        const SizedBox(height: 16),
        _GoldChoiceChips(
          label: 'Work Preference',
          icon: Icons.home_work_outlined,
          options: const ['Remote', 'Hybrid', 'On-site'],
          colors: const [_DS.accent, _DS.gold, _DS.orange],
          selected: _workPreference,
          onSelected: (v) => setState(() => _workPreference = v),
        ),
        const SizedBox(height: 24),
        _SectionLabel(label: 'CAREER DETAILS'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _yearsExpCtrl,
          label: 'Years of Experience',
          hint: 'e.g. 3, 5+, 10+',
          icon: Icons.timeline_rounded,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _targetRoleCtrl,
          label: 'Target / Dream Role',
          hint: 'e.g. Senior Flutter Developer at a startup',
          icon: Icons.flag_outlined,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _salaryCtrl,
          label: 'Salary Expectation',
          hint: 'e.g. ₹12–18 LPA, \$80k–100k/yr',
          icon: Icons.currency_rupee_rounded,
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 3 — Skills (jsonb)
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildSkillsTab() {
    const levels = ['Beginner', 'Intermediate', 'Advanced', 'Expert'];
    const levelColors = [_DS.textSecondary, _DS.accent, _DS.gold, _DS.success];

    return _TabScroll(
      children: [
        _SectionLabel(label: 'SKILL ARSENAL'),
        const SizedBox(height: 4),
        Text(
          'Tap + to add skills with proficiency levels',
          style: _DS.body(12),
        ),
        const SizedBox(height: 14),
        ..._skills.asMap().entries.map((e) {
          final i = e.key;
          final s = e.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _SkillEntryCard(
              entry: s,
              levels: levels,
              levelColors: levelColors,
              onDelete: () => setState(() => _skills.removeAt(i)),
              onChanged: () => setState(() {}),
            ),
          );
        }),
        _AddButton(
          label: 'Add Skill',
          icon: Icons.bolt_outlined,
          onTap: () => setState(() => _skills.add(SkillEntry())),
        ),
        const SizedBox(height: 24),
        _SectionLabel(label: 'CERTIFICATIONS'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _certificationsCtrl,
          label: 'Certifications',
          hint: 'Google Associate Android Developer, AWS Certified...',
          icon: Icons.verified_outlined,
          maxLines: 3,
        ),
        const SizedBox(height: 24),
        _SectionLabel(label: 'LANGUAGES'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _languagesCtrl,
          label: 'Spoken Languages',
          hint: 'English (Fluent), Malayalam (Native)...',
          icon: Icons.translate_rounded,
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 4 — Background (education / experience / projects jsonb)
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildBackgroundTab() {
    return _TabScroll(
      children: [
        // ── Education
        _SectionLabel(label: 'EDUCATION'),
        const SizedBox(height: 14),
        ..._education.asMap().entries.map((e) {
          final i = e.key;
          final edu = e.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _EducationCard(
              entry: edu,
              onDelete: () => setState(() => _education.removeAt(i)),
              onChanged: () => setState(() {}),
            ),
          );
        }),
        _AddButton(
          label: 'Add Education',
          icon: Icons.school_outlined,
          onTap: () => setState(() => _education.add(EducationEntry())),
        ),
        const SizedBox(height: 28),

        // ── Experience
        _SectionLabel(label: 'EXPERIENCE'),
        const SizedBox(height: 14),
        ..._experience.asMap().entries.map((e) {
          final i = e.key;
          final exp = e.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _ExperienceCard(
              entry: exp,
              onDelete: () => setState(() => _experience.removeAt(i)),
              onChanged: () => setState(() {}),
            ),
          );
        }),
        _AddButton(
          label: 'Add Experience',
          icon: Icons.work_history_outlined,
          onTap: () => setState(() => _experience.add(ExperienceEntry())),
        ),
        const SizedBox(height: 28),

        // ── Projects
        _SectionLabel(label: 'PROJECTS'),
        const SizedBox(height: 14),
        ..._projects.asMap().entries.map((e) {
          final i = e.key;
          final proj = e.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _ProjectCard(
              entry: proj,
              onDelete: () => setState(() => _projects.removeAt(i)),
              onChanged: () => setState(() {}),
            ),
          );
        }),
        _AddButton(
          label: 'Add Project',
          icon: Icons.rocket_launch_outlined,
          onTap: () => setState(() => _projects.add(ProjectEntry())),
        ),
        const SizedBox(height: 28),

        // ── Open Source & Achievements (text)
        _SectionLabel(label: 'OPEN SOURCE'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _openSourceCtrl,
          label: 'Open Source Contributions',
          hint:
              'flutter/flutter – fixed issue #1234\npub.dev package author...',
          icon: Icons.hub_outlined,
          maxLines: 3,
        ),
        const SizedBox(height: 24),
        _SectionLabel(label: 'ACHIEVEMENTS'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _achievementsCtrl,
          label: 'Awards & Achievements',
          hint:
              'Winner – State Hackathon 2024\nPublished 3 Flutter packages...',
          icon: Icons.emoji_events_outlined,
          maxLines: 3,
        ),
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 5 — Links
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildLinksTab() {
    return _TabScroll(
      children: [
        _SectionLabel(label: 'CODE & PORTFOLIO'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _githubCtrl,
          label: 'GitHub',
          hint: 'https://github.com/username',
          icon: Icons.code_rounded,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _portfolioCtrl,
          label: 'Portfolio Website',
          hint: 'https://yourname.dev',
          icon: Icons.language_rounded,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 24),
        _SectionLabel(label: 'PROFESSIONAL'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _linkedinCtrl,
          label: 'LinkedIn',
          hint: 'https://linkedin.com/in/username',
          icon: Icons.people_outline_rounded,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 24),
        _SectionLabel(label: 'SOCIAL & CONTENT'),
        const SizedBox(height: 12),
        _GoldField(
          controller: _twitterCtrl,
          label: 'X / Twitter',
          hint: 'https://x.com/username',
          icon: Icons.alternate_email_rounded,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 14),
        _GoldField(
          controller: _blogCtrl,
          label: 'Blog / Dev.to / Medium',
          hint: 'https://dev.to/username',
          icon: Icons.rss_feed_rounded,
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 16),
        _LinksPreview(
          github: _githubCtrl.text,
          linkedin: _linkedinCtrl.text,
          portfolio: _portfolioCtrl.text,
          twitter: _twitterCtrl.text,
          blog: _blogCtrl.text,
        ),
      ],
    );
  }
}

// ─── JSONB Entry Cards ────────────────────────────────────────────────────────

class _SkillEntryCard extends StatefulWidget {
  final SkillEntry entry;
  final List<String> levels;
  final List<Color> levelColors;
  final VoidCallback onDelete;
  final VoidCallback onChanged;
  const _SkillEntryCard({
    required this.entry,
    required this.levels,
    required this.levelColors,
    required this.onDelete,
    required this.onChanged,
  });
  @override
  State<_SkillEntryCard> createState() => _SkillEntryCardState();
}

class _SkillEntryCardState extends State<_SkillEntryCard> {
  late final TextEditingController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.entry.name);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final levelIdx = widget.levels
        .indexOf(widget.entry.level)
        .clamp(0, widget.levels.length - 1);
    final color = widget.levelColors[levelIdx];

    return _PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _InlineField(
                  controller: _ctrl,
                  hint: 'Skill name (e.g. Flutter, Python)',
                  onChanged: (v) {
                    widget.entry.name = v;
                    widget.onChanged();
                  },
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: widget.onDelete,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _DS.error.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: _DS.error.withOpacity(0.2)),
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: _DS.error,
                    size: 15,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Level:', style: _DS.body(11)),
              const SizedBox(width: 10),
              ...widget.levels.asMap().entries.map((e) {
                final selected = widget.entry.level == e.value;
                final c = widget.levelColors[e.key];
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: GestureDetector(
                    onTap: () {
                      widget.entry.level = e.value;
                      widget.onChanged();
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: selected ? c.withOpacity(0.15) : _DS.surfaceHigh,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: selected ? c : _DS.border,
                          width: selected ? 1.5 : 1,
                        ),
                      ),
                      child: Text(
                        e.value,
                        style: _DS
                            .body(10, color: selected ? c : _DS.textMuted)
                            .copyWith(
                              fontWeight: selected
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}

class _EducationCard extends StatefulWidget {
  final EducationEntry entry;
  final VoidCallback onDelete, onChanged;
  const _EducationCard({
    required this.entry,
    required this.onDelete,
    required this.onChanged,
  });
  @override
  State<_EducationCard> createState() => _EducationCardState();
}

class _EducationCardState extends State<_EducationCard> {
  late final TextEditingController _inst, _deg, _field, _start, _end, _grade;
  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    _inst = TextEditingController(text: e.institution);
    _deg = TextEditingController(text: e.degree);
    _field = TextEditingController(text: e.field);
    _start = TextEditingController(text: e.startYear);
    _end = TextEditingController(text: e.endYear);
    _grade = TextEditingController(text: e.grade);
  }

  @override
  void dispose() {
    for (final c in [_inst, _deg, _field, _start, _end, _grade]) c.dispose();
    super.dispose();
  }

  void _sync() {
    widget.entry.institution = _inst.text;
    widget.entry.degree = _deg.text;
    widget.entry.field = _field.text;
    widget.entry.startYear = _start.text;
    widget.entry.endYear = _end.text;
    widget.entry.grade = _grade.text;
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    return _PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardHeader(
            icon: Icons.school_outlined,
            color: _DS.accent,
            title: 'Education',
            onDelete: widget.onDelete,
          ),
          const SizedBox(height: 14),
          _InlineField(
            controller: _inst,
            hint: 'Institution name',
            onChanged: (_) => _sync(),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _InlineField(
                  controller: _deg,
                  hint: 'Degree (e.g. B.Tech)',
                  onChanged: (_) => _sync(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InlineField(
                  controller: _field,
                  hint: 'Field of study',
                  onChanged: (_) => _sync(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _InlineField(
                  controller: _start,
                  hint: 'Start year',
                  onChanged: (_) => _sync(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InlineField(
                  controller: _end,
                  hint: 'End year / Expected',
                  onChanged: (_) => _sync(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InlineField(
                  controller: _grade,
                  hint: 'GPA / %',
                  onChanged: (_) => _sync(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ExperienceCard extends StatefulWidget {
  final ExperienceEntry entry;
  final VoidCallback onDelete, onChanged;
  const _ExperienceCard({
    required this.entry,
    required this.onDelete,
    required this.onChanged,
  });
  @override
  State<_ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<_ExperienceCard> {
  late final TextEditingController _comp, _role, _start, _end, _desc;
  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    _comp = TextEditingController(text: e.company);
    _role = TextEditingController(text: e.role);
    _start = TextEditingController(text: e.startDate);
    _end = TextEditingController(text: e.endDate);
    _desc = TextEditingController(text: e.description);
  }

  @override
  void dispose() {
    for (final c in [_comp, _role, _start, _end, _desc]) c.dispose();
    super.dispose();
  }

  void _sync() {
    widget.entry.company = _comp.text;
    widget.entry.role = _role.text;
    widget.entry.startDate = _start.text;
    widget.entry.endDate = _end.text;
    widget.entry.description = _desc.text;
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    return _PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardHeader(
            icon: Icons.work_history_outlined,
            color: _DS.success,
            title: 'Experience',
            onDelete: widget.onDelete,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _InlineField(
                  controller: _comp,
                  hint: 'Company / Organisation',
                  onChanged: (_) => _sync(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InlineField(
                  controller: _role,
                  hint: 'Your role / title',
                  onChanged: (_) => _sync(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _InlineField(
                  controller: _start,
                  hint: 'Start (e.g. Jun 2023)',
                  onChanged: (_) => _sync(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: widget.entry.isCurrent
                    ? Container(
                        alignment: Alignment.center,
                        height: 44,
                        decoration: BoxDecoration(
                          color: _DS.success.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _DS.success.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          'Present',
                          style: _DS.body(12, color: _DS.success),
                        ),
                      )
                    : _InlineField(
                        controller: _end,
                        hint: 'End date',
                        onChanged: (_) => _sync(),
                      ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () {
              setState(() => widget.entry.isCurrent = !widget.entry.isCurrent);
              _sync();
            },
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: widget.entry.isCurrent
                        ? _DS.success.withOpacity(0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: widget.entry.isCurrent ? _DS.success : _DS.border,
                    ),
                  ),
                  child: widget.entry.isCurrent
                      ? const Icon(
                          Icons.check_rounded,
                          size: 12,
                          color: _DS.success,
                        )
                      : null,
                ),
                const SizedBox(width: 8),
                Text('Currently working here', style: _DS.body(12)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _InlineField(
            controller: _desc,
            hint: 'Key responsibilities & achievements...',
            maxLines: 3,
            onChanged: (_) => _sync(),
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final ProjectEntry entry;
  final VoidCallback onDelete, onChanged;
  const _ProjectCard({
    required this.entry,
    required this.onDelete,
    required this.onChanged,
  });
  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  late final TextEditingController _title, _desc, _tech, _url, _start, _end;
  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    _title = TextEditingController(text: e.title);
    _desc = TextEditingController(text: e.description);
    _tech = TextEditingController(text: e.techStack);
    _url = TextEditingController(text: e.url);
    _start = TextEditingController(text: e.startDate);
    _end = TextEditingController(text: e.endDate);
  }

  @override
  void dispose() {
    for (final c in [_title, _desc, _tech, _url, _start, _end]) c.dispose();
    super.dispose();
  }

  void _sync() {
    widget.entry.title = _title.text;
    widget.entry.description = _desc.text;
    widget.entry.techStack = _tech.text;
    widget.entry.url = _url.text;
    widget.entry.startDate = _start.text;
    widget.entry.endDate = _end.text;
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    return _PremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CardHeader(
            icon: Icons.rocket_launch_outlined,
            color: _DS.orange,
            title: 'Project',
            onDelete: widget.onDelete,
          ),
          const SizedBox(height: 14),
          _InlineField(
            controller: _title,
            hint: 'Project title',
            onChanged: (_) => _sync(),
          ),
          const SizedBox(height: 10),
          _InlineField(
            controller: _desc,
            hint: 'What does it do? Impact, scale...',
            maxLines: 3,
            onChanged: (_) => _sync(),
          ),
          const SizedBox(height: 10),
          _InlineField(
            controller: _tech,
            hint: 'Tech stack (Flutter, Supabase, FastAPI...)',
            onChanged: (_) => _sync(),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _InlineField(
                  controller: _start,
                  hint: 'Start date',
                  onChanged: (_) => _sync(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InlineField(
                  controller: _end,
                  hint: 'End / Ongoing',
                  onChanged: (_) => _sync(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _InlineField(
            controller: _url,
            hint: 'Live URL / GitHub link',
            onChanged: (_) => _sync(),
            keyboardType: TextInputType.url,
          ),
        ],
      ),
    );
  }
}

// ─── Shared Widgets ───────────────────────────────────────────────────────────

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

class _PremiumCard extends StatelessWidget {
  final Widget child;
  const _PremiumCard({required this.child});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      gradient: _DS.cardGradient,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: _DS.border),
    ),
    child: child,
  );
}

class _CardHeader extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final VoidCallback onDelete;
  const _CardHeader({
    required this.icon,
    required this.color,
    required this.title,
    required this.onDelete,
  });
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 15),
      ),
      const SizedBox(width: 10),
      Text(title, style: _DS.heading(13).copyWith(color: color)),
      const Spacer(),
      GestureDetector(
        onTap: onDelete,
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: _DS.error.withOpacity(0.08),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _DS.error.withOpacity(0.2)),
          ),
          child: const Icon(
            Icons.delete_outline_rounded,
            color: _DS.error,
            size: 15,
          ),
        ),
      ),
    ],
  );
}

/// Inline text field — no outer card container, used inside _PremiumCard
class _InlineField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  const _InlineField({
    required this.controller,
    required this.hint,
    this.maxLines = 1,
    this.onChanged,
    this.keyboardType,
  });
  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    maxLines: maxLines,
    onChanged: onChanged,
    keyboardType: keyboardType,
    style: _DS.body(13, color: _DS.textPrimary),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: _DS.body(12, color: _DS.textMuted),
      filled: true,
      fillColor: _DS.surfaceHigh,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: _DS.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: _DS.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: _DS.gold.withOpacity(0.6), width: 1.5),
      ),
    ),
  );
}

/// Full-width gold-accented labelled field (for non-jsonb sections)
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

class _GoldChoiceChips extends StatelessWidget {
  final String label;
  final IconData icon;
  final List<String> options;
  final List<Color> colors;
  final String selected;
  final ValueChanged<String> onSelected;

  const _GoldChoiceChips({
    required this.label,
    required this.icon,
    required this.options,
    required this.colors,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: _DS.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _DS.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: _DS.gold.withOpacity(0.7), size: 16),
              const SizedBox(width: 8),
              Text(label, style: _DS.body(13)),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(options.length, (i) {
              final isSelected = selected == options[i];
              final color = colors[i];
              return GestureDetector(
                onTap: () => onSelected(options[i]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? color.withOpacity(0.12)
                        : _DS.surfaceHigh,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: isSelected ? color : _DS.border,
                      width: isSelected ? 1.5 : 1,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: color.withOpacity(0.2),
                              blurRadius: 8,
                            ),
                          ]
                        : [],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isSelected) ...[
                        Icon(Icons.check_rounded, size: 13, color: color),
                        const SizedBox(width: 5),
                      ],
                      Text(
                        options[i],
                        style: _DS
                            .body(13, color: isSelected ? color : _DS.textMuted)
                            .copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _AddButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          color: _DS.goldDim,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _DS.gold.withOpacity(0.35), width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: _DS.gold, size: 16),
            const SizedBox(width: 8),
            Text(label, style: _DS.label(10).copyWith(letterSpacing: 1)),
          ],
        ),
      ),
    );
  }
}

class _LinksPreview extends StatelessWidget {
  final String github, linkedin, portfolio, twitter, blog;
  const _LinksPreview({
    required this.github,
    required this.linkedin,
    required this.portfolio,
    required this.twitter,
    required this.blog,
  });
  @override
  Widget build(BuildContext context) {
    final filled = [
      github,
      linkedin,
      portfolio,
      twitter,
      blog,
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

class _AvatarPicker extends StatelessWidget {
  final File? imageFile;
  final String? avatarUrl;
  final String name;
  final VoidCallback onPick;
  const _AvatarPicker({
    this.imageFile,
    this.avatarUrl,
    required this.name,
    required this.onPick,
  });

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
                        ? FileImage(imageFile!) as ImageProvider
                        : (avatarUrl != null && avatarUrl!.isNotEmpty
                              ? CachedNetworkImageProvider(avatarUrl!)
                              : null),
                    child:
                        (imageFile == null &&
                            (avatarUrl == null || avatarUrl!.isEmpty))
                        ? Text(
                            name.isNotEmpty ? name[0].toUpperCase() : 'U',
                            style: _DS.display(32).copyWith(color: _DS.gold),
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
                  BoxShadow(color: _DS.gold.withOpacity(0.4), blurRadius: 8),
                ],
              ),
              child: const Icon(
                Icons.camera_alt_rounded,
                color: Color(0xFF080B14),
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Grid Painter (matches ProfileScreen) ─────────────────────────────────────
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
