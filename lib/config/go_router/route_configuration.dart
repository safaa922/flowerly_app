
import 'package:flowerly_app/config/di/di.dart';
import 'package:flowerly_app/config/go_router/app_routes.dart';
import 'package:flowerly_app/core/storage/token_storage.dart';
import 'package:go_router/go_router.dart';


final GoRouter goRouter = GoRouter(
  initialLocation: AppRoutes.signIn,

  
  redirect: (context, state) async {
  final token = await getIt<TokenStorage>().getToken();
  final hasToken = token != null && token.isNotEmpty;
  final loc = state.matchedLocation;
  final onAuthPage =
      loc == AppRoutes.signIn ;

  if (hasToken && onAuthPage) return AppRoutes.home;
  if (!hasToken && !onAuthPage) return AppRoutes.signIn;
  return null; // stay where you are
},

  routes: [
    
  ],
);
