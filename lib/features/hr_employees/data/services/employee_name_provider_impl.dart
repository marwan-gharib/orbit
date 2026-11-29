import 'dart:async';
import 'dart:collection';

import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/network/session/session_expired_notifier.dart';
import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/domain/repositories/employees_repository.dart';

/// [EmployeeNameProvider] over the employees directory.
///
/// Keeps only `id → full name`. A lookup for an id that is already in flight
/// joins the running call, failures are not cached, and the cache empties
/// itself when the session changes (logout, expiry, new sign-in) by watching
/// [SessionExpiredNotifier.currentGeneration]. No profile field other than
/// the name is ever stored or logged here.
class EmployeeNameProviderImpl implements EmployeeNameProvider {
  EmployeeNameProviderImpl(this._repository, this._session)
    : _seenGeneration = _session.currentGeneration;

  final EmployeesRepository _repository;
  final SessionExpiredNotifier _session;

  final Map<int, String> _names = <int, String>{};
  final Map<int, Future<ApiResult<String>>> _inFlight =
      <int, Future<ApiResult<String>>>{};

  int _seenGeneration;

  /// Lookups running right now, across every `resolve` call.
  int _active = 0;
  final Queue<Completer<void>> _waiting = Queue<Completer<void>>();

  /// Bumped on every [clear] so a lookup that started before it cannot put
  /// its (possibly another user's) result back into the cache.
  int _epoch = 0;

  @override
  Future<ApiResult<Map<int, String>>> resolve(Iterable<int> employeeIds) async {
    _dropCacheOnSessionChange();
    final ids = employeeIds.toSet();
    final missing = ids
        .where((id) => !_names.containsKey(id))
        .toList(growable: false);

    final results = await Future.wait(missing.map(_lookup));
    Failure? firstFailure;
    for (final result in results) {
      result.fold<void>((failure) {
        firstFailure ??= failure;
      }, (_) {});
    }

    final resolved = <int, String>{for (final id in ids) id: ?_names[id]};
    final failure = firstFailure;
    if (resolved.isEmpty && failure != null) {
      return ResultFailure<Map<int, String>>(failure);
    }
    return Success<Map<int, String>>(resolved);
  }

  @override
  String? cachedName(int employeeId) {
    _dropCacheOnSessionChange();
    return _names[employeeId];
  }

  @override
  void invalidate(int employeeId) {
    _names.remove(employeeId);
    _inFlight.remove(employeeId);
  }

  @override
  void clear() {
    _names.clear();
    _inFlight.clear();
    _epoch++;
  }

  void _dropCacheOnSessionChange() {
    final generation = _session.currentGeneration;
    if (generation == _seenGeneration) return;
    _seenGeneration = generation;
    clear();
  }

  Future<ApiResult<String>> _lookup(int employeeId) => _inFlight.putIfAbsent(
    employeeId,
    // A block body on purpose: an arrow would return the removed future,
    // and `whenComplete` would then wait on itself forever.
    () => _fetch(employeeId).whenComplete(() {
      _inFlight.remove(employeeId);
    }),
  );

  /// At most [AppConsts.hrNameLookupConcurrency] lookups run at once, however
  /// many lists ask for names at the same time.
  Future<void> _acquireSlot() async {
    if (_active < AppConsts.hrNameLookupConcurrency) {
      _active++;
      return;
    }
    final turn = Completer<void>();
    _waiting.add(turn);
    await turn.future;
  }

  void _releaseSlot() {
    if (_waiting.isNotEmpty) {
      // Hand the slot straight to the next waiter.
      _waiting.removeFirst().complete();
    } else {
      _active--;
    }
  }

  Future<ApiResult<String>> _fetch(int employeeId) async {
    final epoch = _epoch;
    await _acquireSlot();
    final ApiResult<EmployeeEntity> result;
    try {
      result = await _repository.getEmployee(employeeId);
    } finally {
      _releaseSlot();
    }
    return result.fold<ApiResult<String>>(ResultFailure<String>.new, (
      employee,
    ) {
      final name = employee.fullName;
      if (epoch == _epoch) _names[employeeId] = name;
      return Success<String>(name);
    });
  }
}
