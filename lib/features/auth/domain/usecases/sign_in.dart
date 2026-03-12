import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:skill_swap/core/error/failures.dart';
import 'package:skill_swap/core/usecases/usecase.dart';
import 'package:skill_swap/features/auth/domain/entities/user_entity.dart';
import 'package:skill_swap/features/auth/domain/repositories/auth_repository.dart';

class SignIn extends UseCase<UserEntity, SignInParams> {
  final AuthRepository repository;

  SignIn(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(SignInParams params) {
    return repository.signIn(
      email: params.email,
      password: params.password,
    );
  }
}

class SignInParams extends Equatable {
  final String email;
  final String password;

  const SignInParams({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [email, password];
}
