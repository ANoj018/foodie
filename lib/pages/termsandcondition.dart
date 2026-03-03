import 'package:flutter/material.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Terms & Conditions"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: const Text('''
Welcome to our application.

Please read these Terms and Conditions carefully before using our app.

1. Acceptance of Terms
By accessing and using this app, you accept and agree to be bound by these terms.

2. User Responsibilities
You agree not to misuse the application or attempt to access it using unauthorized methods.

3. Privacy Policy
We respect your privacy and handle your data according to our privacy policy.

4. Intellectual Property
All content, design, and code belong to the company and may not be copied without permission.

5. Limitation of Liability
We are not responsible for any damages resulting from the use of this application.

6. Changes to Terms
We reserve the right to update or change these terms at any time.

If you do not agree with these terms, please do not use the application.
                ''', style: TextStyle(fontSize: 16, height: 1.6)),
            ),
          ),

          // Accept Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("I Agree"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
