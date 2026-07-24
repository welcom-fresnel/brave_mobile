import 'package:flutter/foundation.dart';

class BraveUser {
  final String id;
  final String name;
  final String role;
  final String department;
  final String avatarUrl;

  BraveUser({
    required this.id,
    required this.name,
    required this.role,
    required this.department,
    required this.avatarUrl,
  });
}

class UserProvider extends ChangeNotifier {
  UserProvider();
  BraveUser? _user;

  BraveUser? get user => _user;

  bool get canPost => _user?.role.toLowerCase() != 'guest';

  void setUser(BraveUser u) {
    _user = u;
    notifyListeners();
  }

  // Mock for development
  factory UserProvider.mock() {
    final p = UserProvider();
    p._user = BraveUser(
      id: 'u1',
      name: 'Alex Martin',
      role: 'Engineer',
      department: 'Platform',
      avatarUrl: '',
    );
    return p;
  }
}
