import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_entity.dart';
import 'package:orbit/features/hr_appraisals/domain/params/get_appraisals_params.dart';

abstract interface class AppraisalsRepository {
  Future<ApiResult<PagedResult<AppraisalEntity>>> getAppraisals(
    GetAppraisalsParams params,
  );

  Future<ApiResult<AppraisalEntity>> getAppraisal(int appraisalId);
}
