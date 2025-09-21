import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/presentation/pages/users/user_screen.dart';
import 'package:hijact_basecamp/presentation/providers/simaksi_notifier.dart';

mixin UserController<T extends UserScreen> on ConsumerState<T> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(simaksiNotifierProvider.notifier).getAllSimaksi();
    });

    super.initState();
  }
}
