import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/providers.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authNotifierProvider);
    return Scaffold(
      body: auth.when(
        data: (data) {
          if (data.isAuthenticated == true) {
            return SignedInPage();
          } else {
            return LoginPage();
          }
        },
        error: (error, stackTrace) {
          return LoginPage();
        },
        loading: () {
          return LoginPage();
        },
      ),
    );
  }
}

class SignedInPage extends ConsumerWidget {
  const SignedInPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navigationNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Private Space"),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(authNotifierProvider.notifier).logout();
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body:
          [
            const HomeWidget(),
            const GalleryWidget(),
            const AccountWidget(),
          ][index as int],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        indicatorColor: Colors.amberAccent,
        onDestinationSelected: (value) {
          ref.read(navigationNotifierProvider.notifier).selectIndex(value);
        },
        destinations: const [
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.browse_gallery),
            icon: Icon(Icons.browse_gallery_outlined),
            label: "Gallery",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.person),
            icon: Icon(Icons.person_outline),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}

class AccountWidget extends StatelessWidget {
  const AccountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Acount Settings"));
  }
}

class GalleryWidget extends StatelessWidget {
  const GalleryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Your Gallery"));
  }
}

class HomeWidget extends ConsumerWidget {
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authProvider = ref.read(authNotifierProvider);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Home Contant"),
          Text("${authProvider.value?.username}"),
          Text("${authProvider.value?.token}"),
          Text("${authProvider.value?.roles}"),
        ],
      ),
    );
  }
}

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final login = ref.watch(authNotifierProvider);
    TextEditingController usernameController = TextEditingController(
      text: login.value?.username,
    );
    TextEditingController passwordController = TextEditingController(text: "");
    return Center(
      child: SizedBox(
        height: 400,
        child: Card.outlined(
          margin: EdgeInsets.all(10),

          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (login.isLoading)
                  CircularProgressIndicator()
                else if (login.hasError)
                  Text(
                    "${login.asError?.error.toString().substring(10)}",
                    style: TextStyle(color: Colors.red),
                  ),
                SizedBox(height: 10),
                TextFormField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    hintText: "Your username",
                    suffixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  obscureText: true,
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: "Your password",
                    suffixIcon: Icon(Icons.visibility),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      ref
                          .read(authNotifierProvider.notifier)
                          .login(
                            usernameController.text,
                            passwordController.text,
                          );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    child: Text("Login"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
