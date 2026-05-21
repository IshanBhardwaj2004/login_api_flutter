import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'Service.dart';// Make sure this import is correct
import 'Modals/verify_otp_request.dart';
import 'feed.dart';
import 'package:shared_preferences/shared_preferences.dart';


class OtpScreen extends StatefulWidget {
  final String mobile;
  final String countryCode;
  final bool isSignUp;

  const OtpScreen({
    super.key,
    required this.mobile,
    required this.countryCode,
    required this.isSignUp,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _otpController = TextEditingController();
  final OtpApiService _otpApiService = OtpApiService();

  bool isLoading = false;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }
  Future<void> _verifyOtp() async {
    final String otp = _otpController.text.trim();

    if (otp.isEmpty || otp.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid OTP")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final requestModel = VerifyOtpRequestModel(
        countryCode: widget.countryCode,
        mobile: widget.mobile,
        otp: otp,
        type: widget.isSignUp ? 'UR' : 'UL',
      );

      final response = await _otpApiService.verifyOtp(request: requestModel);

      if (!mounted) return;

      // ==========================================
      // --- SAVING AND DEBUGGING THE REAL TOKEN ---
      // ==========================================
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      // Grab the token we just injected from the headers!
      final String? myJwtToken = response.token;

      if (myJwtToken != null) {
        // 1. Save it to the phone
        debugPrint('🟡 DEBUG: Attempting to save JWT Token...');
        await prefs.setString('auth_token', myJwtToken);
        debugPrint('🟢 DEBUG: Save operation completed.');

        // 2. DEBUG CHECK: Immediately try to read it back from the phone!
        debugPrint('🟡 DEBUG: Attempting to read token back from storage...');
        final String? checkSavedToken = prefs.getString('auth_token');

        // 3. Print the final result in the terminal
        debugPrint('====================================');
        if (checkSavedToken == myJwtToken) {
          debugPrint('✅ SUCCESS: Token matches! Storage is working perfectly.');
          debugPrint('✅ READ FROM STORAGE: $checkSavedToken');
        } else {
          debugPrint('❌ ERROR: Token mismatch or null! Something went wrong.');
          debugPrint('❌ READ FROM STORAGE: $checkSavedToken');
        }
        debugPrint('====================================');

      } else {
        debugPrint('🔴 DEBUG: No Authorization header found in the response!');
      }
      // ==========================================

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response.message ?? 'Successfully verified!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const FeedScreen()),
            (route) => false,
      );

    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("OTP Verification"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Enter the OTP sent to\n${widget.countryCode} ${widget.mobile}",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),

            // Basic OTP Input Field
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 4,
              style: const TextStyle(fontSize: 24, letterSpacing: 8),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: const InputDecoration(
                hintText: "----",
                border: OutlineInputBorder(),
                counterText: "",
              ),
            ),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : _verifyOtp,
                child: isLoading
                    ? const SizedBox(
                    height: 20, width: 20,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Text("VERIFY"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}