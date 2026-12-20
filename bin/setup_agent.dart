import 'dart:io';

import 'package:animal_crossing_ui/agent_setup.dart';

Future<void> main(List<String> args) async {
  exitCode = ACUIAgentSetup.run(args);
}
