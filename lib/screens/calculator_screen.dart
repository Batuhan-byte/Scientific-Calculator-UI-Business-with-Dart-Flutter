import 'package:flutter/material.dart';
import '../widgets/hesap_butonu.dart';
import '../utils/hesaplama_motoru.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {

  String _ifade = '';
  String _sonuc = '0';
  bool _sonucGosteriliyor = false;


  final Color _arkaPlan = const Color(0xFF1A1A2E);
  final Color _kartRengi = const Color(0xFF16213E);
  final Color _bilimselButon = const Color(0xFF0F3460);
  final Color _sayiButon = const Color(0xFF2C2C54);
  final Color _operatorButon = const Color(0xFFE94560);
  final Color _esittirButon = const Color(0xFF00B4D8);
  final Color _temizleButon = const Color(0xFFFF6B6B);
  final Color _silButon = const Color(0xFF533483);


  void _butonaTiklandi(String deger) {
    setState(() {

      if (_sonucGosteriliyor) {
        if (_sayiMi(deger) || deger == '.') {
          _ifade = deger;
          _sonuc = '0';
          _sonucGosteriliyor = false;
          return;
        } else if (_fonksiyonMu(deger)) {
          _ifade = deger;
          _sonuc = '0';
          _sonucGosteriliyor = false;
          return;
        } else {

          _ifade = _sonuc + deger;
          _sonucGosteriliyor = false;
          return;
        }
      }

      switch (deger) {
        case 'C':
          _ifade = '';
          _sonuc = '0';
          _sonucGosteriliyor = false;
          break;

        case '⌫':
          if (_ifade.isNotEmpty) {

            if (_ifade.endsWith('sin(') ||
                _ifade.endsWith('cos(') ||
                _ifade.endsWith('tan(') ||
                _ifade.endsWith('log(')) {
              _ifade = _ifade.substring(0, _ifade.length - 4);
            } else if (_ifade.endsWith('sqrt(')) {
              _ifade = _ifade.substring(0, _ifade.length - 5);
            } else {
              _ifade = _ifade.substring(0, _ifade.length - 1);
            }
          }
          break;

        case '=':
          if (_ifade.isNotEmpty) {
            _sonuc = HesaplamaMotoru.hesapla(_ifade);
            _sonucGosteriliyor = true;
          }
          break;

        default:
          _ifade += deger;
          break;
      }
    });
  }

  bool _sayiMi(String s) {
    if (s.isEmpty) return false;
    return s.codeUnitAt(0) >= 48 && s.codeUnitAt(0) <= 57;
  }

  bool _fonksiyonMu(String s) {
    return s == 'sin(' || s == 'cos(' || s == 'tan(' || s == 'log(' || s == 'sqrt(';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _arkaPlan,
      body: SafeArea(
        child: Column(
          children: [

            _ekranAlani(),


            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  color: _kartRengi,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: _butonAlani(),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _ekranAlani() {
    return Expanded(
      flex: 2,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [

            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Scientific Calculator',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
            const Spacer(),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Text(
                _ifade.isEmpty ? '' : _ifade,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 22,
                ),
              ),
            ),
            const SizedBox(height: 12),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Text(
                _sonuc,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _butonAlani() {
    return Column(
      children: [

        Expanded(
          child: Row(
            children: [
              HesapButonu(
                butonMetni: 'sin(',
                butonRengi: _bilimselButon,
                yaziRengi: const Color(0xFF90E0EF),
                onTap: () => _butonaTiklandi('sin('),
              ),
              HesapButonu(
                butonMetni: 'cos(',
                butonRengi: _bilimselButon,
                yaziRengi: const Color(0xFF90E0EF),
                onTap: () => _butonaTiklandi('cos('),
              ),
              HesapButonu(
                butonMetni: 'tan(',
                butonRengi: _bilimselButon,
                yaziRengi: const Color(0xFF90E0EF),
                onTap: () => _butonaTiklandi('tan('),
              ),
              HesapButonu(
                butonMetni: 'log(',
                butonRengi: _bilimselButon,
                yaziRengi: const Color(0xFF90E0EF),
                onTap: () => _butonaTiklandi('log('),
              ),
            ],
          ),
        ),


        Expanded(
          child: Row(
            children: [
              HesapButonu(
                butonMetni: 'sqrt(',
                butonRengi: _bilimselButon,
                yaziRengi: const Color(0xFF90E0EF),
                onTap: () => _butonaTiklandi('sqrt('),
              ),
              HesapButonu(
                butonMetni: '^',
                butonRengi: _bilimselButon,
                yaziRengi: const Color(0xFF90E0EF),
                onTap: () => _butonaTiklandi('^'),
              ),
              HesapButonu(
                butonMetni: '(',
                butonRengi: _bilimselButon,
                yaziRengi: const Color(0xFF90E0EF),
                onTap: () => _butonaTiklandi('('),
              ),
              HesapButonu(
                butonMetni: ')',
                butonRengi: _bilimselButon,
                yaziRengi: const Color(0xFF90E0EF),
                onTap: () => _butonaTiklandi(')'),
              ),
            ],
          ),
        ),


        Expanded(
          child: Row(
            children: [
              HesapButonu(
                butonMetni: '7',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('7'),
              ),
              HesapButonu(
                butonMetni: '8',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('8'),
              ),
              HesapButonu(
                butonMetni: '9',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('9'),
              ),
              HesapButonu(
                butonMetni: '+',
                butonRengi: _operatorButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('+'),
              ),
            ],
          ),
        ),


        Expanded(
          child: Row(
            children: [
              HesapButonu(
                butonMetni: '4',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('4'),
              ),
              HesapButonu(
                butonMetni: '5',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('5'),
              ),
              HesapButonu(
                butonMetni: '6',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('6'),
              ),
              HesapButonu(
                butonMetni: '×',
                butonRengi: _operatorButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('×'),
              ),
            ],
          ),
        ),


        Expanded(
          child: Row(
            children: [
              HesapButonu(
                butonMetni: '1',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('1'),
              ),
              HesapButonu(
                butonMetni: '2',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('2'),
              ),
              HesapButonu(
                butonMetni: '3',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('3'),
              ),
              HesapButonu(
                butonMetni: '-',
                butonRengi: _operatorButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('-'),
              ),
            ],
          ),
        ),


        Expanded(
          child: Row(
            children: [
              HesapButonu(
                butonMetni: '0',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('0'),
              ),
              HesapButonu(
                butonMetni: '.',
                butonRengi: _sayiButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('.'),
              ),
              HesapButonu(
                butonMetni: '⌫',
                butonRengi: _silButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('⌫'),
              ),
              HesapButonu(
                butonMetni: '÷',
                butonRengi: _operatorButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('÷'),
              ),
            ],
          ),
        ),


        Expanded(
          child: Row(
            children: [
              HesapButonu(
                butonMetni: 'C',
                butonRengi: _temizleButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('C'),
                flex: 2,
              ),
              HesapButonu(
                butonMetni: '=',
                butonRengi: _esittirButon,
                yaziRengi: Colors.white,
                onTap: () => _butonaTiklandi('='),
                flex: 2,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
