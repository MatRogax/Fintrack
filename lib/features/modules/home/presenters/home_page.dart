import 'package:flutter/material.dart';
import 'package:person_finances/app/utils/app_font_style.dart';
import 'package:person_finances/app/widgets/scaffold.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardScreen extends StatefulWidget {
  final User? user;
  const DashboardScreen({super.key, this.user});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final userName = widget.user?.userMetadata?['name'] ?? 'User';

    return GlobalScaffold(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(child: const Icon(Icons.wallet)),
                const SizedBox(width: 10),
                AppText(
                  "Welcome Back, $userName!",
                  type: AppTextStyle.titleMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
