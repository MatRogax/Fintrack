import 'package:flutter/material.dart';
import 'package:person_finances/app/utils/app_font_style.dart';
import 'package:person_finances/app/widgets/scaffold.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return GlobalScaffold(
      child: Column(
        children: [
          Row(
            children: [
              Container(child: Icon(Icons.wallet)),
              AppText(
                "Welcome Back, User!",
                type: AppTextStyle.titleMedium,
              ),
            ],
          ),
          Container(child: Column(children: [])),
          Row(children: [Container(), Container()]),
          Container(child: Row(children: [])),
          Row(children: []),
          ListView.builder(
            itemCount: 2,
            itemBuilder: (context, index) {},
          ),
          FloatingActionButton(onPressed: () => null),
        ],
      ),
    );
  }
}
