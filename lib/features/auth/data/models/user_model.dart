import 'package:skill_swap/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    required super.name,
    required super.email,
    super.photoUrl,
    super.bio,
    super.canTeach,
    super.wantToLearn,
    super.credits,
    super.rating,
    super.totalReviews,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      bio: map['bio'] ?? '',
      canTeach: List<String>.from(map['canTeach'] ?? []),
      wantToLearn: List<String>.from(map['wantToLearn'] ?? []),
      credits: (map['credits'] ?? 3.0).toDouble(),
      rating: (map['rating'] ?? 0.0).toDouble(),
      totalReviews: map['totalReviews'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'bio': bio,
      'canTeach': canTeach,
      'wantToLearn': wantToLearn,
      'credits': credits,
      'rating': rating,
      'totalReviews': totalReviews,
    };
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      uid: entity.uid,
      name: entity.name,
      email: entity.email,
      photoUrl: entity.photoUrl,
      bio: entity.bio,
      canTeach: entity.canTeach,
      wantToLearn: entity.wantToLearn,
      credits: entity.credits,
      rating: entity.rating,
      totalReviews: entity.totalReviews,
    );
  }
}
