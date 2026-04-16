import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../models/skill_model.dart';
import '../services/skills_api_service.dart';

class SkillsState {
  final AsyncValue<List<SkillModel>> skills;
  final String searchQuery;
  final String selectedCategory;

  SkillsState({
    required this.skills,
    this.searchQuery = '',
    this.selectedCategory = 'All',
  });

  SkillsState copyWith({
    AsyncValue<List<SkillModel>>? skills,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return SkillsState(
      skills: skills ?? this.skills,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class SkillsNotifier extends StateNotifier<SkillsState> {
  final SkillsApiService _apiService;

  SkillsNotifier(this._apiService)
    : super(SkillsState(skills: const AsyncValue.loading())) {
    fetchSkills();
  }

  Future<void> fetchSkills() async {
    state = state.copyWith(skills: const AsyncValue.loading());
    try {
      final skills = await _apiService.fetchTrendingSkills();
      state = state.copyWith(skills: AsyncValue.data(skills));
    } catch (e, stack) {
      state = state.copyWith(skills: AsyncValue.error(e, stack));
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  List<SkillModel> get filteredSkills {
    return state.skills.maybeWhen(
      data: (skills) {
        return skills.where((skillModel) {
          final matchesSearch = skillModel.name.toLowerCase().contains(
            state.searchQuery.toLowerCase(),
          );
          final matchesCategory =
              state.selectedCategory == 'All' ||
              skillModel.category == state.selectedCategory;
          return matchesSearch && matchesCategory;
        }).toList();
      },
      orElse: () => [],
    );
  }

  List<SkillModel> get topSkills {
    return state.skills.maybeWhen(
      data: (skills) {
        // Assume skillModels from API are already sorted by demandScore, but just in case:
        final sorted = List<SkillModel>.from(skills)
          ..sort((a, b) => b.demandScore.compareTo(a.demandScore));
        return sorted.take(5).toList();
      },
      orElse: () => [],
    );
  }
}

final skillsProvider = StateNotifierProvider<SkillsNotifier, SkillsState>((
  ref,
) {
  final apiService = ref.watch(skillsApiServiceProvider);
  return SkillsNotifier(apiService);
});
