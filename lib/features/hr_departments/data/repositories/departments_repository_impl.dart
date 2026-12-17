import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_departments/data/datasources/remote/departments_remote_data_source.dart';
import 'package:orbit/features/hr_departments/domain/entities/department_entity.dart';
import 'package:orbit/features/hr_departments/domain/params/get_departments_params.dart';
import 'package:orbit/features/hr_departments/domain/repositories/departments_repository.dart';

class DepartmentsRepositoryImpl implements DepartmentsRepository {
  const DepartmentsRepositoryImpl(this._remote);

  final DepartmentsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<DepartmentEntity>>> getDepartments(
    GetDepartmentsParams params,
  ) async {
    try {
      final page = await _remote.getDepartments(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
