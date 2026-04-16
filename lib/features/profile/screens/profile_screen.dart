import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skill_scope/features/profile/data/models/profile_model.dart';
import 'package:skill_scope/features/profile/screens/create_profile_screen.dart';

import '../providers/profile_provider.dart';
import '../utils/profile_pdf_generator.dart';
import 'edit_profile_screen.dart';

// ─── Design Tokens ───────────────────────────────────────────────────────────
class _DS {
  // Colors
  static const bg = Color(0xFF080B14);
  static const surface = Color(0xFF0F1320);
  static const surfaceCard = Color(0xFF141828);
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

  // Gradients
  static const goldGradient = LinearGradient(
    colors: [Color(0xFFD4A853), Color(0xFFF5C96A), Color(0xFFD4A853)],
    stops: [0.0, 0.5, 1.0],
  );
  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A2035), Color(0xFF0F1320)],
  );
  static const cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF161B2E), Color(0xFF0F1320)],
  );

  // Typography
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

// ─── Screen ──────────────────────────────────────────────────────────────────
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);

    return profileAsync.when(
      data: (profile) {
        if (profile == null) return const CreateProfileScreen();
        return _ProfileView(profile: profile, ref: ref);
      },
      loading: () => const _LoadingView(),
      error: (e, s) => _ErrorView(
        error: e.toString(),
        onRetry: () => ref.refresh(profileProvider),
      ),
    );
  }
}

// ─── Main Profile View ────────────────────────────────────────────────────────
class _ProfileView extends ConsumerWidget {
  final Profile profile;
  final WidgetRef ref;

  const _ProfileView({required this.profile, required this.ref});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: _DS.bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 28),
                  _CareerReadinessCard(
                    score: 78,
                    skillsCount: profile.skills.length,
                  ),
                  const SizedBox(height: 24),
                  _SectionLabel(label: 'SKILL ARSENAL'),
                  const SizedBox(height: 14),
                  _SkillsGrid(skills: profile.skills),
                  const SizedBox(height: 28),
                  // _SectionLabel(label: 'LEARNING PATH'),
                  // const SizedBox(height: 14),
                  // const _LearningPathCard(),
                  const SizedBox(height: 28),
                  _SectionLabel(label: 'EDUCATION'),
                  const SizedBox(height: 14),
                  _InfoCard(
                    icon: Icons.school_outlined,
                    iconColor: _DS.accent,
                    iconBg: _DS.accentSoft,
                    content:
                        _formatJsonbList(profile.education) ??
                        'No education details added',
                  ),
                  if (profile.certifications != null &&
                      profile.certifications!.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    _InfoCard(
                      icon: Icons.verified_outlined,
                      iconColor: _DS.violet,
                      iconBg: _DS.accentSoft,
                      content: profile.certifications!,
                    ),
                  ],
                  const SizedBox(height: 20),
                  _SectionLabel(label: 'EXPERIENCE'),
                  const SizedBox(height: 14),
                  _InfoCard(
                    icon: Icons.work_outline_rounded,
                    iconColor: _DS.success,
                    iconBg: _DS.successSoft,
                    content:
                        _formatJsonbList(profile.experience) ??
                        'No experience details added',
                  ),
                  if (profile.projects != null &&
                      profile.projects!.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    _InfoCard(
                      icon: Icons.rocket_launch_outlined,
                      iconColor: _DS.orange,
                      iconBg: _DS.accentSoft,
                      content:
                          _formatJsonbList(profile.projects) ??
                          'No project details added',
                    ),
                  ],
                  // const SizedBox(height: 28),
                  // _SectionLabel(label: 'PROFILE INSIGHTS'),
                  // const SizedBox(height: 14),
                  // const _InsightsRow(),
                  const SizedBox(height: 28),
                  _AchievementsRow(achievements: profile.achievements),
                  if (profile.spokenLanguages != null &&
                      profile.spokenLanguages!.isNotEmpty) ...[
                    const SizedBox(height: 28),
                    _SectionLabel(label: 'LANGUAGES'),
                    const SizedBox(height: 14),
                    _InfoCard(
                      icon: Icons.translate_rounded,
                      iconColor: _DS.gold,
                      iconBg: _DS.goldDim,
                      content: profile.spokenLanguages!,
                    ),
                  ],
                  const SizedBox(height: 40),
                  _ActionButtons(
                    onDownload: () =>
                        ProfilePdfGenerator.generateAndDownload(profile),
                    onEdit: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditProfileScreen(profile: profile),
                      ),
                    ),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      stretch: true,
      backgroundColor: _DS.bg,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        color: _DS.textSecondary,
        onPressed: () => Navigator.maybePop(context),
      ),
      actions: [
        _AppBarAction(
          icon: Icons.download_rounded,
          onTap: () => ProfilePdfGenerator.generateAndDownload(profile),
        ),
        const SizedBox(width: 8),
        _AppBarAction(
          icon: Icons.edit_outlined,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditProfileScreen(profile: profile),
            ),
          ),
        ),
        const SizedBox(width: 12),
      ],
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.blurBackground],
        background: _HeroHeader(profile: profile),
      ),
    );
  }
}

