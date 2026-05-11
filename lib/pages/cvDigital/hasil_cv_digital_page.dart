import 'package:flutter/material.dart';
import 'package:simpel/core/theme/colors.dart';
import 'package:simpel/core/theme/text_style.dart';
import 'package:simpel/widgets/app_button.dart';
import 'package:simpel/widgets/logo_halaman.dart';
import 'package:simpel/widgets/popup_custom.dart';


import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../widgets/navbar_dash.dart';

const Map<String, String> dummyCvData = {
  'namaLengkap': 'Nanda Christian',
  'domisili': 'Semarang',
  'provinsi': 'Jawa Tengah',
  'kodePos': '50198',
  'email': 'admin@gmail.com',
  'linkedin': 'linkedin.com/in/nanda',
  'portofolio': 'github.com/nanda',
  'profil': 'Fresh graduate Flutter Developer',

  'universitas': 'Universitas Diponegoro',
  'jurusan': 'Teknik Informatika',
  'tahunMasuk': '2020',
  'tahunLulus': '2024',
  'ipk': '3.80',
  'prestasi': 'Juara 1 Lomba Coding',

  'perusahaan': 'PT Teknologi Indonesia',
  'posisi': 'Mobile Developer',
  'status': 'Fulltime',
  'mulaiKerja': '2024',
  'selesaiKerja': 'Sekarang',
  'deskripsiKerja': 'Mengembangkan aplikasi Flutter',

  'organisasi': 'Himpunan Mahasiswa',
  'posisiOrganisasi': 'Ketua',
  'mulaiOrganisasi': '2021',
  'selesaiOrganisasi': '2022',
  'deskripsiOrganisasi': 'Memimpin kegiatan kampus',

  'sertifikasi': 'Flutter Developer',
  'lembaga': 'Dicoding',
  'tahunTerbit': '2023',
  'berlakuHingga': '2026',

  'keahlian': 'Flutter, Dart, Firebase, UI/UX',
};

class HasilCvDigitalPage extends StatelessWidget {
  final Map<String, String>? cvData;

  const HasilCvDigitalPage({super.key, required this.cvData});

