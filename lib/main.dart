import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'data/repositories/transit_repository.dart';
import 'viewmodels/auth_view_model.dart';
import 'viewmodels/transit_view_model.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => TransitRepository()),
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProxyProvider<TransitRepository, TransitViewModel>(
          create: (context) => TransitViewModel(
            context.read<TransitRepository>(),
          ),
          update: (_, repository, previous) =>
              previous ?? TransitViewModel(repository),
        ),
      ],
      child: const SmartTransitApp(),
    ),
  );
}