import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'features/visits/presentation/cubit/visits_cubit.dart';
import 'features/visits/presentation/cubit/sync_cubit.dart';
import 'features/visits/presentation/pages/today_visits_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configure();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<VisitsCubit>()..load()),
        BlocProvider(create: (_) => sl<SyncCubit>()..start()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Field Visits',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xff00695c),
          scaffoldBackgroundColor: const Color(0xfff5f7f8),
          inputDecorationTheme: const InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(),
          ),
        ),
        home: const TodayVisitsPage(),
      ),
    ),
  );
}
