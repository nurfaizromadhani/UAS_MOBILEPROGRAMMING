import 'package:flutter/material.dart';

class AutocompletespinPage extends StatefulWidget {
  const AutocompletespinPage({super.key});

  @override
  State<AutocompletespinPage> createState() =>
      _CompleteFormPageState();
}

class _CompleteFormPageState
    extends State<AutocompletespinPage> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _universityController =
      TextEditingController();

  final TextEditingController _majorController =
      TextEditingController();

  String? _selectedEducationLevel;
  String? _selectedYear;

  final List<String> _universities = [
    'Universitas Indonesia',
    'Institut Teknologi Bandung',
    'Universitas Gadjah Mada',
    'Universitas Padjadjaran',
    'Universitas Airlangga',
    'Institut Pertanian Bogor',
    'Universitas Brawijaya',
    'Universitas Diponegoro',
    'Universitas Sebelas Maret',
    'Universitas Negeri Jakarta',
    'Universitas Pamulang',
  ];

  final List<String> _majors = [
    'Teknik Informatika',
    'Sistem Informasi',
    'Teknik Elektro',
    'Manajemen',
    'Akuntansi',
    'Hukum',
    'Kedokteran',
    'Psikologi',
    'Desain Komunikasi Visual',
    'Hubungan Internasional',
  ];

  final List<String> _educationLevels = [
    'SMA/Sederajat',
    'D3',
    'S1',
    'S2',
    'S3',
  ];

  final List<String> _years = [
    '2020',
    '2021',
    '2022',
    '2023',
    '2024',
    '2025',
    '2026',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],

      appBar: AppBar(
        title: const Text(
          'Form AutoComplete & Spinner',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(20),
          ),

          child: Padding(
            padding:
                const EdgeInsets.all(20),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(
                    "Informasi Mahasiswa",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          Colors.deepPurple,
                    ),
                  ),

                  const Divider(),

                  _buildAutocompleteField(
                    label: 'Universitas',
                    controller:
                        _universityController,
                    options:
                        _universities,
                    hint:
                        'Cari universitas...',
                    icon:
                        Icons.school,

                    onSelected:
                        (value) {
                      setState(() {
                        _universityController
                            .text = value;
                      });
                    },
                  ),

                  const SizedBox(
                      height: 24),

                  _buildAutocompleteField(
                    label: 'Jurusan',
                    controller:
                        _majorController,
                    options: _majors,
                    hint:
                        'Cari jurusan...',
                    icon:
                        Icons.book,

                    onSelected:
                        (value) {
                      setState(() {
                        _majorController
                            .text = value;
                      });
                    },
                  ),

                  const SizedBox(
                      height: 24),

                  _buildDropdownField(
                    label:
                        'Jenjang Pendidikan',
                    value:
                        _selectedEducationLevel,
                    items:
                        _educationLevels,
                    hint:
                        'Pilih pendidikan',
                    icon:
                        Icons.timeline,

                    onChanged:
                        (value) {
                      setState(() {
                        _selectedEducationLevel =
                            value;
                      });
                    },
                  ),

                  const SizedBox(
                      height: 24),

                  _buildDropdownField(
                    label:
                        'Tahun Masuk',
                    value:
                        _selectedYear,
                    items: _years,
                    hint:
                        'Pilih tahun masuk',
                    icon: Icons
                        .calendar_today,

                    onChanged:
                        (value) {
                      setState(() {
                        _selectedYear =
                            value;
                      });
                    },
                  ),

                  const SizedBox(
                      height: 32),

                  _buildSubmitButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAutocompleteField({
    required String label,
    required TextEditingController
        controller,
    required List<String> options,
    required String hint,
    required IconData icon,
    required Function(String)
        onSelected,
  }) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        Row(
          children: [
            Icon(
              icon,
              color:
                  Colors.deepPurple,
            ),
            const SizedBox(
                width: 8),

            Text(
              label,
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const Text(
              ' *',
              style: TextStyle(
                  color:
                      Colors.red),
            ),
          ],
        ),

        const SizedBox(height: 8),

        Autocomplete<String>(
          optionsBuilder:
              (textEditingValue) {

            if (textEditingValue
                .text.isEmpty) {
              return const Iterable<
                  String>.empty();
            }

            return options.where(
                (option) =>
                    option
                        .toLowerCase()
                        .contains(
                          textEditingValue
                              .text
                              .toLowerCase(),
                        ));
          },

          onSelected:
              onSelected,

          fieldViewBuilder:
              (
            context,
            fieldController,
            focusNode,
            onFieldSubmitted,
          ) {

            return TextFormField(
              controller:
                  fieldController,
              focusNode:
                  focusNode,

              decoration:
                  InputDecoration(
                hintText:
                    hint,

                prefixIcon:
                    Icon(icon),

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius
                          .circular(
                              12),
                ),
              ),

              validator:
                  (value) {
                if (value ==
                        null ||
                    value
                        .isEmpty) {
                  return 'Silakan isi $label';
                }
                return null;
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required String hint,
    required IconData icon,
    required Function(String?)
        onChanged,
  }) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Row(
          children: [
            Icon(icon,
                color: Colors
                    .deepPurple),

            const SizedBox(
                width: 8),

            Text(
              label,
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const Text(
              " *",
              style: TextStyle(
                  color:
                      Colors.red),
            ),
          ],
        ),

        const SizedBox(height: 8),

        DropdownButtonFormField<
            String>(
          value: value,

          hint: Text(hint),

          decoration:
              InputDecoration(
            border:
                OutlineInputBorder(
              borderRadius:
                  BorderRadius
                      .circular(
                          12),
            ),
          ),

          items: items.map(
              (item) {
            return DropdownMenuItem(
              value: item,
              child:
                  Text(item),
            );
          }).toList(),

          onChanged:
              onChanged,

          validator:
              (value) {
            if (value ==
                null) {
              return "Silakan pilih $label";
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,

      child: ElevatedButton(
        onPressed:
            _submitForm,

        style:
            ElevatedButton
                .styleFrom(
          backgroundColor:
              Colors
                  .deepPurple,
          foregroundColor:
              Colors.white,
        ),

        child: const Row(
          mainAxisAlignment:
              MainAxisAlignment
                  .center,

          children: [
            Icon(Icons.save),
            SizedBox(
                width: 10),
            Text(
              "Simpan Data",
            ),
          ],
        ),
      ),
    );
  }

  void _submitForm() {

    if (_formKey.currentState!
        .validate()) {

      showDialog(
        context: context,

        builder: (_) =>
            AlertDialog(
          title:
              const Text(
                  "Berhasil"),

          content:
              Column(
            mainAxisSize:
                MainAxisSize
                    .min,

            children: [

              _buildDetailRow(
                Icons.school,
                'Universitas',
                _universityController
                    .text,
              ),

              _buildDetailRow(
                Icons.book,
                'Jurusan',
                _majorController
                    .text,
              ),

              _buildDetailRow(
                Icons.timeline,
                'Jenjang',
                _selectedEducationLevel ??
                    '',
              ),

              _buildDetailRow(
                Icons.calendar_today,
                'Tahun',
                _selectedYear ??
                    '',
              ),
            ],
          ),

          actions: [

            TextButton(
              onPressed: () {

                Navigator.pop(
                    context);

                _resetForm();
              },

              child:
                  const Text(
                      "OK"),
            )
          ],
        ),
      );
    }
  }

  Widget _buildDetailRow(
      IconData icon,
      String label,
      String value) {

    return Padding(
      padding:
          const EdgeInsets.only(
              bottom: 8),

      child: Row(
        children: [

          Icon(icon,
              size: 18),

          const SizedBox(
              width: 8),

          Text(
              "$label : "),

          Expanded(
            child:
                Text(value),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    setState(() {
      _universityController
          .clear();

      _majorController
          .clear();

      _selectedEducationLevel =
          null;

      _selectedYear = null;
    });
  }

  @override
  void dispose() {
    _universityController
        .dispose();

    _majorController
        .dispose();

    super.dispose();
  }
}