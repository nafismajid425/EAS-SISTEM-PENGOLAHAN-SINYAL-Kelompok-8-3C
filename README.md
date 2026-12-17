# E-NOSE PINN & DSP Dashboard — EAS Sistem Pengolahan Sinyal (ITS 2026/2027)

Proyek kelompok **3 anggota** untuk Tugas Evaluasi Akhir Semester (EAS) Sistem Pengolahan Sinyal: **Physics-Informed Neural Network (PINN) untuk Sinyal Larik Sensor Gas** menggunakan Python & PyTorch, dilengkapi **Dashboard Interaktif Streamlit + Plotly** serta **GUI Desktop CustomTkinter + Gnuplot**.

## Pembagian Tugas Kelompok (3 Anggota → 1 Output GitHub)

| Anggota | Dataset | Tanggung Jawab Kode & Analisis | Luaran JSON |
| :--- | :--- | :--- | :--- |
| **Anggota 1** | **UCI 308** (*Flow Modulation*) | `backend/part1_pipeline.py` (Bagian 1.6) & `backend/models/pinn_uci308.py` (Bagian 4: P3 Autograd PINN) | `outputs/json/part4_results.json` |
| **Anggota 2** | **UCI 270** (*Sensor Drift 36 Bulan*) | `backend/models/drift_uci270.py` (Bonus B.1–B.3: EMA & Decoder Hukum Pangkat) | `outputs/json/bonus_drift_results.json` |
| **Anggota 3** | **UCI 322** (*Dynamic Gas Mixtures*) | `backend/part1_pipeline.py` (Bagian 1.1–1.5) & `backend/models/pinn_uci322.py` (Bagian 2 P1 & Bagian 3 P2) | `outputs/json/part1_metrics.json`, `part2_metrics.json`, `part3_results.json` |

---

## Cara Menjalankan Dashboard & Pipeline

Di Windows, buka folder yang memuat `backend`, `config.toml` dan `streamlit_dashboard.py`. Jalankan `setup_and_run.bat` pada komputer baru dengan Python 3.10+ terpasang. Untuk penggunaan berikutnya, klik dua kali `run_streamlit_dashboard.bat`. Biarkan terminal terbuka dan ikuti alamat yang tercetak di sana. Tekan Ctrl+C untuk berhenti.

Di VS Code pilih interpreter `.venv/Scripts/python.exe`. Untuk perintah manual di PowerShell, aktifkan dengan `.\.venv\Scripts\Activate.ps1` atau ganti `python` dengan `.\.venv\Scripts\python.exe`.

### 1. Instalasi Dependensi
```bash
python -m pip install -r requirements.txt
```

### 2. Menjalankan Dashboard Web Interaktif (Direkomendasikan — Adjust Parameter & Kombinasi Tim)
```bash
python -m streamlit run streamlit_dashboard.py
```
Dashboard ini menyediakan slider dan kontrol interaktif untuk menyesuaikan parameter DSP/PINN secara langsung dan menggabungkan hasil ketiga dataset dalam satu tampilan.

### 3. Menjalankan Desktop GUI (CustomTkinter + Gnuplot 300 DPI)
```bash
python dashboard_app.py
```
Untuk GUI desktop, gunakan perintah di atas setelah mengaktifkan lingkungan Python.

### 4. Satu Perintah per Bagian (Sesuai Ketentuan PDF Bagian 7)
```bash
python eas_data.py                # Cek ukuran 3 dataset & bangun cache 1 Hz UCI 322
python eas_pinn.py --part 1       # Bagian 1: Prapemrosesan DSP & Verifikasi SciPy
python eas_pinn.py --part 2       # Bagian 2: P1 System ID (membutuhkan PyTorch)
python eas_pinn.py --part 3       # Bagian 3: P2 Inverse PINN Grid (membutuhkan PyTorch)
python eas_pinn.py --part 4       # Bagian 4: P3 Continuous-Time Autograd PINN (PyTorch)
python eas_pinn.py --part bonus   # Bonus: Drift 36 Bulan UCI 270
python eas_pinn.py --part all     # Jalankan semua bagian berurutan
```

### 5. Pengujian Otomatis (`pytest`)
```bash
python -m pytest -v tests/test_suite.py
```

---

## Alur Sinkronisasi GitHub untuk 3 Anggota

Git mengabaikan .venv, ZIP dan berkas mentah UCI 322. Simpan kode, konfigurasi, hasil JSON, data 308 dan 270 serta cache 322 bersama di repositori. Untuk memproses ulang data asli, ekstrak ethylene_CO.txt dan ethylene_methane.txt ke Datasheets/uci322/ dari [UCI 322](https://archive.ics.uci.edu/dataset/322/). Pastikan sumber yang tertera adalah real_uci322. Jangan gunakan data sintetis untuk laporan. Anggota 1 dan 3 perlu mengoordinasikan perubahan pada part1_pipeline.py dan part1_metrics.json.

```bash
# 1. Inisialisasi oleh Ketua/Anggota 1 (sekali saja)
git init
git add .
git commit -m "Inisialisasi proyek EAS SPS PINN & Dashboard"
git branch -M main
git remote add origin https://github.com/<username>/<repo-name>.git
git push -u origin main

# 2. Anggota lain clone & bekerja pada branch masing-masing
git clone https://github.com/<username>/<repo-name>.git
git checkout -b feat/anggota2-uci270   # atau feat/anggota3-uci322

# 3. Setelah selesai mengolah bagiannya, commit JSON & kode lalu Pull Request ke main
git add backend/ outputs/json/
git commit -m "Update hasil dan analisis UCI 270"
git push origin feat/anggota2-uci270
```
Setelah di-merge ke `main`, cukup jalankan `git pull origin main` dan buka `python -m streamlit run streamlit_dashboard.py` untuk melihat hasil gabungan ketiga anggota.

