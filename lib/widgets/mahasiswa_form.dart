import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/mahasiswa.dart';
import '../providers/mahasiswa_provider.dart';

class MahasiswaForm extends StatefulWidget {
  final Mahasiswa? mahasiswa;

  const MahasiswaForm({Key? key, this.mahasiswa}) : super(key: key);

  @override
  State<MahasiswaForm> createState() => _MahasiswaFormState();
}

class _MahasiswaFormState extends State<MahasiswaForm> {
  final _formKey = GlobalKey<FormState>();
  final _nimCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _kelasCtrl = TextEditingController();
  final _jurusanCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.mahasiswa != null) {
      _nimCtrl.text = widget.mahasiswa!.nim;
      _namaCtrl.text = widget.mahasiswa!.nama;
      _kelasCtrl.text = widget.mahasiswa!.kelas;
      _jurusanCtrl.text = widget.mahasiswa!.jurusan;
    }
  }

  @override
  void dispose() {
    _nimCtrl.dispose();
    _namaCtrl.dispose();
    _kelasCtrl.dispose();
    _jurusanCtrl.dispose();
    super.dispose();
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;

    final mhs = Mahasiswa(
      id: widget.mahasiswa?.id,
      nim: _nimCtrl.text,
      nama: _namaCtrl.text,
      kelas: _kelasCtrl.text,
      jurusan: _jurusanCtrl.text,
    );

    final provider =
        Provider.of<MahasiswaProvider>(context, listen: false);

    if (widget.mahasiswa == null) {
      await provider.addMahasiswa(mhs);
    } else {
      await provider.updateMahasiswa(mhs);
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.mahasiswa == null
          ? "Tambah Mahasiswa"
          : "Edit Mahasiswa"),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nimCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: const InputDecoration(
                  labelText: "NIM",
                  prefixIcon: Icon(Icons.badge),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return "Isi NIM";
                  } else if (!RegExp(r'^[0-9]+$').hasMatch(v)) {
                    return "NIM hanya boleh angka";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _namaCtrl,
                decoration: const InputDecoration(
                  labelText: "Nama",
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Isi Nama" : null,
              ),
              TextFormField(
                controller: _kelasCtrl,
                decoration: const InputDecoration(
                  labelText: "Kelas",
                  prefixIcon: Icon(Icons.school),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Isi Kelas" : null,
              ),
              TextFormField(
                controller: _jurusanCtrl,
                decoration: const InputDecoration(
                  labelText: "Jurusan",
                  prefixIcon: Icon(Icons.workspace_premium),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Isi Jurusan" : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel")),
        ElevatedButton(onPressed: _save, child: const Text("Save")),
      ],
    );
  }
}
