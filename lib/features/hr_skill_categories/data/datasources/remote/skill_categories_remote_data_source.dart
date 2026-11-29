import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/get_skill_categories_params.dart';
import 'package:orbit/features/hr_skill_categories/data/models/skill_category_model.dart';

class SkillCategoriesRemoteDataSource {
  const SkillCategoriesRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<SkillCategoryModel>> getSkillCategories(
    GetSkillCategoriesParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrSkillCategories,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.skillCategoryIdKey: filter.skillCategoryId,
        ApiKeys.nameKey: filter.name,
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: SkillCategoryModel.fromJson,
    );
  }
}
