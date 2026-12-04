import 'package:enchant/constants/colors.dart';
import 'package:enchant/utils/appbar.dart';
import 'package:enchant/utils/button.dart';
import 'package:enchant/utils/textfield.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class Enchant extends StatefulWidget {
  const new({super.key});

  @override
  State<Enchant> createState() => _EnchantState();
}

class _EnchantState extends State<Enchant> {
  final _controller = TextEditingController();
  String text = "";

  // Define Minecraft Enchantment Mapping
  final Map<String, String> enchantment = {
    'a': 'ᔑ',
    'b': 'ʖ',
    'c': 'ᓵ',
    'd': '↸',
    'e': 'ᒷ',
    'f': '⎓',
    'g': '⊣',
    'h': '⍑',
    'i': '╎',
    'j': '⋮',
    'k': 'ꖌ',
    'l': 'ꖎ',
    'm': 'ᒲ',
    'n': 'ℸ',
    'o': '⌑',
    'p': '⊍',
    'q': '‽',
    'r': 'ᑑ',
    's': '∷',
    't': '⍊',
    'u': '∴',
    'v': '▾',
    'w': '∵',
    'x': 'ᙹ',
    'y': 'ꘘ',
    'z': 'ᙑ',
  };

  // get new string
  String getStr() {
    String newStr = "";
    for(int i = 0; i < text.length; i++) {
      var ch = text.codeUnits;
      if(ch[i] >= 97 && ch[i] <= 122) {
        String? str1 = enchantment[text[i]];   
        newStr += str1 == "null" ? "" : str1!;
      } else {
        newStr += text[i];
      }
    }
    return newStr;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyCustomAppbar(title: "ENCHANT LANG"),
      backgroundColor: background,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Enter Text Area
              MyCustomTextField(
                hintText: "enter text",
                obscureText: false,
                controller: _controller,
                enableSuggestions: true,
                onChange: (value) => setState(() => text = value.toLowerCase()),
                readOnly: false,
              ),

              const SizedBox(height: 20),

              // Lable
              const Text(
                "Enchantment Text Appears Here",
                style: TextStyle(color: primary, fontSize: 16),
              ),
              Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  border: Border.all(color: primary),
                  color: secondary,
                ),
                child: Text(getStr()),
              ),

              const SizedBox(height: 20),

              // Copy to ClipBoard
              MyCustomButton(
                text: "Copy TO Clipboard",
                onTap: () {
                  Clipboard.setData(ClipboardData(text: getStr())).then((_) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text(
                          "Copied",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: primary, fontSize: 16),
                        ),
                        backgroundColor: tertiary,
                      ),
                    );
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
