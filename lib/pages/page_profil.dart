import 'package:flutter/material.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //! amene le menue qui s'ouvre
      endDrawer: Drawer(
        //! ListView c'est un widget qui est comme column
        //! mais est plus optimal
        child: ListView(
          children: [
            //! l'entete du menu drawer
            const DrawerHeader(
              //! permet de specifier les couleurs
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Menu",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            //! permet d'avoir un texte un bouton
            ListTile(
              title: const Text("Accueil", style: TextStyle(color: Colors.blue)),
              trailing: const Icon(Icons.chevron_right),
              //! permet de specifier l'action du widget
              onTap: () {
                Navigator.pushNamed(context, "/accueil");
              },
            ),
            ListTile(
              title: const Text("Parametres", style: TextStyle(color: Colors.blue)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pushNamed(context, "/parametres");
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text("Profil")),
      //! utilisation de const uniquement quand les element dans le widget center
      //! ne sont pas dynamiques
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text("Page Profil")],
        ),
      ),
    );
  }
}
