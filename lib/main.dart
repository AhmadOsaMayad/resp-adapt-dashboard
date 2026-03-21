import 'package:flutter/material.dart';
import 'package:resp_adapt_dashboard/views/dashboard_view.dart';

void main() {
  runApp(const RespAdaptDashboard());
}

class RespAdaptDashboard extends StatelessWidget {
  const RespAdaptDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: DashboardView());
  }
}
