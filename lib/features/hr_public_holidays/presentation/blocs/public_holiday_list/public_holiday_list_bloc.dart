import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/get_public_holidays_params.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/public_holidays_filter.dart';
import 'package:orbit/features/hr_public_holidays/domain/usecases/get_public_holidays_usecase.dart';

/// Paginated list with search-as-you-type, so it is a Bloc
/// (STATE-1: the search is debounced).
final class PublicHolidayListBloc
    extends PagedListBloc<PublicHolidayEntity, PublicHolidaysFilter> {
  PublicHolidayListBloc(this._getPublicHolidays)
    : super(
        initialFilter: const PublicHolidaysFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetPublicHolidaysUseCase _getPublicHolidays;

  @override
  Future<ApiResult<PagedResult<PublicHolidayEntity>>> fetchPage({
    required PublicHolidaysFilter filter,
    required int page,
    required int pageSize,
  }) => _getPublicHolidays(
    GetPublicHolidaysParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  PublicHolidaysFilter withSearch(PublicHolidaysFilter filter, String query) =>
      filter.withSearch(query);
}
