import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/empty_state.dart';

/// Shown when an HR link carries an id that is not a number.
class HrInvalidRouteScreen extends StatelessWidget {
  const HrInvalidRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.common;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: EmptyState(
              icon: Icons.link_off_rounded,
              title: t.notFound,
              message: t.invalidId,
              primaryAction: (label: t.back, onPressed: () => context.pop()),
            ),
          ),
        ),
      ),
    );
  }
}
