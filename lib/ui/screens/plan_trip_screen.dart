import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../viewmodels/transit_view_model.dart';
import '../widgets/app_text_field.dart';
import '../widgets/chip_filter.dart';
import '../widgets/route_card.dart';
import 'route_details_screen.dart';

class PlanTripScreen extends StatefulWidget {
  static const routeName = '/plan-trip';

  const PlanTripScreen({super.key});

  @override
  State<PlanTripScreen> createState() => _PlanTripScreenState();
}

class _PlanTripScreenState extends State<PlanTripScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fromController = TextEditingController(text: 'Current location');
  final _toController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TransitViewModel>();
    const filters = ['Fastest', 'Few transfers', 'Cheapest'];

    return Scaffold(
      appBar: AppBar(title: const Text('Plan trip')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                controller: _fromController,
                hint: 'From: Current location',
                prefixIcon: Icons.place_outlined,
                validator: (value) =>
                    Validators.validateRequired(value, 'Starting point'),
              ),
              const SizedBox(height: 14),
              AppTextField(
                controller: _toController,
                hint: 'Search destination',
                prefixIcon: Icons.location_on_outlined,
                validator: (value) =>
                    Validators.validateRequired(value, 'Destination'),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                children: filters
                    .map(
                      (filter) => ChipFilter(
                        label: filter,
                        isSelected: vm.selectedFilter == filter,
                        onTap: () => vm.changeFilter(filter),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 20),
              if (vm.tripError != null)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    vm.tripError!,
                    style: TextStyle(color: Colors.red.shade700),
                  ),
                ),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await vm.searchTrips(
                      from: _fromController.text,
                      to: _toController.text,
                    );
                  }
                },
                child: const Text('Search trips'),
              ),
              const SizedBox(height: 18),
              if (vm.isLoadingTrips)
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ),
              if (!vm.isLoadingTrips)
                Column(
                  children: vm.tripOptions
                      .map(
                        (trip) => RouteCard(
                          trip: trip,
                          selected: vm.selectedTrip?.id == trip.id,
                          onTap: () => vm.selectTrip(trip),
                        ),
                      )
                      .toList(),
                ),
              if (vm.selectedTrip != null)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      RouteDetailsScreen.routeName,
                    );
                  },
                  child: const Text('Start trip'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}