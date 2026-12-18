import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:muse_connect/features/auth/data/local_auth_repository.dart';
import 'package:muse_connect/features/auth/presentation/auth_controller.dart';

void main() {
  late Directory tempDir;
  late Box<dynamic> box;
  late LocalAuthRepository repository;
  late AuthController controller;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('muse_auth_test_');
    Hive.init(tempDir.path);
    box = await Hive.openBox<dynamic>('test_auth_box');
    repository = LocalAuthRepository(box);
    controller = AuthController(repository);
  });

  tearDown(() async {
    await box.close();
    await tempDir.delete(recursive: true);
  });

  test('signUp creates user and sets active session', () async {
    await controller.signUp(
      name: 'Sourabh',
      email: 'sourabh@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    );

    expect(controller.state.user, isNotNull);
    expect(controller.state.user!.name, 'Sourabh');
    expect(controller.state.errorMessage, isNull);
  });

  test('login fails on wrong password', () async {
    await controller.signUp(
      name: 'Sourabh',
      email: 'sourabh@example.com',
      password: 'password123',
      confirmPassword: 'password123',
    );
    await controller.logout();

    await controller.login(
      email: 'sourabh@example.com',
      password: 'wrongpassword',
    );

    expect(controller.state.user, isNull);
    expect(controller.state.errorMessage, isNotNull);
  });
}