// ─── Hero Header ──────────────────────────────────────────────────────────────
class _HeroHeader extends StatelessWidget {
  final Profile profile;
  const _HeroHeader({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: _DS.heroGradient),
      child: Stack(
        children: [
          // Grid texture
          Positioned.fill(child: _GridTexture()),
          // Gold glow top-right
          Positioned(
            top: -60,
            right: -40,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [_DS.gold.withOpacity(0.12), Colors.transparent],
                ),
              ),
            ),
          ),
          // Content
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 80, 24, 24),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _AvatarRing(
                    name: profile.name!,
                    avatarUrl: profile.avatarUrl,
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.name!,
                          style: _DS.display(26),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          profile.jobTitle ?? 'Future-ready Professional',
                          style: _DS.body(13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        _LocationBadge(
                          location: profile.location ?? 'Location',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Avatar Ring ─────────────────────────────────────────────────────────────
class _AvatarRing extends StatelessWidget {
  final String name;
  final String? avatarUrl;
  const _AvatarRing({required this.name, this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 86,
      height: 86,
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
          child: avatarUrl != null
              ? ClipOval(child: Image.network(avatarUrl!, fit: BoxFit.cover))
              : Center(
                  child: Text(
                    name.isNotEmpty ? name[0].toUpperCase() : 'U',
                    style: _DS.display(32).copyWith(color: _DS.gold),
                  ),
                ),
        ),
      ),
    );
  }
}

// ─── Location Badge ───────────────────────────────────────────────────────────
class _LocationBadge extends StatelessWidget {
  final String location;
  const _LocationBadge({required this.location});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _DS.goldDim,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _DS.gold.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on_outlined, size: 12, color: _DS.gold),
          const SizedBox(width: 4),
          Text(location, style: _DS.label(10).copyWith(letterSpacing: 0.8)),
        ],
      ),
    );
  }
}

// ─── Career Readiness Card ────────────────────────────────────────────────────
class _CareerReadinessCard extends StatelessWidget {
  final int score;
  final int skillsCount;
  const _CareerReadinessCard({required this.score, required this.skillsCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1C1A10), Color(0xFF12100A)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _DS.gold.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: _DS.gold.withOpacity(0.08),
            blurRadius: 30,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _DS.goldDim,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: _DS.gold,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Career Readiness', style: _DS.heading(15)),
                  Text('Based on your profile & skills', style: _DS.body(11)),
                ],
              ),
              const Spacer(),
              ShaderMask(
                shaderCallback: (b) => _DS.goldGradient.createShader(b),
                child: Text('$score%', style: _DS.display(32)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: score / 100,
              minHeight: 6,
              backgroundColor: _DS.goldDim,
              valueColor: const AlwaysStoppedAnimation<Color>(_DS.gold),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              // _MiniStat(label: 'Skills', value: '$skillsCount'),
              // const SizedBox(width: 16),
              // const _MiniStat(label: 'Completed', value: '4 courses'),
              // const SizedBox(width: 16),
              // const _MiniStat(label: 'Rank', value: 'Top 15%'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label, value;
  const _MiniStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: _DS.heading(13).copyWith(color: _DS.gold)),
        Text(label, style: _DS.body(10)),
      ],
    );
  }
}

// ─── Skills Grid ──────────────────────────────────────────────────────────────
class _SkillsGrid extends StatelessWidget {
  final List<dynamic> skills;
  const _SkillsGrid({required this.skills});

