import 'package:first_app/app/router/routes.dart';
import 'package:first_app/app/ui_kit/app_assets.dart';
import 'package:first_app/app/ui_kit/app_text_styles.dart';
import 'package:first_app/app/widgets/app_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ProfileUserCard extends StatelessWidget {
  const ProfileUserCard({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push(Routes.personalData),
      child: AppCard(
        radius: 22,
        child: Row(
          children: [
            const _Avatar(),
            const SizedBox(width: 16),
            Expanded(child: Text(name, style: AppTextStyles.menuItem)),
             SvgPicture.asset(
              AppAssets.arrowOpen,
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar();
  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      radius: 27.5,
      backgroundColor: Color(0xFFEFEFEF),
      child: Icon(Icons.person_rounded, size: 32, color: Colors.white),
    );
  }
}
