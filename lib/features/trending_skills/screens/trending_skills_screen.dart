import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/skills_provider.dart';
import '../widgets/category_filter.dart';
import '../widgets/search_bar.dart';
import '../widgets/skill_card.dart';
import '../widgets/skills_chart.dart';

class TrendingSkillsScreen extends ConsumerWidget {
  const TrendingSkillsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(skillsProvider);
    final filteredSkills = ref.watch(skillsProvider.notifier).filteredSkills;

    return Scaffold(
      backgroundColor: const Color(0xFF080B14),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  const _LuxurySearchBar(),
                  const SizedBox(height: 22),
                  const CategoryFilter(),
                  const SizedBox(height: 28),

                  // Top Skills Chart
                  if (state.searchQuery.isEmpty &&
                      state.selectedCategory == 'All')
                    const SkillsChart()
                        .animate()
                        .fadeIn(duration: 700.ms)
                        .slideY(begin: 0.08),

                  if (state.searchQuery.isEmpty &&
                      state.selectedCategory == 'All')
                    const SizedBox(height: 36),

                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 18,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFB8A06A), Color(0xFFE8D5A3)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        state.selectedCategory == 'All'
                            ? "Top Trending Skills"
                            : "${state.selectedCategory} Skills",
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFE8D5A3),
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                ],
              ),
            ),
          ),

          state.skills.when(
            data: (skills) {
              if (filteredSkills.isEmpty) return _buildEmptyState();
              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.70,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => SkillCard(skill: filteredSkills[index]),
                    childCount: filteredSkills.length,
                  ),
                ),
              );
            },
            loading: () => _buildShimmerGrid(),
            error: (err, stack) => _buildErrorState(ref),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 110)),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 140,
      backgroundColor: const Color(0xFF080B14),
      floating: false,
      pinned: true,
      centerTitle: false,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              "Trending",
              style: GoogleFonts.cormorantGaramond(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: const Color(0xFFE8D5A3),
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text(
                "SKILLS",
                style: GoogleFonts.barlow(
                  fontSize: 13,
                  fontWeight: FontWeight.w300,
                  color: const Color(0xFFB8A06A),
                  letterSpacing: 4.0,
                ),
              ),
            ),
          ],
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Deep dark base
            Container(color: const Color(0xFF080B14)),

            // Luxury diagonal gold accent
            Positioned(
              top: -40,
              right: -30,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFB8A06A).withOpacity(0.10),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Subtle horizontal divider at bottom
            Positioned(
              bottom: 0,
              left: 22,
              right: 22,
              child: Container(
                height: 0.5,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      const Color(0xFFB8A06A).withOpacity(0.4),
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

  Widget _buildShimmerGrid() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.70,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) =>
              Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF111520),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFFB8A06A).withOpacity(0.08),
                      ),
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(
                    duration: 1400.ms,
                    color: const Color(0xFFB8A06A).withOpacity(0.06),
                  ),
          childCount: 6,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 100),
        child: Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 56,
              color: const Color(0xFFB8A06A).withOpacity(0.25),
            ),
            const SizedBox(height: 14),
            Text(
              "No skills found",
              style: GoogleFonts.cormorantGaramond(
                color: const Color(0xFFB8A06A).withOpacity(0.45),
                fontSize: 18,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(WidgetRef ref) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 100),
        child: Column(
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 56,
              color: Colors.red.withOpacity(0.4),
            ),
            const SizedBox(height: 14),
            Text(
              "Failed to load trends",
              style: GoogleFonts.cormorantGaramond(
                color: const Color(0xFFB8A06A).withOpacity(0.45),
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 28),
            _LuxuryButton(
              label: "Retry",
              onTap: () => ref.read(skillsProvider.notifier).fetchSkills(),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Luxury Search Bar ─────────────────────────────────────────────────────

class _LuxurySearchBar extends StatelessWidget {
  const _LuxurySearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF111520),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFB8A06A).withOpacity(0.18)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFB8A06A).withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      // Wraps existing CustomSearchBar widget — overlay only for visual
      child: const CustomSearchBar(),
    );
  }
}

// ─── Luxury Button ─────────────────────────────────────────────────────────

class _LuxuryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LuxuryButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 13),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFB8A06A), Color(0xFFE8D5A3)],
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFB8A06A).withOpacity(0.25),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Text(
          label,
          style: GoogleFonts.barlow(
            color: const Color(0xFF080B14),
            fontWeight: FontWeight.w600,
            fontSize: 13,
            letterSpacing: 2.0,
          ),
        ),
      ),
    );
  }
}
