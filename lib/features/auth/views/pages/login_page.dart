import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/theme/app_pallette.dart';
import 'package:frontend/core/utils.dart';
import 'package:frontend/core/widgets/loader.dart';
import 'package:frontend/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:frontend/features/auth/views/pages/signup_page.dart';
import 'package:frontend/features/auth/views/widgets/auth_gradient_button.dart';
import 'package:frontend/core/widgets/custom_field.dart';
import 'package:frontend/features/home/view/pages/homepage.dart';


class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
   
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(
      authViewmodelProvider.select((val) => val?.isLoading == true),
    );

ref.listen(
      authViewmodelProvider,
      (_, next) {
        next?.when(
          data: (data) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const HomePage(),
              ),
              (_) => false,
            );
          },
          error: (error, st) {
            showSnackBar(context, error.toString());
          },
          loading: () {},
        );
      },
    );
    return Scaffold(
      // appBar: AppBar(),
      resizeToAvoidBottomInset: true,
      
      body: isLoading? const Loader(text: 'Press Back to get Logged In',) : Padding(
        padding: const EdgeInsets.all(15.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Login In.',
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),

              CustomField(hintText: 'Email', controller: emailController),
              SizedBox(height: 15),
              CustomField(
                hintText: 'Password',
                controller: passwordController,
                isObsecureText: true,
              ),
              SizedBox(height: 30),
              AuthGradientButton(
                buttonText: 'Log in',
                onTap: () async {
                  if (formKey.currentState!.validate()) {
                    await ref
                        .read(authViewmodelProvider.notifier)
                        .logInUser(
                          email: emailController.text,
                          password: passwordController.text,
                        );
                  }else {
                          showSnackBar(context, 'Missing fields!');
                        }
                },
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignupPage()),
                  );
                },
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                      TextSpan(
                        text: 'sign Up',
                        style: TextStyle(
                          color: Pallete.gradient2,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
