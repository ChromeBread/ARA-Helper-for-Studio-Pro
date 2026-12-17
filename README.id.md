# ARA Helper for Studio Pro

[English](README.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | **Bahasa Indonesia** | [Français](README.fr.md) | [繁體中文](README.zh-TW.md)

Seperangkat alat dan catatan untuk Anda yang memakai plug-in ARA seperti Melodyne atau Synthesizer V di Fender Studio Pro 8.

- **Peluncur ARA**: membuat pintasan yang menjalankan Studio Pro dengan nama "Studio One.exe", sehingga plug-in ARA yang dibuat untuk Studio One mengenali host-nya dengan benar.
- **Skrip pengaturan fade**: menyalakan "Process Volume after Event Effects" secara otomatis saat Anda menambahkan Melodyne (atau plug-in lain pilihan Anda) sebagai Event FX.
- **Solusi menurut gejala**: penyebab dan cara mengatasi "sambungan antar-event jadi lebih keras" dan "akhir kata hilang" pada event yang memakai Melodyne.

Alat ini tidak pernah mengubah file milik Studio Pro. Alat ini hanya menambahkan file, jadi Anda selalu bisa kembali dengan bersih.

> Ini adalah alat tidak resmi buatan perorangan. Tidak berafiliasi dengan Fender, Celemony, maupun Dreamtonics.
> Semua yang tertulis di sini berasal dari pengujian kami sendiri: memakai Studio Pro seperti biasa dan mengukur audio hasil ekspor, berulang kali.

Nama menu dan tombol Studio Pro ditulis sesuai tampilan bahasa Inggris.

## Persiapan

Ada dua unduhan di [Releases](../../releases). Isinya sama, kecuali `ARAHelper.exe`.

| File | Untuk |
|---|---|
| `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` | Kebanyakan orang. Klik dua kali `ARAHelper.exe` untuk membuka jendela |
| `ARA_Helper_for_Studio_Pro_1.1.0.zip` | Yang lebih suka tidak menjalankan exe. Jendela dibuka dari skrip PowerShell |

1. Unduh salah satunya dan ekstrak di mana saja.
2. Sebelum pertama kali dipakai:
   - **Versi exe**: `ARAHelper.exe` tidak memiliki tanda tangan digital, jadi Windows SmartScreen atau antivirus mungkin memberi peringatan. Jika muncul "Windows melindungi PC Anda", tekan "Info selengkapnya" → "Tetap jalankan". `ARAHelper.exe` hanya membuka `ARAHelperGUI.ps1` di folder yang sama tanpa jendela konsol. Semua pekerjaan dilakukan oleh skrip, yang isinya bisa dibaca sebagai teks.
   - **Versi skrip**: klik kanan `ARAHelper.ps1` dan `ARAHelperGUI.ps1` → Properties → centang "Unblock" di bagian bawah → OK. Windows kadang memblokir skrip yang diunduh dari internet, untuk berjaga-jaga. Langkah ini membuka blokir tersebut.

Jendela dan pesan bisa ditampilkan dalam English, 日本語, 한국어, Bahasa Indonesia, Français, dan 繁體中文. Pilih di "Language" di kanan atas jendela. Pertama kali, jendela terbuka dalam bahasa tampilan Windows Anda (English jika bukan salah satu dari bahasa tersebut).

## Menggunakan jendela

Klik dua kali `ARAHelper.exe` (versi exe). Di versi skrip, klik kanan `ARAHelperGUI.ps1` lalu pilih "Run with PowerShell".

1. Periksa "Lokasi Studio Pro". Jika kosong, pakai "Telusuri..." untuk memilih `Studio Pro.exe`.
2. Centang opsi yang Anda inginkan lalu tekan "Buat". Jika perlu hak administrator, Anda akan ditanya apakah jendela dibuka ulang sebagai administrator.
3. Tekan "Jalankan" untuk menjalankannya sebagai Studio One.exe. Setelah itu Anda bisa menjalankannya dari pintasan "Studio Pro (ARA Helper)" di desktop.

<p><img src="docs/images/tool-window-en.png" alt="Jendela ARA Helper" width="280"></p>

**Setelah memperbarui Studio Pro, tekan "Buat" lagi.** Tautan lama dipindahkan ke Recycle Bin lalu dibuat yang baru.

**Cara memeriksa bahwa yang berjalan adalah Studio One.exe**
- Di Task Manager, buka tab "Details". Jika kolom "Name" bertuliskan `Studio One.exe`, berarti berhasil.
- Tab "Processes" dan judul jendela tetap bertuliskan "Studio Pro". Itu normal, karena filenya sama.

<p><img src="docs/images/taskmgr-details-ja.png" alt="Studio One.exe di tab Details pada Task Manager"></p>

Pengaturan (`%APPDATA%\Fender\Studio Pro 8`) dipakai bersama dengan Studio Pro yang biasa.

## Mengatasi masalah menurut gejala

### Beberapa istilah dulu

| Istilah | Arti |
|---|---|
| Event | Satu blok audio di trek (bagian yang bergambar gelombang). |
| Crossfade | Di tempat dua event bertumpuk, suara pertama mengecil sementara suara berikutnya membesar, sehingga tersambung mulus. Garis berbentuk "X" muncul di bagian yang bertumpuk. |
| Tombol X | Pilih event lalu tekan X untuk memberi crossfade pada tumpukan dan sambungan (sama dengan "Create Crossfades" di menu). |
| Render | Menulis suara yang diedit di Melodyne dsb. menjadi file audio biasa dan mengganti event dengannya. Dilakukan dengan tombol di bagian Event FX pada Inspector. |

<p><img src="docs/images/crossfade-before-en.png" alt="Dua event yang hanya bertumpuk (tanpa crossfade)"> <img src="docs/images/crossfade-after-en.png" alt="Setelah menekan X (crossfade pada tumpukan)"></p>

Kiri: event yang hanya bertumpuk. Kanan: setelah memilih keduanya dan menekan X.

### Gejala dan solusinya

**A. Plug-in ARA hanya menyediakan sebagian fiturnya / tidak berjalan di Studio Pro**
→ Gunakan [peluncur ARA](#menggunakan-jendela).

**Untuk pengguna Synthesizer V** (diperiksa dengan Synthesizer V Studio 2 Pro 2.3.1)
- Jika dijalankan lewat peluncur, Synthesizer V mengenali Studio Pro sebagai "Studio One". Jika dijalankan seperti biasa, tertulis "Unknown". Anda bisa memeriksanya di Synthesizer V pada Menu → Help → About, di kolom "Host".
- Di 2.3.1, mode ARA penuh tetap berjalan walau dijalankan seperti biasa, dan audio hasil ekspor sama persis di kedua cara. Untuk versi lama (2.1–2.2) ada laporan bahwa mode penuh tidak berjalan jika dijalankan seperti biasa. Peluncur membantu jika Anda memakai versi lama, atau jika versi mendatang menjadi lebih ketat.
- Lagu yang disimpan dengan Synthesizer V tetap menyimpan suara nyanyian, dengan cara apa pun lagu itu dibuat atau dibuka.

<p><img src="docs/images/sv-host-studio-one-ja.png" alt="Kolom Host: Studio One"> <img src="docs/images/sv-host-unknown-ja.png" alt="Kolom Host: Unknown"></p>

Kiri: dijalankan lewat peluncur. Kanan: dijalankan seperti biasa. ("ホスト" berarti "Host".)

**B. Suara tiba-tiba lebih keras atau terdengar dobel di sambungan antar-event**
(Nada yang dikoreksi di Melodyne juga bisa terdengar seperti kembali ke aslinya.)
- **Penyebab**: crossfade di sambungan hilang, sehingga suara sebelumnya dan berikutnya sama-sama berbunyi sampai habis. Ini terjadi setelah operasi seperti:
  - memotong event (Alt+X) di dalam tumpukan crossfade
  - menarik pegangan fade terlalu jauh
  - memanjangkan tepi event sehingga hanya bertumpuk dengan event berikutnya
- **Solusi**: pilih semua event yang tersambung lalu tekan **tombol X**.
- Editan Melodyne Anda tidak hilang. Setelah menekan X, suaranya kembali benar.

<p><img src="docs/images/split-lost-fade-en.png" alt="Tepat setelah memotong di dalam crossfade"></p>

Tepat setelah memotong dengan Alt+X di dalam tumpukan crossfade. Event sebelah kanan tidak punya fade-in.

**C. Akhir kata hilang atau terpotong**
Terutama "tadi masih terdengar, tapi hilang setelah di-render" atau "setelah diganti dengan take lain".
- **Penyebab**: akhir event sebelumnya terselip di bawah event berikutnya. Selama Melodyne terpasang di event itu, bagian tersebut tetap berbunyi. Setelah Anda me-render, atau menggantinya dengan event tanpa Melodyne, bagian itu tertutup event berikutnya dan berhenti berbunyi.
- **Solusi**: pilih event yang bertumpuk lalu tekan **tombol X**. Akhir kata kini menyambung mulus ke suara berikutnya.
- Cara lain, menyalakan "Play overlaps" di Inspector trek juga membuat akhir kata berbunyi. Namun setiap tumpukan di trek itu akan membunyikan kedua suara, yang bisa membuat suara dobel di sambungan lain. Biasanya tombol X adalah pilihan yang lebih baik.

<p><img src="docs/images/play-overlaps-en.png" alt="Play overlaps di Inspector trek"></p>

**D. Fade atau volume event tidak bekerja dengan benar pada event yang memakai Melodyne**
- **Penyebab**: volume event dan fade diatur untuk diterapkan **sebelum** pemrosesan Melodyne.
- **Solusi**: pilih event, lalu di bagian Event FX pada Inspector, buat ikon di kiri "Tail" menjadi oranye (nyala). Untuk menyalakannya otomatis setiap kali menambahkan Melodyne, gunakan [skrip pengaturan fade](#skrip-pengaturan-fade).
- Di Studio Pro 8.2.2, "Edit with Melodyne" (Ctrl+M) yang biasa sudah menyalakannya.

<p><img src="docs/images/eventfx-tail-on-en.png" alt="Ikon di kiri Tail berwarna oranye (nyala)"> <img src="docs/images/eventfx-tail-off-en.png" alt="Ikon di kiri Tail berwarna putih (mati)"></p>

Kiri: nyala (oranye). Kanan: mati (putih).

**E. Saat streaming, jendela Studio Pro menjadi hitam / jendela plug-in tidak tampil**
→ Lihat [Jika Anda menangkap layar di perangkat lunak streaming](#jika-anda-menangkap-layar-di-perangkat-lunak-streaming).

**Jika ragu**: setelah menumpuk atau memotong event yang memakai Melodyne, pilih semua event yang tersambung lalu tekan X. Ini mengatasi B dan C sekaligus.

## Skrip pengaturan fade

1. Di jendela, centang "Pasang juga skrip fade untuk Melodyne", tekan "Buat", lalu jalankan ulang Studio Pro.
2. Perintah baru "Audio → Insert Event FX (Volume after FX)" muncul. Pilih event audio lalu jalankan, dan Melodyne ditambahkan dengan "Process Volume after Event Effects" sudah menyala.
3. Untuk memakainya sebagai makro, muat `Macros\Melodyne (Volume after FX).studioonemacro` seperti dijelaskan di "Memuat makro" di bawah. Tetapkan pintasan keyboard dan pakai sebagai pengganti "Edit with Melodyne" yang biasa.

### Memuat makro

1. Buka "Studio Pro → Macro Organizer" dari menu Studio Pro.
2. Tekan "Show Macros Folder in Explorer/Finder" di bagian bawah, lalu salin file makro yang Anda inginkan (`.studioonemacro`) ke folder yang terbuka.
3. Tekan "Refresh" di Macro Organizer, dan makro muncul di daftar.
4. Di "Studio Pro → Keyboard Shortcuts...", pilih makro di bawah "Macros", masukkan tombol, lalu tekan "Assign". Pilih event dan tekan tombol itu untuk menjalankannya.

<p><img src="docs/images/macro-organizer-en.png" alt="Macro Organizer" width="420"></p>

Macro Organizer di Studio Pro 8.2.2 tidak punya tombol "Import"; memuat dengan cara ini berhasil.

### Memakainya dengan plug-in selain Melodyne

Anda bisa membuat makro yang sama untuk Synthesizer V atau plug-in lain.

1. Tambahkan plug-in yang ingin diotomatiskan sebagai Event FX seperti biasa, lalu simpan lagunya (tidak perlu merekam atau mengedit apa pun).
2. Tekan "Buat makro untuk plug-in lain..." lalu pilih lagu tersebut (`.song`).
3. Untuk setiap Event FX di lagu itu, makro bernama "nama plug-in (Volume after FX)" dibuat di folder `Macros`. Folder itu terbuka otomatis.
4. Muat makro yang Anda inginkan seperti dijelaskan di "Memuat makro" di atas.

- Lagu hanya dibaca, tidak pernah diubah.
- Jika makro dengan nama yang sama sudah ada, makro itu dibiarkan apa adanya.

### Perlu diketahui

- Di Studio Pro 8.2.2, "Edit with Melodyne" (Ctrl+M) standar sudah menyalakan pengaturan ini. Perintah ini membantu saat Anda menambahkan plug-in dengan cara lain yang membiarkannya mati, dan untuk lagu yang dibuat dengan versi lama.
- Di bagian Event FX pada Inspector, ikon di kiri "Tail" adalah pengaturan ini (oranye = nyala, putih = mati).
- Untuk event yang sudah memakai Melodyne, pilih event lalu centang "Process Volume after Event Effects" di Inspector secara manual (skrip hanya menyalakannya saat menambahkan plug-in).
- **Skrip ini tidak mengatasi gejala B dan C.** Atasi keduanya dengan tombol X.

## Jika Anda menangkap layar di perangkat lunak streaming

Penangkapan jendela di perangkat lunak streaming sering mengingat jendela bersama nama exe-nya. Jika dijalankan lewat peluncur, nama exe menjadi `Studio One.exe`, sehingga source yang sudah ada mungkin tidak lagi menemukan Studio Pro dan **siaran Anda bisa menampilkan layar hitam**.

- Buka pengaturan source dan pilih ulang jendelanya, yaitu yang bertanda `[Studio One.exe]`.
- Jika Anda bergantian antara menjalankan biasa dan lewat peluncur, menyiapkan dua source adalah pilihan aman.
- Penangkapan layar (seluruh monitor) tidak terpengaruh.

Jika penonton tidak bisa melihat jendela plug-in, periksa juga hal berikut:
- Plug-in yang dibuka sebagai jendela terpisah tidak tampil di penangkapan jendela. Buka di dalam Studio Pro, atau pakai penangkapan layar.
- Jika tetap hitam atau kosong walau di dalam Studio Pro, ganti metode penangkapan ke yang lebih baru, seperti "Windows 10 (1903 and up)".

## Copot pemasangan

Tekan "Copot..." di jendela. Konfirmasinya secara bawaan memilih "No". Alat ini hanya memindahkan yang dibuatnya sendiri **ke Recycle Bin**:

- `Studio One.exe` (hard link) di folder Studio Pro
- pintasan di desktop dan menu Start (termasuk yang bernama dari versi sebelumnya)
- skrip pengaturan fade (`Scripts\cbapps.volumeafterfx.package` di folder Studio Pro)
- bahasa yang Anda pilih di jendela (`%APPDATA%\CBApps\ARA Helper for Studio Pro`)

Dulu pernah ada game yang penghapus pemasangannya ikut menghapus folder yang tidak berhubungan. Agar hal seperti itu tidak terjadi, alat ini memeriksa setiap file yang dibuatnya berdasarkan nama, satu per satu, dan hanya memindahkannya ke Recycle Bin. Tidak ada yang dihapus permanen, jadi kesalahan bisa dibatalkan. Studio Pro dan pengaturannya tetap seperti semula.

**Hapus makro yang dimuat dari dalam Studio Pro.** Alat ini tidak menghapus makro yang Anda salin ke folder makro. Buka Macro Organizer di Studio Pro, pilih makro "... (Volume after FX)" lalu tekan "Delete". Jika Anda menetapkan pintasan keyboard, hapus dulu pintasannya: di "Studio Pro → Keyboard Shortcuts...", pilih makro di bawah "Macros", pilih tombolnya lalu tekan "Remove". Dalam pengujian kami, "Delete" menghapus file di folder makro, tetapi pintasannya tertinggal dan kembali lagi saat kami memuat makro yang sama.

Terakhir, pindahkan sendiri folder hasil ekstrak (`ARA_Helper_for_Studio_Pro`) ke Recycle Bin. File makro yang dibuat alat ini ada di dalamnya, jadi ikut terbuang.

## Persyaratan

- Windows 11 / Windows PowerShell 5.1
- Fender Studio Pro 8.2.2 (folder Studio Pro harus berada di drive NTFS)
- Plug-in yang diuji: Melodyne 5, Synthesizer V Studio 2 Pro 2.3.1

## Catatan lain

- **Data**: alat ini tidak mengumpulkan data apa pun, dan tidak tersambung ke internet. Satu-satunya yang disimpan adalah bahasa yang Anda pilih di jendela.
- **Pembaruan**: tidak ada pemeriksaan pembaruan atau pembaruan otomatis, dan tidak direncanakan. Unduh versi baru sendiri dari [Releases](../../releases).

## Lisensi dan kredit

- [MIT License](LICENSE)
- Pengembang: ChromeBread feat. BlackDream
- Fender, Studio Pro, dan Studio One adalah merek dagang atau merek dagang terdaftar milik Fender Musical Instruments Corporation. Melodyne adalah merek dagang milik Celemony Software GmbH. Synthesizer V adalah merek dagang milik Dreamtonics Co., Ltd.

---

## Lebih rinci (untuk pengembang)

Bagian berikut untuk pembaca yang ingin tahu lebih rinci, atau yang membuat skrip dan alat untuk Studio Pro. Semuanya dipastikan dengan mengoperasikan Studio Pro seperti biasa dan mengukur audio hasil ekspor.

### File

| File | Peran |
|---|---|
| `ARAHelper.ps1` | Skrip utama (baris perintah). Hard link, pintasan, pemasangan skrip, makro, dan copot pemasangan |
| `ARAHelperGUI.ps1` | Jendela. Memanggil `ARAHelper.ps1` di proses yang sama |
| `ARAHelper.exe` | Hanya di versi exe. Membuka `ARAHelperGUI.ps1` tanpa jendela konsol. Sumber: `launcher\Launcher.cs` |
| `lang\` | Teks untuk tiap bahasa. `en.psd1` adalah dasarnya; item yang tidak ada di bahasa lain tampil dalam bahasa Inggris |
| `FadeFix\` | Isi skrip pengaturan fade. Di-zip saat pemasangan dan ditaruh di folder `Scripts` milik Studio Pro |
| `Macros\` | Makro pengguna yang memanggil perintah di atas (sudah termasuk satu untuk Melodyne; makro untuk plug-in lain dibuat di sini lewat "buat makro untuk plug-in lain") |
| `tools\` | Skrip pengujian (membuat sinyal uji, mengukur level, mengukur nada). Tidak termasuk dalam zip rilis |
| `docs\images\` | Gambar layar untuk README ini |
| `build.ps1` | Membuat zip rilis. Tidak disertakan dalam zip rilis |

### Baris perintah

```powershell
powershell -ExecutionPolicy Bypass -File .\ARAHelper.ps1 [options]
```

| Opsi | Fungsinya |
|---|---|
| (tanpa opsi) | Menemukan Studio Pro otomatis lalu membuat hard link dan pintasan desktop |
| `-Path "D:\Apps\Studio Pro 8"` | Menentukan lokasi (folder atau exe) |
| `-StartMenu` | Membuat juga pintasan menu Start |
| `-InstallFadeFix` | Menaruh skrip pengaturan fade ke folder `Scripts` |
| `-MacroFromSong "song.song"` | Membuat makro untuk setiap Event FX di lagu ke folder `Macros` (tidak memerlukan lokasi Studio Pro maupun hak admin) |
| `-NoLaunch` | Tidak menanyakan "jalankan sekarang?" di akhir |
| `-Language ja` | Bahasa pesan (`en` / `ja` / `ko` / `id` / `fr` / `zh-TW`). Bawaan: bahasa yang dipilih di jendela, lalu bahasa tampilan Windows |
| `-Uninstall` | Memindahkan yang dibuatnya (hard link, pintasan, skrip pengaturan fade, pengaturan bahasa) ke Recycle Bin |

- Alat ini mencari di `C:\Program Files\Fender\Studio Pro 8\` dan `C:\Program Files\Fender\Studio Pro\`. Jika tidak ditemukan, alat ini menanyakan foldernya.
- Menulis ke Program Files memerlukan hak administrator. Jika tidak ada, muncul konfirmasi.

### Membuat skrip pengaturan fade sendiri (untuk disalin-tempel)

Anda bisa membuat skrip dan makro yang sama sendiri, tanpa alat ini. Semua isinya ada di sini.

1. Buat folder bernama `FadeFix` di mana saja, lalu simpan tiga file berikut di dalamnya (UTF-8).

   `FadeFix\VolumeAfterFx.js`
   ```js
   // Inserts an Event FX with "Process Volume after Event Effects" already ON (fadesAfterFx = true),
   // so event volume and fades are applied after Melodyne instead of before it.
   // Macro arguments: cid (plug-in class ID, default Melodyne), tail (seconds, default 0).

   // Celemony's fixed VST3 class ID for Melodyne (same on every PC)
   var kMelodyneCID = "{5653544D-6C70-676D-656C-6F64796E6520}";

   function VolumeAfterFxTask ()
   {
   	this.interfaces = [Host.Interfaces.IEditTask, Host.Interfaces.IPersistAttributes];
   	this.cid = kMelodyneCID;
   	this.tail = 0;

   	// IPersistAttributes (macro arguments)
   	this.storeValues = function (attributes)
   	{
   		attributes.setAttribute ("cid", this.cid);
   		attributes.setAttribute ("tail", this.tail);
   		return Host.Results.kResultOk;
   	}

   	this.restoreValues = function (attributes)
   	{
   		if(attributes.contains ("cid") && String (attributes.getAttribute ("cid")) != "")
   			this.cid = String (attributes.getAttribute ("cid"));
   		if(attributes.contains ("tail"))
   			this.tail = Number (attributes.getAttribute ("tail")) || 0;
   		return Host.Results.kResultOk;
   	}

   	// IEditTask
   	this.prepareEdit = function (context)
   	{
   		return Host.Results.kResultOk;
   	}

   	this.performEdit = function (context)
   	{
   		var fx = context.functions.root.createFunctions ("AudioEffectFunctions");
   		var iterator = context.iterator;
   		if(!fx || !iterator)
   			return Host.Results.kResultFailed;

   		var firstSlot = null;
   		while(!iterator.done ())
   		{
   			var audioEvent = iterator.next ();
   			var slot = fx.insertEventEffect (audioEvent, this.cid, true);
   			if(this.tail != 0)
   				fx.setEventEffectTail (audioEvent, this.tail);
   			if(!firstSlot)
   				firstSlot = slot;
   		}
   		if(firstSlot)
   			firstSlot.openEditor ();
   		return Host.Results.kResultOk;
   	}
   }

   function createInstance ()
   {
   	return new VolumeAfterFxTask;
   }
   ```

   `FadeFix\classfactory.xml`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <ClassFactory>
   	<Version name="Volume after FX" version="1.0.0" vendor="CBApps"/>

   	<!-- Shows up as command "Audio | Insert Event FX (Volume after FX)" (keyboard shortcuts and macros) -->
   	<ScriptClass
   		classID="{6C1E2B7A-3F4D-4E8B-9A51-2D7C0F8E4B93}"
   		category="EditTask"
   		subCategory="AudioEdit"
   		name="Insert Event FX (Volume after FX)"
   		sourceFile="VolumeAfterFx.js"
   		functionName="createInstance">
   		<Attribute id="menuGroup" value="AudioProcess"/>
   		<Attribute id="arguments" value="..."/>
   	</ScriptClass>
   </ClassFactory>
   ```

   `FadeFix\metainfo.xml`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <MetaInformation>
   	<Attribute id="Package:ID" value="cbapps.studiopro.volumeafterfx"/>
   	<Attribute id="Package:Name" value="Insert Event FX (Volume after FX)"/>
   	<Attribute id="Package:Version" value="1.0.0"/>
   </MetaInformation>
   ```

2. Pilih **tiga file di dalam** `FadeFix` (bukan foldernya), klik kanan → "Kompres ke" → "File ZIP", lalu ganti nama zip menjadi `cbapps.volumeafterfx.package`.
3. Tutup Studio Pro dan salin paket itu ke folder `Scripts` di folder Studio Pro (biasanya `C:\Program Files\Fender\Studio Pro 8\Scripts`). Jika Windows meminta izin administrator, tekan "Continue".
4. Jalankan Studio Pro. Perintah "Audio → Insert Event FX (Volume after FX)" akan muncul.
5. Untuk makronya, simpan isi berikut sebagai `Melodyne (Volume after FX).studioonemacro` lalu muat seperti di [Memuat makro](#memuat-makro).

   `Melodyne (Volume after FX).studioonemacro`
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <Macro title="Melodyne (Volume after FX)" group="Event FX" description="Insert Melodyne as Event FX with Process Volume after Event Effects ON">
   	<CommandElement category="Audio" name="Insert Event FX (Volume after FX)">
   		<CommandArgument name="cid" value="{5653544D-6C70-676D-656C-6F64796E6520}"/>
   		<CommandArgument name="tail" value="0"/>
   	</CommandElement>
   </Macro>
   ```

Untuk plug-in lain, ganti nilai `cid` dengan class ID plug-in itu, dan nama di `title`. Untuk mengetahui class ID, tambahkan plug-in itu sebagai Event FX, simpan lagunya, salin file `.song` dan ganti ekstensi salinannya menjadi `.zip` (lagu adalah zip). Di dalamnya, `Song\mediapool.xml` memuatnya sebagai `classID="{...}"`. `tail` adalah tail Event FX dalam detik; 0 berarti tidak diubah.

### Cara kerja peluncur ARA

- Dalam pengujian kami, beberapa plug-in ARA mengenali host secara berbeda tergantung nama exe yang dipakai untuk menjalankan Studio Pro. Dengan Synthesizer V Studio 2 Pro 2.3.1, kolom "Host" di About menampilkan "Unknown" saat dijalankan sebagai `Studio Pro.exe`, dan "Studio One" saat dijalankan sebagai `Studio One.exe`.
- Karena itu peluncur membuat hard link NTFS bernama `Studio One.exe` di folder Studio Pro dan menjalankannya. Filenya sama, jadi tidak memakai ruang disk tambahan.
- Hard link menunjuk ke file sebagaimana adanya saat link dibuat. Setelah Studio Pro diperbarui, link masih menunjuk ke file lama, jadi harus dibuat ulang. Peluncur memeriksa dengan `fsutil hardlink list` apakah filenya sama, dan jika tidak, memindahkan link lama ke Recycle Bin lalu membuat yang baru.
- Folder pengaturan dipakai bersama apa pun nama exe-nya. Hanya nama file log yang berubah: `Studio One.log`, bukan `Studio Pro.log`.

Dengan Synthesizer V kami memeriksanya seperti ini:
1. Tambahkan plug-in ARA Synthesizer V sebagai Event FX ke event berisi nada uji 1 kHz yang pelan (`quiet_1k.wav`)
2. Pilih suara dan masukkan not di piano roll
3. Ekspor, lalu lihat apakah masih 1 kHz (diteruskan) atau diganti nyanyian (level naik dari sekitar -43 dB ke sekitar -23 dB, dengan harmonik pada nada not)
4. Simpan, buka ulang, buka juga dengan nama exe yang lain, lalu bandingkan hasil ekspornya (semuanya identik)

### Mengapa gejala B dan C terjadi

Fakta dari pengujian dan dugaan yang ditarik darinya dipisahkan.

**Fakta (dipastikan dengan Studio Pro 8.2.2 dan Melodyne 5)**

1. Jika event bertumpuk di trek yang sama, event biasa hanya membunyikan **event yang di atas (yang belakangan)**. Bagian yang tertutup tidak berbunyi.
2. Event yang memakai ARA (Melodyne) sebagai Event FX **tetap berbunyi walau tertutup**. Tanpa crossfade, kedua suara dijumlahkan di bagian yang bertumpuk.
3. Berbunyi atau tidaknya bagian yang tertutup **hanya bergantung pada apakah event yang tertutup (sebelumnya) memakai ARA**. Event yang di atas tidak berpengaruh.

   | Event bawah (sebelumnya) | Event atas (belakangan) | Suara yang tertutup |
   |---|---|---|
   | tidak ada | tidak ada | senyap |
   | tidak ada | Melodyne | senyap |
   | Melodyne | tidak ada | berbunyi |
   | Melodyne | Melodyne | berbunyi |
   | Melodyne → di-render | tidak ada | senyap |
   | Pro EQ (Event FX non-ARA) | tidak ada | senyap |

   Dengan "Play overlaps" menyala untuk trek itu, bagian yang tertutup berbunyi walau tanpa ARA (diperiksa dengan event yang sudah di-render).

4. Memotong di dalam tumpukan crossfade tidak menyisakan fade-in pada event baru di sebelah kanan. Ini terjadi dengan atau tanpa ARA, tetapi pada event biasa hanya yang di atas yang berbunyi (fakta 1), jadi tidak ada yang menyadarinya. Pada event ARA keduanya berbunyi (fakta 2), jadi suaranya dobel.
5. Dua event yang dibuat dari rekaman yang sama, ditumpuk persis dan sama-sama berbunyi, menjumlahkan gelombang yang sama dan menjadi sekitar +6 dB lebih keras (terukur +5 sampai 6 dB).
6. Ekspor offline dan pemutaran langsung yang direkam lewat loopback cocok di semua kondisi.
7. Menyalakan atau mematikan "Process Volume after Event Effects" tidak mengubah fakta 1–5.
8. Fakta 1–5 dipastikan dengan nada uji.

**Dugaan (kami tidak memeriksa bagian dalamnya)**

ARA umumnya dijelaskan sebagai sistem di mana plug-in membaca sendiri file audio aslinya dan menghasilkan suara untuk wilayahnya sendiri. Itu akan menjelaskan mengapa "jangan bunyikan bagian yang tertutup" milik Studio Pro tidak berpengaruh pada keluaran plug-in. Pro EQ yang non-ARA memang tertutup (tabel di fakta 3), jadi setidaknya kami memastikan bahwa ini khas ARA.

**Bagaimana ini menimbulkan gejala**

- Gejala B (dobel): gabungan fakta 2, 4, dan 5.
- Gejala C (akhir kata hilang): fakta 1 dan 3. Akhir kata yang berbunyi selama Melodyne terpasang langsung tertutup begitu ARA dilepas, misalnya dengan me-render.

**Untuk pembuat alat**: skrip yang mencari event Melodyne yang bertumpuk tanpa crossfade, atau memberinya crossfade, akan sangat membantu (repositori ini belum punya). Perhatikan bahwa perilaku tumpukan berbeda: "keduanya berbunyi" untuk event ARA, "hanya yang di atas berbunyi" untuk event biasa.

### Cara menguji

**1. Buat nada uji** (Python 3)

```powershell
python tools\make_test_tones.py <output folder>
```

| File | Isi | Kegunaan |
|---|---|---|
| `step_tone.wav` | Nada yang berganti tinggi setiap 0,5 detik (8 detik, konstan -14 dBFS) | Mengamati perubahan level. Melodyne mendeteksi not yang terpisah |
| `sustain_tone.wav` | A3 ditahan selama 3 detik | Memendekkan atau memanjangkan akhir kata |
| `quiet_1k.wav` | Nada 1 kHz yang pelan (-43 dBFS) | Ditumpuk sebagai rekaman berbeda. Langsung terlihat apakah suara yang tertutup berbunyi (sekitar -14 dB) atau tertutup (sekitar -43 sampai -46 dB) |

**2. Siapkan kondisinya di Studio Pro**

Pada tempo 120 dalam 4/4, satu bar = 2 detik. Gejala C, misalnya, bisa direproduksi seperti ini:

1. Taruh `step_tone.wav`, potong di bar 3 dan hapus sisanya (0–4 detik)
2. Taruh `quiet_1k.wav` di trek yang sama pada bar 2.3 (3 detik) sehingga 3–4 detik bertumpuk
3. Ekspor setiap kondisi dan bandingkan: tanpa Melodyne / Melodyne hanya di yang sebelumnya / hanya di yang belakangan / di keduanya / setelah me-render yang sebelumnya / X setelah me-render

**3. Ekspor dan ukur**

```powershell
python tools\levels.py mixdown.wav                # level per 20 ms; shows spans more than 1.5 dB off the median
python tools\pitch.py step_tone.wav mixdown.wav   # semitones off the source every 0.1 s (needs numpy)
```

**4. Rekam juga pemutaran langsung**

Ekspor adalah pemrosesan offline dan bisa berbeda dari pemutaran langsung. Rekam input loopback antarmuka audio Anda lalu bandingkan. Jika Anda memutar lewat ASIO, Windows (WASAPI loopback) tidak bisa merekamnya.

```powershell
# Example: record the loopback input for 11 s (start recording, then play in Studio Pro)
ffmpeg -f dshow -i "audio=<name of your loopback input>" -t 11 -ac 1 -ar 48000 live.wav
```

**Jebakan**

- **Editan yang hanya mengubah volume tidak bisa membedakan kasus**: jika Anda menguji dengan menurunkan not 6 dB di Melodyne, "editan hilang dan kembali ke level asli" dan "suara yang sama menjadi dobel (+6 dB)" memberi angka yang sama. **Geser nadanya** saja.
- **Sediakan pembanding**: lakukan hal yang sama pada event tanpa Melodyne. Anda akan melihat perbedaan antara fakta 1 dan 2.
- **Pisahkan kasus rekaman sama dan rekaman berbeda**: rekaman yang sama sejajar dan memberi +6 dB; rekaman berbeda tidak.
- **Bandingkan hasil ekspor satu sama lain, bukan dengan file sumber**: saat Anda mengimpor file audio, Studio Pro kadang sedikit meregangkan event agar cocok dengan tempo file (file yang kami coba berubah dari 4,34 detik menjadi sekitar 4,5 detik). Bandingkan hasil ekspor dari lagu yang sama dengan hanya kondisinya yang diubah.
- **Folder ekspor berbeda per lagu**: lagu baru mengekspor ke folder `Mixdown`-nya sendiri.
- **Pintasan tidak berfungsi saat IME bahasa Jepang menyala**: matikan IME saat menguji dengan tombol.

### Membuat rilis

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1 1.1.0
```

- Membuat `ARA_Helper_for_Studio_Pro_1.1.0.zip` (hanya skrip) dan `ARA_Helper_for_Studio_Pro_1.1.0_exe.zip` (ditambah `ARAHelper.exe`) di `dist\1.1.0\`. Jika folder itu sudah ada, proses berhenti agar file lama tidak ikut masuk. Pindahkan dulu folder itu.
- `ARAHelper.exe` dikompilasi dari `launcher\Launcher.cs` dengan kompiler C# bawaan Windows (.NET Framework 4). Tidak ada yang perlu dipasang.
- Proses berhenti jika versi di kepala `ARAHelper.ps1` dan `ARAHelperGUI.ps1`, atau versi file exe, tidak sama dengan versi yang diberikan.
- Simpan file `.ps1` dan `lang\*.psd1` sebagai UTF-8 dengan BOM. Windows PowerShell 5.1 salah membaca teks selain bahasa Inggris tanpa BOM.
- `.package` skrip fade dibuat saat pemasangan dengan men-zip folder `FadeFix`. File itu tidak disertakan dalam rilis.
