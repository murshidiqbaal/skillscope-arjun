import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/chat_provider.dart';
import '../widgets/chat_input.dart';
import '../widgets/chat_message_bubble.dart';
import '../widgets/suggestion_chip.dart';
import '../widgets/type_indicator.dart';

// ─── Luxury Design Tokens ──────────────────────────────────────────────────
class _LuxColor {
  // Obsidian backgrounds
  static const obsidian = Color(0xFF080C12);
  static const obsidianSurface = Color(0xFF0D1117);
  static const obsidianCard = Color(0xFF111820);
  static const obsidianElevated = Color(0xFF161E28);

  // Champagne gold accents
  static const gold = Color(0xFFD4A853);
  static const goldLight = Color(0xFFE8C97A);
  static const goldDim = Color(0xFF8C6B30);
  static const goldGlow = Color(0x22D4A853);
  static const goldSoft = Color(0x11D4A853);

  // Platinum / silver tones
  static const platinum = Color(0xFFC8D0DC);
  static const platinumMid = Color(0xFF8A96A4);
  static const platinumDim = Color(0xFF4A5260);

  // Sapphire highlight (secondary accent)
  static const sapphire = Color(0xFF3B7DD8);
  static const sapphireGlow = Color(0x183B7DD8);

  // Utility
  static const errorRose = Color(0xFFB04060);
  static const divider = Color(0x14D4A853);
}

class _LuxTextStyle {
  // Display — Cormorant Garamond (elegant serif for headings)
  static TextStyle display({
    double size = 22,
    FontWeight weight = FontWeight.w600,
    Color color = _LuxColor.platinum,
    double letterSpacing = -0.3,
  }) => GoogleFonts.cormorantGaramond(
    fontSize: size,
    fontWeight: weight,
    color: color,
    letterSpacing: letterSpacing,
  );

  // Body — DM Sans (clean geometric sans)
  static TextStyle body({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = _LuxColor.platinumMid,
    double height = 1.6,
  }) => GoogleFonts.dmSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  );

  // Mono — for timestamps / metadata
  static TextStyle mono({
    double size = 11,
    Color color = _LuxColor.platinumDim,
  }) => GoogleFonts.dmMono(fontSize: size, color: color, letterSpacing: 0.4);
}

// ─── Decorative Painter: ambient corner ornament ───────────────────────────
class _CornerOrnamentPainter extends CustomPainter {
  final Color color;
  const _CornerOrnamentPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.6;

    // Top-left corner bracket
    const arm = 18.0;
    canvas.drawLine(const Offset(0, arm), const Offset(0, 0), paint);
    canvas.drawLine(const Offset(0, 0), const Offset(arm, 0), paint);

    // Bottom-right corner bracket
    canvas.drawLine(
      Offset(size.width - arm, size.height),
      Offset(size.width, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, size.height - arm),
      Offset(size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Ambient glow container ────────────────────────────────────────────────
class _GlowBox extends StatelessWidget {
  final Widget child;
  final Color glowColor;
  final double blurRadius;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Border? border;
  final Color? background;

  const _GlowBox({
    required this.child,
    this.glowColor = _LuxColor.goldGlow,
    this.blurRadius = 32,
    this.padding,
    this.borderRadius,
    this.border,
    this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: background ?? _LuxColor.obsidianCard,
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        border: border ?? Border.all(color: _LuxColor.divider, width: 0.8),
        boxShadow: [
          BoxShadow(color: glowColor, blurRadius: blurRadius, spreadRadius: -4),
        ],
      ),
      child: child,
    );
  }
}

// ─── Gold divider ──────────────────────────────────────────────────────────
class _GoldDivider extends StatelessWidget {
  const _GoldDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.6,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            _LuxColor.goldDim,
            _LuxColor.gold,
            _LuxColor.goldDim,
            Colors.transparent,
          ],
          stops: [0, 0.2, 0.5, 0.8, 1],
        ),
      ),
    );
  }
}

/// ─── Premium Luxury Chatbot Screen ────────────────────────────────────────
class ChatbotScreen extends ConsumerStatefulWidget {
  const ChatbotScreen({super.key});

  @override
  ConsumerState<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends ConsumerState<ChatbotScreen> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSendMessage(String text) {
    if (text.trim().isEmpty) return;
    ref.read(chatProvider.notifier).sendMessage(text);
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatProvider);
    final isMobile = MediaQuery.of(context).size.width < 600;

