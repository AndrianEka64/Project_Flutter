import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://vxqgcnhjulktxdwdgqnj.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZ4cWdjbmhqdWxrdHhkd2RncW5qIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTMwNjQ2OTUsImV4cCI6MjA2ODY0MDY5NX0.DycUyse1h5HpKvz7DMtq77gMg53Ir179uMgrUltWcsc'
  );
  runApp(BelajarSuppabase());
}

class BelajarSuppabase extends StatefulWidget {
  const BelajarSuppabase({super.key});

  @override
  State<BelajarSuppabase> createState() => _BelajarSuppabaseState();
}

class _BelajarSuppabaseState extends State<BelajarSuppabase> {
  final SupabaseClient koneksi = Supabase.instance.client;
  List<dynamic> _datamakanan = [];

  //get data supabase
  Future<void> tampilData() async{
    try {
      final _future = await koneksi.from('makanan').select().order('id',ascending: false);

      setState(() {
        _datamakanan = _future;
      });
    } catch (e) {
      print('Gagal menampilkan data : $e');
    }
  } 

  @override
  void initState() {
    // TODO: implement initState
    tampilData();
    super.initState();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Belajar Supabase'),),
        body: ListView.builder(
          itemCount: _datamakanan.length,
          itemBuilder: (context,index){
            final data = _datamakanan[index];
            return ListTile(
              title: Text(data['nama_makanan']),
              subtitle: Text(data['asal_makanan']),
              trailing: Text(data['harga_makanan'].toString()),
            );
          }
          ),
      ),
    );
  }
}