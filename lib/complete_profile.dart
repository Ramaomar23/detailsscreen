import 'package:flutter/material.dart';
import 'package:project5/otp_verification.dart';
import 'welcome_back.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: CompleteProfile(email: "test@example.com"),

    );
  }
}

class CompleteProfile extends StatefulWidget {
  final String email;
  const CompleteProfile({super.key, required this.email});


  @override
  State<CompleteProfile> createState() => _CompleteProfile();
}

class  _CompleteProfile extends State<CompleteProfile> {


final _formKey = GlobalKey<FormState>();
final firstNamecont = TextEditingController();
final lastNamecont = TextEditingController();
final phonecont = TextEditingController();

void _submit() {
  if (_formKey.currentState!.validate()) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OTPVerification(email: widget.email),
      ),
    );
  }
}


@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 18),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child:Form(
            key:_formKey ,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              const Text(
                "Complete Profile",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),
              const Text(
                "Complete your details or continue \nwith social media",
                style: TextStyle(color: Colors.grey, fontSize: 15),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // First Name
              TextFormField(
                controller: firstNamecont,
                decoration: InputDecoration(
                  labelText: "First Name",
                  hintText: "Enter your name",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  suffixIcon: const Icon(Icons.person),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Please enter your first name" : null,
              ),
              const SizedBox(height: 20),

              // Last Name
              TextFormField(
                controller: lastNamecont,
                decoration: InputDecoration(
                  labelText: "Last Name",
                  hintText: "Enter your last name",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  suffixIcon: const Icon(Icons.person),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Pleas enter your last name" : null,
              ),
              const SizedBox(height: 20),

              // Phone
              TextFormField(
                controller: phonecont,
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  hintText: "Enter your Phone Number",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  suffixIcon: const Icon(Icons.phone_android),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Pleas enter your phone number" :v.length !=13
                ? "phone must be 13 digits with country code": null,
              ),
              const SizedBox(height: 20),

              // Address
              TextField(
                decoration: InputDecoration(
                  labelText: "Address",
                  hintText: "Enter your Address",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  suffixIcon: const Icon(Icons.location_on),
                ),
              ),
              const SizedBox(height: 30),

              //  Continue -> Welcome Page
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),


              const SizedBox(height: 15),
              const Text(
                "By continuing you confirm that you agree\nwith our Terms and Conditions",
                style: TextStyle(color: Colors.grey, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ],
          ), ),
        ),
      ),
    );
  }
}