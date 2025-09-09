import 'package:shared_preferences/shared_preferences.dart';

// Mock Google Sign-In for demo purposes
class GoogleSignInAccount {
  final String id;
  final String email;
  final String displayName;

  GoogleSignInAccount({
    required this.id,
    required this.email,
    required this.displayName,
  });
}

class AuthService {
  static GoogleSignInAccount? _currentUser;

  static GoogleSignInAccount? get currentUser => _currentUser;
  static bool get isSignedIn => _currentUser != null;

  static Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final isSignedIn = prefs.getBool('isSignedIn') ?? false;
    final userEmail = prefs.getString('userEmail') ?? '';
    final userName = prefs.getString('userName') ?? '';
    
    if (isSignedIn && userEmail.isNotEmpty) {
      _currentUser = GoogleSignInAccount(
        id: '1',
        email: userEmail,
        displayName: userName,
      );
    }
  }

  static Future<GoogleSignInAccount?> signIn() async {
    try {
      // Mock sign-in - in a real app, use the actual Google Sign-In plugin
      _currentUser = GoogleSignInAccount(
        id: '1',
        email: 'demo@example.com',
        displayName: 'Demo User',
      );
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isSignedIn', true);
      await prefs.setString('userEmail', _currentUser!.email);
      await prefs.setString('userName', _currentUser!.displayName);
      
      return _currentUser;
    } catch (e) {
      return null;
    }
  }

  static Future<void> signOut() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isSignedIn', false);
    await prefs.remove('userEmail');
    await prefs.remove('userName');
  }
}