import 'package:chatbot/depressiontask.dart';
import 'package:chatbot/home.dart';
import 'package:flutter/material.dart';
import 'package:intro_slider/intro_slider.dart';

import '../anxietytask.dart';

// ignore: camel_case_types
class meditation extends StatefulWidget {
  const meditation({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _IntroSliderDemoState createState() => _IntroSliderDemoState();
}

class _IntroSliderDemoState extends State<meditation> {
  List<Slide> slides = [];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroSlider(
        slides: slides,
        colorActiveDot: Colors.white,
        showNextBtn: true, // hide the next button
        showSkipBtn: true, // show the skip button
        skipButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white, // change text color to white
        ),
        nextButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white, // change text color to white
        ),
        doneButtonStyle: TextButton.styleFrom(
          foregroundColor: Colors.white, // change text color to white
        ),
        // change skip button color to white
        onDonePress: () {
          // Navigating to the next screen when done is pressed
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Homepage()),
          );
        },
        onSkipPress: () {
          // Navigating to the next screen when skip is pressed
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Homepage()),
          );
        },
        onTabChangeCompleted: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    const SizedBox(height: 2.0);
    slides.add(
      Slide(
        title: "نگہت ہاشمی",
        description:
        "غم اور ڈیپریشن سے بچنے کی دعائیں",
        pathImage: "assets/nd.png",
        heightImage: 250,
        widthImage: 250,
        backgroundColor: Colors.purple,

        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 28.0,
          height: 2,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    slides.add(
      Slide(
        title:
        "رحمت کی فریاد کرنا",
        description:
        "يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيْتُ  اے زندہ رہنے والے، قائم رکھنے والے میں تیری رحمت کے وسیلہ سے فریاد"
        "کرتا ہوں ۔ اور اسی سند سے مروی ہے کہ آپ نے فرمایا :أَلِقُوا بِيَاذَا الْجَلَالِ وَالْإِكْرَامِ (سنن الترمذي : 3524)لازم پکڑو تم ذو الجلال والاکرام کو یعنی اے بڑائی اور بزرگی والے",
        pathImage: "assets/nd.png",
        heightImage: 250,
        widthImage: 250,
        backgroundColor: Colors.purple,

        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 28.0,
          height: 2,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    slides.add(
      Slide(
        title: " شکوہ صرف اللہ تعالی سے کرنا",
        description:
       "إِنَّمَا أَشْكُوا بَنِي وَحُزْنِي إِلَى اللهِ (يوسف 86:12) میں اپنی ظاہر ہو جانے والی بے قراری اور غم کا شکوہ صرف اللہ تعالیٰ سے ہی کرتا ہوں۔",
        pathImage: "assets/nd.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );
    slides.add(
      Slide(
        title: "غم میں تو کل کرنا",
        description:
        "رَبَّنَا عَلَيْكَ تَوَكَّلْنَا وَإِلَيْكَ أَنَبْنَا وَإِلَيْكَ الْمَصِيرُ اے ہمارے رب ! تجھ پر ہم نے بھروسہ کیا ہے اور تیری ہی جانب ہم نے رجوع کیا ہے اور تیری جناب میں ہماری واپسی ہے ۔ (الممتحنة 4)",
        pathImage: "assets/nd.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );
    slides.add(
      Slide(
        title: "رحمت پانے کے لیے استغفار",
        description:
        "رَبِّ اغْفِرْ وَارْحَمْ وَأَنْتَ خَيْرُ الرَّحِمِينَ (المؤمنون : 118)  اے میرے رب ! بخش دے اور رح فرما اور تو رحم کرنے والوں میں سب سے اچھا رحم فرمانے والا ہے۔ ",

        pathImage: "assets/nd.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );slides.add(
      Slide(
        title: "دل میں روشنی کے لیے دعا",
        description:
        "اللَّهُمَّ اجْعَلْ فِي قَلْبِي نُوْرًا  ( بخاری: 6316) اے اللہ! میرے دل میں نور پیدا کر",
        pathImage: "assets/nd.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );slides.add(
      Slide(
        title: "دل کے ثبات کی دعا",
        description:
        "يَا مُقَلِّبَ الْقُلُوْبِ ثَبِّتْ قَلْبِي عَلَى دِينِكَ اے دلوں کو الٹ پلٹ کرنے والے ! میرے دل کو اپنے دین پر جما دے۔ (26679 :مسند أحمد)",

        pathImage: "assets/nd.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );slides.add(
      Slide(
        title: "غم میں کثرت سے تسبیح کرنا",
        description:
        "سُبْحَانَ اللَّهِ وَبِحَمْدِهِ  (مسلم : 6843) پاک ہے اللہ تعالیٰ اپنی تعریف کے ساتھ - ",

        pathImage: "assets/nd.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );slides.add(
      Slide(
        title: "غم کا دم",
        description:
        "اِمْسَحُ الْبَأْسَ رَبَّ النَّاسِ بِيَدِكَ الشَّفَاءُ لَا يَكْشِفُ الْكَرْبَ إِلَّا أَنْتَ (مسند أحمد : 24234)\n"
        "تکلیف کو دور فرما اے لوگوں کے رب شفا تیرے ہی ہاتھ میں ہے (اس) تکلیف کو تیرے سوا کوئی دور نہیں کر سکتا ۔",
        pathImage: "assets/nd.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );slides.add(
      Slide(
        title: "غم میں اللہ تعالیٰ کی حمد کرنا",
        description:
      "اَلْحَمْدُ لِلَّهِ عَلَى كُلِّ حَالٍ  (صحیح مسلم : 6906)"
        "ہر حال میں اللہ ہی کی تعریف ہے۔",
        pathImage: "assets/nd.png",
        heightImage: 300,
        widthImage: 300,
        backgroundColor: Colors.purple,
        styleTitle: const TextStyle(
          color: Colors.white, // Changed title text color to white
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
        ),
        styleDescription: const TextStyle(
          color: Colors.white, // Changed description text color to white
          fontSize: 19.0,
          fontWeight: FontWeight.bold,
        ),
      ),

    );
  }
}
