import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../features/resume_validator/models/resume_analysis_model.dart';
import '../models/skill_model.dart';
import '../providers/skill_resources_provider.dart';

class SkillDetailScreen extends ConsumerWidget {
  final SkillModel skill;

  const SkillDetailScreen({Key? key, required this.skill}) : super(key: key);

  // ─── Palette ────────────────────────────────────────────────────────────
  static const _bg = Color(0xFF080B14);
  static const _surface = Color(0xFF111520);
  static const _goldLight = Color(0xFFE8D5A3);
  static const _goldMid = Color(0xFFB8A06A);
  static const _goldDark = Color(0xFF7A6440);
  static const _textDim = Color(0xFF8A8FA8);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resourcesAsync = ref.watch(skillResourcesProvider(skill.name));

    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader()
                      .animate()
                      .fadeIn(delay: 150.ms, duration: 500.ms)
                      .slideY(begin: 0.1),
                  const SizedBox(height: 30),
                  _buildDivider(),
                  const SizedBox(height: 30),
                  _buildStatsRow().animate().fadeIn(
                    delay: 300.ms,
                    duration: 500.ms,
                  ),
                  const SizedBox(height: 30),
                  _buildDivider(),
                  const SizedBox(height: 30),
                  _buildDescription().animate().fadeIn(
                    delay: 420.ms,
                    duration: 500.ms,
                  ),
                  const SizedBox(height: 36),
                  resourcesAsync.when(
                    data: (resources) => _buildResourcesList(
                      resources,
                    ).animate().fadeIn(delay: 550.ms, duration: 500.ms),
                    loading: () => Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: SizedBox(
                          width: 28,
                          height: 28,
                          child: CircularProgressIndicator(
                            strokeWidth: 1.5,
                            color: _goldMid,
                          ),
                        ),
                      ),
                    ),
                    error: (err, stack) => Text(
                      "Failed to load resources",
                      style: GoogleFonts.barlow(
                        color: Colors.redAccent.withOpacity(0.7),
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(height: 110),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Sliver App Bar ─────────────────────────────────────────────────────

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 220,
      backgroundColor: _bg,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.only(left: 10, top: 4),
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _surface,
              shape: BoxShape.circle,
              border: Border.all(color: _goldMid.withOpacity(0.2)),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              color: _goldLight,
              size: 14,
            ),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Base
            Container(color: _bg),

            // Gold radial bloom — top right
            Positioned(
              top: -60,
              right: -60,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [_goldDark.withOpacity(0.18), Colors.transparent],
                  ),
                ),
              ),
            ),

            // Second softer bloom — bottom left
            Positioned(
              bottom: -40,
              left: -40,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [_goldDark.withOpacity(0.10), Colors.transparent],
                  ),
                ),
              ),
            ),

            // Category icon — very faint watermark
            Center(
              child: Icon(
                _getCategoryIcon(skill.category),
                size: 110,
                color: _goldMid.withOpacity(0.06),
              ),
            ),

            // Foreground icon with ring
            Center(
                  child: Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _goldMid.withOpacity(0.25),
                        width: 1,
                      ),
                      color: _surface,
                      boxShadow: [
                        BoxShadow(
                          color: _goldDark.withOpacity(0.15),
                          blurRadius: 30,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Icon(
                      _getCategoryIcon(skill.category),
                      size: 32,
                      color: _goldLight,
                    ),
                  ),
                )
                .animate()
                .fadeIn(delay: 50.ms, duration: 600.ms)
                .scale(begin: const Offset(0.85, 0.85)),

            // Bottom ruled line
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 0.5,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      _goldMid.withOpacity(0.35),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Header ─────────────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(color: _goldMid.withOpacity(0.35)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                skill.category.toUpperCase(),
                style: GoogleFonts.barlow(
                  color: _goldMid,
                  fontWeight: FontWeight.w500,
                  fontSize: 10,
                  letterSpacing: 2.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          skill.name,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 38,
            fontWeight: FontWeight.w700,
            color: _goldLight,
            height: 1.05,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  // ─── Divider ────────────────────────────────────────────────────────────

  Widget _buildDivider() {
    return Container(
      height: 0.5,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            _goldMid.withOpacity(0.3),
            Colors.transparent,
          ],
        ),
      ),
    );
  }

  // ─── Stats ──────────────────────────────────────────────────────────────

  Widget _buildStatsRow() {
    return Row(
      children: [
        _buildStatItem(
          "Demand Score",
          "${skill.demandScore}%",
          Icons.trending_up_rounded,
        ),
        const SizedBox(width: 14),
        _buildStatItem(
          "Growth Rate",
          "+${skill.growthRate}%",
          Icons.auto_graph_rounded,
        ),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _goldMid.withOpacity(0.14)),
          boxShadow: [
            BoxShadow(
              color: _goldDark.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: _goldMid, size: 20),
            const SizedBox(height: 14),
            Text(
              value,
              style: GoogleFonts.cormorantGaramond(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: _goldLight,
                height: 1.0,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.barlow(
                fontSize: 11,
                color: _textDim,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Description ────────────────────────────────────────────────────────

  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel("About This Skill"),
        const SizedBox(height: 14),
        Text(
          skill.description ?? "No description available for this skill.",
          style: GoogleFonts.barlow(
            fontSize: 15,
            color: _textDim,
            height: 1.75,
            fontWeight: FontWeight.w300,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }

  // ─── Resources ──────────────────────────────────────────────────────────

  Widget _buildResourcesList(List<AnalysisResource> resources) {
    if (resources.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionLabel("Recommended Learning"),
          const SizedBox(height: 14),
          Text(
            "No resources found for this skill yet.",
            style: GoogleFonts.barlow(
              fontSize: 14,
              color: _textDim.withOpacity(0.5),
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel("Recommended Learning"),
        const SizedBox(height: 16),
        ...resources.asMap().entries.map(
          (entry) => _buildResourceCard(entry.value, entry.key)
              .animate()
              .fadeIn(delay: (80 * entry.key).ms, duration: 400.ms)
              .slideX(begin: 0.05),
        ),
      ],
    );
  }

  Widget _buildSectionLabel(String text) {
    return Row(
      children: [
        Container(
          width: 2.5,
          height: 14,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [_goldMid, _goldLight],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: _goldLight,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }

  Widget _buildResourceCard(AnalysisResource res, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _goldMid.withOpacity(0.12)),
        boxShadow: [
          BoxShadow(
            color: _goldDark.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          splashColor: _goldMid.withOpacity(0.06),
          onTap: () async {
            final uri = Uri.parse(res.url);
            if (await canLaunchUrl(uri)) await launchUrl(uri);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _goldMid.withOpacity(0.25)),
                  ),
                  child: const Icon(
                    Icons.menu_book_outlined,
                    color: _goldMid,
                    size: 17,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        res.title,
                        style: GoogleFonts.barlow(
                          color: _goldLight,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          letterSpacing: 0.1,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        res.platform ?? res.description ?? 'Resource',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.barlow(
                          color: _textDim,
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(
                  Icons.north_east_rounded,
                  color: _goldMid.withOpacity(0.4),
                  size: 15,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Helper ─────────────────────────────────────────────────────────────

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'mobile':
        return Icons.phone_android_rounded;
      case 'web':
        return Icons.language_rounded;
      case 'ai':
        return Icons.psychology_rounded;
      case 'backend':
        return Icons.storage_rounded;
      case 'devops':
        return Icons.cloud_done_rounded;
      default:
        return Icons.code_rounded;
    }
  }
}
