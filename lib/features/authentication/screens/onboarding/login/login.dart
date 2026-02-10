import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/common/styles/spacing_styles.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Logo,Title and Sub-Title
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image(
                  height: 150,
                  image: AssetImage(dark ? TImages.lightAppLogo : TImages.darkAppLogo),
                ),
                Text(TTexts.tLoginTitle, style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: TSizes.sm),
                Text(TTexts.tLoginSubTitle, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),


            /// Form
            Form(child: Padding(
              padding: const EdgeInsets.symmetric(vertical: TSizes.spaceBtwSections),
              child: Column(
                children: [
                  /// Email
                  TextFormField(
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Iconsax.direct_right),
                      labelText: TTexts.email,
                    ),
                  ),
                  const SizedBox(height: TSizes.spaceBtwInputFields),

                  ///Password
                  TextFormField(decoration: const InputDecoration(prefixIcon: Icon(Iconsax.password_check), labelText: TTexts.password, suffixIcon: Icon(Iconsax.eye_slash)),
                  ),
                  const SizedBox(height: TSizes.spaceBtwInputFields / 2),

                  /// Remeber ME & Forgot Password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(value: true, onChanged: (value){}),
                          const Text(TTexts.tRememberMe),
                        ],
                      ),
                      /// Forgot Password
                      TextButton(onPressed: () {}, child: const Text(TTexts.tForgetPassword)),
                    ],
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections),

                  /// Sign In Button
                  SizedBox(width: double.infinity,child: ElevatedButton(onPressed: () {}, child: Text(TTexts.tSignIn))),
                  const SizedBox(height: TSizes.spaceBtwItems,),

                  /// Create Account Button
                  SizedBox(width: double.infinity,child: OutlinedButton(onPressed: () {}, child: Text(TTexts.tCreateAccount))),
                ],
              ),
            ),
            ),

            /// Divider
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(child: Divider(color: dark ? TColors.darkGrey: TColors.grey, thickness: 0.5,indent: 60, endIndent: 5,)),
                Text(TTexts.tSignInWith.capitalize!, style: Theme.of(context).textTheme. labelMedium),
                Flexible(child: Divider(color: dark ? TColors.darkGrey: TColors.grey, thickness: 0.5,indent: 5, endIndent: 60,))
              ],
            ),
            ///Footer
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(border: Border.all(color: TColors.grey)),
                )
              ],

            )
          ],
        )
       ),
    );
  }
}


