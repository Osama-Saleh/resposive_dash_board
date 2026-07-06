import 'package:flutter/material.dart';

class CurrencySelector extends StatefulWidget {
  const CurrencySelector({super.key});

  @override
  State<CurrencySelector> createState() => _CurrencySelectorState();
}

class _CurrencySelectorState extends State<CurrencySelector> {
  String selectedCurrency = 'USD';

  final List<String> currencies = ['EGP', 'USD'];

  final GlobalKey _key = GlobalKey();

  Future<void> _showCurrencyMenu() async {
    final RenderBox renderBox =
        _key.currentContext!.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;

    final Offset topLeft = renderBox.localToGlobal(Offset.zero);
    final Size size = renderBox.size;

    final RelativeRect position = RelativeRect.fromLTRB(
      topLeft.dx,
      topLeft.dy + size.height,
      overlay.size.width - topLeft.dx - size.width,
      overlay.size.height - topLeft.dy - size.height,
    );

    final value = await showMenu<String>(
      context: context,
      position: position,
      constraints: BoxConstraints.tightFor(width: size.width),
      color: Colors.white,
      items: currencies
          .map(
            (currency) =>
                PopupMenuItem<String>(value: currency, child: Text(currency)),
          )
          .toList(),
    );

    if (value != null) {
      setState(() {
        selectedCurrency = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: _showCurrencyMenu,
      child: Container(
        key: _key,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Text(
              selectedCurrency,
              // style: const TextStyle(fontSize: 22, color: Color(0xFF9E9E9E)),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              // size: 30,
              color: Color(0xFF003B63),
            ),
          ],
        ),
      ),
    );
  }
}
