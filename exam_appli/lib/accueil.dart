import 'package:flutter/material.dart';
import 'etudiant.dart';

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  List<Etudiant> listeEtudiants = [
    Etudiant("9503569", "Danioko", "Hamady", "3II", 15.5),
    Etudiant("9503535", "Doumbia", "Oumar", "3II", 18.5),
    Etudiant("9503474 ", "Bouaré", "Allassane", "3II", 9.5),
    Etudiant("9503317", "Soumaré", "Ali", "3II", 10.5),
  ];

  var afficherListe = true;
  int? indexModification;

  TextEditingController matricule = TextEditingController();
  TextEditingController nom = TextEditingController();
  TextEditingController prenom = TextEditingController();
  TextEditingController classe = TextEditingController();
  TextEditingController note = TextEditingController();

  void viderChamps() {
    matricule.clear();
    nom.clear();
    prenom.clear();
    classe.clear();
    note.clear();
  }

  void remplirChamps(Etudiant e) {
    matricule.text = e.matricule;
    nom.text = e.nom;
    prenom.text = e.prenom;
    classe.text = e.classe;
    note.text = e.noteFinale.toString();
  }

  //  Ceci est ma partie algorithme

  double calculerMoyenne() {
    double somme = 0;
    for (int i = 0; i < listeEtudiants.length; i++) {
      somme = somme + listeEtudiants[i].noteFinale;
    }
    double moyenne = somme / listeEtudiants.length;
    return moyenne;
  }

  Etudiant trouverMeilleureNote() {
    Etudiant meilleur = listeEtudiants[0];
    for (int i = 1; i < listeEtudiants.length; i++) {
      if (listeEtudiants[i].noteFinale > meilleur.noteFinale) {
        meilleur = listeEtudiants[i];
      }
    }
    return meilleur;
  }

  Etudiant trouverPlusFaibleNote() {
    Etudiant plusFaible = listeEtudiants[0];
    for (int i = 1; i < listeEtudiants.length; i++) {
      if (listeEtudiants[i].noteFinale < plusFaible.noteFinale) {
        plusFaible = listeEtudiants[i];
      }
    }
    return plusFaible;
  }

  int compterAdmis() {
    int c = 0;
    for (int i = 0; i < listeEtudiants.length; i++) {
      if (listeEtudiants[i].noteFinale >= 10) {
        c = c + 1;
      }
    }
    return c;
  }

  int compterAjournes() {
    int c = 0;
    for (int i = 0; i < listeEtudiants.length; i++) {
      if (listeEtudiants[i].noteFinale < 10) {
        c = c + 1;
      }
    }
    return c;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gestion des Étudiants"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () {
              afficherListe = true;
              setState(() {});
            },
            icon: Icon(Icons.list),
          ),
          IconButton(
            onPressed: () {
              afficherListe = false;
              indexModification = null;
              viderChamps();
              setState(() {});
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: afficherListe ? buildListe() : buildFormulaire(),
      bottomNavigationBar: buildBoutonsAlgo(),
      backgroundColor: Colors.white,
    );
  }

  Widget buildBoutonsAlgo() {
    return Container(
      color: Colors.grey[200],
      padding: EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed: () {
              if (listeEtudiants.isEmpty) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Aucun étudiant")));
              } else {
                double moyenne = calculerMoyenne();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Moyenne : $moyenne /20")),
                );
              }
            },
            child: Text("Moyenne"),
          ),
          ElevatedButton(
            onPressed: () {
              if (listeEtudiants.isEmpty) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Aucun étudiant")));
              } else {
                Etudiant e = trouverMeilleureNote();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Meilleur : ${e.prenom} ${e.nom} avec ${e.noteFinale}/20",
                    ),
                  ),
                );
              }
            },
            child: Text("Meilleur"),
          ),
          ElevatedButton(
            onPressed: () {
              if (listeEtudiants.isEmpty) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Aucun étudiant")));
              } else {
                Etudiant e = trouverPlusFaibleNote();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Plus faible : ${e.prenom} ${e.nom} avec ${e.noteFinale}/20",
                    ),
                  ),
                );
              }
            },
            child: Text("Plus faible"),
          ),
        ],
      ),
    );
  }

  Widget buildFormulaire() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              indexModification == null
                  ? "AJOUTER UN ÉTUDIANT"
                  : "MODIFIER UN ÉTUDIANT",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            TextField(
              controller: matricule,
              decoration: InputDecoration(
                label: Text("Matricule"),
                hintText: "entrer le matricule",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: nom,
              decoration: InputDecoration(
                label: Text("Nom"),
                hintText: "entrer le nom",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: prenom,
              decoration: InputDecoration(
                label: Text("Prénom"),
                hintText: "entrer le prénom",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: classe,
              decoration: InputDecoration(
                label: Text("Classe"),
                hintText: "entrer la classe",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: note,
              decoration: InputDecoration(
                label: Text("Note finale (sur 20)"),
                hintText: "entrer la note",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (matricule.text.isEmpty ||
                    nom.text.isEmpty ||
                    prenom.text.isEmpty ||
                    classe.text.isEmpty ||
                    note.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Veuillez remplir tous les champs")),
                  );
                } else {
                  if (indexModification == null) {
                    Etudiant e = Etudiant(
                      matricule.text,
                      nom.text,
                      prenom.text,
                      classe.text,
                      double.parse(note.text),
                    );
                    listeEtudiants.add(e);
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Étudiant ajouté")));
                  } else {
                    listeEtudiants[indexModification!].matricule =
                        matricule.text;
                    listeEtudiants[indexModification!].nom = nom.text;
                    listeEtudiants[indexModification!].prenom = prenom.text;
                    listeEtudiants[indexModification!].classe = classe.text;
                    listeEtudiants[indexModification!].noteFinale =
                        double.parse(note.text);
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Étudiant modifié")));
                  }
                  viderChamps();
                  afficherListe = true;
                  indexModification = null;
                  setState(() {});
                }
              },
              child: Text(
                indexModification == null ? "Enregistrer" : "Modifier",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildListe() {
    if (listeEtudiants.isEmpty) {
      return Center(child: Text("Aucun étudiant"));
    }
    return ListView.builder(
      itemCount: listeEtudiants.length,
      itemBuilder: (context, index) {
        Etudiant e = listeEtudiants[index];
        String statut;
        if (e.noteFinale >= 10) {
          statut = "Admis";
        } else {
          statut = "Ajourné";
        }
        return Card(
          elevation: 5,
          margin: EdgeInsets.all(8),
          color: e.noteFinale >= 10 ? Colors.green[300] : Colors.red[300],
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(e.noteFinale.toString()),
            ),
            title: Text("${e.prenom} ${e.nom}"),
            subtitle: Text(
              "Matricule: ${e.matricule}\nClasse: ${e.classe}\nStatut: $statut",
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    indexModification = index;
                    remplirChamps(e);
                    afficherListe = false;
                    setState(() {});
                  },
                  icon: Icon(Icons.edit, color: Colors.blue),
                ),
                IconButton(
                  onPressed: () {
                    listeEtudiants.removeAt(index);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Étudiant supprimé")),
                    );
                    setState(() {});
                  },
                  icon: Icon(Icons.delete, color: Colors.black),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
