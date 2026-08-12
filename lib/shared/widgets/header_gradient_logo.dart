// import 'package:flutter/material.dart';
// import '../../theme/app_colors.dart';
//
// class DashboardHeader extends StatelessWidget {
//   const DashboardHeader({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
//       width: double.infinity,
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [AppColors.primary, AppColors.secondary],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//       ),
//       child: Row(
//         children: [
//           Container(
//             height: 56,
//             width: 56,
//             decoration: BoxDecoration(
//               color: AppColors.surface,
//               shape: BoxShape.circle,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 10,
//                 ),
//               ],
//             ),
//             child: const Icon(
//               Icons.business,
//               color: AppColors.primary,
//               size: 30,
//             ),
//           ),
//           const SizedBox(width: 14),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: const [
//               Text(
//                 "SEM GROUP",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 4),
//               Text(
//                 "Account Dashboard",
//                 style: TextStyle(
//                   color: Colors.white70,
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class DashboardHeader extends StatelessWidget {

  final VoidCallback onLogout;
  final VoidCallback onDelete;

  const DashboardHeader({
    super.key,
    required this.onLogout,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          /// Logo
          Container(
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.1),
                  blurRadius: 10,
                ),
              ],
            ),
            child: const Icon(
              Icons.business,
              color: AppColors.primary,
              size: 30,
            ),
          ),

          const SizedBox(width: 14),

          /// Text
          const Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Text(
                  "SEM GROUP",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "Account Dashboard",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          /// Three Dots
          PopupMenuButton<String>(

            color: Colors.white,

            icon: const Icon(
              Icons.more_vert,
              color: Colors.white,
            ),

            onSelected: (value) {

              if (value == "logout") {
                onLogout();
              }

              if (value == "delete") {
                onDelete();
              }

            },

            itemBuilder: (context) => const [

              PopupMenuItem(

                value: "logout",

                child: Row(

                  children: [

                    Icon(
                      Icons.logout,
                      color: Colors.orange,
                    ),

                    SizedBox(width: 10),

                    Text("Logout"),

                  ],

                ),

              ),

              PopupMenuItem(

                value: "delete",

                child: Row(

                  children: [

                    Icon(
                      Icons.delete_forever,
                      color: Colors.red,
                    ),

                    SizedBox(width: 10),

                    Text("Delete Account"),

                  ],

                ),

              ),

            ],

          ),

        ],
      ),
    );
  }
}