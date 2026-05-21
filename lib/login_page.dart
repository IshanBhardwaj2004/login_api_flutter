import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'otp_screen.dart';
import 'service.dart';
import 'sign_up_page.dart';
import 'Modals/otp_resquest.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final List<String> countries = [
    'India',
    'USA',
    'UK',
    'Canada',
    'Australia',
  ];

  String selectedCountry = 'India';

  final TextEditingController _phoneController = TextEditingController();

  final OtpApiService _otpApiService = OtpApiService();

  bool isLoading = false;

  String get selectedCountryCode {
    switch (selectedCountry) {
      case 'India':
        return '+91';
      case 'USA':
        return '+1';
      case 'UK':
        return '+44';
      case 'Canada':
        return '+1';
      case 'Australia':
        return '+61';
      default:
        return '+91';
    }
  }

  Future<void> _callCreateOtpApi() async {
    final String mobile = _phoneController.text.trim();

    if (mobile.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter mobile number')),
      );
      return;
    }

    if (mobile.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid mobile number')),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final requestModel = CreateOtpRequestModel(
        countryCode: selectedCountryCode,
        mobile: mobile,
        type: 'UL',
      );

      final response = await _otpApiService.createOtp(request: requestModel);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response.message ?? 'OTP sent successfully'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OtpScreen(
            mobile: mobile,
            countryCode: selectedCountryCode,
            isSignUp: false,
          ),
        ),
      );

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );

      debugPrint('Login OTP Error: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> _openSignUpPage() async {
    final bool? signUpSuccess = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SignUpPage(),
      ),
    );

    if (signUpSuccess == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sign up OTP sent successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text(
          'LOGO',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Country'),

            DropdownButton<String>(
              isExpanded: true,
              value: selectedCountry,
              items: countries.map((country) {
                return DropdownMenuItem<String>(
                  value: country,
                  child: Text(country),
                );
              }).toList(),
              onChanged: isLoading
                  ? null
                  : (value) {
                if (value == null) return;

                setState(() {
                  selectedCountry = value;
                });
              },
            ),

            const SizedBox(height: 20),

            const Text('Mobile Number'),

            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(11),
              ],
              decoration: const InputDecoration(
                hintText: 'Enter mobile number',
                border: OutlineInputBorder(),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : _callCreateOtpApi,
                child: isLoading
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : const Text('CONTINUE'),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: isLoading ? null : _openSignUpPage,
                child: const Text('SIGN UP'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}