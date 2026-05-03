import 'dart:math';


class HesaplamaMotoru {

  static String hesapla(String ifade) {
    try {

      if (ifade.isEmpty) return '0';


      String temizIfade = ifade.replaceAll('×', '*').replaceAll('÷', '/');


      int acikParantez = temizIfade.split('(').length - 1;
      int kapaliParantez = temizIfade.split(')').length - 1;
      while (kapaliParantez < acikParantez) {
        temizIfade += ')';
        kapaliParantez++;
      }


      temizIfade = _bilimselFonksiyonlariCoz(temizIfade);


      double sonuc = _ifadeyiHesapla(temizIfade);


      if (sonuc == sonuc.toInt().toDouble()) {
        return sonuc.toInt().toString();
      } else {

        String sonucStr = sonuc.toStringAsFixed(8);

        sonucStr = sonucStr.replaceAll(RegExp(r'0+$'), '');
        sonucStr = sonucStr.replaceAll(RegExp(r'\.$'), '');
        return sonucStr;
      }
    } catch (e) {
      return 'Hata';
    }
  }


  static String _bilimselFonksiyonlariCoz(String ifade) {

    int maxDeneme = 20;
    int sayac = 0;

    while (sayac < maxDeneme) {
      sayac++;
      bool degisti = false;


      RegExp sqrtRegex = RegExp(r'sqrt\(([^()]+)\)');
      while (sqrtRegex.hasMatch(ifade)) {
        ifade = ifade.replaceAllMapped(sqrtRegex, (match) {
          double deger = _ifadeyiHesapla(match.group(1)!);
          return sqrt(deger).toString();
        });
        degisti = true;
      }


      RegExp sinRegex = RegExp(r'sin\(([^()]+)\)');
      while (sinRegex.hasMatch(ifade)) {
        ifade = ifade.replaceAllMapped(sinRegex, (match) {
          double deger = _ifadeyiHesapla(match.group(1)!);
          double radyan = deger * pi / 180;
          return sin(radyan).toString();
        });
        degisti = true;
      }


      RegExp cosRegex = RegExp(r'cos\(([^()]+)\)');
      while (cosRegex.hasMatch(ifade)) {
        ifade = ifade.replaceAllMapped(cosRegex, (match) {
          double deger = _ifadeyiHesapla(match.group(1)!);
          double radyan = deger * pi / 180;
          return cos(radyan).toString();
        });
        degisti = true;
      }


      RegExp tanRegex = RegExp(r'tan\(([^()]+)\)');
      while (tanRegex.hasMatch(ifade)) {
        ifade = ifade.replaceAllMapped(tanRegex, (match) {
          double deger = _ifadeyiHesapla(match.group(1)!);
          double radyan = deger * pi / 180;
          return tan(radyan).toString();
        });
        degisti = true;
      }


      RegExp logRegex = RegExp(r'log\(([^()]+)\)');
      while (logRegex.hasMatch(ifade)) {
        ifade = ifade.replaceAllMapped(logRegex, (match) {
          double deger = _ifadeyiHesapla(match.group(1)!);
          return (log(deger) / ln10).toString();
        });
        degisti = true;
      }

      if (!degisti) break;
    }

    return ifade;
  }


  static double _ifadeyiHesapla(String ifade) {
    ifade = ifade.trim();


    while (ifade.contains('(')) {
      RegExp parantezRegex = RegExp(r'\(([^()]+)\)');
      if (parantezRegex.hasMatch(ifade)) {
        ifade = ifade.replaceAllMapped(parantezRegex, (match) {
          return _ifadeyiHesapla(match.group(1)!).toString();
        });
      } else {
        break;
      }
    }


    List<String> tokenlar = _tokenize(ifade);

    if (tokenlar.isEmpty) return 0;


    for (int i = 1; i < tokenlar.length - 1; i++) {
      if (tokenlar[i] == '^') {
        double taban = double.parse(tokenlar[i - 1]);
        double us = double.parse(tokenlar[i + 1]);
        double sonuc = pow(taban, us).toDouble();
        tokenlar[i - 1] = sonuc.toString();
        tokenlar.removeAt(i);
        tokenlar.removeAt(i);
        i--;
      }
    }


    for (int i = 1; i < tokenlar.length - 1; i++) {
      if (tokenlar[i] == '*' || tokenlar[i] == '/') {
        double sol = double.parse(tokenlar[i - 1]);
        double sag = double.parse(tokenlar[i + 1]);
        double sonuc;
        if (tokenlar[i] == '*') {
          sonuc = sol * sag;
        } else {
          sonuc = sol / sag;
        }
        tokenlar[i - 1] = sonuc.toString();
        tokenlar.removeAt(i);
        tokenlar.removeAt(i);
        i--;
      }
    }


    for (int i = 1; i < tokenlar.length - 1; i++) {
      if (tokenlar[i] == '+' || tokenlar[i] == '-') {
        double sol = double.parse(tokenlar[i - 1]);
        double sag = double.parse(tokenlar[i + 1]);
        double sonuc;
        if (tokenlar[i] == '+') {
          sonuc = sol + sag;
        } else {
          sonuc = sol - sag;
        }
        tokenlar[i - 1] = sonuc.toString();
        tokenlar.removeAt(i);
        tokenlar.removeAt(i);
        i--;
      }
    }

    return double.parse(tokenlar[0]);
  }


  static List<String> _tokenize(String ifade) {
    List<String> tokenlar = [];
    String mevcutSayi = '';

    for (int i = 0; i < ifade.length; i++) {
      String karakter = ifade[i];

      if (karakter == ' ') continue;


      if (_sayiMi(karakter) || karakter == '.') {
        mevcutSayi += karakter;
      }

      else if (karakter == '-' &&
          (tokenlar.isEmpty || _operatorMu(tokenlar.last)) &&
          mevcutSayi.isEmpty) {
        mevcutSayi += karakter;
      }

      else if (_operatorMu(karakter)) {
        if (mevcutSayi.isNotEmpty) {
          tokenlar.add(mevcutSayi);
          mevcutSayi = '';
        }
        tokenlar.add(karakter);
      }
    }

    if (mevcutSayi.isNotEmpty) {
      tokenlar.add(mevcutSayi);
    }

    return tokenlar;
  }

  static bool _sayiMi(String s) {
    return s.codeUnitAt(0) >= 48 && s.codeUnitAt(0) <= 57;
  }

  static bool _operatorMu(String s) {
    return s == '+' || s == '-' || s == '*' || s == '/' || s == '^';
  }
}
