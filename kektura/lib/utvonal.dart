class Utvonal{
  String _utvonal;
  double _tavolsag;
  int _magassag, _teljesitesIdeje;

  String get utvonal => _utvonal;
  double get tavolsag => _tavolsag;
  int get magassag => _magassag;
  int get teljesitesIdeje => _teljesitesIdeje;

  Utvonal(this._utvonal, this._tavolsag, this._magassag, this._teljesitesIdeje);

  String nehezsegiSzint(){
    if(_tavolsag > 4.5 && _tavolsag <= 8){
      return "Könnyű";
    }
    else if(_tavolsag > 8 && _tavolsag <= 10){
      return "Közepes";
    }
    else{
      return "Nehéz";
    }
  }
}