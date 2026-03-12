import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:skill_swap/core/error/failures.dart';
import 'package:skill_swap/core/usecases/usecase.dart';
import 'package:skill_swap/features/auth/domain/entities/user_entity.dart';
import 'package:skill_swap/features/auth/domain/repositories/auth_repository.dart';

class SignUp extends UseCase<UserEntity, SignUpParams> {
  final AuthRepository repository;

  SignUp(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(SignUpParams params) {
    return repository.signUp(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

class SignUpParams extends Equatable {
  final String name;
  final String email;
  final String password;

  const SignUpParams({
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [name, email, password];
}
