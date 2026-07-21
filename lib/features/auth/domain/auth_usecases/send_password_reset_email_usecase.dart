import 'package:injectable/injectable.dart';
import 'package:loop_in/core/error_handling/result_state.dart';
import 'package:loop_in/features/auth/domain/auth_repo/auth_repo.dart';

@injectable
class SendPasswordResetEmailUsecase {
    final AuthRepo authRepo;
    SendPasswordResetEmailUsecase({required this.authRepo});
    Future<ResultState<void>> call(String email) {
      return authRepo.sendPasswordResetEmail(email);
    }
}