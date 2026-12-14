import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('podspec and Package.swift pin the same apple-auth-sdk version', () {
    final podspec = File('ios/prelude_flutter_auth_sdk.podspec').readAsStringSync();
    final packageSwift = File('ios/prelude_flutter_auth_sdk/Package.swift').readAsStringSync();

    final podPin = RegExp(
      r"^\s*apple_auth_sdk_version\s*=\s*'([^']+)'",
      multiLine: true,
    ).firstMatch(podspec)?.group(1);
    final spmPin = RegExp(
      r'apple-auth-sdk",\s*exact:\s*"([^"]+)"',
    ).firstMatch(packageSwift)?.group(1);

    expect(podPin, isNotNull, reason: 'apple_auth_sdk_version not found in the podspec');
    expect(spmPin, isNotNull, reason: 'apple-auth-sdk exact version not found in Package.swift');
    expect(spmPin, podPin);
  });
}
