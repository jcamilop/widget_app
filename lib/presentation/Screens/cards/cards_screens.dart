import 'package:flutter/material.dart';

const cards = <Map<String,dynamic>>[
  {'elevation': 0.0, 'label':'Elevation 0'},
  {'elevation': 1.0, 'label':'Elevation 1'},
  {'elevation': 2.0, 'label':'Elevation 2'},
  {'elevation': 3.0, 'label':'Elevation 3'},
  {'elevation': 4.0, 'label':'Elevation 4'}
];

class CardsScreens extends StatelessWidget {

    static const name = 'Cards_Screens';

  const CardsScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cards screens')),
        body: _CardsView(),
      );
}
}
class _CardsView extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
      
          ...cards.map(
            (card) => _CardType1(label: card['label'], elevation: card['elevation'],),
          ),

          ...cards.map(
            (card) => _CardType2(label: card['label'], elevation: card['elevation'],),
          ),

          ...cards.map(
            (card) => _CardType3(label: card['label'], elevation: card['elevation'],),
          ),
          ...cards.map(
            (card) => _CardType4(label: card['label'], elevation: card['elevation'],),
          ),
          SizedBox(height: 20,)
        ],
      ),
    );
  }
}

class _CardType1 extends StatelessWidget {
  
  final String label;
  final double elevation;

  const _CardType1({ 
    required this.label, 
    required this.elevation});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      child: Padding(padding: EdgeInsets.fromLTRB(10, 5, 10, 10),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: (){}, 
              icon:Icon(Icons.more_vert_rounded)
              )
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(label)
            )
          ],
        ),
      )
    );
  }
}


class _CardType2 extends StatelessWidget {
  
  final String label;
  final double elevation;

  const _CardType2({ 
    required this.label, 
    required this.elevation});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Card(
      shape: BeveledRectangleBorder(
        side: BorderSide(
          color: colors.outline
        ),
        borderRadius: BorderRadiusGeometry.all(Radius.circular(12))
      ),
      elevation: elevation,
      child: Padding(padding: EdgeInsets.fromLTRB(10, 5, 10, 10),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: (){}, 
              icon:Icon(Icons.more_vert_rounded)
              )
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text('$label - outline')
            )
          ],
        ),
      )
    );
  }
}


class _CardType3 extends StatelessWidget {
  
  final String label;
  final double elevation;

  const _CardType3({ 
    required this.label, 
    required this.elevation});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.primary,
      elevation: elevation,
      child: Padding(padding: EdgeInsets.fromLTRB(10, 5, 10, 10),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: (){}, 
              icon:Icon(Icons.more_vert_rounded)
              )
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text('$label -filled')
            )
          ],
        ),
      )
    );
  }
}


class _CardType4 extends StatelessWidget {
  
  final String label;
  final double elevation;

  const _CardType4({ 
    required this.label, 
    required this.elevation});

  @override
  Widget build(BuildContext context) {

    return Card(
      clipBehavior: Clip.hardEdge,
      elevation: elevation,
      child: Stack(
        children: [
          Image.network('https://picsum.photos/id/${ elevation.toInt() }/600/350',
          height: 350,
          fit:BoxFit.cover,
          ),
          
          Align(
            alignment: Alignment.bottomRight,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20)),
                color: Colors.white
              ),
              child: IconButton(onPressed: () {  },
              icon: Icon(Icons.more_vert_rounded))
            )
          )
        ],
      )
    );
  }
}

