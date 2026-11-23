import 'package:flutter/material.dart';
import '../../objbox/models/Anagrafica.dart';
import '../../objbox/models/ClasseCliente.dart';
import '../../main.dart';
import '../../objbox/models/CriteriRicercaAnagrafica.dart';

import '../../constants.dart';
import 'lista_anagrafiche_ricerca.dart';


class CriteriRicercaAnagraficaEditor extends StatefulWidget {
  final String title = 'Criteri ricerca immobile';
  final CriteriRicercaAnagrafica criteri = CriteriRicercaAnagrafica();
  CriteriRicercaAnagraficaEditor({super.key});

  @override
  State<CriteriRicercaAnagraficaEditor> createState() => _CriteriRicercaAnagraficaEditorState();
}

class _CriteriRicercaAnagraficaEditorState extends State<CriteriRicercaAnagraficaEditor> {

  List<ClasseCliente> classeCliente = [];

  final _formKey = GlobalKey<FormState>();

  _CriteriRicercaAnagraficaEditorState(){
    classeCliente = objectbox.classeClienteBox.getAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          // Here we take the value from the MyHomePage object that was created by
          // the App.build method, and use it to set our appbar title.
          title: Row(
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    textStyle: const TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(
                        builder: (context) => const MyHomePage(title: 'Winkhouse $versione',)
                    ),  (r){
                      return false;
                    });
                  },
                  child: const Image(image: AssetImage("assets/images/wink75.png")),
                ),
                const SizedBox(width: 4),
                Text(widget.title)]
          ),
        ),
        body: Align(
          alignment: Alignment.topCenter,
          // Center is a layout widget. It takes a single child and positions it
          // in the middle of the parent.
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
                child:Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                    Card(
                      elevation: 4, // Ombra della card
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child:Padding(
                          padding: EdgeInsets.all(16.0), // Padding interno alla Card
                          child:Column(children: [Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: <Widget>[
                              Expanded(
                                // optional flex property if flex is 1 because the default flex is 1
                                flex: 1,
                                child: TextFormField(
                                  decoration:const InputDecoration(
                                      labelText: "Provincia"
                                  ),
                                  onChanged: (text) {
                                    widget.criteri.provincia = text;
                                  },
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Expanded(
                                flex: 1,
                                child: TextFormField(
                                  decoration:const InputDecoration(
                                      labelText: "Cap"
                                  ),
                                  onChanged: (text) {
                                    widget.criteri.cap = text;
                                  },
                                ),
                              ),
                            ],
                        )]))),
                      Card(
                        elevation: 4, // Ombra della card
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child:Padding(
                            padding: EdgeInsets.all(16.0), // Padding interno alla Card
                            child:Column(children: [
                                    TextFormField(
                                      decoration:const InputDecoration(
                                          labelText: "Città"
                                      ),
                                      onChanged: (text) {
                                        widget.criteri.citta = text;
                                      },
                                    ),
                                    TextFormField(
                                      decoration:const InputDecoration(
                                          labelText: "Indirizzo"
                                      ),
                                      onChanged: (text) {
                                        widget.criteri.indirizzo = text;
                                      },
                                    )]))),
                      Card(
                          elevation: 4, // Ombra della card
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child:Padding(
                              padding: EdgeInsets.all(16.0), // Padding interno alla Card
                              child:Column(children: [
                                    TextFormField(
                                      decoration:const InputDecoration(
                                          labelText: "Nome"
                                      ),
                                      onChanged: (text) {
                                        widget.criteri.nome = text;
                                      },
                                    ),
                                    TextFormField(
                                      decoration:const InputDecoration(
                                          labelText: "Cognome"
                                      ),
                                      onChanged: (text) {
                                        widget.criteri.cognome = text;
                                      },
                                    ),
                                    TextFormField(
                                      decoration:const InputDecoration(
                                          labelText: "Ragione sociale"
                                      ),
                                      onChanged: (text) {
                                        widget.criteri.ragioneSociale = text;
                                      },
                                    ),
                                    TextFormField(
                                      decoration:const InputDecoration(
                                          labelText: "Codice fiscale"
                                      ),
                                      onChanged: (text) {
                                        widget.criteri.codiceFiscale = text;
                                      },
                                    )]))),
                      Card(
                          elevation: 4, // Ombra della card
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child:Padding(
                              padding: EdgeInsets.all(16.0), // Padding interno alla Card
                              child:Column(children: [

                                DropdownButton<ClasseCliente>(
                                  isExpanded: true,
                                  hint: const Text('Classe cliente'),
                                  onChanged: (ClasseCliente? newValue) {
                                    setState(() {
                                      widget.criteri.classeCliente = newValue;
                                    });
                                  },
                                  items: classeCliente.map((ClasseCliente classeCliente) {
                                    return DropdownMenuItem<ClasseCliente>(
                                      value: classeCliente,
                                      child: Text(
                                        classeCliente.descrizione??"",
                                        style: const TextStyle(color: Colors.black),
                                      ),
                                    );
                                  }).toList(),
                                ),
                            ])
                        )
                      )
                    ])))),
/*
            ),
          ),
        ),
*/
        floatingActionButton: FloatingActionButton(
          heroTag: "Cerca",
          onPressed: () async {
            if ((widget.criteri.provincia.trim() != '') ||
                (widget.criteri.cap.trim() != '') ||
                (widget.criteri.citta.trim() != '') ||
                (widget.criteri.indirizzo.trim() != '') ||
                (widget.criteri.nome.trim() != '') ||
                (widget.criteri.cognome.trim() != '') ||
                (widget.criteri.ragioneSociale.trim() != '') ||
                (widget.criteri.codiceFiscale.trim() != '') ||
                (widget.criteri.classeCliente != null)
            ) {
              final List<Anagrafica>? selezionate = await Navigator.push<List<Anagrafica>>(
                context,
                MaterialPageRoute(
                  builder: (context) => AnagraficheRicercaList(criteri: widget.criteri),
                ),
              );
              if (selezionate != null && context.mounted) {
                Navigator.pop(context, selezionate);
              }
            //   Navigator.of(context).push(MaterialPageRoute(
            //       builder: (context) => AnagraficheRicercaList(criteri:widget.criteri)));
            }else{
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Dati non validi impossibile procedere')),
              );
            }
          },
          child: const Icon(Icons.find_in_page),
        )
    );
  }


}