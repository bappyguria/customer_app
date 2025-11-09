// lib/app/ui/profile/profile_screen.dart
import 'package:customer_app/app/data/blocs/profile/profile_bloc.dart';
import 'package:customer_app/app/data/blocs/profile/profile_event.dart';
import 'package:customer_app/app/data/blocs/profile/profile_state.dart';
import 'package:customer_app/app/ui/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // 🔥 Bloc থেকে ডেটা লোড করানো হচ্ছে (Hive থেকে)
    context.read<ProfileBloc>().add(ProfileDataRequest());
  }

  Future<void> _logout() async {
    final box = Hive.box('userBox');
    await box.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF6A43FF);
    const accent = Color(0xFF8C6CFF);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: "Logout",
          ),
        ],
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLodedError) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProfileLodedData) {
            final user = state.loginResponse;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 16),
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: accent.withOpacity(0.3),
                    backgroundImage: user.empImagePath != null &&
                            user.empImagePath!.isNotEmpty
                        ? NetworkImage(user.fullEmpImageUrl()!)
                        : null,
                    child: (user.empImagePath == null ||
                            user.empImagePath!.isEmpty)
                        ? const Icon(Icons.person,
                            size: 60, color: Colors.white70)
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.userName,
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: primary),
                  ),
                  Text(user.roleName,
                      style:
                          const TextStyle(color: Colors.grey, fontSize: 16)),
                  const Divider(height: 30, thickness: 1),

                  // 🏢 Basic Info Card
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _infoRow("📧 Email", user.email),
                          _infoRow("🏢 Company", user.companyName),
                          _infoRow("💰 Currency", user.currencySymbol ?? "৳"),
                          _infoRow("🔢 ComId", user.comId.toString()),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "🌐 Server List",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // 🧩 Server List (ListView.builder)
                  if (user.serverList.isNotEmpty)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: user.serverList.length,
                      itemBuilder: (context, index) {
                        final s = user.serverList[index];
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                            color: Colors.grey.shade50,
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.storage, color: accent),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.serverName,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Text(s.serverAddress,
                                        style: const TextStyle(
                                            color: Colors.grey)),
                                  ],
                                ),
                              ),
                              Icon(
                                s.isActive
                                    ? Icons.check_circle
                                    : Icons.cancel,
                                color: s.isActive
                                    ? Colors.green
                                    : Colors.red,
                                size: 20,
                              ),
                            ],
                          ),
                        );
                      },
                    )
                  else
                    const Text("No servers available",
                        style: TextStyle(color: Colors.grey)),

                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _logout,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 24),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.logout),
                      label: const Text(
                        "Logout",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else if (state is ProfileLodedError) {
            return Center(
                child: Text('Error: ${state.message}',
                    style: const TextStyle(color: Colors.red)));
          }

          return const Center(child: Text('Profile data loading...'));
        },
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
              flex: 2,
              child: Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, color: Colors.black87))),
          Expanded(
              flex: 3,
              child: Text(value,
                  style: const TextStyle(color: Colors.black54))),
        ],
      ),
    );
  }
}
