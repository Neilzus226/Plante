
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:plante/app_settings.dart';

class TranslatedText extends StatelessWidget {
final String text;
final TextStyle? style;
final int? maxLines;
final TextOverflow? overflow;
final TextAlign textAlign;

const TranslatedText(
this.text, {
Key? key,
this.style,
this.maxLines,
this.overflow, this.textAlign=TextAlign.start,
}) : super(key: key);

@override
Widget build(BuildContext context) {
final settings = context.watch<AppSettings>();

return FutureBuilder<String>(
// Reconstruit automatiquement quand la langue change
key: ValueKey('$text|${settings.selectedLanguage}'),
future: settings.translateContent(text),
builder: (context, snapshot) {
final displayText = snapshot.data ?? text;
return Text(
displayText,
style: style?.copyWith(fontSize: settings.fontSize) ??
TextStyle(fontSize: settings.fontSize),
maxLines: maxLines,
overflow: overflow,
);
},
);
}
}