  Future<pw.Document> _buildPdf() async {
  final pdf = pw.Document();

  final Map<String, String> data =
    (cvData == null ||
     cvData!.isEmpty ||
     cvData!.values.every((v) => v.trim().isEmpty))
        ? dummyCvData
        : cvData!;

  // Style
  final headerStyle = pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold);
  final labelStyle = pw.TextStyle(fontSize: 9);
  final titleStyle = pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold);

  // Fungsi baris tabel 2 kolom
  pw.TableRow buildRow(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Padding(
          padding: const pw.EdgeInsets.all(4),
          child: pw.Text(label, style: labelStyle),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.all(4),
          child: pw.Text(': ${value}', style: labelStyle),
        ),
      ],
    );
  }

  // Fungsi section header
  pw.Widget buildSectionHeader(String title) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 6),
      decoration: const pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(width: 1)),
      ),
      child: pw.Text(title, style: headerStyle),
    );
  }

  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(32),
      build: (context) => [

        // JUDUL
        pw.Center(
          child: pw.Text('DAFTAR RIWAYAT HIDUP', style: titleStyle),
        ),
        pw.SizedBox(height: 16),

        // DATA DIRI
        buildSectionHeader('DATA DIRI'),
        pw.SizedBox(height: 4),
        pw.Table(
          border: pw.TableBorder.all(width: 0.5, color: PdfColors.grey400),
          columnWidths: {
            0: const pw.FlexColumnWidth(2),
            1: const pw.FlexColumnWidth(3),
          },
          children: [
            buildRow('Nama Lengkap', data['namaLengkap'] ?? ''),
            buildRow('Domisili', data['domisili'] ?? ''),
            buildRow('Provinsi', data['provinsi'] ?? ''),
            buildRow('Kode Pos', data['kodePos'] ?? ''),
            buildRow('Email', data['email'] ?? ''),
            buildRow('LinkedIn', data['linkedin'] ?? ''),
            buildRow('Portofolio', data['portofolio'] ?? ''),
          ],
        ),
        pw.SizedBox(height: 6),
        pw.Text('Profil:', style: headerStyle),
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(6),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(width: 0.5, color: PdfColors.grey400),
          ),
          child: pw.Text(data['profil'] ?? '', style: labelStyle),
        ),
        pw.SizedBox(height: 12),

        // PENDIDIKAN
        buildSectionHeader('PENDIDIKAN'),
        pw.SizedBox(height: 4),
        pw.Table(
          border: pw.TableBorder.all(width: 0.5, color: PdfColors.grey400),
          columnWidths: {
            0: const pw.FlexColumnWidth(2),
            1: const pw.FlexColumnWidth(3),
          },
          children: [
            buildRow('Universitas', data['universitas'] ?? ''),
            buildRow('Jurusan', data['jurusan'] ?? ''),
            buildRow('Tahun Masuk', data['tahunMasuk'] ?? ''),
            buildRow('Tahun Lulus', data['tahunLulus'] ?? ''),
            buildRow('IPK', data['ipk'] ?? ''),
          ],
        ),
        pw.SizedBox(height: 6),
        pw.Text('Prestasi:', style: headerStyle),
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(6),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(width: 0.5, color: PdfColors.grey400),
          ),
          child: pw.Text(data['prestasi'] ?? '', style: labelStyle),
        ),
        pw.SizedBox(height: 12),

        // PENGALAMAN KERJA
        buildSectionHeader('PENGALAMAN KERJA'),
        pw.SizedBox(height: 4),
        pw.Table(
          border: pw.TableBorder.all(width: 0.5, color: PdfColors.grey400),
          columnWidths: {
            0: const pw.FlexColumnWidth(2),
            1: const pw.FlexColumnWidth(3),
          },
          children: [
            buildRow('Perusahaan', data['perusahaan'] ?? ''),
            buildRow('Posisi', data['posisi'] ?? ''),
            buildRow('Status', data['status'] ?? ''),
            buildRow('Mulai', data['mulaiKerja'] ?? ''),
            buildRow('Selesai', data['selesaiKerja'] ?? ''),
          ],
        ),
        pw.SizedBox(height: 6),
        pw.Text('Deskripsi Tugas:', style: headerStyle),
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(6),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(width: 0.5, color: PdfColors.grey400),
          ),
          child: pw.Text(data['deskripsiKerja'] ?? '', style: labelStyle),
        ),
        pw.SizedBox(height: 12),

        // PENGALAMAN ORGANISASI
        buildSectionHeader('PENGALAMAN ORGANISASI'),
        pw.SizedBox(height: 4),
        pw.Table(
          border: pw.TableBorder.all(width: 0.5, color: PdfColors.grey400),
          columnWidths: {
            0: const pw.FlexColumnWidth(2),
            1: const pw.FlexColumnWidth(3),
          },
          children: [
            buildRow('Organisasi', data['organisasi'] ?? ''),
            buildRow('Posisi', data['posisiOrganisasi'] ?? ''),
            buildRow('Mulai', data['mulaiOrganisasi'] ?? ''),
            buildRow('Selesai', data['selesaiOrganisasi'] ?? ''),
          ],
        ),
        pw.SizedBox(height: 6),
        pw.Text('Deskripsi Tugas:', style: headerStyle),
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(6),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(width: 0.5, color: PdfColors.grey400),
          ),
          child: pw.Text(data['deskripsiOrganisasi'] ?? '', style: labelStyle),
        ),
        pw.SizedBox(height: 12),

        // PELATIHAN & SERTIFIKASI
        buildSectionHeader('PELATIHAN & SERTIFIKASI'),
        pw.SizedBox(height: 4),
        pw.Table(
          border: pw.TableBorder.all(width: 0.5, color: PdfColors.grey400),
          columnWidths: {
            0: const pw.FlexColumnWidth(2),
            1: const pw.FlexColumnWidth(3),
          },
          children: [
            buildRow('Sertifikasi', data['sertifikasi'] ?? ''),
            buildRow('Lembaga', data['lembaga'] ?? ''),
            buildRow('Tahun Terbit', data['tahunTerbit'] ?? ''),
            buildRow('Berlaku Hingga', data['berlakuHingga'] ?? ''),
          ],
        ),
        pw.SizedBox(height: 12),

        // KEAHLIAN & ALAT
        buildSectionHeader('KEAHLIAN & ALAT'),
        pw.SizedBox(height: 4),
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(6),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(width: 0.5, color: PdfColors.grey400),
          ),
          child: pw.Text(data['keahlian'] ?? '', style: labelStyle),
        ),
      ],
    ),
  );

  return pdf;
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: const AppNavbarDash(
        title: 'Hasil CV Digital',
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
              child: Column(
                children: [
                  Center(
                    child: Text(
                      'Hasil CV Digital',
                      style: AppTextStyle.subtitle,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ClipRect(
                      child: PdfPreview(
                        build: (format) async {
                          final doc = await _buildPdf();
                          return doc.save();
                        },
                        allowPrinting: true,
                        allowSharing: true,
                        canChangePageFormat: false,
                        canChangeOrientation: false,
                        maxPageWidth: 800,
                      ),
                    ),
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
                        message: 'CV digital telah berhasil dicetak',
                        onButtonPressed: () {
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Edit CV Digital',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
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
