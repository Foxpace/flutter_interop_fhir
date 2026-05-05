import 'package:flutter/widgets.dart';

import 'package:flutter_interop_fhir/app/ui/feedback/loading_screen.dart';

class PreparingWorkspaceRootScreen extends StatelessWidget {
  const PreparingWorkspaceRootScreen({super.key});

  @override
  Widget build(BuildContext context) => const LoadingScreen(
    title: 'Preparing workspace',
    message: 'Loading patient state and repository availability...',
  );
}
