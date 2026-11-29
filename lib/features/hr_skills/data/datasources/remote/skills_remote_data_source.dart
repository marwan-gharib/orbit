import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skills/domain/params/get_skills_params.dart';
import 'package:orbit/features/hr_skills/data/models/skill_model.dart';

class SkillsRemoteDataSource {
  const SkillsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<SkillModel>> getSkills(GetSkillsParams params) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrSkills,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.skillIdKey: filter.skillId,
        HrApiKeys.skillCategoryIdKey: filter.skillCategoryId,
        ApiKeys.nameKey: filter.name,
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: SkillModel.fromJson,
    );
  }
}
