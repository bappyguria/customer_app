import 'package:customer_app/app/data/blocs/auth/auth_bloc.dart';
import 'package:customer_app/app/data/blocs/auth/auth_event.dart';
import 'package:customer_app/app/data/blocs/auth/auth_state.dart';
import 'package:customer_app/app/ui/navagiton/main_navagitaion_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController(text: 'admin@gmail.com');
  final _passCtrl = TextEditingController(text: 'admin1234');
  bool _obscure = true;

  // Email validator
  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'অনুগ্রহ করে ইমেইল দিন';
    final reg = RegExp(r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!reg.hasMatch(v.trim())) return 'ভুল ইমেইল ফরম্যাট';
    return null;
  }

  // Password validator
  String? _validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'পাসওয়ার্ড দিন';
    if (v.length < 6) return 'পাসওয়ার্ড কমপক্ষে 6 অক্ষর হওয়া উচিত';
    return null;
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF6A43FF);
    const Color primaryDark = Color(0xFF4A2BDB);
    const Color accent = Color(0xFF8C6CFF);

    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [primary, primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 36,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // small header text + subtitle
                    const SizedBox(height: 8),
                    const Text(
                      'Welcome to',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Customer Manager',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),

                    // NEW card design: header gradient + overlapping avatar + content box
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Card body (white rounded box)
                        Container(
                          width: double.infinity,
                          constraints: const BoxConstraints(maxWidth: 560),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.12),
                                blurRadius: 24,
                                offset: const Offset(0, 12),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Gradient header strip (thin)
                              Container(
                                height: 78,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(16),
                                  ),
                                  gradient: LinearGradient(
                                    colors: [accent, primaryDark],
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    left: 18.0,
                                    right: 18.0,
                                  ),
                                  child: Row(
                                    children: [
                                      // title area inside header
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: const [
                                          Text(
                                            'Welcome back',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 18,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            'Sign in to continue',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      // subtle header icon
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.white24,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.lock_outline,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // Form content area
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  18,
                                  36,
                                  18,
                                  18,
                                ),
                                child: Column(
                                  children: [
                                    Form(
                                      key: _formKey,
                                      child: Column(
                                        children: [
                                          // Email field with accent-focused border
                                          TextFormField(
                                            controller: _emailCtrl,
                                            keyboardType:
                                                TextInputType.emailAddress,
                                            decoration: InputDecoration(
                                              labelText: 'Email',
                                              prefixIcon: const Icon(
                                                Icons.email_outlined,
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                  color: Colors.grey.shade300,
                                                ),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                  color: accent,
                                                  width: 1.6,
                                                ),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                  color: Colors.red.shade400,
                                                ),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    borderSide: BorderSide(
                                                      color:
                                                          Colors.red.shade700,
                                                      width: 1.6,
                                                    ),
                                                  ),
                                            ),
                                            validator: _validateEmail,
                                          ),
                                          const SizedBox(height: 12),

                                          // Password field
                                          TextFormField(
                                            controller: _passCtrl,
                                            obscureText: _obscure,
                                            decoration: InputDecoration(
                                              labelText: 'Password',
                                              prefixIcon: const Icon(
                                                Icons.lock_outline,
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                  color: Colors.grey.shade300,
                                                ),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                  color: accent,
                                                  width: 1.6,
                                                ),
                                              ),
                                              suffixIcon: IconButton(
                                                onPressed: () => setState(
                                                  () => _obscure = !_obscure,
                                                ),
                                                icon: Icon(
                                                  _obscure
                                                      ? Icons.visibility_off
                                                      : Icons.visibility,
                                                ),
                                              ),
                                            ),
                                            validator: _validatePassword,
                                          ),

                                          const SizedBox(height: 18),

                                          // Login button with elevation and subtle gradient
                                          // Replace the previous BlocBuilder(...) with this:
                                          BlocListener<LoginBloc, LoginState>(
                                            listener: (context, state) {
                                              if (state is LoginSuccess) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      'Login successful',
                                                    ),
                                                    backgroundColor:
                                                        Colors.green,
                                                  ),
                                                );
                                                Navigator.pushReplacement(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (_) =>
                                                         MainNavigationScreen(),
                                                  ),
                                                );
                                              } else if (state
                                                  is LoginFailure) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      state.message,
                                                    ),
                                                  ),
                                                );
                                              }
                                            },
                                            child: BlocBuilder<LoginBloc, LoginState>(
                                              builder: (context, state) {
                                                final isLoading =
                                                    state is LoginLoading;

                                                return SizedBox(
                                                  width: double.infinity,
                                                  height: 52,
                                                  child: ElevatedButton(
                                                    style: ElevatedButton.styleFrom(
                                                      elevation: 8,
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              12,
                                                            ),
                                                      ),
                                                      backgroundColor: accent,
                                                    ),
                                                    onPressed: isLoading
                                                        ? null
                                                        : () {
                                                            if (_formKey
                                                                .currentState!
                                                                .validate()) {
                                                              context.read<LoginBloc>().add(
                                                                LoginRequested(
                                                                  username:
                                                                      _emailCtrl
                                                                          .text
                                                                          .trim(),
                                                                  password:
                                                                      _passCtrl
                                                                          .text
                                                                          .trim(),
                                                                ),
                                                              );
                                                            }
                                                          },
                                                    child: AnimatedSwitcher(
                                                      duration: const Duration(
                                                        milliseconds: 250,
                                                      ),
                                                      child: isLoading
                                                          ? const SizedBox(
                                                              width: 22,
                                                              height: 22,
                                                              child:
                                                                  CircularProgressIndicator(
                                                                    color: Colors
                                                                        .white,
                                                                    strokeWidth:
                                                                        2.2,
                                                                  ),
                                                            )
                                                          : const Text(
                                                              'Login',
                                                              key: ValueKey(
                                                                'login',
                                                              ),
                                                              style: TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                            ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Divider(
                                            color: Colors.grey.shade300,
                                            height: 1,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                          ),
                                          child: Text(
                                            'or',
                                            style: TextStyle(
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Divider(
                                            color: Colors.grey.shade300,
                                            height: 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        TextButton(
                                          onPressed: () {},
                                          child: const Text('Forgot password?'),
                                        ),
                                        TextButton(
                                          onPressed: () {},
                                          child: const Text('Sign up'),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // footer note
                    Text(
                      'Use default credentials for quick demo.',
                      style: TextStyle(color: Colors.white.withOpacity(0.9)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
