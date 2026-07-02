import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bloc/auth/auth_bloc.dart';
import 'bloc/category/category_bloc.dart';
import 'bloc/dashboard/dashboard_bloc.dart';
import 'bloc/equipment/equipment_bloc.dart';
import 'constants/app_constants.dart';
import 'constants/app_theme.dart';
import 'repositories/auth_repository.dart';
import 'repositories/category_repository.dart';
import 'repositories/dashboard_repository.dart';
import 'repositories/equipment_repository.dart';
import 'routes/app_route_generator.dart';
import 'routes/app_routes.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';

/// Entry point aplikasi GearCamp Admin.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);

  final prefs = await SharedPreferences.getInstance();
  final storageService = StorageService(prefs);
  final apiService = ApiService(prefs);

  final authRepository = AuthRepository(apiService, storageService);
  final categoryRepository = CategoryRepository(apiService);
  final equipmentRepository = EquipmentRepository(apiService);
  final dashboardRepository = DashboardRepository(apiService);

  runApp(GearCampAdminApp(
    authRepository: authRepository,
    categoryRepository: categoryRepository,
    equipmentRepository: equipmentRepository,
    dashboardRepository: dashboardRepository,
  ));
}

/// Root widget aplikasi dengan BlocProvider.
class GearCampAdminApp extends StatelessWidget {
  final AuthRepository authRepository;
  final CategoryRepository categoryRepository;
  final EquipmentRepository equipmentRepository;
  final DashboardRepository dashboardRepository;

  const GearCampAdminApp({
    super.key,
    required this.authRepository,
    required this.categoryRepository,
    required this.equipmentRepository,
    required this.dashboardRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(authRepository),
        ),
        BlocProvider(
          create: (_) => DashboardBloc(dashboardRepository),
        ),
        BlocProvider(
          create: (_) => CategoryBloc(categoryRepository),
        ),
        BlocProvider(
          create: (_) => EquipmentBloc(equipmentRepository),
        ),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.splash,
        onGenerateRoute: AppRouteGenerator.generateRoute,
      ),
    );
  }
}
