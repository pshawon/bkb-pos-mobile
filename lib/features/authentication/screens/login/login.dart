import 'package:bank_pos/common/widgets/server_error/server_error_widget.dart';
import 'package:bank_pos/features/pos/screens/widgets/home.dart';
import 'package:bank_pos/utils/constants/image_strings.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import 'package:bank_pos/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:bank_pos/viewmodels/login_view_model.dart';
import 'package:bank_pos/common/widgets/loading_overlay/loading_overlay_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userIdController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _userIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<LoginViewModel>(context);

    return GestureDetector(
      onTap: _hideKeyboard,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: LoadingOverlay(
          isLoading: viewModel.isLoading,
          child: Stack(
            children: [
              Positioned.fill(
                child: Opacity(
                  opacity: 0.2,
                  child: SvgPicture.asset('assets/svgs/homeBackground.svg', fit: BoxFit.cover),
                ),
              ),
              Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          top: POSSizes.appBarHeight + 50,
                          left: POSSizes.defaultSpace,
                          bottom: POSSizes.defaultSpace,
                          right: POSSizes.defaultSpace,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              Image(height: 150, image: AssetImage(POSImages.lightAppLogo)),
                              const SizedBox(height: POSSizes.spaceBtwSections),
                              TextFormField(
                                controller: _userIdController,
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Iconsax.direct_right),
                                  labelText: POSTexts.userID,
                                ),
                                validator: (value) => (value == null || value.isEmpty)
                                    ? 'Please enter your user ID'
                                    : null,
                              ),
                              const SizedBox(height: POSSizes.spaceBtwInputFields),
                              TextFormField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                decoration: InputDecoration(
                                  prefixIcon: const Icon(Iconsax.password_check),
                                  labelText: POSTexts.password,
                                  suffixIcon: IconButton(
                                    icon: Icon(_obscurePassword ? Iconsax.eye_slash : Iconsax.eye),
                                    onPressed: () {
                                      setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      });
                                    },
                                  ),
                                ),
                                validator: (value) => (value == null || value.isEmpty)
                                    ? 'Please enter your password'
                                    : null,
                              ),
                              const SizedBox(height: POSSizes.spaceBtwSections),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: viewModel.isLoading
                                      ? null
                                      : () async {
                                    _hideKeyboard();
                                    if (_formKey.currentState!.validate()) {
                                      final success = await viewModel.login(
                                        _userIdController.text.trim(),
                                        _passwordController.text.trim(),
                                      );
                                      if (success) {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => HomeScreen(user: viewModel.user!),
                                          ),
                                        );
                                      }
                                    }
                                  },
                                  child: Text(POSTexts.signIn),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: POSSizes.sm),
                      child: Text(
                        'By clicking "Sign in" you agree to Terms and Conditions',
                        style: TextStyle(fontSize: POSSizes.fontSizeBottom),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              if (viewModel.error != null)
                ServerErrorModal(
                  errorMessage: viewModel.error!,
                  onClose: () => viewModel.clearError(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
