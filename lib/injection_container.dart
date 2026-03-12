import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:skill_swap/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:skill_swap/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:skill_swap/features/auth/domain/repositories/auth_repository.dart';
import 'package:skill_swap/features/auth/domain/usecases/get_current_user.dart';
import 'package:skill_swap/features/auth/domain/usecases/sign_in.dart';
import 'package:skill_swap/features/auth/domain/usecases/sign_out.dart';
import 'package:skill_swap/features/auth/domain/usecases/sign_up.dart';
import 'package:skill_swap/features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // ─── External ──────────────────────────────────────────
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // ─── Auth Feature ──────────────────────────────────────
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: sl(),
      firestore: sl(),
    ),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => SignUp(sl()));
  sl.registerLazySingleton(() => SignIn(sl()));
  sl.registerLazySingleton(() => SignOut(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));

  // Bloc
  sl.registerFactory(
    () => AuthBloc(
      signUp: sl(),
      signIn: sl(),
      signOut: sl(),
      getCurrentUser: sl(),
    ),
  );
}
