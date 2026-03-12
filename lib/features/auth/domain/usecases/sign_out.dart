import 'package:dartz/dartz.dart';
import 'package:skill_swap/core/error/failures.dart';
import 'package:skill_swap/core/usecases/usecase.dart';
import 'package:skill_swap/features/auth/domain/repositories/auth_repository.dart';

class SignOut extends UseCase<void, NoParams> {
  final AuthRepository repository;

  SignOut(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.signOut();
  }
}
