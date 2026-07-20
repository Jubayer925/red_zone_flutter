import 'dart:async';
import 'package:aj_business26/assets_helper/app_image.dart';
import 'package:aj_business26/features/auth/controller/signup_controller.dart';
import 'package:aj_business26/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../common_widgets/custom_button/custom_elevated_btn.dart';
import '../../../common_widgets/custom_app_bar.dart';
import '../../../helpers/all_routes.dart';
import '../../../networks/api_acess.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpVerificationScreen({
    Key? key,
    required this.phoneNumber,
  }) : super(key: key);

  @override
  State<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState
    extends State<OtpVerificationScreen> {
  static const int _initialSeconds = 56;

  final List<TextEditingController> _controllers =
  List.generate(6, (_) => TextEditingController());

  final List<FocusNode> _focusNodes =
  List.generate(6, (_) => FocusNode());

  Timer? _timer;
  int _secondsRemaining = _initialSeconds;

  String get _currentOtp =>
      _controllers.map((c) => c.text).join();

  bool get _isOtpComplete =>
      _controllers.every((c) => c.text.isNotEmpty);

  SignupController signupController = Get.find<SignupController>();

  @override
  void initState() {
    super.initState();
    _startTimer();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsRemaining = _initialSeconds;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (_secondsRemaining <= 0) {
          timer.cancel();
        } else {
          setState(() {
            _secondsRemaining--;
          });
        }
      },
    );
  }

  void _onDigitChanged(String value, int index) {
    if (value.isNotEmpty) {
      final ch = value.substring(0, 1);
      _controllers[index].text = ch;
      _controllers[index].selection =
      const TextSelection.collapsed(offset: 1);

      if (index < 5) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else {
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }

    setState(() {});
  }

  Widget _buildOtpBox(int i) {
    final filled = _controllers[i].text.isNotEmpty;
    final focused = _focusNodes[i].hasFocus;

    return SizedBox(
      width: 45,
      height: 60,
      child: Container(
        decoration: BoxDecoration(
          color: filled
              ? const Color(0xFFEBF8F0)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: filled
                ? const Color(0xFF33AF75)
                : Colors.grey.withValues(alpha: 0.35),
            width: focused ? 2 : 1,
          ),
        ),
        alignment: Alignment.center,
        child: TextField(
          controller: _controllers[i],
          focusNode: _focusNodes[i],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(1),
          ],
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
          ),
          decoration: const InputDecoration(
            border: InputBorder.none,
            counterText: '',
          ),
          onChanged: (v) => _onDigitChanged(v, i),
          showCursor: false,
        ),
      ),
    );
  }

  void _onVerifyPressed() async {
    if (!_isOtpComplete) return;

    final otpValue = _currentOtp;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF33AF75),
        ),
      ),
    );

    bool success = await verifyEmailApiRxObj.verify(
      email: signupController.email.value.toString(),
      otp: otpValue.toString(),
    );

    Navigator.of(context).pop();

    if (success) {
      NavigationService.navigateTo(Routes.signupSuccessScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final minutes =
    (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final seconds =
    (_secondsRemaining % 60).toString().padLeft(2, '0');

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppImages.appBackground,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
              child: Column(
                children: [
                  CustomAppBar(
                    title: 'Verification Code',
                    subtitle:
                    'Please check your Email ${signupController.email.value}. '
                        'We have sent the verification code to your Email Address.',
                    onBack: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(height: 32),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      for (int i = 0; i < 6; i++) ...[
                        _buildOtpBox(i),
                        if (i != 5)
                          const SizedBox(width: 12),
                      ]
                    ],
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'Resend code in $minutes:$seconds',
                    style: const TextStyle(
                      color: Color(0xFF33AF75),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: CustomElevatedBtn(
                      onPressed: _isOtpComplete
                          ? _onVerifyPressed
                          : null,
                      btnTextName: 'Verify',
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}