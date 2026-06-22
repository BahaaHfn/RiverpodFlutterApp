// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:riverpod_app/data/model/todo.model.dart';
import 'package:riverpod_app/data/repository/todos.repository.dart';

part 'providers.g.dart';

final counterStepProvider = Provider<int>((ref) {
  return 2;
});

final counterValueProvider = Provider((ref) {
  return 0;
});

final counterStateProvider = StateProvider((ref) {
  return 10;
});

class CounterStateNotifier extends StateNotifier<int> {
  CounterStateNotifier() : super(8);

  void increment() {
    state = state + 1;
  }

  void decrement() {
    state = state - 1;
  }
}

final counterStateNotifierProvider =
    StateNotifierProvider<CounterStateNotifier, int>((ref) {
      return CounterStateNotifier();
    });

class CounterNotifier extends Notifier<int> {
  @override
  int build() {
    return 8;
  }

  void increment() {
    state = state + 1;
  }

  void decrement() {
    state = state - 1;
  }
}

final counterNotifierProvider = NotifierProvider<CounterNotifier, int>(() {
  return CounterNotifier();
});

@riverpod
class CounterGenNotifier extends _$CounterGenNotifier {
  @override
  int build() {
    return 8;
  }

  void increment() {
    state = state + 1;
  }

  void decrement() {
    state = state - 1;
  }
}

final todosRepositoryProvider = Provider<TodosRepository>(
  (ref) => TodosRepository(),
);

final todosDataProvider = FutureProvider<List<TodoModel>>((ref) {
  return ref.read(todosRepositoryProvider).getTodos();
});

@riverpod
Future<List<TodoModel>> todosGen(ref) {
  return ref.read(todosRepositoryProvider).getTodos();
}

final counterStreamProvider = StreamProvider.autoDispose((ref) {
  //ref.keepAlive();
  return Stream.periodic(
    const Duration(seconds: 1),
    (computationCount) => computationCount,
  );
});

class User {
  String? email = "";
  String? password = "";

  User({this.email, this.password});
  User copyWith({String? email, String? password}) {
    return User(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}

class LoginState {
  bool? isAuthenticated = false;
  String? username;
  String? token;
  List<String>? roles;
  LoginState({this.username, this.token, this.roles, this.isAuthenticated});

  LoginState copyWith({
    bool? isAuthenticated,
    String? username,
    String? token,
    List<String>? roles,
  }) {
    return LoginState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      username: username ?? this.username,
      token: token ?? this.token,
      roles: roles ?? this.roles,
    );
  }
}

class LoginService {
  Future<LoginState> login(String username, String pasword) {
    return Future.delayed(Duration(seconds: 5), () {
      if (username == "admin" && pasword == "admin") {
        return Future.value(
          LoginState(
            isAuthenticated: true,
            username: username,
            roles: ['USER', 'ADMIN'],
            token: "JWT-TOKEN",
          ),
        );
      } else {
        throw Exception("Bad Credentials");
      }
    });
  }
}

final loginServiceProvider = Provider((ref) => LoginService());

class LoginController extends AsyncNotifier<LoginState> {
  @override
  LoginState build() {
    return LoginState();
  }

  void login(String username, String password) async {
    state.value?.username = username;
    final authService = ref.read(loginServiceProvider);
    state = AsyncLoading();
    try {
      state = await AsyncValue.guard(
        () => authService.login(username, password),
      );
    } catch (ex, stack) {
      state = AsyncError(ex.toString(), stack);
    }
  }

  void logout() {
    state = AsyncValue.data(LoginState());
  }
}

final authNotifierProvider = AsyncNotifierProvider<LoginController, LoginState>(
  () => LoginController(),
);

@riverpod
class NavigationNotifier extends _$NavigationNotifier {
  @override
  build() {
    int index = 0;
    return index;
  }

  void selectIndex(int index) {
    state = index;
  }
}

@riverpod
class CustomerNotifier extends _$CustomerNotifier {
  final List<Map<String, dynamic>> customers = [
    {"name": "Hassan", "job": "developper"},
    {"name": "Mohamed", "job": "developper"},
    {"name": "Hanane", "job": "Architect"},
    {"name": "Imane", "job": "Professor"},
    {"name": "Yassine", "job": "Professor"},
    {"name": "Ahmed", "job": "Architect"},
    {"name": "yasmine", "job": "doctor"},
    {"name": "Ines", "job": "doctor"},
  ];

  @override
  build() {
    return customers;
  }

  void filterCustomers(String name) {
    var result =
        customers
            .where(
              (cust) => cust['name'].toString().toLowerCase().contains(
                name.toLowerCase(),
              ),
            )
            .toList();
    state = result;
  }
}
