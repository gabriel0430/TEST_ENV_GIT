class AuthService {
  bool isValidUser(String username, String password) {
    // On enlève les espaces et on compare strictement
    return username.trim() == 'John' && password.trim() == '1234';
  }
}