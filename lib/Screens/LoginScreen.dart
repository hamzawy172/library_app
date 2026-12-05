import 'package:flutter/material.dart';
import 'package:library_app/Providers/Auth_Provider.dart';
import 'package:library_app/Screens/Home_Screen.dart';
import 'package:library_app/Widgets/CustomField.dart';
import 'package:provider/provider.dart';

class Loginscreen extends StatelessWidget {
  Loginscreen({super.key});
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: 25),
              CircleAvatar(radius: 50, child: Icon(Icons.laptop, size: 40)),
              SizedBox(height: 50),
              Customfield(
                controller: emailController,
                prefixIcon: Icons.email,
                label: "email",
                validator: (value) {
                  if (value == null || value.isEmpty || !value.contains("@")) {
                    return "Enter valid email";
                  }
                },
              ),
              SizedBox(height: 10),
              Customfield(
                controller: passwordController,
                prefixIcon: Icons.password,
                suffixIconc: Icons.visibility_off,
                label: "password",
                validator: (value) {
                  if (value == null || value.isEmpty || value.length < 6) {
                    return "Enter valid password";
                  }
                },
              ),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    await providerObject.loginprovider(
                      email: emailController.text,
                      password: passwordController.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(providerObject.loginModel?.message ?? ""),
                      ),
                    );
                    if (providerObject.loginModel!.statusCode == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomeScreen()),
                      );
                    }
                  }
                },
                child: Text("Login", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
