import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/core/theme/app_colors.dart';
import 'package:palma_store/core/theme/app_styles.dart';
import 'package:palma_store/core/widgets/custom_buttom.dart';
import 'package:palma_store/feature/auth/cubit/appAuth/app_auth_cubit.dart';
import 'package:palma_store/feature/auth/presentation/screens/login_screen.dart';
import 'package:palma_store/feature/home/presentation/screens/add_product.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool darkMood = false;
  bool isActive = false;
  final user = Supabase.instance.client.auth.currentUser;
  // UserModel? user;

  @override
  void initState() {
    // loadUser();
    super.initState();
  }

  // Future<void> loadUser() async {
  //   UserModel? savedUser = await CacheUserRepo.getUser();
  //   setState(() {
  //     user = savedUser;
  //   });
  // }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppAuthCubit, AppAuthState>(
      listener: (context, state) {
        if (state is AppAuthSuccess) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
            (route) => false,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.primaryoffwhite,
          // appBar: AppBar(
          //   backgroundColor: Colors.transparent,
          //   elevation: 0 ,
          //   automaticallyImplyLeading: false,
          //   iconTheme: IconThemeData(color: Color(0xffC53030)),
          //   centerTitle: true,
          //   title:
          // ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 50),

                // CircleAvatar(
                //   radius: 50,
                //   backgroundImage: AssetImage(AppImages.myProfile),
                //   backgroundColor: Colors.transparent,
                // ),
                Center(
                  child: Column(
                    children: [
                      Text(
                        (state is AppAuthSuccess)
                            ? (state.user?.userMetadata?['username'] ??
                                  "User Name")
                            : "User Name",
                        // user?.userMetadata?["username"] ?? "User Name",
                        style: TextStyle(
                          color: AppColors.primaryGreen,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        user?.userMetadata?["email"] ?? "email@gmail.com",
                        style: AppStyles.textField,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        leading: Icon(
                          Icons.shopping_bag_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text("Orders", style: AppStyles.headlineStyle),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.card_membership_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text(
                          "My Details",
                          style: AppStyles.headlineStyle,
                        ),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.location_on_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text(
                          "Delievry Address",
                          style: AppStyles.headlineStyle,
                        ),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.payment_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text(
                          "Payment Methods",
                          style: AppStyles.headlineStyle,
                        ),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.card_giftcard_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text(
                          "Promo Card",
                          style: AppStyles.headlineStyle,
                        ),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.alarm_add_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text(
                          "Notifications ",
                          style: AppStyles.headlineStyle,
                        ),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.help_outline_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text("Help ", style: AppStyles.headlineStyle),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.data_array_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text("About  ", style: AppStyles.headlineStyle),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.add_box_outlined,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text(
                          "Add Product  ",
                          style: AppStyles.headlineStyle,
                        ),
                        trailing: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddProduct(),
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.arrow_forward_ios,
                            color: AppColors.primaryGreen,
                            size: 22,
                          ),
                        ),
                      ),
                      // ListTile(
                      //   leading: Icon(
                      //     Icons.mark_unread_chat_alt_sharp,
                      //     color: Color(0xff2b5233),
                      //     size: 20,
                      //   ),
                      //   title: Text(
                      //     "Name : Islam El-Salamony ",
                      //     style: TextStyle(color: Colors.grey[900], fontSize: 18),
                      //   ),
                      // ),
                      // SizedBox(height: 5),
                      // ListTile(
                      //   leading: Icon(
                      //     Icons.email,
                      //     color: Color(0xff2b5233),
                      //     size: 20,
                      //   ),
                      //   title: Text(
                      //     "Email : islamelsalamony@gmail.com ",
                      //     style: TextStyle(color: Colors.grey[900], fontSize: 17),
                      //   ),
                      // ),
                      // SizedBox(height: 5),
                      // ListTile(
                      //   leading: Icon(
                      //     Icons.phone_android,
                      //     color: Color(0xff2b5233),
                      //     size: 20,
                      //   ),
                      //   title: Text(
                      //     "Phone No. : +20 100 255 94 69 ",
                      //     style: TextStyle(color: Colors.grey[900], fontSize: 18),
                      //   ),
                      // ),
                      ListTile(
                        leading: Icon(
                          Icons.nights_stay,
                          color: AppColors.primaryGreen,
                          size: 28,
                        ),
                        title: Text(
                          "Dark Mood",
                          style: AppStyles.headlineStyle,
                        ),
                        trailing: Switch(
                          value: darkMood,
                          activeThumbColor: AppColors.primaryGreen,
                          onChanged: (open) {
                            setState(() {
                              darkMood = open;
                            });
                          },
                        ),
                      ),
                      SizedBox(height: 25),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30.0),
                        child: state is AppAuthLoading
                            ? Center(child: CircularProgressIndicator())
                            : CustomButton(
                                onPressed: () {
                                  BlocProvider.of<AppAuthCubit>(
                                    context,
                                  ).logout();
                                },
                                text: "Log Out",
                                radius: 30,
                                color: AppColors.primaryoffwhite,
                                style: AppStyles.textButtonGreen,
                              ),
                      ),
                      //   leading: Icon(
                      //     Icons.login,
                      //     color: Color(0xff2b5233),
                      //     size: 35,
                      //   ),
                      //   onTap: () {
                      //     CacheUserRepo.logout();
                      //     Navigator.of(context).pushReplacement(
                      //       MaterialPageRoute(builder: (context) => LoginScreen()),
                      //     );
                      //   },
                      //   title: Text(
                      //     "Log Out",
                      //     style: TextStyle(color: Colors.grey[900], fontSize: 25),
                      //   ),
                      //   trailing: IconButton(
                      //     onPressed: () {},
                      //     icon: Icon(
                      //       Icons.arrow_forward,
                      //       color: Color(0xff2b5233),
                      //       size: 30,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
