import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Application TP"),
        backgroundColor: const Color.fromARGB(255, 1, 82, 4),
        //! couleur de la police
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.person),
          tooltip: "Profil",
          onPressed: () {
            print("Page profil");
            //! (pushNamed) navigation avec possibilite de revenir a la page precedante
            //! (pushReplacement) navigation avec possibilite de revenir a la page d'accueil
            Navigator.pushNamed(context, "/profil");
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            //! ce qui est affiche quand on pose le curseur sur l'icone
            tooltip: 'Recherche',
            onPressed: () {
              //! instruction pour naviguer ver la page de recherche
              print("Page de recherche ici");
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Parametres',
            onPressed: () {
              print("Page de parametre ici");
            },
          ),
        ],
      ),
      //! Le corps de la page
      body: const Center(
        //! column est un widget qui permet de prendre plusieurs enfants (children)
        child: Column(
          //! alignement selon l'axe principal
          //! pour une colonne c'est vertical et pour une ligne horizontal
          mainAxisAlignment: MainAxisAlignment.center,
          //! aligner les elements au centre
          crossAxisAlignment: CrossAxisAlignment.center,
          //! il prend le minimun d'espace possible selon l'espace occupe par les children
          mainAxisSize: MainAxisSize.min,
          children: [Text("Bienvenue !!"), Text("Ceci est la page d'accueil")],
        ),
      ),
    );
  }
}
