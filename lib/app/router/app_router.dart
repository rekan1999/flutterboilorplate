import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/form_fields/presentation/form_fields_lab_page.dart';
import '../../features/home/presentation/home_page.dart';

enum AppRoute {
  home(name: 'home', path: '/'),
  formFieldsLab(name: 'form-fields-lab', path: '/form-fields-lab');

  const AppRoute({required this.name, required this.path});

  final String name;
  final String path;
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoute.home.path,
    routes: [
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: AppRoute.formFieldsLab.path,
        name: AppRoute.formFieldsLab.name,
        builder: (context, state) => const FormFieldsLabPage(),
      ),
    ],
  );
});
