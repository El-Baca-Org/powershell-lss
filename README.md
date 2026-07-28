<div align="center">

# 🚀 PowerShell Folder Size Viewer (lss)

### Windows PowerShell için klasör boyutlarını gösteren gelişmiş `ls` komutu

[![GitHub stars](https://img.shields.io/github/stars/gitmuhammedalbayrak/powershell-lss?style=social)](https://github.com/gitmuhammedalbayrak/powershell-lss/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue.svg)](https://github.com/PowerShell/PowerShell)

[English](#english) | [Türkçe](#türkçe)

</div>

---

<a id="english"></a>

## 🇬🇧 English

## 🚀 Features

- ✅ Calculates **total size** of folders (recursively)
- ✅ Displays file sizes
- ✅ Automatic unit conversion (Bytes, KB, MB, GB)
- ✅ **Sorting by size**: Folders first (largest to smallest), then files (largest to smallest)
- ✅ Colored output (folders in yellow, files in green) with emojis (📁 / 📄)
- ✅ Displays a convenient **Summary Footer** with directory/file counts and total size
- ✅ Uses standard English interface terms for universal compatibility
- ✅ Can be used like `ls` in any folder
- ✅ High-performance stack-based directory traversal to process large trees efficiently

## 📦 Installation

### Automatic Installation (Recommended)

Open PowerShell **as administrator** and run the following command:

```powershell
iex (Invoke-RestMethod -Uri 'https://raw.githubusercontent.com/gitmuhammedalbayrak/powershell-lss/main/install.ps1')
```

### Manual Installation

1. Download the `lss.ps1` file
2. Open your PowerShell profile:
   ```powershell
   notepad $PROFILE
   ```
3. Paste the contents of `lss.ps1` into your profile
4. Save and reload the profile:
   ```powershell
   . $PROFILE
   ```

## 💻 Usage

In any folder:

```powershell
lss
```

To view another folder:

```powershell
lss C:\Users\Documents
lss D:\Projects
```

To include hidden files and folders:

```powershell
lss -All
```

## 📸 Example Output

```
Directory: C:\Users\Muhammed
================================================================================
TYPE     NAME                                                         SIZE
================================================================================
📁 DIR   .cache                                                     4.13 GB
📁 DIR   .local                                                     5.66 GB
📁 DIR   .ollama                                                    4.36 GB
📁 DIR   Apple                                                     69.42 GB
📁 DIR   anaconda3                                                  4.47 GB
📄 FILE  install.ps1                                               21.57 KB
📄 FILE  oracle-1                                                   3.30 KB
--------------------------------------------------------------------------------
Summary: 5 Dir(s), 2 File(s)                                       88.04 GB
================================================================================
```

## 🛠️ Requirements

- Windows 10/11
- PowerShell 5.1 or higher

## 🔧 Troubleshooting

### Execution Policy Error

If the script fails to run:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## 🤝 Contributing

Pull requests are welcome! For major changes, please open an issue first.

## 📝 License

MIT License - see the [LICENSE](LICENSE) file for details.

## ⭐ If you like it

Don't forget to give a star if you find the project useful!

---

<a id="türkçe"></a>

## 🇹🇷 Türkçe

## 🚀 Özellikler

- ✅ Klasörlerin **toplam boyutunu** hesaplar (rekürsif)
- ✅ Dosya boyutlarını gösterir
- ✅ Otomatik birim dönüşümü (Bytes, KB, MB, GB)
- ✅ **Boyuta göre sıralama**: Önce klasörler (büyükten küçüğe), sonra dosyalar (büyükten küçüğe)
- ✅ Emojili (📁 / 📄) ve renkli çıktı (klasörler sarı, dosyalar yeşil)
- ✅ Klasör/dosya sayılarını ve toplam boyutu gösteren **Özet Bilgi** alanı
- ✅ Evrensel uyumluluk için standart İngilizce arayüz terimleri
- ✅ Her klasörde `ls` gibi kullanılabilir
- ✅ Büyük dizin ağaçlarını hızlıca işlemek için yüksek performanslı stack tabanlı dizin tarama yapısı

## 📦 Kurulum

### Otomatik Kurulum (Önerilen)

PowerShell'i **yönetici olarak** açın ve şu komutu çalıştırın:

```powershell
iex (Invoke-RestMethod -Uri 'https://raw.githubusercontent.com/gitmuhammedalbayrak/powershell-lss/main/install.ps1')
```

### Manuel Kurulum

1. `lss.ps1` dosyasını indirin
2. PowerShell profilinizi açın:
   ```powershell
   notepad $PROFILE
   ```
3. `lss.ps1` dosyasının içeriğini profilinize yapıştırın
4. Kaydedin ve profili yeniden yükleyin:
   ```powershell
   . $PROFILE
   ```

## 💻 Kullanım

Herhangi bir klasörde:

```powershell
lss
```

Başka bir klasörü görüntülemek için:

```powershell
lss C:\Users\Documents
lss D:\Projects
```

Gizli dosya ve klasörleri de dahil etmek için:

```powershell
lss -All
```

## 📸 Örnek Çıktı

```
Directory: C:\Users\Muhammed
================================================================================
TYPE     NAME                                                         SIZE
================================================================================
📁 DIR   .cache                                                     4.13 GB
📁 DIR   .local                                                     5.66 GB
📁 DIR   .ollama                                                    4.36 GB
📁 DIR   Apple                                                     69.42 GB
📁 DIR   anaconda3                                                  4.47 GB
📄 FILE  install.ps1                                               21.57 KB
📄 FILE  oracle-1                                                   3.30 KB
--------------------------------------------------------------------------------
Summary: 5 Dir(s), 2 File(s)                                       88.04 GB
================================================================================
```

## 🛠️ Gereksinimler

- Windows 10/11
- PowerShell 5.1 veya üzeri

## 🔧 Sorun Giderme

### Execution Policy Hatası

Eğer script çalışmazsa:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## 🤝 Katkıda Bulunma

Pull request'ler memnuniyetle karşılanır! Büyük değişiklikler için lütfen önce bir issue açın.

## 📝 Lisans

MIT License - Detaylar için [LICENSE](LICENSE) dosyasına bakın.

## ⭐ Beğendiyseniz

Projeyi yararlı bulduysanız yıldız vermeyi unutmayın!
