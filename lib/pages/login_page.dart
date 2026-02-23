import 'package:flutter/material.dart';
import 'package:my_test_app/widgets/hero_widget.dart';
import 'package:my_test_app/widgets/widget_tree.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Column(
                    children: [
                      HeroWidget(title: 'Login'),
          
                      const SizedBox(height: 20),
                      TextField(  
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: 'Email',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onEditingComplete: () {
                          setState(() {
                            
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      
                      TextField(  
                        controller: passwordController,
                        decoration: InputDecoration(
                          hintText: 'Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onEditingComplete: () {
                          setState(() {
                            
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context){
                              return WidgetTree();
                            }));
                        }, 
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                        ),
                        child: Text(widget.title),
                      ),
                    ],
                  ),
              ),
        ),
      ),
        );
  }
}
