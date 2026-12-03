import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:users_api/core/api/api_client.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/core/storage/secure_store.dart';
import 'package:users_api/features/users/user_repository.dart';

import 'user_test.dart' show userJson;

class FakeSecureStore implements SecureStore {
  String? _token;

  @override
  Future<void> saveToken(String token) async {
    _token = token;
  }

  @override
  Future<String?> readToken() async {
    return _token;
  }

  @override
  Future<void> clear() async {
    _token = null;
  }
}

void main() {
  test('Repository throws NotFoundException for HTTP 404', () async {
    final client = MockClient((request) async {
      return http.Response('{}', 404);
    });

    final api = ApiClient(client, FakeSecureStore());
    final repo = HttpUserRepository(api);

    addTearDown(api.close);

    await expectLater(repo.getById(1), throwsA(isA<NotFoundException>()));
  });

  test('Repository throws ServerException for HTTP 500', () async {
    final client = MockClient((request) async {
      return http.Response('{}', 500);
    });

    final api = ApiClient(client, FakeSecureStore());
    final repo = HttpUserRepository(api);

    addTearDown(api.close);

    await expectLater(
      repo.getById(1),
      throwsA(
        isA<ServerException>().having((error) => error.status, 'status', 500),
      ),
    );
  });

  test('Repository throws NoConnectionException on network failure', () async {
    final client = MockClient((request) async {
      throw const SocketException('No internet connection');
    });

    final api = ApiClient(client, FakeSecureStore());
    final repo = HttpUserRepository(api);

    addTearDown(api.close);

    await expectLater(repo.getById(1), throwsA(isA<NoConnectionException>()));
  });

  test(
    'Repository converts invalid latitude to BadResponseException',
    () async {
      final json = jsonDecode(jsonEncode(userJson())) as Map<String, dynamic>;

      final address = json['address'] as Map<String, dynamic>;
      final geo = address['geo'] as Map<String, dynamic>;

      geo['lat'] = -37.3159;

      final client = MockClient((request) async {
        return http.Response(
          jsonEncode([json]),
          200,
          headers: {'Content-Type': 'application/json'},
        );
      });

      final api = ApiClient(client, FakeSecureStore());
      final repo = HttpUserRepository(api);

      addTearDown(api.close);

      await expectLater(
        repo.getAll(),
        throwsA(
          isA<BadResponseException>().having(
            (error) => error.detail,
            'detail',
            'users: lat is not a String',
          ),
        ),
      );
    },
  );
}
