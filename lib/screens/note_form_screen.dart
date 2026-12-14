import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../data/dummy_waterfalls.dart';
import '../models/travel_note.dart';
import '../models/waterfall.dart';
import '../services/local_storage_service.dart';

class NoteFormScreen extends StatefulWidget {
  final TravelNote? existingNote;
  final Waterfall? initialWaterfall;

  const NoteFormScreen({
    super.key,
    this.existingNote,
    this.initialWaterfall,
  });

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final LocalStorageService _storage = LocalStorageService();

  late TextEditingController _titleController;
  late TextEditingController _descController;
  late Waterfall _selectedWaterfall;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final note = widget.existingNote;
    _titleController = TextEditingController(text: note?.title ?? '');
    _descController = TextEditingController(text: note?.description ?? '');
    _selectedDate = note?.visitDate ?? DateTime.now();

    if (note != null) {
      _selectedWaterfall = dummyWaterfalls.firstWhere(
        (w) => w.id == note.waterfallId,
        orElse: () => dummyWaterfalls.first,
      );
    } else if (widget.initialWaterfall != null) {
      _selectedWaterfall = widget.initialWaterfall!;
    } else {
      _selectedWaterfall = dummyWaterfalls.first;
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final note = TravelNote(
      id: widget.existingNote?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      waterfallId: _selectedWaterfall.id,
      waterfallName: _selectedWaterfall.name,
      visitDate: _selectedDate,
      description: _descController.text.trim(),
    );

    await _storage.saveNote(note);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Catatan perjalanan tersimpan')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existingNote != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Ubah Catatan' : 'Tambah Catatan'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Judul catatan *', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Contoh: Petualangan di Lembah Anai',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              validator: (val) =>
                  (val == null || val.trim().isEmpty) ? 'Judul wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            const Text('Destinasi air terjun *', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            DropdownButtonFormField<Waterfall>(
              value: _selectedWaterfall,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: dummyWaterfalls
                  .map((wf) => DropdownMenuItem(value: wf, child: Text(wf.name)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedWaterfall = val);
              },
            ),
            const SizedBox(height: 16),
            const Text('Tanggal kunjungan / rencana *',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            InkWell(
              onTap: _pickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, color: Color(0xFF0D6E4E), size: 18),
                    const SizedBox(width: 10),
                    Text(DateFormat('dd/MM/yyyy').format(_selectedDate)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Cerita atau rencana *', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            TextFormField(
              controller: _descController,
              maxLines: 5,
              maxLength: 500,
              decoration: InputDecoration(
                hintText: 'Tuliskan pengalaman, persiapan, atau hal menarik...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              validator: (val) =>
                  (val == null || val.trim().isEmpty) ? 'Isi catatan wajib diisi' : null,
            ),
            const SizedBox(height: 20),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF0D6E4E),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: _submit,
              child: const Text('Simpan Catatan', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}