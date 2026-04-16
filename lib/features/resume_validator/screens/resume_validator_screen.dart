import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/resume_analysis_model.dart';
import '../provider/resume_validator_provider.dart';
import '../widgets/job_role_input.dart';
import '../widgets/learning_resource_card.dart';
import '../widgets/match_score_widget.dart';
import '../widgets/resume_upload_card.dart';
import '../widgets/skill_chip.dart';

// ─── Design Tokens ──────────────────────────────────────────────────────────
class _LuxTokens {
  // Backgrounds
  static const bg0 = Color(0xFF060810); // Near-black obsidian
  static const bg1 = Color(0xFF0C1018); // Card base
  static const bg2 = Color(0xFF121824); // Elevated surface
  static const bg3 = Color(0xFF1A2233); // Hover / highlight

  // Gold palette
  static const goldLight = Color(0xFFE8D5A3); // Champagne
  static const goldMid = Color(0xFFC9A84C); // True gold
  static const goldDim = Color(0xFF8C6E2F); // Muted gold

  // Platinum / cool
  static const platinum = Color(0xFFA8B4C8);
  static const smoke = Color(0xFF4A5568);

  // Status
  static const emerald = Color(0xFF10B981);
  static const amber = Color(0xFFF59E0B);
  static const rose = Color(0xFFF43F5E);
  static const sapphire = Color(0xFF60A5FA);
  static const sky = Color(0xFF38BDF8);

  // Hairline border
  static const hairGold = Color(0x26C9A84C); // ~15% opacity gold
  static const hairWhite = Color(0x14FFFFFF); // ~8% white
}

/// Premium Luxury Resume Validator Screen
class ResumeValidatorScreen extends ConsumerWidget {
  const ResumeValidatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analysisAsync = ref.watch(resumeAnalysisProvider);
    final isLoading = analysisAsync.isLoading;
    final result = analysisAsync.value;
    final hasResult = result != null;

