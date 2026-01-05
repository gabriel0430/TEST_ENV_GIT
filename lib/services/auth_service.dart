class AuthService {
  bool isValidUser(String username, String password) {
    // On enlève les espaces et on compare strictement

    // On recupere Le nom et le Mdp dans les valeur assosier puis on verifie

    return username.trim() == 'John' && password.trim() == '1234';
  }
}