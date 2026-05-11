import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/pages/cvDigital/hasil_cv_digital_page.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/input_custom.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import 'package:simpel/widgets/popup_custom.dart';
import '../../widgets/data_bio.dart';

import '../../../widgets/navbar_dash.dart';

class CvDigitalPage extends StatefulWidget {
  const CvDigitalPage({super.key});

  @override
    State<CvDigitalPage> createState() => _CvDigitalPageState();
  }

  class _CvDigitalPageState extends State<CvDigitalPage> {
  
  // ===== DATA DIRI =====
  final _namaController = TextEditingController();
  final _domisiliController = TextEditingController();
  final _provinsiController = TextEditingController();
  final _kodePosController = TextEditingController();
  final _emailController = TextEditingController();
  final _linkedinController = TextEditingController();
  final _portofolioController = TextEditingController();
  final _profilController = TextEditingController();

  // ===== PENDIDIKAN =====
  final _universitasController = TextEditingController();
  final _jurusanController = TextEditingController();
  final _tahunMasukController = TextEditingController();
  final _tahunLulusController = TextEditingController();
  final _ipkController = TextEditingController();
  final _prestasiController = TextEditingController();

  // ===== PENGALAMAN KERJA =====
  final _perusahaanController = TextEditingController();
  final _posisiKerjaController = TextEditingController();
  final _statusKerjaController = TextEditingController();
  final _mulaiKerjaController = TextEditingController();
  final _selesaiKerjaController = TextEditingController();
  final _deskripsiKerjaController = TextEditingController();

  // ===== PENGALAMAN ORGANISASI =====
  final _organisasiController = TextEditingController();
  final _posisiOrganisasiController = TextEditingController();
  final _mulaiOrganisasiController = TextEditingController();
  final _selesaiOrganisasiController = TextEditingController();
  final _deskripsiOrganisasiController = TextEditingController();

  // ===== PELATIHAN & SERTIFIKASI =====
  final _sertifikasiController = TextEditingController();
  final _lembagaController = TextEditingController();
  final _tahunTerbitController = TextEditingController();
  final _berlakuHinggaController = TextEditingController();

  // ===== KEAHLIAN & ALAT =====
  final _keahlianController = TextEditingController();

  // Dispose wajib dipanggil untuk membersihkan controller 
  @override
  void dispose() {
    _namaController.dispose();
    _domisiliController.dispose();
    _provinsiController.dispose();
    _kodePosController.dispose();
    _emailController.dispose();
    _linkedinController.dispose();
    _portofolioController.dispose();
    _profilController.dispose();
    _universitasController.dispose();
    _jurusanController.dispose();
    _tahunMasukController.dispose();
    _tahunLulusController.dispose();
    _ipkController.dispose();
    _prestasiController.dispose();
    _perusahaanController.dispose();
    _posisiKerjaController.dispose();
    _statusKerjaController.dispose();
    _mulaiKerjaController.dispose();
    _selesaiKerjaController.dispose();
    _deskripsiKerjaController.dispose();
    _organisasiController.dispose();
    _posisiOrganisasiController.dispose();
    _mulaiOrganisasiController.dispose();
    _selesaiOrganisasiController.dispose();
    _deskripsiOrganisasiController.dispose();
    _sertifikasiController.dispose();
    _lembagaController.dispose();
    _tahunTerbitController.dispose();
    _berlakuHinggaController.dispose();
    _keahlianController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'CV Digital',
        showBack: true,
        showLogout: false,
        showNotification: false,
        titleStyle: AppTextStyle.title,
      ),
      body: Column(
        children: [
          LogoHalaman(imagePath: 'assets/images/document-online.png'),
          const SizedBox(height: 40),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 32.0,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: ListView(
                children: [
                  DataBio(
                    title: 'Afrizal Maulana Sulton',
                    subtitle: '7899996721',
                    ket: 'afrizal24@gmail.com',
                    image: AssetImage('assets/images/foto.png'),
                  ),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //DATA DIRI
                      Text('Data Diri', style: AppTextStyle.subCV),
                      const SizedBox(height: 5),
                      InputCustom(label: 'Nama Lengkap', name: '', controller: _namaController),
                      InputCustom(label: 'Domisili', name: '', controller: _domisiliController),
                      Row(
                        children: [
                          Expanded(
                            child: InputCustom(label: 'Provinsi', name: '', controller: _provinsiController),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InputCustom(label: 'Kode Pos', name: '', controller: _kodePosController),
                          ),
                        ],
                      ),

                      InputCustom(label: 'Email', name: '', controller: _emailController),

                      Row(
                        children: [
                          Expanded(
                            child: InputCustom(label: 'LinkedIn', name: '', controller: _linkedinController,),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InputCustom(
                              label: 'Portofolio (Kalau ada)',
                              name: '',
                              controller: _portofolioController,
                            ),
                          ),
                        ],
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Profil', style: AppTextStyle.labelForm),
                          const SizedBox(height: 8),
                          TextField(
                            maxLines: 5,
                            controller: _profilController,
                            decoration: InputDecoration(
                              hintText: 'Ketik disini',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      //PENDIDIKAN
                      Text('Pendidikan', style: AppTextStyle.subCV),
                      const SizedBox(height: 5),
                      InputCustom(label: 'Nama Universitas', name: '', controller: _universitasController),
                      InputCustom(label: 'Jurusan', name: '', controller: _jurusanController),
                      Row(
                        children: [
                          Expanded(
                            child: InputCustom(label: 'Tahun Masuk', name: '', controller: _tahunMasukController),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InputCustom(label: 'Tahun Lulus', name: '', controller: _tahunLulusController),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InputCustom(
                              label: 'IPK (4.00 dari 4.00)',
                              name: '',
                              controller: _ipkController,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Prestasi', style: AppTextStyle.labelForm),
                          const SizedBox(height: 8),
                          TextField(
                            maxLines: 5,
                            controller: _prestasiController,
                            decoration: InputDecoration(
                              hintText: 'Ketik disini',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      //PENGALAMAN KERJA
                      Text('Pengalaman Kerja', style: AppTextStyle.subCV),
                      const SizedBox(height: 5),
                      InputCustom(label: 'Nama Perusahaan', name: '', controller: _perusahaanController),
                      Row(
                        children: [
                          Expanded(
                            child: InputCustom(label: 'Posisi', name: '', controller: _posisiKerjaController),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InputCustom(label: 'Status', name: '', controller: _statusKerjaController),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: InputCustom(label: 'Bulan Tahun', name: '', controller: _mulaiKerjaController),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InputCustom(label: 'Sampai Kapan', name: '', controller: _selesaiKerjaController),
                          ),
                        ],
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Deskripsi tugas kerja',
                            style: AppTextStyle.labelForm,
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            maxLines: 5,
                            controller: _deskripsiKerjaController,
                            decoration: InputDecoration(
                              hintText: 'Ketik disini',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      //PENGALAMAN ORGANISASI
                      Text('Pengalaman Organisasi', style: AppTextStyle.subCV),
                      const SizedBox(height: 5),
                      InputCustom(label: 'Nama Organisasi', name: '', controller: _organisasiController),
                      InputCustom(label: 'Posisi', name: '', controller: _posisiOrganisasiController),
                      Row(
                        children: [
                          Expanded(
                            child: InputCustom(label: 'Bulan Tahun', name: '', controller: _mulaiOrganisasiController),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InputCustom(label: 'Sampai Kapan', name: '', controller: _selesaiOrganisasiController),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Deskripsi tugas',
                            style: AppTextStyle.labelForm,
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            maxLines: 5,
                            controller: _deskripsiOrganisasiController,
                            decoration: InputDecoration(
                              hintText: 'Ketik disini',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      //PELATIHAN SERTIFIKASI
                      Text(
                        'Pelatihan & Sertifikasi',
                        style: AppTextStyle.subCV,
                      ),
                      const SizedBox(height: 5),
                      InputCustom(label: 'Nama Sertifikasi', name: '', controller: _sertifikasiController),
                      InputCustom(label: 'Nama Lembaga', name: '', controller: _lembagaController),
                      Row(
                        children: [
                          Expanded(
                            child: InputCustom(label: 'Tahun Terbit', name: '', controller: _tahunTerbitController),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: InputCustom(
                              label: 'Berlaku Hingga',
                              name: '',
                              controller: _berlakuHinggaController,
                            ),
                          ),
                        ],
                      ),

                      //KEAHLIAN DAN ALAT
                      Text('Keahlian & Alat', style: AppTextStyle.subCV),
                      const SizedBox(height: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            maxLines: 5,
                            controller: _keahlianController,
                            decoration: InputDecoration(
                              hintText: 'Ketik disini',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  AppButton(
                    text: 'Cetak CV Digital',
                    height: 40,
                    mode: AppButtonMode.fullWidthNoIcon,
                    onPressed: () {
                      showPopupCustom(
                        context: context,
                        title: 'CV Digital',
                        message: 'CV digital telah berhasil dibuat',
                        onButtonPressed: () {
                          Navigator.of(context, rootNavigator: true).pop(); // tutup popup
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => HasilCvDigitalPage(
                                cvData: {
                                  'namaLengkap': _namaController.text,
                                  'domisili': _domisiliController.text,
                                  'provinsi': _provinsiController.text,
                                  'kodePos': _kodePosController.text,
                                  'email': _emailController.text,
                                  'linkedin': _linkedinController.text,
                                  'portofolio': _portofolioController.text,
                                  'profil': _profilController.text,
                                  'universitas': _universitasController.text,
                                  'jurusan': _jurusanController.text,
                                  'tahunMasuk': _tahunMasukController.text,
                                  'tahunLulus': _tahunLulusController.text,
                                  'ipk': _ipkController.text,
                                  'prestasi': _prestasiController.text,
                                  'perusahaan': _perusahaanController.text,
                                  'posisi': _posisiKerjaController.text,
                                  'status': _statusKerjaController.text,
                                  'mulaiKerja': _mulaiKerjaController.text,
                                  'selesaiKerja': _selesaiKerjaController.text,
                                  'deskripsiKerja': _deskripsiKerjaController.text,
                                  'organisasi': _organisasiController.text,
                                  'posisiOrganisasi': _posisiOrganisasiController.text,
                                  'mulaiOrganisasi': _mulaiOrganisasiController.text,
                                  'selesaiOrganisasi': _selesaiOrganisasiController.text,
                                  'deskripsiOrganisasi': _deskripsiOrganisasiController.text,
                                  'sertifikasi': _sertifikasiController.text,
                                  'lembaga': _lembagaController.text,
                                  'tahunTerbit': _tahunTerbitController.text,
                                  'berlakuHingga': _berlakuHinggaController.text,
                                  'keahlian': _keahlianController.text,
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Edit CV Digital',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
