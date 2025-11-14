import 'dart:async';

class AuthService {
  // Simulation d'une base d'utilisateurs (dans un vrai projet, utiliser une API)
  final Map<String, String> _users = {
    'admin': 'password123',
    'user': 'user123',
    'test': 'test123',
  };

  Future<bool> login(String username, String password) async {
    // Simulation d'un délai réseau
    await Future.delayed(Duration(seconds: 1));
    
    // Vérification des identifiants
    if (_users.containsKey(username) && _users[username] == password) {
      // Stockage de la session (dans un vrai projet, utiliser secure storage)
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    // Nettoyage de la session
    await Future.delayed(Duration(milliseconds: 500));
  }

  Future<bool> isUserLoggedIn() async {
    // Vérification si l'utilisateur est connecté
    return await Future.delayed(
      Duration(milliseconds: 100), 
      () => true // À adapter selon votre logique
    );
  }
}