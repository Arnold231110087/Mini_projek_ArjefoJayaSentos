import 'package:flutter/foundation.dart';
import '../helpers/dbhelper.dart';
import '../models/mahasiswa.dart';
 
class MahasiswaProvider extends ChangeNotifier {
  final DbHelper dbHelper;
  List<Mahasiswa> _items = [];
 
  MahasiswaProvider({required this.dbHelper});
 
  List<Mahasiswa> get items => _items;
 
  Future<void> loadMahasiswa() async {
    _items = await dbHelper.getAllMahasiswa();
    notifyListeners();
  }
 
  Future<void> addMahasiswa(Mahasiswa mhs) async {
    await dbHelper.insertMahasiswa(mhs);
    await loadMahasiswa();
  }
 
  Future<void> updateMahasiswa(Mahasiswa mhs) async {
    await dbHelper.updateMahasiswa(mhs);
    await loadMahasiswa();
  }
 
  Future<void> deleteMahasiswa(int id) async {
    await dbHelper.deleteMahasiswa(id);
    await loadMahasiswa();
  }
 
  Future<void> closeDb() async {
    await dbHelper.closeDB();
  }
}