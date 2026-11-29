import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_attendance/data/datasources/remote/attendance_remote_data_source.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_entity.dart';
import 'package:orbit/features/hr_attendance/domain/params/get_attendance_params.dart';
import 'package:orbit/features/hr_attendance/domain/repositories/attendance_repository.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  const AttendanceRepositoryImpl(this._remote);

  final AttendanceRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<AttendanceEntity>>> getAttendance(
    GetAttendanceParams params,
  ) async {
    try {
      final page = await _remote.getAttendance(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
