import 'package:fitness/data/profile_repository.dart';
import 'package:fitness/data/progress_repository.dart';
import 'package:fitness/view/main_tab/main_tab_view.dart';
import 'package:fitness/view/on_boarding/started_view.dart';
import 'package:flutter/material.dart';

class FitHabeshaBootstrap extends StatefulWidget {
  const FitHabeshaBootstrap({super.key});

  @override
  State<FitHabeshaBootstrap> createState() => _FitHabeshaBootstrapState();
}

class _FitHabeshaBootstrapState extends State<FitHabeshaBootstrap> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await ProfileRepository.instance.load();
    await ProgressRepository.instance.load();
    if (!mounted) return;
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (ProfileRepository.instance.profile.isSetupComplete) {
      return const MainTabView();
    }
    return const StartedView();
  }
}
