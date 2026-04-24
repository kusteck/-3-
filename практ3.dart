import 'dart:io';
import 'dart:math';
import 'dart:convert';

enum Mood { happy, sad, excited, tired, loved, angry, peaceful }

String getEmoji(Mood m) {
  if (m == Mood.happy) return '\u{1F600}';
  if (m == Mood.sad) return '\u{1F622}';
  if (m == Mood.excited) return '\u{1F603}';
  if (m == Mood.tired) return '\u{1F634}';
  if (m == Mood.loved) return '\u{1F60D}';
  if (m == Mood.angry) return '\u{1F621}';
  return '\u{1F60C}';
}

String getDesc(Mood m) {
  if (m == Mood.happy) return 'счастливый';
  if (m == Mood.sad) return 'грустный';
  if (m == Mood.excited) return 'взволнованый';
  if (m == Mood.tired) return 'уставший';
  if (m == Mood.loved) return 'влюблённый';
  if (m == Mood.angry) return 'злой';
  return 'спокоен';
}

int getEnergy(Mood m) {
  if (m == Mood.happy) return 8;
  if (m == Mood.sad) return 3;
  if (m == Mood.excited) return 10;
  if (m == Mood.tired) return 2;
  if (m == Mood.loved) return 7;
  if (m == Mood.angry) return 4;
  return 6;
}

void main() {
  stdout.write('Введите имя: ');
  String name = stdin.readLineSync(encoding: utf8) ?? 'Гость';
  
  List<Mood> moods = Mood.values;
  Mood m = moods[Random().nextInt(moods.length)];
  
  String emoji = getEmoji(m);
  print('Привет, $name! Твое настроение: $emoji ${getDesc(m)} (энергия: ${getEnergy(m)}/10)');
  
  int code = emoji.runes.first;
  print('Код: U+${code.toRadixString(16).toUpperCase().padLeft(6, '0')}');
  
  print('Анализировать сложные эмодзи? (да/нет)');
  if ((stdin.readLineSync(encoding: utf8) ?? '') == 'да') {
    print('Введите эмодзи:');
    String s = stdin.readLineSync(encoding: utf8) ?? '';
    if (s.isNotEmpty) {
      print('16-битных единиц: ${s.length}');
      print('Кодовых точек: ${s.runes.length}');
      
      List<String> chars = [];
      StringBuffer buf = StringBuffer();
      for (int i = 0; i < s.length; i++) {
        buf.write(s[i]);
        if (i + 1 >= s.length || !_isModifier(s.codeUnitAt(i + 1))) {
          chars.add(buf.toString());
          buf.clear();
        }
      }
      print('Реальных символов: ${chars.length}');
      
      for (var ch in chars) {
        print('Символ: $ch');
        for (int r in ch.runes) {
          print('  U+${r.toRadixString(16).toUpperCase().padLeft(6, '0')}');
        }
      }
    }
  }
}

bool _isModifier(int c) {
  return (c >= 0xFE00 && c <= 0xFE0F) || (c >= 0x1F3FB && c <= 0x1F3FF) || c == 0x200D;
}