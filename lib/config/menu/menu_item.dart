
import 'package:flutter/material.dart';


class MenuItem {
  final String title;
  final String subtittle;
  final String link;
  final IconData icon;

  MenuItem({
    required this.title, 
    required this.subtittle, 
    required this.link, 
    required this.icon
    });
}

List<MenuItem> appMenuItems = [
  MenuItem(
    title: 'Botones', 
    subtittle: 'varios botones', 
    link: '/buttons', 
    icon: Icons.smart_button_outlined
    ),

    MenuItem(
      title: 'Targetas', 
      subtittle: 'un contenedor estilizado', 
      link: '/cards', 
      icon: Icons.credit_card
      ),

    MenuItem(
      title: 'Datos', 
      subtittle: 'todos sobre Datos', 
      link: '/data', 
      icon: Icons.data_object_outlined
      ),
    MenuItem(
      title: 'progressIndicators', 
      subtittle: 'generales y controlados', 
      link: '/progress', 
      icon: Icons.refresh_rounded
      ),
    MenuItem(
      title: 'snackbars y dialogos', 
      subtittle: 'indicadores en patalla', 
      link: '/snackbars', 
      icon: Icons.info_outline
      ),
    MenuItem(
      title: 'animated', 
      subtittle: 'animaciones con click', 
      link: '/animated', 
      icon: Icons.animation
      ),
    MenuItem(
      title: 'controls', 
      subtittle: 'controles de app', 
      link: '/uicontrols', 
      icon: Icons.control_point_duplicate
      ),
    MenuItem(
      title: 'tutorial', 
      subtittle: 'tutorial de la app', 
      link: '/apptutorial', 
      icon: Icons.video_collection
      ),
    MenuItem(
      title: 'scroll infinito', 
      subtittle: 'aprender mas sobre scroll', 
      link: '/infinitescroll', 
      icon: Icons.downhill_skiing_outlined
      ),
];