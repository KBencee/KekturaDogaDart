import 'dart:io';
import 'package:darq/darq.dart';
import 'package:kektura/utvonal.dart';

class Feladat{
  List<Utvonal> adatok = [];

  Feladat(){
    File f = File('kektura.txt');
    for (var element in f.readAsLinesSync().skip(1))
    {
      List<String> parts = element.split(";");
      String utvonal = parts[0];
      double tavolsag = double.parse(parts[1].replaceAll(",", "."));
      int magassag = int.parse(parts[2]);
      int teljesitesIdeje = int.parse(parts[3]);
      Utvonal uj = Utvonal(utvonal, tavolsag, magassag, teljesitesIdeje);
      adatok.add(uj);
    }
  }

  void feladat3()
  {
    print("3. feladat: Összesen ${adatok.length} útvonal van tárolva");
    var pilis = adatok.where((element) => element.utvonal.contains("Pilis")).toList();
    var pilisSzazalek = (pilis.length / adatok.length) * 100;
    print("Pilis útvonalak száma: ${pilis.length}, ez az útvonalak ${pilisSzazalek.toStringAsFixed(2)}%-át teszi ki");
  }

  void feladat4(){
    var legrovidebbSzakaz = adatok.reduce((value, element) => value.tavolsag < element.tavolsag ? value : element);
    print("4. feladat: A legrövidebb szakasz: ${legrovidebbSzakaz.utvonal}, hossza: ${legrovidebbSzakaz.tavolsag} km");
  }

  void feladat5(){
    int minMagassag, maxMagassag;
    print("5. feladat: ");
    print("Adjon meg egy minimális magasságot: ");
    minMagassag = int.parse(stdin.readLineSync()!);
    print("Adjon meg egy maximális magasságot: ");
    maxMagassag = int.parse(stdin.readLineSync()!);
    var utvonalak = adatok.where((element) => element.magassag >= minMagassag && element.magassag <= maxMagassag).toList();
    print("Útvonalak száma a megadott magasságok között: ${utvonalak.length}");

    
  }

  void feladat6(){
    var nyolcKmFeletti = adatok.where((element) => element.tavolsag > 8).toList(); 
    var atlagIdo = nyolcKmFeletti.map((e) => e.teljesitesIdeje).reduce((value, element) => value + element) / nyolcKmFeletti.length;
    print("6. feladat: Átlagos túraidő 8 km-nél hosszabb szakaszoknál: ${atlagIdo.toStringAsFixed(0)} perc");
  }

  void feladat8(){
    print("8. feladat: ");
    var magassagok = adatok.map((e) => e.magassag).toSet().toList().orderBy(((element) => element));
    for (var magassag in magassagok) {
      var szam = adatok.where((element) => element.magassag == magassag).toList().length;
      print("A ${magassag} méter magas szakaszok száma: ${szam}");
    }
  }

  void feladat9(){
    String ki = "Útvonal;Távolság;Magasság;Teljesítés ideje\n";
    File kiFile = File('200felett.txt');
    var szakaszSzam = adatok.where((element) => element.teljesitesIdeje > 200).toList();
    for (var szakasz in szakaszSzam) {
      ki += "${szakasz.utvonal};${szakasz.tavolsag.toString().replaceAll(".", ",")};${szakasz.magassag};${szakasz.teljesitesIdeje}\n";
    }
    ki+= "Összesen: ${szakaszSzam.length} szakasz";
    kiFile.writeAsStringSync(ki);
  }

  void feladat10(){
    var leghosszabb = adatok.reduce((value, element) => value.tavolsag > element.tavolsag ? value : element);
    var legrovidebb = adatok.reduce((value, element) => value.tavolsag < element.tavolsag ? value : element);
    var kulonbseg = leghosszabb.tavolsag - legrovidebb.tavolsag;
    var szazalek = (legrovidebb.tavolsag / leghosszabb.tavolsag) * 100;
    print("10. feladat: Különbéseg a leghosszabb és legrövidebb útvonal között: ${kulonbseg.toStringAsFixed(2).replaceAll(".", ",")} km");
    print("A legrövidebb útvonal ${szazalek.toStringAsFixed(2)}%-a a leghosszabbnak");
  }
}