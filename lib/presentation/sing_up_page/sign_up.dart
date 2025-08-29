import 'package:calmind/presentation/sign_in_page/sign_in.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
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



// Her alanda kullan: ad, soyad, email, telefon, doğum tarihi...
Widget buildAppTextField(
  BuildContext context, {
  String? hint,
  TextEditingController? controller,
  TextInputType keyboardType = TextInputType.text,
  List<TextInputFormatter>? inputFormatters,
  bool readOnly = false,
  VoidCallback? onTap,
  Widget? prefixIcon,
  Widget? suffixIcon,
  double width = 295,
  double height = 46,
}) {
  return SizedBox(
    width: width,
    height: height,
    child: TextField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    ),
  );
}



class _SignUpState extends State<SignUp> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
      icon: const Icon(Icons.arrow_back, color: Colors.black),
      onPressed: () {
        Navigator.pop(context); // önceki sayfaya döner
      },
    ),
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
                      AppTheme.peach.withOpacity(0.6),
                      AppTheme.lavender.withOpacity(0.6),
                      AppTheme.indigo.withOpacity(0.7),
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
                    width: 343,height: 562,
                    decoration: BoxDecoration(
                    color: AppTheme.white.withOpacity(0.6),
                    borderRadius:BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 24,bottom: 12),
                            child: Text("Üye Olun!",style: AppTextStyles.of(context).heading4Bold.copyWith(color: AppTheme.indigo),),
                          ),
                          
                          
                          Text("Devam etmek için bir hesap oluşturun!",style: AppTextStyles.of(context).captionMedium.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),),
                          const SizedBox(height: 24,),
                          buildAppTextField(context,hint: "Sedat"),
                          const SizedBox(height: 6,),
                          buildAppTextField(context, hint: "Bakla"),
                          const SizedBox(height: 6,),
                          buildAppTextField(context, hint: "sedatbkl7@gmail.com"),
                          const SizedBox(height: 6,),
                          buildAppTextField(
                            context,
                            hint: "Doğum Tarihi",
                            readOnly: true,
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: DateTime(2000, 1, 1),
                                firstDate: DateTime(1900),
                                lastDate: DateTime.now(),
                                );
                                print(picked); // seçilen tarihi al
                              },
                              suffixIcon: const Icon(Icons.calendar_today, size: 18, color: Colors.grey),
                            ),
                            const SizedBox(height: 6,),
                            buildAppTextField(
                              context,
                              hint: "Telefon",
                              keyboardType: TextInputType.phone,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            ),
                            const SizedBox(height: 6,),
                            SizedBox(height: 46,width: 295,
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
                                suffixIcon: Icon(Icons.visibility_off, color: Colors.grey), // sağda göz kapalı ikonu
                              ),
                            )),

                          const SizedBox(height: 24,),
                          const GradientButton(text: "Üye Ol"),
                          const SizedBox(height: 24,),

                          Row(mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Zaten hesabınız var mı?",style: AppTextStyles.of(context).bodyMedium.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),),
                              const SizedBox(width: 6,),
                              TextButton(
                                onPressed: (){
                                  Navigator.push(
                                    context, 
                                    MaterialPageRoute(builder: (context)=> const SignIn() ));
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
                                child: Text("Giriş Yapın",style: AppTextStyles.of(context).bodyBold.copyWith(color: AppTheme.indigo),)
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