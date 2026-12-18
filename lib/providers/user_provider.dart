import 'package:flutter/material.dart';
import 'package:flutter_example/models/user_model.dart';

enum AgeFilter { all, older, younger }

class UserProvider extends ChangeNotifier {
  List<UserModel> userList = [
    const UserModel(
      id: '1',
      name: 'Martin Dokidis',
      age: 34,
      imagePath: 'assets/images/image7.png',
    ),
    const UserModel(
      id: '2',
      name: 'Marilyn Rosser',
      age: 65,
      imagePath: 'assets/images/image1.png',
    ),
    const UserModel(
      id: '3',
      name: 'Cristofer Lipshutz',
      age: 28,
      imagePath: 'assets/images/image2.png',
    ),
    const UserModel(
      id: '4',
      name: 'Wilson Botosh',
      age: 72,
      imagePath: 'assets/images/image3.png',
    ),
    const UserModel(
      id: '5',
      name: 'Anika Saris',
      age: 34,
      imagePath: 'assets/images/image4.png',
    ),
    const UserModel(
      id: '6',
      name: 'Phillip Gouse',
      age: 62,
      imagePath: 'assets/images/image5.png',
    ),
    const UserModel(
      id: '7',
      name: 'Wilson Bergson',
      age: 25,
      imagePath: 'assets/images/image6.png',
    ),
  ];

  String searchText = '';
  AgeFilter selectedAgeFilter = AgeFilter.all;

  List<UserModel> get filteredUsers {
    final String query = searchText.trim().toLowerCase();
    final List<UserModel> result = [];

    for (final user in userList) {
      if (selectedAgeFilter == AgeFilter.older && user.age <= 60) {
        continue;
      }
      if (selectedAgeFilter == AgeFilter.younger && user.age > 60) {
        continue;
      }

      if (query.isNotEmpty && !user.name.toLowerCase().contains(query)) {
        continue;
      }

      result.add(user);
    }

    return result;
  }

  void searchUsers(String text) {
    searchText = text;
    notifyListeners();
  }

  void filterByAge(AgeFilter filter) {
    selectedAgeFilter = filter;
    notifyListeners();
  }

  void addUser({required String name, required int age, String? imagePath}) {
    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      age: age,
      imagePath: imagePath,
    );
    userList.insert(0, newUser);
    notifyListeners();
  }
}
