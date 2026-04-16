import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skill_scope/features/profile/data/models/profile_model.dart';
import 'package:skill_scope/features/profile/data/repositories/profile_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final supabaseClient = Supabase.instance.client;
  return ProfileRepository(client: supabaseClient);
});

final profileProvider = AsyncNotifierProvider<ProfileNotifier, Profile?>(
  () => ProfileNotifier(),
);

class ProfileNotifier extends AsyncNotifier<Profile?> {
  final _supabase = Supabase.instance.client;

  @override
  FutureOr<Profile?> build() async {
    final repository = ref.watch(profileRepositoryProvider);
    final user = _supabase.auth.currentUser;
    if (user == null) return null;
    return repository.getProfileByUserId(user.id);
  }

  Future<void> createProfile({
    required String name,
    required String bio,
    required List<dynamic> skills,
    required List<dynamic> education,
    required List<dynamic> experience,
    required List<dynamic> projects,
    String? jobTitle,
    String? location,
    String? targetRole,
    String? githubUrl,
    String? linkedinUrl,
    String? portfolioUrl,
    File? imageFile,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      final repository = ref.read(profileRepositoryProvider);
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await repository.uploadProfilePicture(user.id, imageFile);
      }

      final profile = Profile(
        id: user.id,
        userId: user.id,
        email: user.email,
        name: name,
        bio: bio,
        avatarUrl: imageUrl,
        skills: skills,
        education: education,
        experience: experience,
        projects: projects,
        jobTitle: jobTitle,
        location: location,
        targetRole: targetRole,
        githubUrl: githubUrl,
        linkedinUrl: linkedinUrl,
        portfolioUrl: portfolioUrl,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      return await repository.createProfile(profile);
    });
  }

  Future<void> updateProfile({
    required Profile profile,
    File? newImageFile,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception('User not authenticated');

      Profile updatedProfile = profile;
      final repository = ref.read(profileRepositoryProvider);

      if (newImageFile != null) {
        final imageUrl = await repository.uploadProfilePicture(
          user.id,
          newImageFile,
        );
        updatedProfile = profile.copyWith(avatarUrl: imageUrl);
      }

      return await repository.updateProfile(updatedProfile);
    });
  }
}
