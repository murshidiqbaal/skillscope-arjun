/// Profile model representing a user's profile in the database.
/// Strictly synchronized with the Supabase 'profiles' table schema.
class Profile {
  final String id;
  final String? email;
  final String? name;
  final List<dynamic> education;
  final List<dynamic> experience;
  final List<dynamic> skills;
  final List<dynamic> projects;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? userId; // Optional secondary identifier if needed
  final String? bio;
  final String? jobTitle;
  final String? location;
  final String availability;
  final String workPreference;
  final String? yearsOfExperience;
  final String? targetRole;
  final String? salaryExpectation;
  final String? certifications;
  final String? spokenLanguages;
  final String? openSourceContributions;
  final String? achievements;
  final String? twitterUrl;
  final String? blogUrl;
  final String? githubUrl;
  final String? linkedinUrl;
  final String? portfolioUrl;
  final String? avatarUrl;
  final String? profilePicture;

  const Profile({
    required this.id,
    this.email,
    this.name,
    this.education = const [],
    this.experience = const [],
    this.skills = const [],
    this.projects = const [],
    required this.createdAt,
    required this.updatedAt,
    this.userId,
    this.bio,
    this.jobTitle,
    this.location,
    this.availability = 'Open to Opportunities',
    this.workPreference = 'Remote',
    this.yearsOfExperience,
    this.targetRole,
    this.salaryExpectation,
    this.certifications,
    this.spokenLanguages,
    this.openSourceContributions,
    this.achievements,
    this.twitterUrl,
    this.blogUrl,
    this.githubUrl,
    this.linkedinUrl,
    this.portfolioUrl,
    this.avatarUrl,
    this.profilePicture,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'] as String? ?? '',
      email: json['email'] as String?,
      name: json['name'] as String?,
      education: (json['education'] as List<dynamic>?) ?? [],
      experience: (json['experience'] as List<dynamic>?) ?? [],
      skills: (json['skills'] as List<dynamic>?) ?? [],
      projects: (json['projects'] as List<dynamic>?) ?? [],
      createdAt: DateTime.parse(json['created_at'] as String? ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updated_at'] as String? ?? DateTime.now().toIso8601String()),
      userId: json['user_id'] as String?,
      bio: json['bio'] as String?,
      jobTitle: json['job_title'] as String?,
      location: json['location'] as String?,
      availability: json['availability'] as String? ?? 'Open to Opportunities',
      workPreference: json['work_preference'] as String? ?? 'Remote',
      yearsOfExperience: json['years_of_experience'] as String?,
      targetRole: json['target_role'] as String?,
      salaryExpectation: json['salary_expectation'] as String?,
      certifications: json['certifications'] as String?,
      spokenLanguages: json['spoken_languages'] as String?,
      openSourceContributions: json['open_source_contributions'] as String?,
      achievements: json['achievements'] as String?,
      twitterUrl: json['twitter_url'] as String?,
      blogUrl: json['blog_url'] as String?,
      githubUrl: json['github_url'] as String?,
      linkedinUrl: json['linkedin_url'] as String?,
      portfolioUrl: json['portfolio_url'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      profilePicture: json['profile_picture'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'education': education,
      'experience': experience,
      'skills': skills,
      'projects': projects,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'user_id': userId,
      'bio': bio,
      'job_title': jobTitle,
      'location': location,
      'availability': availability,
      'work_preference': workPreference,
      'years_of_experience': yearsOfExperience,
      'target_role': targetRole,
      'salary_expectation': salaryExpectation,
      'certifications': certifications,
      'spoken_languages': spokenLanguages,
      'open_source_contributions': openSourceContributions,
      'achievements': achievements,
      'twitter_url': twitterUrl,
      'blog_url': blogUrl,
      'github_url': githubUrl,
      'linkedin_url': linkedinUrl,
      'portfolio_url': portfolioUrl,
      'avatar_url': avatarUrl,
      'profile_picture': profilePicture,
    };
  }

  Profile copyWith({
    String? id,
    String? email,
    String? name,
    List<dynamic>? education,
    List<dynamic>? experience,
    List<dynamic>? skills,
    List<dynamic>? projects,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? userId,
    String? bio,
    String? jobTitle,
    String? location,
    String? availability,
    String? workPreference,
    String? yearsOfExperience,
    String? targetRole,
    String? salaryExpectation,
    String? certifications,
    String? spokenLanguages,
    String? openSourceContributions,
    String? achievements,
    String? twitterUrl,
    String? blogUrl,
    String? githubUrl,
    String? linkedinUrl,
    String? portfolioUrl,
    String? avatarUrl,
    String? profilePicture,
  }) {
    return Profile(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      education: education ?? this.education,
      experience: experience ?? this.experience,
      skills: skills ?? this.skills,
      projects: projects ?? this.projects,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      bio: bio ?? this.bio,
      jobTitle: jobTitle ?? this.jobTitle,
      location: location ?? this.location,
      availability: availability ?? this.availability,
      workPreference: workPreference ?? this.workPreference,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      targetRole: targetRole ?? this.targetRole,
      salaryExpectation: salaryExpectation ?? this.salaryExpectation,
      certifications: certifications ?? this.certifications,
      spokenLanguages: spokenLanguages ?? this.spokenLanguages,
      openSourceContributions: openSourceContributions ?? this.openSourceContributions,
      achievements: achievements ?? this.achievements,
      twitterUrl: twitterUrl ?? this.twitterUrl,
      blogUrl: blogUrl ?? this.blogUrl,
      githubUrl: githubUrl ?? this.githubUrl,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      portfolioUrl: portfolioUrl ?? this.portfolioUrl,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      profilePicture: profilePicture ?? this.profilePicture,
    );
  }
}

/// Helper model for profile forms to handle comma-separated string inputs
/// which are then converted to structured data for the Profile model.
class ProfileFormModel {
  final String name;
  final String? bio;
  final String skillsInput;
  final String education;
  final String experience;
  final String projects;
  final String? jobTitle;
  final String? location;
  final String? targetRole;
  final String? githubUrl;
  final String? linkedinUrl;
  final String? portfolioUrl;

  ProfileFormModel({
    required this.name,
    this.bio,
    this.skillsInput = '',
    this.education = '',
    this.experience = '',
    this.projects = '',
    this.jobTitle,
    this.location,
    this.targetRole,
    this.githubUrl,
    this.linkedinUrl,
    this.portfolioUrl,
  });

  /// Convert form data to a Profile model instance
  Profile toProfile(String userId, {String? email, String? avatarUrl}) {
    List<dynamic> _parse(String text) {
      if (text.trim().isEmpty) return [];
      return text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    }

    return Profile(
      id: userId,
      userId: userId,
      email: email,
      name: name,
      bio: bio,
      avatarUrl: avatarUrl,
      skills: _parse(skillsInput),
      education: _parse(education),
      experience: _parse(experience),
      projects: _parse(projects),
      jobTitle: jobTitle,
      location: location,
      targetRole: targetRole,
      githubUrl: githubUrl,
      linkedinUrl: linkedinUrl,
      portfolioUrl: portfolioUrl,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}
