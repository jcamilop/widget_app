import 'package:go_router/go_router.dart';
import 'package:widget_app/presentation/Screens/screens.dart';


// GoRouter configuration
final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => HomeScreens(),
    ),
    GoRoute(
      path: '/buttons',
      builder: (context, state) => ButtonsScreens(),
    ),
    GoRoute(
      path: '/cards',
      builder: (context, state) => CardsScreens(),
    ),
    GoRoute(
      path: '/data',
      builder: (context, state) => DateScreens(),
    ),
  ],
);