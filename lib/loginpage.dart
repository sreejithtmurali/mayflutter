import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/bg.jpg"),
          fit: .contain,
        ),
      ),
      child: Scaffold(
        backgroundColor: Color(0x41000000),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                Icon(Icons.face, size: 100, color: Colors.white),
                SizedBox(height: 24),
                TextFormField(
                  validator: (current_value) {
                    if (current_value == null || current_value.isEmpty) {
                      return "must fill email";
                    }
                    if (!current_value.contains("@")) {
                      return "invalid email";
                    }
                    return null;
                  },
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white70,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.green, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Colors.purpleAccent,
                        width: 1.5,
                      ),
                    ),
                    // hint: Text("Email")
                    hintText: "Email",
                    labelText: "Email...",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.email),
                    suffixIcon: Icon(Icons.person),
                  ),
                ),
                SizedBox(height: 8),
                TextFormField(
                  // validator: (current_value){
                  //   if(current_value==null || current_value.isEmpty){
                  //     return "must fill password";
                  //   }
                  //   if(current_value.length<6){
                  //     return "password too week";
                  //   }
                  //   return null;
                  // },
                  validator: validatePassword,
                  obscureText: true,
                  controller: passwordController,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white70,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.green, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Colors.purpleAccent,
                        width: 1.5,
                      ),
                    ),
                    // hint: Text("Email")
                    hintText: "Password",
                    labelText: "Password...",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: Icon(Icons.remove_red_eye_outlined),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "ForgotPasswod ?",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                SizedBox(
                  height: 50,
                  width: MediaQuery.widthOf(context),
                  child: ElevatedButton(
                    onPressed: () {
                      if (formkey.currentState!.validate()) {
                        
                        //navigate
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Login Successfully"),
                              backgroundColor: Colors.green,
                              shape: RoundedRectangleBorder(),
                              duration: Duration(seconds: 3),
                              behavior: SnackBarBehavior.floating,
                              margin: EdgeInsets.symmetric(vertical: 100,horizontal: 10),
                              // width: 200,
                              showCloseIcon: true,
                              closeIconColor: Colors.red,
                              action: SnackBarAction(
                                  label: "OK",
                                  onPressed: (){
                                 }),

                            )
                        );
                      }
                    },
                    child: Text("Login"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      "Already have account?",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Signup",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String? validatePassword(String? password) {
  if (password == null || password.isEmpty) {
    return "password required";
  }
  // if(!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,32}$').hasMatch(password)){
  //
  // }
  if (password.length < 8 || password.length > 32) {
    return "password must be 8-32 characters";
  }
  if (!RegExp(r'[A-Z]').hasMatch(password)) {
    return "password must contain atleast 1 capital letter";
  }
  if (!RegExp(r'[a-z]').hasMatch(password)) {
    return "password must contain atleast 1 small letter";
  }
  if (!RegExp(r'[0-9]').hasMatch(password)) {
    return "password must contain atleast 1 number ";
  }
  if (!RegExp(r'[!@$%&*(),.?":{}|<>[]').hasMatch(password)) {
    return "password must contain atleast 1 special charecter";
  }
  return null;
}