    return Scaffold(
      backgroundColor: _LuxTokens.bg0,
      body: Stack(
        children: [
          // ── Ambient background atmosphere ──────────────────────────────
          Positioned(
            top: -120,
            left: -80,
            child: _AmbientOrb(
              color: _LuxTokens.goldMid.withOpacity(0.06),
              size: 420,
            ),
          ),
          Positioned(
            top: 300,
            right: -100,
            child: _AmbientOrb(
              color: const Color(0xFF1E3A5F).withOpacity(0.18),
              size: 380,
            ),
          ),
          Positioned(
            bottom: 200,
            left: -60,
            child: _AmbientOrb(
              color: _LuxTokens.goldDim.withOpacity(0.05),
              size: 300,
            ),
          ),

          // ── Content ────────────────────────────────────────────────────
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  _buildLuxuryHeader()
                      .animate()
                      .fadeIn(duration: 800.ms)
                      .slideY(
                        begin: -0.15,
                        duration: 800.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 40),

                  // Job Role Input
                  const JobRoleInput()
                      .animate()
                      .fadeIn(duration: 700.ms, delay: 120.ms)
                      .slideY(
                        begin: 0.18,
                        duration: 700.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 22),

                  // Resume Upload Card
                  const ResumeUploadCard()
                      .animate()
                      .fadeIn(duration: 700.ms, delay: 220.ms)
                      .slideY(
                        begin: 0.18,
                        duration: 700.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 34),

                  // Analyze Button
                  _buildAnalyzeButton(context, ref, isLoading)
                      .animate()
                      .fadeIn(duration: 700.ms, delay: 320.ms)
                      .slideY(
                        begin: 0.18,
                        duration: 700.ms,
                        curve: Curves.easeOut,
                      ),

                  // Results
                  if (hasResult) ...[
                    const SizedBox(height: 56),
                    _buildGoldDivider(label: 'ANALYSIS REPORT'),
                    const SizedBox(height: 36),

                    _buildMatchScoreSection(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 100.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 28),
                    _buildAtsOverviewSection(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 150.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 28),
                    _buildSectionScoreBreakdown(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 200.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 28),
                    _buildAtsChecksSection(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 250.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 40),
                    _buildGoldDivider(label: 'SKILL INTELLIGENCE'),
                    const SizedBox(height: 32),

                    _buildDetectedSkillsSection(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 100.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 28),
                    _buildMissingSkillsSection(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 150.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 40),
                    _buildGoldDivider(label: 'STRATEGIC GUIDANCE'),
                    const SizedBox(height: 32),

                    _buildRecommendationsSection(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 100.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 28),
                    _buildStrengthAndPrioritySection(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 150.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 28),
                    _buildRewriteSuggestionsSection(result)
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 200.ms)
                        .slideY(
                          begin: 0.2,
                          duration: 700.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 60),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Header ───────────────────────────────────────────────────────────────

  Widget _buildLuxuryHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top badge row
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: _LuxTokens.hairGold, width: 1),
                borderRadius: BorderRadius.circular(4),
                color: _LuxTokens.goldMid.withOpacity(0.06),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                        width: 5,
                        height: 5,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: _LuxTokens.goldMid,
                        ),
                      )
                      .animate(onPlay: (c) => c.repeat())
                      .fade(
                        begin: 1,
                        end: 0.3,
                        duration: 1400.ms,
                        curve: Curves.easeInOut,
                      )
                      .then()
                      .fade(begin: 0.3, end: 1, duration: 1400.ms),
                  const SizedBox(width: 8),
                  Text(
                    'SKILLSCOPE AI',
                    style: GoogleFonts.dmMono(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: _LuxTokens.goldLight,
                      letterSpacing: 2.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        // Display title — Cormorant Garamond
        Text(
          'Resume\nValidator',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 54,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            height: 1.0,
            letterSpacing: -1.5,
          ),
        ),

        const SizedBox(height: 6),

        // Gold rule
        Container(
          width: 56,
          height: 1,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [_LuxTokens.goldMid, Colors.transparent],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Subtitle
        Text(
          'ATS-grade intelligence — keyword analysis, section scoring,\nand precision improvement guidance.',
          style: GoogleFonts.dmSans(
            fontSize: 13.5,
            color: _LuxTokens.platinum,
            height: 1.65,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // ─── Analyze Button ───────────────────────────────────────────────────────

  Widget _buildAnalyzeButton(
    BuildContext context,
    WidgetRef ref,
    bool isLoading,
  ) {
    return Container(
      width: double.infinity,
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: _LuxTokens.goldMid.withOpacity(0.35),
          width: 1,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _LuxTokens.goldMid.withOpacity(0.18),
            _LuxTokens.goldDim.withOpacity(0.10),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: _LuxTokens.goldMid.withOpacity(0.15),
            blurRadius: 28,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : () => _analyzeResume(context, ref),
          borderRadius: BorderRadius.circular(6),
          splashColor: _LuxTokens.goldMid.withOpacity(0.12),
          child: Center(
            child: isLoading
                ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.5,
                      color: _LuxTokens.goldLight,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.auto_awesome_rounded,
                        color: _LuxTokens.goldLight,
                        size: 17,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Run ATS Analysis',
                        style: GoogleFonts.dmSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: _LuxTokens.goldLight,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  // ─── Divider ──────────────────────────────────────────────────────────────

  Widget _buildGoldDivider({required String label}) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 0.5,
          color: _LuxTokens.goldMid.withOpacity(0.5),
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: GoogleFonts.dmMono(
            fontSize: 9.5,
            fontWeight: FontWeight.w500,
            color: _LuxTokens.goldMid,
            letterSpacing: 2.4,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 0.5,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [_LuxTokens.goldMid, Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Match Score ──────────────────────────────────────────────────────────

  Widget _buildMatchScoreSection(ResumeAnalysis result) {
    return _LuxCard(
      accentColor: _LuxTokens.goldMid,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            icon: Icons.analytics_outlined,
            label: 'I',
            title: 'Job Match Score',
            subtitle: 'Overall alignment with target role',
            color: _LuxTokens.goldMid,
          ),
          const SizedBox(height: 24),

          // Score badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MatchScoreWidget(score: result.matchScore)
                  .animate()
                  .scale(
                    begin: const Offset(0.6, 0.6),
                    end: const Offset(1, 1),
                    duration: 700.ms,
                    curve: Curves.easeOut,
                  )
                  .fadeIn(duration: 600.ms),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _scoreColor(result.matchScore).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: _scoreColor(result.matchScore).withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      '${result.matchScore}%',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                        color: _scoreColor(result.matchScore),
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _scoreLabel(result.matchScore),
                      style: GoogleFonts.dmMono(
                        fontSize: 9,
                        color: _scoreColor(result.matchScore).withOpacity(0.8),
                        letterSpacing: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── ATS Overview ─────────────────────────────────────────────────────────

  Widget _buildAtsOverviewSection(ResumeAnalysis result) {
    final atsScore = result.atsScore > 0 ? result.atsScore : result.matchScore;
    final keywordCoverage = result.keywordCoverage > 0
        ? result.keywordCoverage
        : result.matchScore;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.fact_check_outlined,
          label: 'II',
          title: 'ATS Readiness',
          subtitle: 'ATS score, keyword fit, and audit summary',
          color: _LuxTokens.sky,
        ),
        const SizedBox(height: 20),

        Row(
          children: [
            Expanded(
              child: _buildScoreTile(
                label: 'ATS Score',
                score: atsScore,
                icon: Icons.shield_outlined,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildScoreTile(
                label: 'Keywords',
                score: keywordCoverage,
                icon: Icons.key_outlined,
              ),
            ),
          ],
        ),

        if (result.summary.trim().isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildAuditSummaryCard(result.summary),
        ],
      ],
    );
  }

  Widget _buildScoreTile({
    required String label,
    required double score,
    required IconData icon,
  }) {
    final color = _scoreColor(score.toInt());
    return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: _LuxTokens.bg1,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.22), width: 1),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.06),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 14, color: color.withOpacity(0.8)),
                  const SizedBox(width: 8),
                  Text(
                    label.toUpperCase(),
                    style: GoogleFonts.dmMono(
                      fontSize: 9,
                      color: _LuxTokens.smoke,
                      letterSpacing: 1.6,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                '${score.toStringAsFixed(1)}%',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 38,
                  fontWeight: FontWeight.w700,
                  color: color,
                  height: 1,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(
                  minHeight: 2,
                  value: score / 100,
                  color: color,
                  backgroundColor: color.withOpacity(0.12),
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 600.ms)
        .slideX(begin: 0.08, curve: Curves.easeOut);
  }

  Widget _buildAuditSummaryCard(String summary) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _LuxTokens.bg1,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _LuxTokens.hairGold, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AI AUDIT SUMMARY',
            style: GoogleFonts.dmMono(
              fontSize: 9,
              color: _LuxTokens.goldMid,
              letterSpacing: 2.2,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: 24,
            height: 0.5,
            color: _LuxTokens.goldMid.withOpacity(0.4),
          ),
          const SizedBox(height: 14),
          Text(
            summary.trim(),
            style: GoogleFonts.dmSans(
              fontSize: 13,
              color: _LuxTokens.platinum,
              height: 1.7,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 800.ms, delay: 200.ms);
  }

  // ─── Section Scorecard ────────────────────────────────────────────────────

  Widget _buildSectionScoreBreakdown(ResumeAnalysis result) {
    final sections = result.sectionScores;
    if (sections.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.view_list_outlined,
          label: 'III',
          title: 'Section Scorecard',
          subtitle: 'Per-section ATS performance breakdown',
          color: _LuxTokens.emerald,
        ),
        const SizedBox(height: 16),
        ...sections.map((section) {
          final color = _scoreColor(section.score.toInt());
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _LuxTokens.bg1,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.withOpacity(0.2), width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        section.section,
                        style: GoogleFonts.dmSans(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                    Text(
                      '${section.score.toStringAsFixed(1)}%',
                      style: GoogleFonts.cormorantGaramond(
                        color: color,
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                        height: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    minHeight: 2,
                    value: section.score / 100,
                    color: color,
                    backgroundColor: color.withOpacity(0.12),
                  ),
                ),
                if ((section.details ?? '').trim().isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    section.details!.trim(),
                    style: GoogleFonts.dmSans(
                      color: _LuxTokens.smoke,
                      fontSize: 12,
                      height: 1.55,
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  // ─── ATS Checks ───────────────────────────────────────────────────────────

  Widget _buildAtsChecksSection(ResumeAnalysis result) {
    final checks = result.atsChecks;
    if (checks.isEmpty) return const SizedBox.shrink();

    Color statusColor(String s) {
      switch (s.toLowerCase()) {
        case 'pass':
          return _LuxTokens.emerald;
        case 'fail':
          return _LuxTokens.rose;
        default:
          return _LuxTokens.amber;
      }
    }

    IconData statusIcon(String s) {
      switch (s.toLowerCase()) {
        case 'pass':
          return Icons.check_circle_outline;
        case 'fail':
          return Icons.cancel_outlined;
        default:
          return Icons.error_outline;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.rule_folder_outlined,
          label: 'IV',
          title: 'ATS Rule Checks',
          subtitle: 'Detailed blockers, impacts, and fixes',
          color: _LuxTokens.amber,
        ),
        const SizedBox(height: 14),
        ...checks.map((check) {
          final color = statusColor(check.status);
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _LuxTokens.bg1,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.withOpacity(0.22), width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(statusIcon(check.status), size: 15, color: color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        check.category,
                        style: GoogleFonts.dmSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        check.status.toUpperCase(),
                        style: GoogleFonts.dmMono(
                          fontSize: 9,
                          color: color,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  check.detail,
                  style: GoogleFonts.dmSans(
                    color: _LuxTokens.platinum,
                    fontSize: 12.5,
                    height: 1.55,
                  ),
                ),
                if ((check.impact ?? '').trim().isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _buildInlineTag(
                    prefix: 'Impact',
                    text: check.impact!.trim(),
                    color: _LuxTokens.smoke,
                    textColor: _LuxTokens.platinum,
                  ),
                ],
                if ((check.fix ?? '').trim().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  _buildInlineTag(
                    prefix: 'Fix',
                    text: check.fix!.trim(),
                    color: _LuxTokens.sapphire.withOpacity(0.6),
                    textColor: _LuxTokens.sapphire,
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildInlineTag({
    required String prefix,
    required String text,
    required Color color,
    required Color textColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 3),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(color: color, width: 0.8),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Text(
            prefix.toUpperCase(),
            style: GoogleFonts.dmMono(
              fontSize: 8,
              color: color,
              letterSpacing: 0.8,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.dmSans(
              color: textColor,
              fontSize: 12.5,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  // ─── Strengths & Priorities ───────────────────────────────────────────────

  Widget _buildStrengthAndPrioritySection(ResumeAnalysis result) {
    final strengths = result.strengths;
    final priorities = result.improvementPriorities;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.checklist_rtl_outlined,
          label: 'VI',
          title: 'Strengths & Priorities',
          subtitle: 'What works and what to fix first',
          color: _LuxTokens.sky,
        ),
        const SizedBox(height: 16),
        if (strengths.isNotEmpty)
          _buildBulletPanel(
            title: 'Strengths',
            icon: Icons.thumb_up_alt_outlined,
            color: _LuxTokens.emerald,
            bullets: strengths,
          ),
        if (strengths.isNotEmpty && priorities.isNotEmpty)
          const SizedBox(height: 12),
        if (priorities.isNotEmpty)
          _buildBulletPanel(
            title: 'Top Priorities',
            icon: Icons.priority_high_outlined,
            color: _LuxTokens.amber,
            bullets: priorities,
          ),
      ],
    );
  }

  Widget _buildBulletPanel({
    required String title,
    required IconData icon,
    required Color color,
    required List<String> bullets,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _LuxTokens.bg1,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.22), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 15),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: GoogleFonts.dmMono(
                  fontSize: 9,
                  color: color,
                  letterSpacing: 1.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...List.generate(bullets.length, (i) {
            return Padding(
              padding: EdgeInsets.only(bottom: i == bullets.length - 1 ? 0 : 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color.withOpacity(0.7),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      bullets[i],
                      style: GoogleFonts.dmSans(
                        color: _LuxTokens.platinum,
                        fontSize: 12.8,
                        height: 1.55,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ─── Rewrite Suggestions ──────────────────────────────────────────────────

  Widget _buildRewriteSuggestionsSection(ResumeAnalysis result) {
    final suggestions = result.rewriteSuggestions;
    if (suggestions.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.drive_file_rename_outline,
          label: 'VII',
          title: 'Rewrite Suggestions',
          subtitle: 'Precision edits for ATS impact',
          color: _LuxTokens.sapphire,
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: _LuxTokens.bg1,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _LuxTokens.sapphire.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(suggestions.length, (i) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: i == suggestions.length - 1 ? 0 : 12,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        '${(i + 1).toString().padLeft(2, '0')}',
                        style: GoogleFonts.dmMono(
                          fontSize: 10,
                          color: _LuxTokens.sapphire.withOpacity(0.6),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        suggestions[i],
                        style: GoogleFonts.dmSans(
                          color: _LuxTokens.platinum,
                          fontSize: 13,
                          height: 1.55,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  // ─── Detected Skills ──────────────────────────────────────────────────────

  Widget _buildDetectedSkillsSection(ResumeAnalysis result) {
    final skills = result.detectedSkills;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.verified_rounded,
          label: 'IV',
          title: 'Detected Skills',
          subtitle: '${skills.length} skills found in your résumé',
          color: _LuxTokens.emerald,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 10,
          children: List.generate(skills.length, (i) {
            return SkillChip(label: skills[i], isMissing: false)
                .animate()
                .scale(
                  begin: const Offset(0.7, 0.7),
                  end: const Offset(1, 1),
                  delay: Duration(milliseconds: 40 * i),
                  duration: 350.ms,
                  curve: Curves.easeOut,
                )
                .fadeIn(
                  delay: Duration(milliseconds: 40 * i),
                  duration: 350.ms,
                );
          }),
        ),
      ],
    );
  }

  // ─── Missing Skills ───────────────────────────────────────────────────────

  Widget _buildMissingSkillsSection(ResumeAnalysis result) {
    final skills = result.missingSkills;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.warning_amber_rounded,
          label: 'V',
          title: 'Missing Skills',
          subtitle: '${skills.length} skills to strengthen your profile',
          color: _LuxTokens.amber,
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 10,
          children: List.generate(skills.length, (i) {
            return SkillChip(label: skills[i], isMissing: true)
                .animate()
                .scale(
                  begin: const Offset(0.7, 0.7),
                  end: const Offset(1, 1),
                  delay: Duration(milliseconds: 40 * i),
                  duration: 350.ms,
                  curve: Curves.easeOut,
                )
                .fadeIn(
                  delay: Duration(milliseconds: 40 * i),
                  duration: 350.ms,
                );
          }),
        ),
      ],
    );
  }

  // ─── Recommendations ──────────────────────────────────────────────────────

  Widget _buildRecommendationsSection(ResumeAnalysis result) {
    final recommendations = result.recommendedResources;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          icon: Icons.library_books_outlined,
          label: 'V',
          title: 'Recommended Learning',
          subtitle: 'Curated resources to close your skill gaps',
          color: _LuxTokens.sky,
        ),
        const SizedBox(height: 16),
        ...List.generate(recommendations.length, (i) {
          return LearningResourceCard(resource: recommendations[i]);
        }),
      ],
    );
  }

  // ─── Section Header ───────────────────────────────────────────────────────

  Widget _buildSectionHeader({
    required IconData icon,
    required String label,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Roman numeral label
        Padding(
          padding: const EdgeInsets.only(top: 2, right: 14),
          child: Text(
            label,
            style: GoogleFonts.cormorantGaramond(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color.withOpacity(0.5),
              letterSpacing: 1,
            ),
          ),
        ),

        // Vertical gold rule
        Container(
          width: 1,
          height: 44,
          margin: const EdgeInsets.only(right: 14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [color.withOpacity(0.5), Colors.transparent],
            ),
          ),
        ),

        // Text block
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.dmSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: GoogleFonts.dmSans(
                  fontSize: 11.5,
                  color: _LuxTokens.smoke,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  Color _scoreColor(num score) {
    if (score >= 80) return _LuxTokens.emerald;
    if (score >= 60) return _LuxTokens.amber;
    return _LuxTokens.rose;
  }

  String _scoreLabel(num score) {
    if (score >= 80) return 'STRONG FIT';
    if (score >= 60) return 'MODERATE';
    return 'NEEDS WORK';
  }

  // ─── Analysis logic (unchanged) ───────────────────────────────────────────

  Future<void> _analyzeResume(BuildContext context, WidgetRef ref) async {
    final jobRoles = ref.read(selectedJobRolesProvider);
    final jobDescription = ref.read(jobDescriptionProvider);
    final resumeFile = ref.read(resumeFilePathProvider);
    final fileType = ref.read(resumeFileTypeProvider);

    if (jobRoles.isEmpty) {
      _showError(context, 'Please add at least one job role');
      return;
    }
    if (resumeFile == null || resumeFile.isEmpty) {
      _showError(context, 'Please select a resume file');
      return;
    }
    if (fileType == null || fileType.isEmpty) {
      _showError(context, 'Unable to determine file type');
      return;
    }

    try {
      await ref
          .read(resumeAnalysisProvider.notifier)
          .analyzeResume(
            jobRoles: jobRoles,
            jobDescription: jobDescription,
            resumeFilePath: resumeFile,
            fileType: fileType,
          );
    } catch (e) {
      _showError(context, 'An unexpected error occurred during analysis');
    }
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: GoogleFonts.dmSans(fontSize: 13, color: Colors.white),
        ),
        backgroundColor: _LuxTokens.rose.withOpacity(0.9),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}

// ─── Shared Luxury Card Container ────────────────────────────────────────────

class _LuxCard extends StatelessWidget {
  final Widget child;
  final Color accentColor;

  const _LuxCard({required this.child, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: _LuxTokens.bg1,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: accentColor.withOpacity(0.18), width: 1),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.06),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─── Ambient Background Orb ───────────────────────────────────────────────────

class _AmbientOrb extends StatelessWidget {
  final Color color;
  final double size;

  const _AmbientOrb({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, Colors.transparent]),
      ),
    );
  }
}
