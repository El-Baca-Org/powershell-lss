<div align="center">

# 🚀 PowerShell Folder Size Viewer (lss)

### Windows PowerShell için klasör boyutlarını gösteren gelişmiş `ls` komutu

[![GitHub stars](https://img.shields.io/github/stars/gitmuhammedalbayrak/powershell-lss?style=social)](https://github.com/gitmuhammedalbayrak/powershell-lss/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-blue.svg)](https://github.com/PowerShell/PowerShell)

[English](#english) | [Türkçe](#türkçe)

</div>

## 🚀 Özellikler

- ✅ Klasörlerin **toplam boyutunu** hesaplar (rekürsif)
- ✅ Dosya boyutlarını gösterir
- ✅ Otomatik birim dönüşümü (Bytes, KB, MB, GB)
- ✅ **Boyuta göre sıralama**: Önce klasörler (büyükten küçüğe), sonra dosyalar (büyükten küçüğe)
- ✅ Renkli çıktı (klasörler sarı, dosyalar yeşil)
- ✅ Her klasörde `ls` gibi kullanılabilir

## 📦 Kurulum

### Otomatik Kurulum (Önerilen)

PowerShell'i **yönetici olarak** açın ve şu komutu çalıştırın:

```powershell
iex ((New-Object System.Net.WebClient).DownloadString('https://raw.githubusercontent.com/gitmuhammedalbayrak/powershell-lss/main/install.ps1'))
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

## 📸 Örnek Çıktı

```
Dizin: C:\Users\Muhammed
================================================================================
TIP      ISIM                                                       BOYUT
================================================================================
KLASOR   .cache                                                     4.13 GB
KLASOR   .local                                                     5.66 GB
KLASOR   .ollama                                                    4.36 GB
KLASOR   Apple                                                     69.42 GB
KLASOR   anaconda3                                                  4.47 GB
DOSYA    install.ps1                                               21.57 KB
DOSYA    oracle-1                                                   3.30 KB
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

---

**Not:** Bu araç büyük klasörlerde biraz yavaş çalışabilir çünkü tüm alt klasörleri rekürsif olarak tarar.
