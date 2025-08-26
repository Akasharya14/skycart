import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_provider.dart';
import 'search_history_provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  String userName = "Loading...";
  String email = "Loading...";
  String? profileImage;
  bool isLoading = true;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    loadUserData();

    // 🔹 Animation setup
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
  }

  void loadUserData() async {
    final authProvider = Provider.of<AuthProviders>(context, listen: false);
    final data = await authProvider.getUserData();
    final currentUser = FirebaseAuth.instance.currentUser;

    if (data != null && mounted) {
      setState(() {
        userName = data['name'] ?? currentUser?.displayName ?? "No Name";
        email = data['email'] ?? currentUser?.email ?? "No Email";
        profileImage = currentUser?.photoURL; // Google photo
        isLoading = false;
      });
    } else if (mounted) {
      setState(() {
        userName = currentUser?.displayName ?? "User not found";
        email = currentUser?.email ?? "";
        profileImage = currentUser?.photoURL;
        isLoading = false;
      });
    }

    // 🔹 Start animation jab data load ho jaye
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchHistoryProvider = Provider.of<SearchHistoryProvider>(context);

    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.blue[900],
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Profile Picture
                profileImage != null
                    ? CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(profileImage!),
                )
                    : CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue[900],
                  child: Text(
                    email.isNotEmpty ? email[0].toUpperCase() : "?",
                    style: const TextStyle(
                      fontSize: 40,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // User Name
                Text(
                  userName,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),

                const SizedBox(height: 5),

                // Email
                Text(
                  email,
                  style: TextStyle(
                    color: Colors.blue[900],
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 20),
                const Divider(),

                // 🔹 Search History Section
                ListTile(
                  leading: Icon(Icons.history, color: Colors.blue[900]),
                  title: Text(
                    "Search History",
                    style: TextStyle(
                      color: Colors.blue[900],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: searchHistoryProvider.history.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      searchHistoryProvider.clearHistory();
                    },
                  )
                      : null,
                ),

                if (searchHistoryProvider.history.isNotEmpty)
                  SizedBox(
                    height: 150,
                    child: ListView.builder(
                      itemCount: searchHistoryProvider.history.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: const Icon(Icons.search),
                          title: Text(searchHistoryProvider.history[index]),
                        );
                      },
                    ),
                  )
                else
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text("No search history found."),
                  ),

                const Divider(),

                // Logout Button
                ListTile(
                  leading: Icon(Icons.logout, color: Colors.blue[900]),
                  title: Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.blue[900],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    Provider.of<AuthProviders>(context, listen: false).signOut();
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
