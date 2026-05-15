import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // TAMBAHAN: untuk FilteringTextInputFormatter

class FormScreen extends StatefulWidget {
  final Function(Map<String, String>) onSave;

  const FormScreen({
    super.key,
    required this.onSave,
  });

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  final _emailController = TextEditingController();
  final _teleponController = TextEditingController();

  String? _selectedJurusan;

  void _simpanData() {
    if (_formKey.currentState!.validate()) {
      widget.onSave({
        'nama': _namaController.text,
        'nim': _nimController.text,
        'email': _emailController.text,
        'jurusan': _selectedJurusan ?? '',
        'telepon': _teleponController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data mahasiswa berhasil disimpan'),
          backgroundColor: Colors.green,
        ),
      );

      _resetForm();
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _namaController.clear();
    _nimController.clear();
    _emailController.clear();
    _teleponController.clear();

    setState(() {
      _selectedJurusan = null;
    });
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _teleponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '📝 Pendaftaran Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 13, 61, 45),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Card(
                color: Color(0xFFE3F2FD),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Isi semua field yang bertanda * (wajib diisi)',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Nama
              _buildTextField(
                controller: _namaController,
                label: 'Nama Lengkap *',
                hint: 'Contoh: Andi Pratama',
                icon: Icons.person,
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  if (val.length < 3) {
                    return 'Nama minimal 3 karakter';
                  }
                  return null;
                },
              ),

              // NIM
              _buildTextField(
                controller: _nimController,
                label: 'NIM *',
                hint: 'Contoh: 2021001',
                icon: Icons.badge,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ], // PERBAIKAN: hanya angka
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'NIM wajib diisi';
                  }
                  if (val.length < 5) {
                    return 'NIM minimal 5 digit';
                  }
                  return null;
                },
              ),

              // Email
              _buildTextField(
                controller: _emailController,
                label: 'Email *',
                hint: 'Contoh: andi@mahasiswa.ac.id',
                icon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Email tidak boleh kosong';
                  }
                  if (!val.contains('@') || !val.contains('.')) {
                    return 'Format email tidak valid';
                  }
                  return null;
                },
              ),

              // Dropdown Jurusan
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: DropdownButtonFormField<String>(
                  value: _selectedJurusan,
                  decoration: const InputDecoration(
                    labelText: 'Jurusan *',
                    prefixIcon: Icon(Icons.school),
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Teknik Informatika',
                      child: Text('Teknik Informatika'),
                    ),
                    DropdownMenuItem(
                      value: 'Sistem Informasi',
                      child: Text('Sistem Informasi'),
                    ),
                    DropdownMenuItem(
                      value: 'Teknik Komputer',
                      child: Text('Teknik Komputer'),
                    ),
                    DropdownMenuItem(
                      value: 'Manajemen Informatika',
                      child: Text('Manajemen Informatika'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedJurusan = value;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Jurusan wajib dipilih';
                    }
                    return null;
                  },
                ),
              ),

              // Telepon
              _buildTextField(
                controller: _teleponController,
                label: 'No. Telepon (Opsional)',
                hint: 'Contoh: 08123456789',
                icon: Icons.phone,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: _simpanData,
                icon: const Icon(Icons.save),
                label: const Text(
                  'SIMPAN DATA',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),

              const SizedBox(height: 8),

              OutlinedButton.icon(
                onPressed: _resetForm,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Form'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters, 
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        inputFormatters: inputFormatters, 
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.blue,
              width: 2,
            ),
          ),
          errorBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
          ),
        ),
      ),
    );
  }
}