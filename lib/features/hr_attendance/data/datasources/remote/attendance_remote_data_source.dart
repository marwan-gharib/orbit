import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_attendance/domain/params/get_attendance_params.dart';
import 'package:orbit/features/hr_attendance/data/models/attendance_model.dart';
import 'package:orbit/features/hr_attendance/data/models/attendance_wire.dart';

class AttendanceRemoteDataSource {
  const AttendanceRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<AttendanceModel>> getAttendance(
    GetAttendanceParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrAttendance,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.attendanceIdKey: filter.attendanceId,
        ApiKeys.employeeIdKey: filter.employeeId,
        HrApiKeys.attendanceDateKey: QueryParams.date(filter.attendanceDate),
        ApiKeys.statusKey: AttendanceWire.statusToWire(filter.status),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: AttendanceModel.fromJson,
    );
  }
}
