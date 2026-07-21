import 'package:injectable/injectable.dart';
import 'package:loop_in/core/error_handling/result_state.dart';
import 'package:loop_in/features/auth/domain/auth_repo/auth_repo.dart';
import 'package:loop_in/features/auth/domain/entity/user_entity.dart';

@injectable
class RegisterUsecase {
  final AuthRepo authRepo;
  RegisterUsecase({required this.authRepo});
  Future<ResultState<UserEntity?>> call({

    required String email,
    required String password,
    required String displayName,
    required String photoURL,
    required String phoneNumber,
  }) async {
    final result =  await authRepo.registerWithEmailAndPassword(
      email,
      password,
      displayName,
      photoURL,
      phoneNumber,
    );
    return result.when(
      success: (userModel) {
        final userEntity = userModel?.toEntity(); 
        return ResultState.success( userEntity);
      },
      failure: (exception) {
        return ResultState.failure( exception);
      },
    );
  }
}