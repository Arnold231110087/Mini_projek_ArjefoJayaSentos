import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/mahasiswa_provider.dart';
import '../widgets/mahasiswa_form.dart';
import '../models/mahasiswa.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<MahasiswaProvider>(context, listen: false).loadMahasiswa();
    });
  }

  Future<void> _openForm({Mahasiswa? mahasiswa}) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => MahasiswaForm(mahasiswa: mahasiswa),
    );
    if (result == true) {
      Provider.of<MahasiswaProvider>(context, listen: false).loadMahasiswa();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MahasiswaProvider>(context);
    final items = provider.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
        actions: [
          if (items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: "Reset Database",
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Reset Database"),
                    content: const Text(
                        "Apakah Anda yakin ingin menghapus semua data mahasiswa?"),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text("Batal")),
                      ElevatedButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text("Hapus")),
                    ],
                  ),
                );
                if (ok == true) {
                  await provider.dbHelper.resetDatabase();
                  await provider.loadMahasiswa();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Semua data mahasiswa telah dihapus")),
                    );
                  }
                }
              },
            ),
        ],
      ),
      body: items.isEmpty
          ? const Center(child: Text("Belum ada data mahasiswa"))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) {
                final mhs = items[i];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: const Icon(Icons.person_outline),
                    title: Text("${mhs.nim} - ${mhs.nama}"),
                    subtitle: Text("${mhs.kelas} | ${mhs.jurusan}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon:
                              const Icon(Icons.edit, color: Colors.blueAccent),
                          onPressed: () => _openForm(mahasiswa: mhs),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            await provider.deleteMahasiswa(mhs.id!);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Data dihapus")),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
