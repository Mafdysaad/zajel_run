// Future<void> authenticateWithBackend() async {
//   final user = FirebaseAuth.instance.currentUser;

//   if (user == null) {
//     throw Exception('User not authenticated');
//   }

//   // Get Firebase ID Token
//   final firebaseIdToken = await user.getIdToken();

//   if (firebaseIdToken == null) {
//     throw Exception('Firebase token is null');
//   }

//   // Send Firebase token to Laravel
//   final response = await dio.post(
//     '/auth/firebase',
//     data: {
//       'firebase_token': firebaseIdToken,
//     },
//   );

//   // Get Laravel token
//   final laravelToken = response.data['token'];

//   // Save Laravel token securely
//   await tokenManager.saveLaravelToken(laravelToken);
// }
