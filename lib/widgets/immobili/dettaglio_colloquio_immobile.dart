import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import '../../main.dart';
import '../../objbox/models/Anagrafica.dart';
import '../../objbox/models/Colloquio.dart';
import '../../objbox/models/TipologiaColloquio.dart';
import '../anagrafiche/criteri_ricerca_anagrafica_editor.dart';
import '../anagrafiche/dettaglio_anagrafica.dart';
import '../anagrafiche/lista_anagrafiche_ricerca.dart';
import 'dettaglio_immobile.dart';
//import 'package:flutter_datetime_picker/flutter_datetime_picker.dart';
import '../../objbox/models/CriteriRicercaAnagrafica.dart';
import '../../constants.dart';
import '../../objbox/models/Immobile.dart';

class DettaglioColloquioImmobile extends StatefulWidget {
  final String title = 'Colloquio';
  Immobile immobile;
  Colloquio? colloquio;
  List<TipologiaColloquio> tipoColloquio = [];
  DettaglioColloquioImmobile({super.key,required this.immobile,this.colloquio}){
    colloquio?.dataColloquio ??= DateTime.now();
    tipoColloquio = objectbox.tipologiaColloquioBox.getAll().where((element) =>
    element.descrizione == 'Visita').toList();
  }

  @override
  State<DettaglioColloquioImmobile> createState() => _DettaglioColloquioImmobileState();
}

class _DettaglioColloquioImmobileState extends State<DettaglioColloquioImmobile> {

  List<TipologiaColloquio> tipoColloquio = [];
  late Colloquio _colloquio;
  final TextEditingController _tECDataInserimento = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  _DettaglioColloquioImmobileState();

  Future<void> _selectDate(BuildContext context) async {
    FocusScope.of(context).requestFocus(FocusNode());
    DateTime? newSelectedDate = await DatePicker.showDateTimePicker(context,
        showTitleActions: true,
        minTime: DateTime(2020, 1, 1, 0, 0),
        maxTime: DateTime(2050, 12, 31, 23, 59),
        currentTime: DateTime.now()
    );
    if (newSelectedDate != null){
      widget.colloquio?.dataColloquio = newSelectedDate;
      _tECDataInserimento.text = newSelectedDate.toString();
    }
  }

  @override
  void initState() {
    super.initState();
    // Se il colloquio è null, ne creiamo uno nuovo, altrimenti usiamo quello passato
    _colloquio = widget.colloquio ?? Colloquio();

    // Inizializziamo i dati base se necessario
    _colloquio.dataColloquio ??= DateTime.now();
    _tECDataInserimento.text = _colloquio.dataColloquio.toString();
  }

