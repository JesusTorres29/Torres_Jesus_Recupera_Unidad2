import 'package:flutter/material.dart';

class FavoritoButton extends StatefulWidget {
  const FavoritoButton({Key? key}) : super(key: key);

  @override
  State<FavoritoButton> createState() => _FavoritoButtonState();
}

class _FavoritoButtonState extends State<FavoritoButton> {
  bool _esFavorito = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _esFavorito ? Icons.favorite : Icons.favorite_border,
        color: _esFavorito ? Colors.red : Colors.grey,
        size: 32,
      ),
      onPressed: () {
        setState(() {
          _esFavorito = !_esFavorito;
        });
      },
      tooltip: _esFavorito ? 'Quitar de favoritos' : 'Añadir a favoritos',
    );
  }
}

