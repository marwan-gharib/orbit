import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/errors/exceptions.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_appraisals/data/datasources/remote/appraisals_remote_data_source.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_entity.dart';
import 'package:orbit/features/hr_appraisals/domain/params/appraisals_filter.dart';
import 'package:orbit/features/hr_appraisals/domain/params/get_appraisals_params.dart';
import 'package:orbit/features/hr_appraisals/domain/repositories/appraisals_repository.dart';

class AppraisalsRepositoryImpl implements AppraisalsRepository {
  const AppraisalsRepositoryImpl(this._remote);

  final AppraisalsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<AppraisalEntity>>> getAppraisals(
    GetAppraisalsParams params,
  ) async {
    try {
      final page = await _remote.getAppraisals(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  /// The endpoint has no single-item response, so this is the list filtered
  /// by id; no match is a not-found failure.
  @override
  Future<ApiResult<AppraisalEntity>> getAppraisal(int appraisalId) async {
    try {
      final page = await _remote.getAppraisals(
        GetAppraisalsParams(
          filter: AppraisalsFilter(appraisalId: appraisalId),
          page: AppConsts.firstPage,
          pageSize: AppConsts.singleItemPageSize,
        ),
      );
      final match = page.items.firstOrNull;
      if (match == null) throw const NotFoundException();
      return Success(match.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
