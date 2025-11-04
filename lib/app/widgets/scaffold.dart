import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GlobalScaffold extends StatefulWidget {
  final Widget child;

  const GlobalScaffold({super.key, required this.child});

  @override
  State<GlobalScaffold> createState() => _GlobalScaffoldState();
}

class _GlobalScaffoldState extends State<GlobalScaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Accounts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: choiceIndexToNavigate(context),
        onTap: (index) => onNavigate(index, context),
      ),
    );
  }
}

void onNavigate(int index, BuildContext context) {
  switch (index) {
    case 0:
      GoRouter.of(context).go('/dashboard');
      break;
    case 1:
      GoRouter.of(context).go('/reports');
      break;
    case 2:
      GoRouter.of(context).go('/accounts');
      break;
    case 3:
      GoRouter.of(context).go('/settings');
      break;
  }
}

int choiceIndexToNavigate(BuildContext context) {
  final String location = GoRouterState.of(context).uri.toString();
  if (location.startsWith('/dashboard')) return 0;
  if (location.startsWith('/reports')) return 1;
  if (location.startsWith('/accounts')) return 2;
  if (location.startsWith('/settings')) return 3;
  return 0;
}
