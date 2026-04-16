import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../provider/resume_validator_provider.dart';

/// Premium Multi-Job Role & Description Input Widget
class JobRoleInput extends ConsumerStatefulWidget {
  const JobRoleInput({Key? key}) : super(key: key);

  @override
  ConsumerState<JobRoleInput> createState() => _JobRoleInputState();
}

class _JobRoleInputState extends ConsumerState<JobRoleInput> {
  late TextEditingController _jobRoleController;
  late TextEditingController _descriptionController;
  bool _isRoleFocused = false;
  bool _isDescFocused = false;

  @override
  void initState() {
    super.initState();
    _jobRoleController = TextEditingController();
    _descriptionController = TextEditingController(
      text: ref.read(jobDescriptionProvider),
    );
  }

  @override
  void dispose() {
    _jobRoleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _addRole(String role) {
    if (role.trim().isEmpty) return;
    final currentRoles = ref.read(selectedJobRolesProvider);
    if (!currentRoles.contains(role.trim())) {
      ref.read(selectedJobRolesProvider.notifier).state = [...currentRoles, role.trim()];
    }
    _jobRoleController.clear();
  }

  void _removeRole(String role) {
    final currentRoles = ref.read(selectedJobRolesProvider);
    ref.read(selectedJobRolesProvider.notifier).state =
        currentRoles.where((r) => r != role).toList();
  }

  @override
  Widget build(BuildContext context) {
    final selectedRoles = ref.watch(selectedJobRolesProvider);
    final validation = ref.watch(validationProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Role Section Label
        Text(
          'Target Job Roles',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white.withOpacity(0.9),
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),

        // Multi-Role Input Area
        Focus(
          onFocusChange: (hasFocus) => setState(() => _isRoleFocused = hasFocus),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B).withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isRoleFocused
                    ? const Color(0xFF06B6D4)
                    : Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
              boxShadow: [
                if (_isRoleFocused)
                  BoxShadow(
                    color: const Color(0xFF06B6D4).withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (selectedRoles.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, left: 4),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: selectedRoles.map((role) {
                        return InputChip(
                          label: Text(
                            role,
                            style: GoogleFonts.plusJakartaSans(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          backgroundColor: const Color(0xFF06B6D4).withOpacity(0.2),
                          deleteIcon: const Icon(Icons.close, size: 14, color: Colors.white70),
                          onDeleted: () => _removeRole(role),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: const Color(0xFF06B6D4).withOpacity(0.4)),
                          ),
                        ).animate().scale(duration: 200.ms);
                      }).toList(),
                    ),
                  ),
                TextField(
                  controller: _jobRoleController,
                  onSubmitted: _addRole,
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    hintText: selectedRoles.isEmpty ? 'e.g., Senior Flutter Developer' : 'Add another role...',
                    hintStyle: GoogleFonts.plusJakartaSans(
                      color: Colors.white.withOpacity(0.3),
                      fontSize: 15,
                    ),
                    prefixIcon: Icon(
                      Icons.work_outline_rounded,
                      color: _isRoleFocused
                          ? const Color(0xFF06B6D4)
                          : Colors.white.withOpacity(0.4),
                      size: 22,
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.add_circle_outline, color: Color(0xFF06B6D4)),
                      onPressed: () => _addRole(_jobRoleController.text),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    errorText: validation.jobRoleError != null && selectedRoles.isEmpty ? "" : null,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),
        _buildSuggestions(context),

        const SizedBox(height: 24),
        
        // Description Section Label
        Text(
          'Additional Requirements / Description',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white.withOpacity(0.9),
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 12),

        // Description Input (Multi-line)
        Focus(
          onFocusChange: (hasFocus) => setState(() => _isDescFocused = hasFocus),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B).withOpacity(0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _isDescFocused
                    ? const Color(0xFFF59E0B) // Use a different highlight for desc
                    : Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
            ),
            child: TextField(
              controller: _descriptionController,
              maxLines: 4,
              onChanged: (value) =>
                  ref.read(jobDescriptionProvider.notifier).state = value,
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white.withOpacity(0.9),
                fontSize: 14,
                height: 1.5,
              ),
              decoration: InputDecoration(
                hintText: 'Paste keywords, company requirements, or specific job details here...',
                hintStyle: GoogleFonts.plusJakartaSans(
                  color: Colors.white.withOpacity(0.2),
                  fontSize: 14,
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(bottom: 60),
                  child: Icon(
                    Icons.description_outlined,
                    color: _isDescFocused
                        ? const Color(0xFFF59E0B)
                        : Colors.white.withOpacity(0.4),
                    size: 22,
                  ),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuggestions(BuildContext context) {
    final suggestions = [
      'Frontend',
      'Backend',
      'Mobile',
      'UI/UX',
      'DevOps',
      'Data AI',
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: suggestions.map((role) {
        return GestureDetector(
          onTap: () => _addRole(role),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Text(
              role,
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white.withOpacity(0.7),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
           .shimmer(duration: 3.seconds, color: Colors.white.withOpacity(0.05)),
        );
      }).toList(),
    );
  }
}
