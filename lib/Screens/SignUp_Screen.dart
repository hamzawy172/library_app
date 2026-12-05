import 'package:flutter/material.dart';
import 'package:library_app/Providers/Auth_Provider.dart';
import 'package:library_app/Screens/LoginScreen.dart';
import 'package:library_app/Widgets/CustomField.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "SignUp",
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
              CircleAvatar(radius: 50, child: Icon(Icons.person, size: 40)),
              SizedBox(height: 25),
              Customfield(
                controller: nameController,
                prefixIcon: Icons.person,
                label: "name",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "name id required";
                  }
                },
              ),
              SizedBox(height: 10),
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
                controller: phoneController,
                prefixIcon: Icons.phone,
                label: "phone",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter valid phone";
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
              SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    await providerObject.registerprovider(
                      name: nameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      password: passwordController.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          providerObject.registerModel?.message ?? "",
                        ),
                      ),
                    );
                    if (providerObject.registerModel!.statusCode == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Loginscreen()),
                      );
                    }
                  }
                },
                child: Text("SignUp", style: TextStyle(color: Colors.white)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("already have account? "),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Loginscreen()),
                      );
                    },
                    child: Text("login"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