    ref.listen<ChatState>(chatProvider, (previous, next) {
      if (next.error != null && next.error != previous?.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              next.error!,
              style: _LuxTextStyle.body(color: _LuxColor.platinum),
            ),
            backgroundColor: _LuxColor.errorRose,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
      if (next.messages.length > (previous?.messages.length ?? 0)) {
        _scrollToBottom();
      }
    });

    return Scaffold(
      backgroundColor: _LuxColor.obsidian,
      body: Stack(
        children: [
          // Ambient radial glow behind header
          Positioned(
            top: -120,
            left: -80,
            child: Container(
              width: 380,
              height: 380,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0x18D4A853), Colors.transparent],
                ),
              ),
            ),
          ),
          // Bottom right glow
          Positioned(
            bottom: -80,
            right: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0x0E3B7DD8), Colors.transparent],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(isMobile, chatState)
                    .animate()
                    .fadeIn(duration: 700.ms)
                    .slideY(
                      begin: -0.15,
                      duration: 700.ms,
                      curve: Curves.easeOut,
                    ),

                const _GoldDivider(),

                // Session strip
                _buildSessionStrip(chatState, isMobile),

                const _GoldDivider(),

                // Messages
                Expanded(
                  child: chatState.messages.isEmpty && !chatState.isLoading
                      ? _buildEmptyState()
                      : ListView.builder(
                          controller: _scrollController,
                          physics: const BouncingScrollPhysics(),
                          padding: EdgeInsets.fromLTRB(
                            isMobile ? 16 : 24,
                            20,
                            isMobile ? 16 : 24,
                            12,
                          ),
                          itemCount:
                              chatState.messages.length +
                              (chatState.isLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index == chatState.messages.length &&
                                chatState.isLoading) {
                              return _buildTypingBubble();
                            }
                            final message = chatState.messages[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child:
                                  ChatMessageBubble(
                                        text: message.message,
                                        isUser: message.isUser,
                                        isError: message.isError,
                                        timestamp: message.createdAt,
                                      )
                                      .animate()
                                      .slideY(
                                        begin: 0.25,
                                        end: 0,
                                        duration: 420.ms,
                                        curve: Curves.easeOut,
                                      )
                                      .fadeIn(duration: 420.ms),
                            );
                          },
                        ),
                ),

                // Suggestions
                if (chatState.messages.isEmpty)
                  _buildSuggestionsSection(isMobile),

                const _GoldDivider(),

                // Chat input
                ChatInput(
                      onSend: _handleSendMessage,
                      isLoading: chatState.isLoading,
                    )
                    .animate()
                    .fadeIn(duration: 600.ms, delay: 250.ms)
                    .slideY(begin: 0.2, duration: 600.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ──────────────────────────────────────────────────────────────
  Widget _buildHeader(bool isMobile, ChatState chatState) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 28,
        vertical: 18,
      ),
      color: Colors.transparent,
      child: Row(
        children: [
          // Logo mark
          CustomPaint(
            painter: _CornerOrnamentPainter(color: _LuxColor.goldDim),
            child: _GlowBox(
              padding: const EdgeInsets.all(11),
              borderRadius: BorderRadius.circular(12),
              glowColor: _LuxColor.goldGlow,
              blurRadius: 24,
              border: Border.all(
                color: _LuxColor.goldDim.withOpacity(0.5),
                width: 0.8,
              ),
              background: _LuxColor.obsidianElevated,
              child: const Icon(
                Icons.smart_toy_outlined,
                color: _LuxColor.gold,
                size: 22,
              ),
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      _LuxColor.goldLight,
                      _LuxColor.gold,
                      _LuxColor.platinum,
                    ],
                    stops: [0, 0.5, 1],
                  ).createShader(bounds),
                  child: Text(
                    'SkillScope AI',
                    style: _LuxTextStyle.display(
                      size: isMobile ? 19 : 22,
                      weight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Saved sessions · Continue any time',
                  style: _LuxTextStyle.body(
                    size: 11.5,
                    color: _LuxColor.platinumDim,
                    weight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          // Status pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: _LuxColor.obsidianElevated,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _LuxColor.divider, width: 0.8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                    color: Color(0xFF34D399),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Color(0x6034D399), blurRadius: 6),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'Online',
                  style: _LuxTextStyle.mono(size: 10, color: Color(0xFF34D399)),
                ),
              ],
            ),
          ),

          // New chat button
          Tooltip(
            message: 'New Chat',
            child: _GlowBox(
              glowColor: _LuxColor.goldGlow,
              blurRadius: 16,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _LuxColor.goldDim.withOpacity(0.4),
                width: 0.8,
              ),
              background: _LuxColor.obsidianElevated,
              child: InkWell(
                onTap: chatState.isSessionLoading
                    ? null
                    : () => ref.read(chatProvider.notifier).createNewSession(),
                borderRadius: BorderRadius.circular(10),
                child: const Padding(
                  padding: EdgeInsets.all(10),
                  child: Icon(
                    Icons.add_comment_outlined,
                    color: _LuxColor.gold,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Session Strip ────────────────────────────────────────────────────────
  Widget _buildSessionStrip(ChatState chatState, bool isMobile) {
    if (chatState.isSessionLoading) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: LinearProgressIndicator(
          minHeight: 1.5,
          backgroundColor: _LuxColor.obsidianCard,
          valueColor: const AlwaysStoppedAnimation<Color>(_LuxColor.gold),
        ),
      );
    }

    return SizedBox(
      height: 80,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 24,
          vertical: 12,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: chatState.sessions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final session = chatState.sessions[index];
          final isActive = session.id == chatState.activeSessionId;

          return InkWell(
            onTap: () =>
                ref.read(chatProvider.notifier).selectSession(session.id),
            onLongPress: () =>
                _showDeleteConfirmation(context, ref, session.id),
            borderRadius: BorderRadius.circular(12),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: isMobile ? 200 : 230,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                gradient: isActive
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF1A1306), Color(0xFF100D04)],
                      )
                    : null,
                color: isActive ? null : _LuxColor.obsidianCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isActive ? _LuxColor.goldDim : _LuxColor.divider,
                  width: isActive ? 0.9 : 0.6,
                ),
                boxShadow: isActive
                    ? [
                        const BoxShadow(
                          color: Color(0x1AD4A853),
                          blurRadius: 12,
                          spreadRadius: -2,
                        ),
                      ]
                    : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      if (isActive)
                        Container(
                          width: 4,
                          height: 4,
                          margin: const EdgeInsets.only(right: 6),
                          decoration: const BoxDecoration(
                            color: _LuxColor.gold,
                            shape: BoxShape.circle,
                          ),
                        ),
                      Expanded(
                        child: Text(
                          session.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: _LuxTextStyle.body(
                            size: 10,
                            weight: FontWeight.w600,
                            color: isActive
                                ? _LuxColor.goldLight
                                : _LuxColor.platinum,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    session.effectiveSubtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _LuxTextStyle.mono(
                      size: 8,
                      color: _LuxColor.platinumDim,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Typing Bubble ────────────────────────────────────────────────────────
  Widget _buildTypingBubble() {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      child:
          Row(
                children: [
                  _GlowBox(
                    padding: const EdgeInsets.all(8),
                    borderRadius: BorderRadius.circular(50),
                    glowColor: _LuxColor.goldGlow,
                    blurRadius: 16,
                    border: Border.all(
                      color: _LuxColor.goldDim.withOpacity(0.4),
                    ),
                    background: _LuxColor.obsidianElevated,
                    child: const Icon(
                      Icons.psychology_rounded,
                      size: 13,
                      color: _LuxColor.gold,
                    ),
                  ),
                  const SizedBox(width: 10),
                  _GlowBox(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    background: _LuxColor.obsidianElevated,
                    border: Border.all(color: _LuxColor.divider, width: 0.6),
                    child: const ChatTypingIndicator(),
                  ),
                ],
              )
              .animate()
              .fadeIn(duration: 320.ms)
              .slideY(begin: 0.2, duration: 320.ms, curve: Curves.easeOut),
    );
  }

  // ── Empty State ──────────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ornate icon mark
              Stack(
                    alignment: Alignment.center,
                    children: [
                      // Outer ring pulse
                      Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _LuxColor.goldDim.withOpacity(0.2),
                            width: 0.8,
                          ),
                        ),
                      ),
                      // Middle ring
                      Container(
                        width: 105,
                        height: 105,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _LuxColor.goldDim.withOpacity(0.35),
                            width: 0.6,
                          ),
                          gradient: RadialGradient(
                            colors: [_LuxColor.goldGlow, Colors.transparent],
                          ),
                        ),
                      ),
                      // Core
                      _GlowBox(
                        padding: const EdgeInsets.all(22),
                        borderRadius: BorderRadius.circular(50),
                        glowColor: const Color(0x30D4A853),
                        blurRadius: 36,
                        border: Border.all(
                          color: _LuxColor.goldDim.withOpacity(0.6),
                          width: 0.8,
                        ),
                        background: _LuxColor.obsidianElevated,
                        child: const Icon(
                          Icons.smart_toy_rounded,
                          color: _LuxColor.gold,
                          size: 44,
                        ),
                      ),
                    ],
                  )
                  .animate()
                  .scale(
                    begin: const Offset(0.75, 0.75),
                    end: const Offset(1, 1),
                    duration: 700.ms,
                    curve: Curves.elasticOut,
                  )
                  .fadeIn(duration: 500.ms),

              const SizedBox(height: 32),

              ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [_LuxColor.goldLight, _LuxColor.platinum],
                    ).createShader(bounds),
                    child: Text(
                      'Ask SkillScope AI',
                      style: _LuxTextStyle.display(
                        size: 28,
                        weight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  )
                  .animate()
                  .slideY(
                    begin: 0.2,
                    duration: 600.ms,
                    delay: 120.ms,
                    curve: Curves.easeOut,
                  )
                  .fadeIn(duration: 600.ms, delay: 120.ms),

              const SizedBox(height: 14),

              Text(
                    'Your intelligent companion for career growth,\nskill discovery, and learning paths.',
                    textAlign: TextAlign.center,
                    style: _LuxTextStyle.body(
                      size: 14.5,
                      color: _LuxColor.platinumMid,
                      height: 1.7,
                    ),
                  )
                  .animate()
                  .slideY(
                    begin: 0.2,
                    duration: 600.ms,
                    delay: 220.ms,
                    curve: Curves.easeOut,
                  )
                  .fadeIn(duration: 600.ms, delay: 220.ms),

              const SizedBox(height: 28),

              // Decorative gold rule
              Row(
                children: [
                  const Expanded(child: _GoldDivider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '✦',
                      style: _LuxTextStyle.mono(
                        size: 10,
                        color: _LuxColor.goldDim,
                      ),
                    ),
                  ),
                  const Expanded(child: _GoldDivider()),
                ],
              ).animate().fadeIn(duration: 600.ms, delay: 340.ms),
            ],
          ),
        ),
      ),
    );
  }

  // ── Suggestions ──────────────────────────────────────────────────────────
  Widget _buildSuggestionsSection(bool isMobile) {
    final suggestions = [
      'Top skills for Flutter developer',
      'How to learn AI?',
      'Best backend technologies 2024',
    ];

    return Padding(
          padding: EdgeInsets.fromLTRB(
            isMobile ? 16 : 24,
            16,
            isMobile ? 16 : 24,
            20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(width: 14, height: 0.6, color: _LuxColor.goldDim),
                  const SizedBox(width: 8),
                  Text(
                    'Suggested',
                    style: _LuxTextStyle.mono(
                      size: 10.5,
                      color: _LuxColor.goldDim,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: List.generate(suggestions.length, (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < suggestions.length - 1 ? 10 : 0,
                      ),
                      child: SuggestionChip(
                        text: suggestions[index],
                        onTap: () => _handleSendMessage(suggestions[index]),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 600.ms, delay: 400.ms)
        .slideY(begin: 0.15, duration: 600.ms, delay: 400.ms);
  }

  void _showDeleteConfirmation(
    BuildContext context,
    WidgetRef ref,
    String sessionId,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _LuxColor.obsidianElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: _LuxColor.divider, width: 0.8),
        ),
        title: Text(
          'Delete Chat',
          style: _LuxTextStyle.display(size: 20, color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to delete this session? This action cannot be undone.',
          style: _LuxTextStyle.body(size: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: _LuxTextStyle.body(color: _LuxColor.platinumDim),
            ),
          ),
          _GlowBox(
            background: _LuxColor.errorRose.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _LuxColor.errorRose.withOpacity(0.3)),
            glowColor: _LuxColor.errorRose.withOpacity(0.1),
            child: InkWell(
              onTap: () {
                ref.read(chatProvider.notifier).deleteSession(sessionId);
                Navigator.pop(context);
              },
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Text(
                  'Delete',
                  style: _LuxTextStyle.body(
                    weight: FontWeight.w600,
                    color: _LuxColor.errorRose,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
