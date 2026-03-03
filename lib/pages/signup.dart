import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodiee/pages/bottomnav.dart';
import 'package:foodiee/pages/login.dart';
import 'package:foodiee/service/database.dart';
import 'package:foodiee/service/shared_pref.dart';
import 'package:foodiee/widgets/widget_support.dart';
import 'package:random_string/random_string.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String email = "", password = "", name = "";

  TextEditingController namecontroller = new TextEditingController();

  TextEditingController passwordcontroller = new TextEditingController();

  TextEditingController mailcontroller = new TextEditingController();

  final _formKey = GlobalKey<FormState>();

  registration() async {
    if (password != null) {
      try {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.deepOrange,
            content: Text(
              'Registered Successfully',
              style: TextStyle(fontSize: 20),
            ),
          ),
        );
        String Id = randomAlphaNumeric(10);

        Map<String, dynamic> addUserInfo = {
          'name': namecontroller.text,
          'Email': mailcontroller.text,
          'Id': Id,
        };
        await DatabaseMethods().addUserDetails(addUserInfo, Id);
        await SharedPreferenceHelper().saveUserName(namecontroller.text);
        await SharedPreferenceHelper().saveUserEmail(mailcontroller.text);
        await SharedPreferenceHelper().saveUserId(Id);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => BottomNav()),
        );
      } on FirebaseException catch (e) {
        if (e.code == 'weak-password') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                'Password provided is too weak',
                style: TextStyle(fontSize: 18),
              ),
            ),
          );
        } else if (e.code == 'email-already-in-use') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.orangeAccent,
              content: Text(
                'Account already exists',
                style: TextStyle(fontSize: 18),
              ),
            ),
          );
        }
        ;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height / 2.5,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.deepOrange,
                    // Color(0xfff5c30),
                    Color(0xFFe74b1a),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                top: MediaQuery.of(context).size.height / 3,
              ),
              height: MediaQuery.of(context).size.height / 2,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Text(''),
            ),
            Container(
              margin: EdgeInsets.only(top: 30, right: 20, left: 20),
              child: Column(
                children: [
                  Center(
                    child: Image.asset(
                      'assets/images/logo1.png',
                      width: MediaQuery.of(context).size.width / 1,
                      fit: BoxFit.cover,
                      height: 100,
                    ),
                  ),
                  SizedBox(height: 30),
                  Material(
                    elevation: 5,

                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: EdgeInsets.only(left: 20, right: 20),
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height / 1.9,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.deepOrange,
                            offset: Offset(2, 8),
                            blurRadius: 5,
                          ),
                        ],
                        color: Colors.white,
                        // borderRadius: BorderRadius.circular(20),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            SizedBox(height: 30),
                            Text(
                              'Sign Up',
                              style: AppWidget.headlineTextFieldStyle(),
                            ),
                            SizedBox(height: 30),
                            TextFormField(
                              controller: namecontroller,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please Enter Name';
                                }
                                return null;
                              },

                              cursorColor: Colors.deepOrangeAccent,
                              decoration: InputDecoration(
                                focusColor: Colors.deepOrangeAccent,
                                hintText: 'Name',
                                hintStyle: AppWidget.semiboldTextFieldStyle(),
                                prefixIcon: Icon(
                                  Icons.person_outline,
                                  color: Colors.deepOrangeAccent,
                                ),
                              ),
                            ),
                            SizedBox(height: 30),
                            TextFormField(
                              controller: mailcontroller,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please Enter E-mail';
                                }
                                return null;
                              },
                              cursorColor: Colors.deepOrangeAccent,
                              decoration: InputDecoration(
                                focusColor: Colors.deepOrangeAccent,
                                hintText: 'Email',
                                hintStyle: AppWidget.semiboldTextFieldStyle(),
                                prefixIcon: Icon(
                                  Icons.email_outlined,
                                  color: Colors.deepOrangeAccent,
                                ),
                              ),
                            ),
                            SizedBox(height: 30),
                            TextFormField(
                              controller: passwordcontroller,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please Enter password ';
                                }
                                return null;
                              },
                              obscureText: true,
                              cursorColor: Colors.deepOrangeAccent,
                              decoration: InputDecoration(
                                focusColor: Colors.deepOrangeAccent,
                                hintText: 'Password',
                                hintStyle: AppWidget.semiboldTextFieldStyle(),
                                prefixIcon: Icon(
                                  Icons.remove_red_eye,
                                  color: Colors.deepOrangeAccent,
                                ),
                              ),
                            ),

                            SizedBox(height: 70),
                            Material(
                              elevation: 5,
                              borderRadius: BorderRadius.circular(20),
                              child: GestureDetector(
                                onTap: () async {
                                  if (_formKey.currentState!.validate()) {
                                    setState(() {
                                      email = mailcontroller.text;
                                      name = namecontroller.text;
                                      password = passwordcontroller.text;
                                    });
                                  }
                                  registration();
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 8),
                                  width: 200,
                                  decoration: BoxDecoration(
                                    color: Color(0xfff57222),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Sign Up',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'Poppins1',
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 50),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signup()),
                      );
                    },
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (builder) => Login()),
                        );
                      },
                      child: RichText(
                        text: TextSpan(
                          text: 'Already Have an account?',
                          style: AppWidget.semiboldTextFieldStyle(),
                          children: [
                            TextSpan(
                              text: ' Login',
                              style: TextStyle(color: Colors.deepOrange),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    ;
  }
}
