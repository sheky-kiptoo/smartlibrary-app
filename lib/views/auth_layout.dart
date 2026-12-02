import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';

Widget authLabel(String text) => Padding(
  padding: const EdgeInsets.only(bottom: 8),
  child: Text(
    text,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
  ),
);

InputDecoration authDecoration(
  String hintText,
  IconData icon, {
  Widget? suffix,
}) => InputDecoration(
  hintText: hintText,
  prefixIcon: Icon(icon),
  suffixIcon: suffix,
  contentPadding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide(color: primaryColor, width: 2),
  ),
);

ButtonStyle authButtonStyle() => ElevatedButton.styleFrom(
  backgroundColor: primaryColor,
  foregroundColor: Colors.white,
  minimumSize: const Size(220, 56),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
);

class AuthLayout extends StatelessWidget {
  final String panelTitle;
  final String panelSubtitle;
  final Widget child;

  const AuthLayout({
    super.key,
    required this.panelTitle,
    required this.panelSubtitle,
    required this.child,
  });

  Widget _imagePanel() {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset("picture.jpeg", fit: BoxFit.cover),
        Container(color: primaryColor.withAlpha(190)),
        Padding(
          padding: const EdgeInsets.all(32),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  panelTitle,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  panelSubtitle,
                  style: const TextStyle(fontSize: 20, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _formPanel() {
    return Container(
      color: Colors.white,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: child,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 800) {
            return Row(
              children: [
                Expanded(child: _imagePanel()),
                Expanded(child: _formPanel()),
              ],
            );
          }
          return _formPanel();
        },
      ),
    );
  }
}
