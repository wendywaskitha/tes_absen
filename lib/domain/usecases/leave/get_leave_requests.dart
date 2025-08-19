import 'package:dartz/dartz.dart';
import '../../entities/leave_request.dart';
import '../../entities/paginated_data.dart';
import '../../repositories/leave_repository.dart';
import '../../../core/errors/failures.dart';

class GetLeaveRequestsUseCase {
  final LeaveRepository repository;

  GetLeaveRequestsUseCase(this.repository);

  Future<Either<Failure, PaginatedData<LeaveRequest>>> call({
    int page = 1,
    int perPage = 15,
  }) async {
    return await repository.getLeaveRequests(
      page: page,
      perPage: perPage,
    );
  }
}
