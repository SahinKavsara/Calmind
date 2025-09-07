import 'package:calmind/presentation/home_page/home_screen.dart';
import 'package:calmind/presentation/sign_up_page/sign_up.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/mdi.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});
  

  @override
  State<SignIn> createState() => _SignIn();
}

class _SocialCard extends StatelessWidget {
  const _SocialCard({required this.asset});

  final String asset;
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 4,
      child: SizedBox(
        width: 62.5,
        height: 48,
        child: Center(
          child: Image.asset(asset, width: 18, height: 18,),
        ),
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const GradientButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      width: 295,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          shadowColor: Colors.black,
          padding: EdgeInsets.zero,
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.indigo,
                AppTheme.indigo.withOpacity(0.73),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              text,
              style: AppTextStyles.of(context)
                  .bodyMedium
                  .copyWith(color: AppTheme.white),
            ),
          ),
        ),
      ),
    );
  }
}



class _SignIn extends State<SignIn> {
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomRight,
                    end: Alignment.topLeft,
                    colors: [
                      AppTheme.indigo.withOpacity(0.6),
                      AppTheme.lavender.withOpacity(0.6),
                      AppTheme.peach.withOpacity(0.7),
                    ],
                    stops: const [0.30, 0.40, 0.95],
                  ),
                ),
              ),
            ),
            Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 24,
                    right: 24,
                    top: kToolbarHeight+24,
                    bottom: MediaQuery.of(context).viewInsets.bottom+24,
                    ),
                  child: Container(
                    width: 343,height: 628,
                    decoration: BoxDecoration(
                    color: AppTheme.white.withOpacity(0.6),
                    borderRadius:BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(24.0),
                            child: Image.asset("assets/images/calmind 1.png"),
                          ),
                          Text("Giriş Yap",style: AppTextStyles.of(context).heading4Bold.copyWith(color: AppTheme.indigo),),
                          const SizedBox(height: 12,),
                          Text("Giriş yapmak için email ve şifreni gir",style: AppTextStyles.of(context).captionMedium.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),),
                          const SizedBox(height: 24,),
                          SizedBox(height: 46,width: 295,
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "sedatbkl7@gmail.com",
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.symmetric(horizontal: 14,vertical: 12.5),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                 enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            )),
                            const SizedBox(height: 6,),
                            Container(height: 46,width: 295,
                            child: TextField(
                              obscureText: true,
                              decoration: InputDecoration(
                                hintText: "*******",
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.symmetric(horizontal: 14,vertical: 12.5),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                                suffixIcon: Padding(
                                  padding: const EdgeInsets.only(right: 14.0),
                                  child: Iconify(Mdi.hide_outline, color: AppTheme.newBlack,size: 12,),
                                ),
                              ),


                            ),
                            ),

                            Row(
                              children: [
                                // Sol grup (Checkbox + yazı)
                                Padding(
                                  padding: const EdgeInsets.only(left: 12),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                  Checkbox(
                                    value: _rememberMe,
                                    onChanged: (v) => setState(() => _rememberMe = v ?? _rememberMe),
                                  ),
                                  Text(
                                    "Beni Hatırla",
                                    style: AppTextStyles.of(context).captionMedium.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                                  ),
                                    ],
                                  ),
                                ),
                          
                                // Ortaya Spacer: geri kalan boşluğu alır
                                const Spacer(),
                          
                                // Sağdaki text
                                Padding(
                                  padding: const EdgeInsets.only(right:24),
                                  child: Text(
                                  "Şifremi Unuttum",
                                  style: AppTextStyles.of(context).captionBold.copyWith(color: AppTheme.indigo),
                                                                ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12,),
                          GradientButton(
                            text: "Giriş Yap",
                            onPressed: () {
                              Navigator.of(context, rootNavigator: true).push(
                                MaterialPageRoute(builder: (_) => const HomeScreen()),
                              );
                            },
                            ),

                          const SizedBox(height: 24,),  
                          Text("Ya da aşağıdaki yöntemlerle giriş yap",style: AppTextStyles.of(context).captionMedium.copyWith()),
                          const SizedBox(height:12,),
                          const Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _SocialCard(asset: "assets/icons/google.png",),
                              _SocialCard(asset: "assets/icons/facebook.png"),
                              _SocialCard(asset: "assets/icons/apple.png"),
                              _SocialCard(asset: "assets/icons/phone.png"),
                              
                            ],
                          ),
                          const SizedBox(height: 12,),
                          Row(mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Hesabın yok mu?",style: AppTextStyles.of(context).body2Medium.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),),
                              const SizedBox(width: 6,),
                              TextButton(
                                onPressed: (){
                                  Navigator.push(
                                    context, 
                                    MaterialPageRoute(builder: (context)=> const SignUp() ));
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,                 // ekstra boşluk yok
                                  minimumSize: const Size(0, 0),            // min 48px’i kapat
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: const VisualDensity(       // iyice sıkıştır
                                    horizontal: -4, 
                                    vertical: -4,
                                  ),
                                ),
                              child: Text("Üye ol",style: AppTextStyles.of(context).bodyBold.copyWith(color: AppTheme.indigo),)
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
          ],
        ),
      ),
                
    );
  }
}