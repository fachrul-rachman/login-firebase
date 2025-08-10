// lib/services/google_auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  GoogleSignInAccount? _account;
  final String? serverClientId; // Web OAuth client ID (opsional, disarankan)

  GoogleAuthService({this.serverClientId});

  Future<void> init() async {
    await GoogleSignIn.instance.initialize(serverClientId: serverClientId);
    _account = await GoogleSignIn.instance.attemptLightweightAuthentication();
  }

  Future<UserCredential> signInWithGoogle() async {
    try {
      if (!GoogleSignIn.instance.supportsAuthenticate()) {
        throw StateError('authenticate() not supported on this platform');
      }
      _account = await GoogleSignIn.instance.authenticate();
      final idToken = (await _account!.authentication).idToken;
      if (idToken == null) {
        throw StateError('idToken null; isi serverClientId (Web client ID).');
      }
      final cred = GoogleAuthProvider.credential(idToken: idToken);
      return FirebaseAuth.instance.signInWithCredential(cred);
    } on GoogleSignInException catch (e) {
      // e.code: GoogleSignInExceptionCode.*, e.description: String?
      throw StateError('Google sign-in failed: ${e.code} ${e.description ?? ""}');
    }
  }

  // Jika perlu akses Google API: minta authorization lalu ambil accessToken.
  Future<String> ensureAccessToken(List<String> scopes) async {
    final user = _account ?? (throw StateError('Not signed in'));
    final auth = await user.authorizationClient.authorizeScopes(scopes);
    final token = auth.accessToken;
    if (token == null) throw StateError('No accessToken for $scopes');
    return token;
  }

  Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
    await FirebaseAuth.instance.signOut();
    _account = null;
  }
}
