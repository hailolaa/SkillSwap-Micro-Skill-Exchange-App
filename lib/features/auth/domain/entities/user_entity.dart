import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String uid;
  final String name;
  final String email;
  final String photoUrl;
  final String bio;
  final List<String> canTeach;
  final List<String> wantToLearn;
  final double credits;
  final double rating;
  final int totalReviews;

  const UserEntity({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl = '',
    this.bio = '',
    this.canTeach = const [],
    this.wantToLearn = const [],
    this.credits = 3.0, // new users start with 3 free credits
    this.rating = 0.0,
    this.totalReviews = 0,
  });

  @override
  List<Object?> get props => [
        uid,
        name,
        email,
        photoUrl,
        bio,
        canTeach,
        wantToLearn,
        credits,
        rating,
        totalReviews,
      ];
}
