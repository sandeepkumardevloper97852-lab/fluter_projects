import 'package:flutter/material.dart';
import 'package:flutter_new_project_indivitual/core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final _formkey = GlobalKey<FormState>();
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Text("Login Page",style: GoogleFonts.poppins(fontSize: 22,fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body: Form(
        key: _formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Login Page",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.red,
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextFormField(
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return ("Email is Requried");
                  }
                  if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  ).hasMatch(value)) {
                    return "Enter valid email";
                  }
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  hintStyle: GoogleFonts.poppins(
                    color: Colors.black,
                    fontSize: 16
                    // fontWeight: FontWeight.bold,

                  ),
                  hintText: "Please Enter Your Email",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextFormField(
                controller: passwordController,
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return "password is required";

                  }
                  if(value.length < 6){
                    return "password must be at least 6 charectors";

                  }
                  return null;

                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.password),
                  hintText: "Please Enter Your Password",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if(_formkey.currentState!.validate()){

                }
              },
              child: Text("Submit",style: TextStyle(color: Colors.white),),
              style: ElevatedButton.styleFrom(minimumSize: Size(300, 50),backgroundColor: Colors.red,),
            ),
          ],
        ),
      ),
    );
  }
}
