import 'dart:async';
import 'package:aj_business26/assets_helper/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../common_widgets/custom_button/custom_elevated_btn.dart';
import '../../../common_widgets/custom_app_bar.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';

class PasswordVerificationScreen extends StatefulWidget {
  final String email;

  const PasswordVerificationScreen({
    Key? key,
    required this.email,
  }) : super(key: key);

  @override
  State<PasswordVerificationScreen> createState() =>
      _PasswordVerificationScreenState();
}

class _PasswordVerificationScreenState
    extends State<PasswordVerificationScreen> {
  static const int _initialSeconds = 56;

  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());

  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  Timer? _timer;
  int _secondsRemaining = _initialSeconds;

  String get _currentOtp => _controllers.map((c) => c.text).join();

  bool get _isOtpComplete => _currentOtp.length == 4;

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

    setState(() {
      _secondsRemaining = _initialSeconds;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 0) {
        timer.cancel();
        setState(() {});
        return;
      }

      setState(() {
        _secondsRemaining--;
      });
    });
  }

  void _onDigitChanged(String value, int index) {
    if (value.isNotEmpty) {
      final ch = value.substring(0, 1);

      _controllers[index].text = ch;
      _controllers[index].selection = const TextSelection.collapsed(offset: 1);

      HapticFeedback.selectionClick();

      if (index + 1 < _focusNodes.length) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else {
      if (index - 1 >= 0) {
        _focusNodes[index - 1].requestFocus();

        _controllers[index - 1].selection = TextSelection.collapsed(
          offset: _controllers[index - 1].text.length,
        );
      }
    }

    setState(() {});
  }

  Widget _buildOtpBox(int i) {
    final filled = _controllers[i].text.isNotEmpty;
    final focused = _focusNodes[i].hasFocus;
    final borderColor =
        filled ? const Color(0xFF33AF75) : Colors.grey.withValues(alpha: 0.35);
    final fillColor = filled ? const Color(0xFFEBF8F0) : Colors.transparent;

    return SizedBox(
      width: 60,
      height: 60,
      child: Container(
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: borderColor,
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
            color: Color(0xFF1A1A1A),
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

  void _onVerifyPressed() {
    print("Verify button pressed");
    print("OTP: $_currentOtp");

    if (!_isOtpComplete) {
      print("OTP not complete");
      return;
    }

    print("Navigating to SetNewPasswordScreen");

    NavigationService.navigateTo(Routes.setNewPasswordScreen);
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');

    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppImages.appBackground,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomAppBar(
                      title: 'Verification Code',
                      subtitle: 'Please check your email ${widget.email}. '
                          'We have sent the verification code to your email address.',
                      onBack: () {
                        NavigationService.navigateTo(
                            Routes.forgotPasswordScreen);
                      },
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (int i = 0; i < 4; i++) ...[
                          _buildOtpBox(i),
                          if (i != 3) const SizedBox(width: 12),
                        ]
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Resend code in ',
                          style: TextStyle(
                            color: Colors.grey[700],
                          ),
                        ),
                        Text(
                          '$minutes:$seconds',
                          style: const TextStyle(
                            color: Color(0xFF33AF75),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 60),
                    SizedBox(
                      width: double.infinity,
                      child: CustomElevatedBtn(
                         // onPressed: _isOtpComplete ? _onVerifyPressed : null,
                        onPressed: _onVerifyPressed,
                        btnTextName: 'Verify',
                      ),
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
