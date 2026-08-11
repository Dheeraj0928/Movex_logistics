import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme.dart';
import '../widgets/primary_button.dart';

class CreatePasswordScreen extends StatefulWidget {
  const CreatePasswordScreen({super.key});

  @override
  State<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends State<CreatePasswordScreen> {
  final List<TextEditingController> _createPinControllers =
      List.generate(5, (_) => TextEditingController());
  final List<TextEditingController> _confirmPinControllers =
      List.generate(5, (_) => TextEditingController());
  final List<FocusNode> _createPinFocusNodes =
      List.generate(5, (_) => FocusNode());
  final List<FocusNode> _confirmPinFocusNodes =
      List.generate(5, (_) => FocusNode());
  bool _isInvalidPin = false;

  void _handlePinChange(int index, String value, bool isCreate) {
    if (value.isNotEmpty && index < 4) {
      if (isCreate) {
        _createPinFocusNodes[index + 1].requestFocus();
      } else {
        _confirmPinFocusNodes[index + 1].requestFocus();
      }
    }
    _validatePins();
  }

  void _validatePins() {
    final createPin = _createPinControllers.map((c) => c.text).join();
    final confirmPin = _confirmPinControllers.map((c) => c.text).join();
    
    if (createPin.length == 5 && confirmPin.length == 5) {
      setState(() {
        _isInvalidPin = createPin != confirmPin;
      });
    } else {
      setState(() {
        _isInvalidPin = false;
      });
    }
  }

  void _handleSubmit() {
    final createPin = _createPinControllers.map((c) => c.text).join();
    final confirmPin = _confirmPinControllers.map((c) => c.text).join();
    
    if (createPin.length == 5 && confirmPin.length == 5 && createPin == confirmPin) {
      Navigator.pushNamed(context, '/profile-setup');
    } else {
      setState(() {
        _isInvalidPin = true;
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _createPinControllers) {
      controller.dispose();
    }
    for (var controller in _confirmPinControllers) {
      controller.dispose();
    }
    for (var node in _createPinFocusNodes) {
      node.dispose();
    }
    for (var node in _confirmPinFocusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Logo
              Image.asset(
                'assets/logo.png',
                height: 80,
                errorBuilder: (context, error, stackTrace) {
                  return const Column(
                    children: [
                      Text(
                        'BhartmoveX',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryYellow,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'LOGISTICS',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppTheme.primaryYellow,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 40),
              // Title
              const Text(
                'Create New Password',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryYellow,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Set your new password so you can Log In and access Resolve',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Create New Pin Section
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Create New Pin',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppTheme.red,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(5, (index) {
                  return SizedBox(
                    width: 50,
                    height: 60,
                    child: TextField(
                      controller: _createPinControllers[index],
                      focusNode: _createPinFocusNodes[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: AppTheme.darkCard,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppTheme.red,
                            width: 2,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppTheme.red,
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppTheme.red,
                            width: 2,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        _handlePinChange(index, value, true);
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),
              // Confirm Pin Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Confirm Pin',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppTheme.red,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (_isInvalidPin)
                    const Text(
                      'Invalid Pin',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.red,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(5, (index) {
                  return SizedBox(
                    width: 50,
                    height: 60,
                    child: TextField(
                      controller: _confirmPinControllers[index],
                      focusNode: _confirmPinFocusNodes[index],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      style: const TextStyle(
                        color: AppTheme.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: AppTheme.darkCard,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: _isInvalidPin ? AppTheme.red : AppTheme.red,
                            width: 2,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppTheme.red,
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: AppTheme.red,
                            width: 2,
                          ),
                        ),
                      ),
                      onChanged: (value) {
                        _handlePinChange(index, value, false);
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                    ),
                  );
                }),
              ),
              const SizedBox(height: 40),
              // Submit Button
              PrimaryButton(
                text: 'Submit',
                onPressed: _handleSubmit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

