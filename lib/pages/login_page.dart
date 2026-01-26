import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:store_app/services/auth_service.dart';
import 'package:store_app/widgets/myroutes.dart';
// import 'package:store_app/widgets/myroutes.dart';
import 'package:velocity_x/velocity_x.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final username = TextEditingController();
  final password = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final auth = AuthService();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/background/login_page.png',
            fit: BoxFit.cover,
          ),
          Container(
            color: Colors.white70,
          ),
          Center(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      'Login',
                      style: GoogleFonts.acme(color: Colors.brown[400]),
                      textScaler: const TextScaler.linear(3),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                        vertical: 30,
                        horizontal: 25,
                      ),
                      child: Column(
                        children: [
                          TextFormField(
                            style: TextStyle(
                              color: Colors.brown[400],
                            ),
                            controller: username,
                            cursorColor: Colors.brown[400],
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white70,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF8D6E63),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF8D6E63),
                                ),
                              ),
                              hintStyle: TextStyle(
                                color: Colors.brown[400],
                                // fontWeight: FontWeight.bold,
                              ),
                              labelStyle: TextStyle(
                                color: Colors.brown[400],
                                fontWeight: FontWeight.bold,
                              ),
                              hintText: 'Enter your Email',
                              labelText: 'Email',
                              border: const OutlineInputBorder(),
                            ),

                            // validator: (value) {
                            //   if(value!.isEmpty){
                            //    return 'Please fill the Username First';
                            //   }
                            //   return null;
                            // },
                            // onChanged:(value){
                            //  setState(() {});
                            // },
                          ),
                          15.heightBox,
                          TextFormField(
                            obscureText: true,
                            style: TextStyle(
                              color: Colors.brown[400],
                            ),
                            controller: password,
                            cursorColor: Colors.brown[400],
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white70,
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF8D6E63),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFF8D6E63),
                                ),
                              ),
                              hintStyle: TextStyle(
                                color: Colors.brown[400],
                                // fontWeight: FontWeight.bold,
                              ),
                              labelStyle: TextStyle(
                                color: Colors.brown[400],
                                fontWeight: FontWeight.bold,
                              ),
                              hintText: 'Enter your password',
                              labelText: 'Password',
                              border: const OutlineInputBorder(),
                            ),
                            // validator: (value) {
                            //   if(value!.isEmpty){
                            //    return 'Password cannot be Empty';
                            //   }
                            //   else if(value.length<6){
                            //      return 'Password length should be greater than 5 letters.';
                            //   }
                            //   return null;
                            // },
                          ),
                          const SizedBox(
                            height: 40,
                          ),
                          ElevatedButton(
                            onPressed: isLoading ? null : _login,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.pink[100],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: isLoading
                                ? CircularProgressIndicator(
                                    color: Colors.brown[400],
                                  )
                                : Text(
                                    'Log In',
                                    style: GoogleFonts.acme(
                                      color: Colors.brown[400],
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),
                          ),
                          10.heightBox,
                          TextButton(
                            onPressed: _signup,
                            child: Text(
                              'Create a new account!!',
                              style: TextStyle(
                                color: Colors.brown[400],
                              ),
                            ),
                          ),
                        ],
                      ),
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

  Future<void> _login() async {
    setState(() => isLoading = true);
    try {
      final user = await auth.signIn(
        username.text.trim(),
        password.text.trim(),
      );

      if (user != null) {
        // Navigate to home
        // ignore: use_build_context_synchronously
        await Navigator.pushReplacementNamed(context, Myroutes.homeroute);
      }
    } catch (e) {
      _showError(e.toString());
    }
    setState(() => isLoading = false);
  }

  Future<void> _signup() async {
    setState(() => isLoading = true);
    try {
      await auth.signUp(
        username.text.trim(),
        password.text.trim(),
      );
      _showError('Account created. Please login.');
    } catch (e) {
      _showError(e.toString());
    }
    setState(() => isLoading = false);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
