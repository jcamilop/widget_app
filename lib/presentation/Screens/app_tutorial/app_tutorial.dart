import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title, this.caption, this.imageUrl);
}

final slide = <SlideInfo>[
  SlideInfo(
    'Busca que se te antoja',
    'Ut consectetur exercitation proident velit aute esse minim officia.',
    'assets/images/1.png',
  ),
  SlideInfo(
    'Llegada rapida',
    'Anim consequat nisi nisi laboris reprehenderit commodo do consectetur deserunt eu sint nisi aute.',
    'assets/images/2.png',
  ),
  SlideInfo(
    'Disfruta la comida',
    'Ad reprehenderit sint incididunt labore velit labore exercitation pariatur enim nisi et consequat esse cupidatat.',
    'assets/images/3.png',
  ),
];

class AppTutorial extends StatefulWidget {
  static const name = 'App Tutorial Screen';

  const AppTutorial({super.key});

  @override
  State<AppTutorial> createState() => _AppTutorialState();
}

class _AppTutorialState extends State<AppTutorial> {

  final PageController pageController = PageController();

  int currentPage = 0;

  @override
  void initState() {
    super.initState();

    pageController.addListener(() {

      final page = pageController.page ?? 0;

      setState(() {
        currentPage = page.round();
      });

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView(
            controller: pageController,
            physics: BouncingScrollPhysics(),

            children: slide.map(
              (slidedata) => _Slide(
                title: slidedata.title,
                caption: slidedata.caption,
                imageUrl: slidedata.imageUrl,
              ),
            ).toList(),
          ),

          Positioned(
            top: 50,
            right: 20,

            child: TextButton(
              onPressed: () {
                context.pop();
              },

              child: Text('Salir'),
            ),
          ),

          Positioned(
            bottom: 30,
            left: 30,

            child: Text(
              'Página ${currentPage + 1} de ${slide.length}',
              style: TextStyle(fontSize: 18),
            ),
          ),

          if (currentPage == slide.length - 1)

            Positioned(
              bottom: 30,
              right: 30,

              child: FilledButton(
                onPressed: () {
                  context.pop();
                },

                child: Text('Terminado'),
              ),
            ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {

  final String title;
  final String caption;
  final String imageUrl;

  const _Slide({
    required this.title,
    required this.caption,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),

      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image(
              image: AssetImage(imageUrl),
            ),

            SizedBox(height: 20),

            Text(title),

            SizedBox(height: 10),

            Text(caption),
          ],
        ),
      ),
    );
  }
}