import 'package:flutter/material.dart';


class HesapButonu extends StatelessWidget {
  final String butonMetni;
  final Color butonRengi;
  final Color yaziRengi;
  final VoidCallback onTap;
  final int flex;

  const HesapButonu({
    super.key,
    required this.butonMetni,
    required this.butonRengi,
    required this.yaziRengi,
    required this.onTap,
    this.flex = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Material(
          color: butonRengi,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            splashColor: Colors.white24,
            child: Container(
              alignment: Alignment.center,
              child: Text(
                butonMetni,
                style: TextStyle(
                  fontSize: butonMetni.length > 3 ? 16 : 20,
                  fontWeight: FontWeight.w500,
                  color: yaziRengi,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