  static const _skillLevels = {
    'expert': 0.95,
    'advanced': 0.78,
    'intermediate': 0.55,
    'beginner': 0.30,
  };

  static const _skillColors = [
    _DS.accent,
    _DS.gold,
    _DS.success,
    Color(0xFFB06EFF),
    Color(0xFFFF6B6B),
    Color(0xFF00C9A7),
  ];

  @override
  Widget build(BuildContext context) {
    if (skills.isEmpty) {
      return _EmptyState(
        icon: Icons.bolt_outlined,
        message: 'No skills added yet.\nStart building your arsenal.',
      );
    }

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: skills.asMap().entries.map((e) {
        final idx = e.key % _skillColors.length;
        final color = _skillColors[idx];
        final s = e.value;
        String name = s.toString();
        if (s is Map<String, dynamic>) {
          name = s['name']?.toString() ?? 'Skill';
        }
        return _SkillChip(skill: name, color: color);
      }).toList(),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String skill;
  final Color color;
  const _SkillChip({required this.skill, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(skill, style: _DS.body(12, color: color.withOpacity(0.9))),
        ],
      ),
    );
  }
}

// ─── Learning Path Card ───────────────────────────────────────────────────────
// class _LearningPathCard extends StatelessWidget {
//   const _LearningPathCard();

//   static const _paths = [
//     ('Flutter Advanced', 'Mobile Dev', 0.65, _DS.accent),
//     ('System Design', 'Architecture', 0.42, _DS.gold),
//     ('Dart Internals', 'Core Skills', 0.88, _DS.success),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return _PremiumCard(
//       child: Column(
//         children: _paths.asMap().entries.map((e) {
//           final (title, tag, progress, color) = e.value;
//           return Padding(
//             padding: EdgeInsets.only(
//               bottom: e.key < _paths.length - 1 ? 18 : 0,
//             ),
//             child: _LearningPathItem(
//               title: title,
//               tag: tag,
//               progress: progress,
//               color: color,
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

class _LearningPathItem extends StatelessWidget {
  final String title, tag;
  final double progress;
  final Color color;
  const _LearningPathItem({
    required this.title,
    required this.tag,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              '${(progress * 100).toInt()}%',
              style: GoogleFonts.dmMono(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(title, style: _DS.heading(13)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      tag,
                      style: _DS
                          .label(8)
                          .copyWith(color: color, letterSpacing: 0.8),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 4,
                  backgroundColor: color.withOpacity(0.12),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Icon(Icons.chevron_right_rounded, color: _DS.textMuted, size: 18),
      ],
    );
  }
}

// ─── Info Card ────────────────────────────────────────────────────────────────
class _InfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor, iconBg;
  final String content;

  const _InfoCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return _PremiumCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(content, style: _DS.body(13))),
        ],
      ),
    );
  }
}

// ─── Insights Row ─────────────────────────────────────────────────────────────
class _InsightsRow extends StatelessWidget {
  const _InsightsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _InsightCard(
            icon: Icons.trending_up_rounded,
            color: _DS.success,
            value: '↑ 24%',
            label: 'Skill Growth',
            subtitle: 'This Month',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _InsightCard(
            icon: Icons.visibility_outlined,
            color: _DS.accent,
            value: '142',
            label: 'Profile Views',
            subtitle: 'Last 30 days',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _InsightCard(
            icon: Icons.bookmark_outline_rounded,
            color: _DS.gold,
            value: '8',
            label: 'Saved Jobs',
            subtitle: 'Matching you',
          ),
        ),
      ],
    );
  }
}

class _InsightCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value, label, subtitle;

  const _InsightCard({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: _DS.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _DS.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(height: 10),
          Text(value, style: _DS.display(18).copyWith(color: color)),
          const SizedBox(height: 2),
          Text(label, style: _DS.heading(11)),
          Text(subtitle, style: _DS.body(10)),
        ],
      ),
    );
  }
}

// ─── Achievements ─────────────────────────────────────────────────────────────
class _AchievementsRow extends StatelessWidget {
  final String? achievements;
  const _AchievementsRow({this.achievements});

