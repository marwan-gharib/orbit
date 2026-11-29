import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';

/// Waits [duration] after the last event, then handles only that event and
/// cancels the handling of any earlier one (search-as-you-type, STATE-1).
EventTransformer<E> debounceRestartable<E>(Duration duration) =>
    (events, mapper) => events.debounce(duration).switchMap(mapper);
