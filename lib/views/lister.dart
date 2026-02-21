import 'package:expose2026/core/service/app_sevice.dart';
import 'package:flutter/material.dart';

class Lister extends StatefulWidget {
  const Lister({super.key});

  @override
  State<Lister> createState() => _ListerState();
}

class _ListerState extends State<Lister> {
  final List<Map<String, dynamic>> _tabUser = [];
  String error = '';
  bool estEnchargement = false;

  @override
  void initState() {
    super.initState();
    chargement();
  }

  Future<void> chargement() async {
    setState(() => estEnchargement = true);

    try {
      final dbe = await AppSevice.listUser();
      _tabUser.clear();
      _tabUser.addAll(dbe);
      print("voila la liste : $_tabUser");
    } catch (e) {
      print("Erreur lors du chargement des utilisateurs");
      setState(() => error = e.toString());
    } finally {
      setState(() => estEnchargement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Center(child: Text("Lister Personne")),
      ),
      body: estEnchargement
          ? Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(child: Text("erreur $error"))
              : RefreshIndicator(
                  onRefresh: chargement,
                  child: ListView.builder(
                    physics: AlwaysScrollableScrollPhysics(),
                    itemCount: _tabUser.length,
                    itemBuilder: (context, i) {
                      final imageId = (_tabUser[i]['id']%70)+1;
                      return Card(
                        child: ListTile(
                          isThreeLine: true,
                          leading: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.red, width: 2),
                            ),
                            child: CircleAvatar(
                              radius: 25,
                              backgroundImage: NetworkImage(
                                "https://i.pravatar.cc/150?img=$imageId",
                              ),
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${_tabUser[i]['adresse']}"),
                              Text("${_tabUser[i]['adresseIP']}"),
                              Text("${_tabUser[i]['numeroTelephone']}"),
                              Text("${_tabUser[i]['dateVisiteSiteWeb']}"),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}