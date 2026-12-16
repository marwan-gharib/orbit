import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_departments/domain/entities/department_entity.dart';
import 'package:orbit/features/hr_departments/domain/params/get_departments_params.dart';

abstract interface class DepartmentsRepository {
  Future<ApiResult<PagedResult<DepartmentEntity>>> getDepartments(
    GetDepartmentsParams params,
  );
}
