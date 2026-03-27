import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_state.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/index_container.dart';
import 'package:astro_wiki/components/profile_component.dart';
import 'package:astro_wiki/data/model/usuario_detail_response.dart';
import 'package:astro_wiki/views/profile_view.dart';
import 'package:flutter/material.dart';

class ClassificationItem extends StatelessWidget {
  const ClassificationItem({
    super.key,
    required this.user,
    required this.index,
  });

  final UsuarioDetailResponse user;
  final int index;

  Color getRankColor() {
    if (index == 0) return const Color(0xFFFFC310);     // oro
    if (index == 1) return const Color(0xFF9E9E9E);      // plata
    if (index == 2) return const Color(0xFF795548);     // bronce
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    
    String name = user.nombreUsuario;
    String avatar = user.avatar;
    Color color = Color(int.parse(user.color));
    String background = user.fondo;
    int experience = user.experiencia;

    AppState state = AppState(avatar: avatar, color: color, background: background, experience: experience);

    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: AppColors.backgroundComponent,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
    
                    /// 👤 INFO USUARIO
                    ProfileComponent(state: state),
    
                    const SizedBox(height: 16),
    
                    /// 📊 EXPERIENCIA
                    Text('$experience XP', style: TextStyles.light),
    
                    const Divider(),
    
                    /// 🔘 BOTÓN PERFIL
                    ListTile(
                      leading: const Icon(Icons.account_circle),
                      title: Text('Ver perfil', style: TextStyles.light),
                      onTap: () {
                        Navigator.pop(context); // cerrar modal
    
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProfileView(user: user),
                          ),
                        );
                      },
                    ),
    
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: getRankColor(),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0x6EFFFFFF),
              borderRadius: BorderRadius.circular(20)
            ),
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IndexContainer(index: (index + 1).toString()),
                ProfileComponent(state: state, readOnly: true,),
                Text(name, style: TextStyles.light,),
                Text('$experience XP', style: TextStyles.light,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}