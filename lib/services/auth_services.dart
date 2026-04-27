import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Auth{

  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get user => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<void> signInWithEmailAndPassword(String email, String password) async{
    await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signInWithGoogle() async{

    final GoogleSignInAccount? User = await GoogleSignIn.instance.authenticate();
    if (User == null) return;

    final auth = await User.authentication;

    final credential = GoogleAuthProvider.credential(idToken: auth.idToken);

    await FirebaseAuth.instance.signInWithCredential(credential);

  }

  Future<void> signUpWithEmailAndPassword(String email, String password) async{
    await _auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<void> sendPasswordResetEmail(String email) async{
    await _auth.sendPasswordResetEmail(email: email);
  }
}