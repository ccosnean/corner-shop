import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goldenflows/goldenflows.dart';

void main() {
  flowTest('welcome', title: 'Welcome screen', kind: FlowKind.happy, (tester, flow) async {
    flow.given({'account': 'signed out'});
    await flow.start(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Center(child: Text('Welcome to Corner Shop'))),
      ),
      entry: 'Open the app for the first time',
    );
    await flow.step('welcome');
  });
}
