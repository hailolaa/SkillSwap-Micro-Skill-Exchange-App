import 'package:dartz/dartz.dart';
import 'package:skill_swap/core/error/failures.dart';
import 'package:skill_swap/core/usecases/usecase.dart';
import 'package:skill_swap/features/auth/domain/entities/user_entity.dart';
import 'package:skill_swap/features/auth/domain/repositories/auth_repository.dart';

class GetCurrentUser extends UseCase<UserEntity, NoParams> {
  final AuthRepository repository;

  GetCurrentUser(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) {
    return repository.getCurrentUser();
  }
}
