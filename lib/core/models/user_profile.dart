import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';

class UserProfile {
  final String name;
  final double weight;
  final double skeletalMuscleMass;

  UserProfile({
    required this.name,
    required this.weight,
    required this.skeletalMuscleMass,
  });

  UserProfile copyWith({
    String? name,
    double? weight,
    double? skeletalMuscleMass,
  }) {
    return UserProfile(
      name: name ?? this.name,
      weight: weight ?? this.weight,
      skeletalMuscleMass: skeletalMuscleMass ?? this.skeletalMuscleMass,
    );
  }
}

class UserProfileNotifier extends StateNotifier<UserProfile> {
  final StorageService _storage = StorageService();

  UserProfileNotifier()
      : super(UserProfile(name: "신현민", weight: 75.0, skeletalMuscleMass: 35.0)) {
    _load();
  }

  Future<void> _load() async {
    final saved = await _storage.loadProfile();
    if (saved != null) {
      state = saved;
    }
  }

  void updateProfile({String? name, double? weight, double? muscle}) {
    state = state.copyWith(name: name, weight: weight, skeletalMuscleMass: muscle);
    _storage.saveProfile(state);
  }
}

final userProfileProvider = StateNotifierProvider<UserProfileNotifier, UserProfile>((ref) {
  return UserProfileNotifier();
});
