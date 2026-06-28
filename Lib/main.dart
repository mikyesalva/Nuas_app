import 'package:flutter/material.dart';

void main() => runApp(NuasApp());

class NuasApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF5F5F5),
        primaryColor: Color(0xFF7BB3D1),
        colorScheme: ColorScheme.light(primary: Color(0xFF7BB3D1), secondary: Color(0xFFE8B4B8)),
      ),
      home: HomeScreen(),
    );
  }
}

class DailyManager {
  static int profilesShown = 0;
  static int rejectionsToday = 0;
  static bool get isBlocked => rejectionsToday >= 3;
  static bool canShowProfile() => profilesShown < 3 && !isBlocked;
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map> profili = [
    {'nome': 'Chiara', 'eta': 28, 'citta': 'Milano', 'risposte': ['Domenica al parco', 'Casa = odore di caffè', 'Parlo e ascolto']},
    {'nome': 'Marco', 'eta': 31, 'citta': 'Codogno', 'risposte': ['Domenica in bici', 'Casa = silenzio', 'Affronto subito']},
    {'nome': 'Sofia', 'eta': 26, 'citta': 'Lodi', 'risposte': ['Domenica a cucinare', 'Casa = famiglia', 'Trovo compromessi']},
  ];

  @override
  Widget build(BuildContext context) {
    int rimasti = 3 - DailyManager.profilesShown;
    return Scaffold(
      appBar: AppBar(title: Text('NUAS', style: TextStyle(color: Color(0xFF7BB3D1))), backgroundColor: Colors.transparent, elevation: 0),
      body: DailyManager.isBlocked ? Center(child: Text('Hai finito i NUAS di oggi. Torna domani 💐', textAlign: TextAlign.center, style: TextStyle(fontSize: 18))) 
      : Padding(padding: EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Hai $rimasti NUAS disponibili', style: TextStyle(fontSize: 18, color: Color(0xFF7BB3D1))),
        SizedBox(height: 20),
        if (DailyManager.profilesShown < profili.length)
          ProfiloCard(profilo: profili[DailyManager.profilesShown], onAction: (action) {
            setState(() { DailyManager.profilesShown++; if (action == 'no') DailyManager.rejectionsToday++; });
          }),
      ])),
    );
  }
}

class ProfiloCard extends StatelessWidget {
  final Map profilo; final Function(String) onAction;
  const ProfiloCard({required this.profilo, required this.onAction});
  @override
  Widget build(BuildContext context) {
    return Container(padding: EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(height: 200, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(15))),
        SizedBox(height: 15),
        Text('${profilo['nome']}, ${profilo['eta']}', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text(profilo['citta'], style: TextStyle(color: Colors.grey)),
        ...profilo['risposte'].map<Widget>((r) => Padding(padding: EdgeInsets.symmetric(vertical: 4), child: Text('• $r'))).toList(),
        SizedBox(height: 20),
        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          IconButton(icon: Icon(Icons.close, color: Colors.grey, size: 35), onPressed: () => onAction('no')),
          IconButton(icon: Icon(Icons.favorite, color: Color(0xFFE8B4B8), size: 35), onPressed: () => onAction('si')),
        ]),
      ]),
    );
  }
}
