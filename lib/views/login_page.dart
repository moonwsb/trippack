import 'package:flutter/material.dart';
import '../viewmodels/auth_view_model.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
 
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();


  static const Color _bg = Color(0xFFF3EFE8);
  static const Color _brown = Color(0xFF5D4037);
  static const Color _green = Color(0xFF2F6B4F);
  static const Color _line = Color(0xFFB7A895);

  
  late final AuthViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = AuthViewModel();
  }

  //Snackbar
  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Input UI
  InputDecoration _dec(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Color(0xFF6D5C4B)),
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: _line, width: 1.2),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: _green, width: 1.6),
      ),
    );
  }

  // Login
  Future<void> _onLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    final err = await _vm.login(email, password);
    if (!mounted) return;

    if (err != null) _showSnack(err);
    //auth state
  }

  // Forgot password
  Future<void> _onForgotPassword() async {
    final email = _emailController.text.trim();

    final err = await _vm.forgotPassword(email);
    if (!mounted) return;

    if (err != null) {
      _showSnack(err);
    } else {
      _showSnack('Password reset email sent');
    }
  }

  
  Future<void> _onCreateAccount() async {
    final shouldContinue = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Create account'),
        content: const Text(
          'A new account will be created using the email and password you entered.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Continue'),
          ),
        ],
      ),
    );

    if (shouldContinue != true) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    final err = await _vm.register(email, password);
    if (!mounted) return;

    if (err != null) {
      _showSnack(err);
    } else {
      _showSnack('Account created');
    }
  }

  @override
  void dispose() {
    // Controller clean
    _emailController.dispose();
    _passwordController.dispose();

    // ViewModel dispose (listener clean)
    _vm.dispose();
    super.dispose();
  }
//build and UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Arka plan rengi
      backgroundColor: _bg,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: AnimatedBuilder(
          // ViewModel state UI
          animation: _vm,
          builder: (context, _) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 140),
                // App adı
                const Text(
                  'trippack',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                    color: _brown,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 28),

                // Email
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _dec('Email'),
                ),
                const SizedBox(height: 18),

                // Password
                TextField(
                  controller: _passwordController,
                  decoration: _dec('Password'),
                  obscureText: true,
                ),

                // Forgot password
                Align(
  alignment: Alignment.centerRight,
  child: TextButton(
    onPressed: _vm.isLoading ? null : _onForgotPassword,
    child: Text(
      'Forgot password?',
      style: TextStyle(
        color: _green.withOpacity(0.7),
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
),


                const SizedBox(height: 12),

                // Loading
                if (_vm.isLoading)
                  const CircularProgressIndicator()
                else ...[
                  // Login (primary)
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _onLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE9EFE7),
                        foregroundColor: _green,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),

                  // Create account
                  TextButton(
                    onPressed: _onCreateAccount,
                    child: Text(
                      'Create account',
                      style: TextStyle(
                        color: _green.withOpacity(0.75),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
