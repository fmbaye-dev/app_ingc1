import 'package:app_ingc1/pages/page_accueil.dart';
import 'package:app_ingc1/pages/page_parametres.dart';
import 'package:app_ingc1/pages/page_profil.dart';
import 'package:flutter/material.dart';

void main() {
  //! pour lancer l'application
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //! titre global de l'application
      title: "Premiere application",
      //! page accueil
      home: PageAccueil(),
      //! les rouutes disponible dans notre application
      routes: {
        "/accueil": (context) => PageAccueil(),
        "/profil": (context) => PageProfil(),
        "/parametres": (context) => PageParametres(),
      },
      //! si une routes est inconnue redirection vers accueil
      onUnknownRoute: (context) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),
    );
  }
}
