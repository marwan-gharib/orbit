import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_entity.dart';
import 'package:orbit/features/hr_attendance/domain/params/attendance_filter.dart';
import 'package:orbit/features/hr_attendance/domain/params/get_attendance_params.dart';
import 'package:orbit/features/hr_attendance/domain/usecases/get_attendance_usecase.dart';

/// Paginated attendance list with filters (no search, so a Cubit
/// is enough: STATE-1). Paging, filtering and refresh live in the base class.
final class AttendanceListCubit
    extends PagedListCubit<AttendanceEntity, AttendanceFilter> {
  AttendanceListCubit(this._getAttendance)
    : super(
        initialFilter: const AttendanceFilter(),
        pageSize: AppConsts.hrListPageSize,
      );

  final GetAttendanceUseCase _getAttendance;

  @override
  Future<ApiResult<PagedResult<AttendanceEntity>>> fetchPage({
    required AttendanceFilter filter,
    required int page,
    required int pageSize,
  }) => _getAttendance(
    GetAttendanceParams(filter: filter, page: page, pageSize: pageSize),
  );
}
