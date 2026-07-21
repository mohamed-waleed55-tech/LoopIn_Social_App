 import 'package:injectable/injectable.dart';
import 'package:loop_in/core/error_handling/result_state.dart';
import 'package:loop_in/features/auth/domain/auth_repo/auth_repo.dart';
import 'package:loop_in/features/auth/domain/entity/user_entity.dart';

@injectable
class LoginUsecase {
  final AuthRepo authRepo;

  LoginUsecase({required this.authRepo});

  Future<ResultState<UserEntity?>> call(String email, String password) async {
    final result = await authRepo.signInWithEmailAndPassword(email, password);
    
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