  @override
  Widget build(BuildContext context) {
    //_tECDataInserimento.text = ((widget.colloquio!= null)?widget.colloquio?.dataColloquio.toString():"")!;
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
          actions: const [],
        ),
        body: Container(
          // Center is a layout widget. It takes a single child and positions it
          // in the middle of the parent.
          child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                    child:Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[Card(
                      elevation: 4, // Ombra della card
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                          padding: EdgeInsets.all(16.0), // Padding interno alla Card
                          child:Column(
                              children:<Widget>[
                              DropdownButtonFormField<TipologiaColloquio>(
                            isExpanded: true,
                            hint: const Text('Tipologia Colloquio'),
                            validator: (value) => value == null ? 'Tipologia colloquio obbligatorio' : null,
                            initialValue: _colloquio.tipologiaColloquio.target,
                            onChanged: (TipologiaColloquio? newValue) {
                              setState(() {
                                _colloquio.tipologiaColloquio.target = newValue;
                              });
                            },
                            items: widget.tipoColloquio.map((TipologiaColloquio tipologiaColloquio) {
                              return DropdownMenuItem<TipologiaColloquio>(
                                value: tipologiaColloquio,
                                child: Text(
                                  tipologiaColloquio.descrizione??"",
                                  style: const TextStyle(color: Colors.black),
                                ),
                              );
                            }).toList(),
                          ),
                          TextFormField(
                            decoration:const InputDecoration(
                                labelText: "Data colloquio"
                            ),
                            validator:  (value) {
                              if (value == null || value.isEmpty) {
                                return 'Data colloquio obbligatoria';
                              }
                              return null;
                            },
                            controller: _tECDataInserimento,
                            onTap: (){
                              _selectDate(context);
                            },
                            // initialValue: colloquio.dataColloquio.toString(),
                          ),
                          TextFormField(
                            maxLines: null,
                            decoration:const InputDecoration(
                                labelText: "Luogo"
                            ),
                            validator:  (value) {
                              if (value == null || value.isEmpty) {
                                if (_colloquio.luogoIncontro == null){
                                  return 'Luogo incontro obbligatorio';
                                }
                              }
                              return null;
                            },
                            onChanged: (text) {
                              _colloquio.luogoIncontro = text;
                            },
                            initialValue: _colloquio.luogoIncontro ?? "",
                          )]))),
                  Card(
                    elevation: 4, // Ombra della card
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                        padding: EdgeInsets.all(16.0), // Padding interno alla Card
                        child:
                          TextFormField(
                            maxLines: 5,
                            minLines: 3,
                            decoration:const InputDecoration(
                                labelText: "Descrizione"
                            ),
                            onChanged: (text) {
                              _colloquio.descrizione = text;
                            },
                            initialValue: _colloquio.descrizione ?? "",
                          ))),
                  Card(
                    elevation: 4, // Ombra della card
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                        padding: EdgeInsets.all(16.0), // Padding interno alla Card
                        child:Column(
                          children:<Widget>[
                          TextFormField(
                            maxLines: 5,
                            minLines: 3,
                            decoration:const InputDecoration(
                                labelText: "Agenzia"
                            ),
                            onChanged: (text) {
                              _colloquio.commentoAgenzia = text;
                            },
                            initialValue: _colloquio.commentoAgenzia,
                          ),
                          TextFormField(
                            maxLines: 5,
                            minLines: 3,
                            decoration:const InputDecoration(
                                labelText: "Cliente"
                            ),
                            onChanged: (text) {
                              _colloquio.commentoCliente = text;
                            },
                            initialValue: _colloquio.commentoCliente,
                          )]))),
                          Divider(
                            color: Colors.grey,       // Colore della linea
                            thickness: 2,             // Spessore della linea (in pixel)
                            indent: 20,              // Spazio vuoto all'inizio (sinistra)
                            endIndent: 20,           // Spazio vuoto alla fine (destra)
                            height: 40,              // Spazio totale (incluso il vuoto sopra/sotto) occupato dal widget
                          ),
                    Card(
                      elevation: 4, // Ombra della card
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                          padding: EdgeInsets.all(16.0), // Padding interno alla Card
                          child:Column(
                              children:<Widget>[
                          Text('Anagrafiche'),
                          for (var anagrafica in _colloquio.anagrafiche)
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    setState(() {
                                      _colloquio.anagrafiche.remove(anagrafica);
                                    });
                                  },
                                ),
                                Expanded(
                                  child: Text(
                                    '${anagrafica.cognome}  ${anagrafica.nome}',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            )])))

                  ])
                ),
              ),
            ),
        floatingActionButton: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              heroTag: "Salva",
              onPressed:() async {
                if (_formKey.currentState!.validate()) {
                  bool giaPresente = widget.immobile.colloqui.any((c) =>
                  (c.codColloquio != 0 && c.codColloquio == _colloquio.codColloquio) || (c == _colloquio)
                  );
                  objectbox.putColloquio(_colloquio);
                  if (!giaPresente) {
                    //int result = ;
                    widget.immobile.colloqui.add(_colloquio);
                  }

                  // Salvataggio a cascata: salvando l'immobile, ObjectBox salva il colloquio
                  // e tutte le sue relazioni (Anagrafiche)
                  objectbox.addImmobile(widget.immobile);

                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => DettaglioImmobile(immobile: widget.immobile)),
                        (r) => false,
                  );
                }else{
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Dati non validi impossibile procedere')),
                  );
                }
              },
              child: const Icon(Icons.save),
            ),
            FloatingActionButton(
              heroTag: "Anagrafiche",
              onPressed: () async {
                final List<Anagrafica>? risultato = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CriteriRicercaAnagraficaEditor()),
                );

                if (risultato != null) {
                  setState(() {
                    _colloquio.anagrafiche.addAll(risultato);
                  });
                }              },
              child: const Icon(Icons.add),
            ),
          ]
        ));
  }


}