  static const _defaultAchievs = [
    (Icons.emoji_events_outlined, 'Top Learner', _DS.gold),
    (Icons.bolt_rounded, 'Fast Tracker', _DS.accent),
    (Icons.verified_outlined, 'Verified Pro', _DS.success),
    (Icons.star_outline_rounded, 'Rising Star', _DS.violet),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionLabel(label: 'ACHIEVEMENTS'),
        const SizedBox(height: 14),
        if (achievements != null && achievements!.isNotEmpty)
          _InfoCard(
            icon: Icons.workspace_premium_outlined,
            iconColor: _DS.gold,
            iconBg: _DS.goldDim,
            content: achievements!,
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _defaultAchievs.map((a) {
              final (icon, label, color) = a;
              return _AchievementBadge(icon: icon, label: label, color: color);
            }).toList(),
          ),
      ],
    );
  }
}

class _AchievementBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _AchievementBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            shape: BoxShape.circle,
            border: Border.all(color: color.withOpacity(0.3), width: 1.5),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 7),
        Text(label, style: _DS.body(10), textAlign: TextAlign.center),
      ],
    );
  }
}

// ─── Action Buttons ───────────────────────────────────────────────────────────
class _ActionButtons extends StatelessWidget {
  final VoidCallback onDownload, onEdit;
  const _ActionButtons({required this.onDownload, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onDownload,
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
                  const Icon(Icons.download_rounded, color: _DS.bg, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Download Resume',
                    style: _DS.heading(13).copyWith(color: _DS.bg),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onEdit,
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: _DS.surfaceCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _DS.border),
            ),
            child: const Icon(
              Icons.edit_outlined,
              color: _DS.textSecondary,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Shared Components ────────────────────────────────────────────────────────
class _PremiumCard extends StatelessWidget {
  final Widget child;
  const _PremiumCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: _DS.cardGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _DS.border),
      ),
      child: child,
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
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
}

class _AppBarAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _AppBarAction({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: _DS.surfaceCard,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _DS.border),
        ),
        child: Icon(icon, color: _DS.textSecondary, size: 17),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  const _EmptyState({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: _DS.surfaceCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _DS.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: _DS.textMuted, size: 32),
          const SizedBox(height: 10),
          Text(message, style: _DS.body(13), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _GridTexture extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GridPainter());
  }
}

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
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Loading View ─────────────────────────────────────────────────────────────
class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _DS.bg,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                valueColor: AlwaysStoppedAnimation<Color>(_DS.gold),
              ),
            ),
            const SizedBox(height: 20),
            Text('Loading your profile…', style: _DS.body(14)),
          ],
        ),
      ),
    );
  }
}

// ─── Error View ───────────────────────────────────────────────────────────────
class _ErrorView extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;
  const _ErrorView({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _DS.bg,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0x20FF4444),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.error_outline_rounded,
                  size: 32,
                  color: Color(0xFFFF4444),
                ),
              ),
              const SizedBox(height: 20),
              Text('Something went wrong', style: _DS.heading(18)),
              const SizedBox(height: 8),
              Text(error, style: _DS.body(13), textAlign: TextAlign.center),
              const SizedBox(height: 28),
              GestureDetector(
                onTap: onRetry,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFD4A853), Color(0xFFF5C96A)],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Try Again',
                    style: _DS.heading(14).copyWith(color: _DS.bg),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String? _formatJsonbList(List<dynamic>? list) {
  if (list == null || list.isEmpty) return null;
  return list
      .map((e) {
        if (e is Map<String, dynamic>) {
          final title =
              e['institution'] ?? e['company'] ?? e['title'] ?? e['name'] ?? '';
          final subtitle = e['degree'] ?? e['role'] ?? e['techStack'] ?? '';
          final start = e['startYear'] ?? e['startDate'];
          final end = e['isCurrent'] == true
              ? 'Present'
              : (e['endYear'] ?? e['endDate'] ?? '');

          String res = title.toString();
          if (subtitle.toString().isNotEmpty) res += ' – $subtitle';
          if (start != null || end.toString().isNotEmpty) {
            res +=
                '\n${start ?? ''}${start != null && end.toString().isNotEmpty ? ' – ' : ''}${end ?? ''}';
          }
          return res;
        }
        return e.toString();
      })
      .join('\n\n');
}
