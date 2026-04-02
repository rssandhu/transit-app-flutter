import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../viewmodels/transit_view_model.dart';
import '../widgets/route_timeline_tile.dart';
import 'in_trip_screen.dart';

class RouteDetailsScreen extends StatefulWidget {
  static const routeName = '/route-details';

  const RouteDetailsScreen({super.key});

  @override
  State<RouteDetailsScreen> createState() => _RouteDetailsScreenState();
}

class _RouteDetailsScreenState extends State<RouteDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<TransitViewModel>().loadRouteStops();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TransitViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bus 12 - Downtown'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: vm.isLoadingRoutes
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Row(
                    children: [
                      _buildTab('Weekday', true),
                      const SizedBox(width: 10),
                      _buildTab('Weekend', false),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Expanded(
                    child: ListView.builder(
                      itemCount: vm.routeStops.length,
                      itemBuilder: (_, index) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: RouteTimelineTile(
                          stop: vm.routeStops[index],
                          isLast: index == vm.routeStops.length - 1,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Route saved as favorite'),
                              ),
                            );
                          },
                          child: const Text('Save as favorite'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              InTripScreen.routeName,
                            );
                          },
                          child: const Text('Start navigation'),
                        ),
                      ),
                    ],
                  )
                ],
              ),
      ),
    );
  }

  Widget _buildTab(String text, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFE8F9ED) : Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: selected ? AppColors.secondary : AppColors.border,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? AppColors.secondary : AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}