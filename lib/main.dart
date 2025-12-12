import 'package:flutter/material.dart';
import 'package:spendless_app/design_system/colors/app_colors.dart';
import 'package:spendless_app/design_system/themes/app_theme.dart';
import 'package:spendless_app/design_system/type/app_typography.dart';
import 'package:spendless_app/features/auth/presentation/register_page.dart';
import 'package:spendless_app/features/auth/presentation/main_widgets/custom_select_item.dart';
import 'package:spendless_app/features/auth/presentation/main_widgets/custom_text_field.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: buildLightTheme(),
      home: const RegisterPage(),
    );
  }
}

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).extension<AppColors>()!;
//     return Scaffold(
//       body: Center(
//         child: GestureDetector(
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return RegisterPage();
//             },));
//           },
//           child: Container(
//             width: 250,
//             height: 250,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(color: colors.onError),
//             child: CustomSelect<String>(
//               label: 'Select',
//               placeholder: 'Choose option',
//               items: const [
//                 CustomSelectItem(
//                   value: 'entertainment',
//                   label: 'Entertainment',
//                   icon: Icon(Icons.movie, size: 20),
//                 ),
//                 CustomSelectItem(
//                   value: 'food',
//                   label: 'Food & Groceries',
//                   icon: Icon(Icons.restaurant, size: 20),
//                 ),
//                 CustomSelectItem(
//                   value: 'health',
//                   label: 'Health & Wellness',
//                   icon: Icon(Icons.favorite, size: 20),
//                 ),
//                 CustomSelectItem(
//                   value: 'health',
//                   label: 'Health & Wellness',
//                   icon: Icon(Icons.favorite, size: 20),
//                 ),
//                 CustomSelectItem(
//                   value: 'health',
//                   label: 'Health & Wellness',
//                   icon: Icon(Icons.favorite, size: 20),
//                 ),
//                 CustomSelectItem(
//                   value: 'health',
//                   label: 'Health & Wellness',
//                   icon: Icon(Icons.favorite, size: 20),
//                 ),
//               ],
//               selectedValue: 'entertainment',
//               onChanged: (value) {
                
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
