# 🌙 Rüya Yorumlayıcı - AI Dream Interpreter

Modern ve kullanıcı dostu bir Flutter uygulaması ile rüyalarınızı yapay zeka kullanarak bilimsel olarak yorumlayın.

## ✨ Özellikler

### 🧠 Yapay Zeka Destekli Rüya Yorumlama
- Gelişmiş AI algoritmaları ile rüya analizi
- Kişiselleştirilmiş yorumlar
- Bilimsel temelli açıklamalar
- 10+ farklı rüya türü desteği

### 🎨 Modern ve Güzel UI/UX
- Material Design 3 uyumlu tasarım
- Smooth animasyonlar ve geçişler
- Gradient renkler ve modern kartlar
- Responsive tasarım

### 📱 Kullanıcı Deneyimi
- Hızlı rüya yorumlama formu
- Rüya geçmişi ve favoriler
- Arama ve filtreleme özellikleri
- Detaylı rüya analizi ekranları

### 🔬 Bilimsel Yaklaşım
- REM uykusu ve nörobilim bilgileri
- Psikoloji temelli yorumlar
- Rüya analizi ipuçları
- Eğitici içerikler

## 🚀 Kurulum

### Gereksinimler
- Flutter SDK 3.0.0 veya üzeri
- Dart SDK 3.0.0 veya üzeri
- Android Studio / VS Code
- Android SDK (API 21+) / iOS SDK (12.0+)

### Adımlar

1. **Projeyi klonlayın**
```bash
git clone <repository-url>
cd dream_interpreter_app
```

2. **Bağımlılıkları yükleyin**
```bash
flutter pub get
```

3. **Uygulamayı çalıştırın**
```bash
flutter run
```

## 📁 Proje Yapısı

```
lib/
├── main.dart                 # Ana uygulama dosyası
├── models/                   # Veri modelleri
│   └── dream.dart           # Rüya modeli
├── providers/                # State management
│   └── dream_provider.dart  # Rüya provider'ı
├── screens/                  # Ekranlar
│   ├── splash_screen.dart   # Açılış ekranı
│   ├── home_screen.dart     # Ana ekran
│   ├── dream_history_screen.dart # Geçmiş ekranı
│   ├── tips_screen.dart     # İpuçları ekranı
│   └── interpretation_result_screen.dart # Sonuç ekranı
├── widgets/                  # Widget'lar
│   ├── dream_card.dart      # Rüya kartı
│   └── quick_interpretation.dart # Hızlı yorumlama
├── services/                 # Servisler
│   └── ai_service.dart      # AI servisi
└── utils/                    # Yardımcı dosyalar
    └── theme.dart           # Tema ayarları
```

## 🎯 Kullanım

### Ana Ekran
- Hoş geldin mesajı ve istatistikler
- Hızlı rüya yorumlama formu
- Son rüyalar listesi
- Navigasyon menüsü

### Rüya Yorumlama
1. Rüya türünü seçin
2. Rüya açıklamasını yazın
3. "Rüyayı Yorumla" butonuna tıklayın
4. AI yorumunu görüntüleyin

### Geçmiş ve Favoriler
- Tüm rüya yorumlarını görüntüleyin
- Favorilere ekleyin/çıkarın
- Arama ve filtreleme yapın
- Detaylı analizleri inceleyin

### İpuçları
- Rüya analizi önerileri
- Rüya türleri rehberi
- Bilimsel bilgiler
- Uygulama özellikleri

## 🎨 Tasarım Özellikleri

### Renk Paleti
- **Primary**: #6366F1 (Indigo)
- **Secondary**: #8B5CF6 (Purple)
- **Accent**: #F59E0B (Amber)
- **Success**: #10B981 (Emerald)
- **Error**: #EF4444 (Red)

### Tipografi
- **Font**: Poppins
- **Weights**: Regular, Medium, SemiBold, Bold
- **Responsive**: Farklı ekran boyutlarına uyumlu

### Animasyonlar
- Fade in/out efektleri
- Slide animasyonları
- Scale ve rotate efektleri
- Confetti animasyonları
- Smooth geçişler

## 🔧 Teknik Detaylar

### State Management
- **Provider** pattern kullanımı
- Reactive UI güncellemeleri
- Efficient memory management

### Local Storage
- **SharedPreferences** ile veri saklama
- Offline çalışma desteği
- Veri senkronizasyonu

### Performance
- Lazy loading
- Optimized animations
- Memory efficient widgets
- Smooth scrolling

## 📱 Platform Desteği

### Android
- Minimum API: 21 (Android 5.0)
- Target API: 33 (Android 13)
- Material Design uyumlu

### iOS
- Minimum iOS: 12.0
- Modern iOS tasarım dili
- Safe area desteği

## 🚀 Mağazaya Yükleme

### Android (Google Play Store)
1. **Release build oluşturun**
```bash
flutter build appbundle --release
```

2. **Keystore oluşturun**
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

3. **key.properties dosyası oluşturun**
```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=<keystore path>
```

4. **Google Play Console'a yükleyin**

### iOS (App Store)
1. **Release build oluşturun**
```bash
flutter build ios --release
```

2. **Xcode ile archive yapın**
3. **App Store Connect'e yükleyin**

## 📋 Gereksinimler

### Android Manifest
- Internet permission
- Camera permission (opsiyonel)
- Storage permission (opsiyonel)

### iOS Info.plist
- Privacy descriptions
- Required device capabilities
- App permissions

## 🔮 Gelecek Özellikler

- [ ] Gerçek AI API entegrasyonu
- [ ] Ses ile rüya anlatma
- [ ] Sosyal özellikler
- [ ] Rüya günlüğü
- [ ] Uyku takibi
- [ ] Push notifications
- [ ] Dark mode
- [ ] Çoklu dil desteği

## 🤝 Katkıda Bulunma

1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/AmazingFeature`)
3. Commit yapın (`git commit -m 'Add some AmazingFeature'`)
4. Push yapın (`git push origin feature/AmazingFeature`)
5. Pull Request oluşturun

## 📄 Lisans

Bu proje MIT lisansı altında lisanslanmıştır. Detaylar için `LICENSE` dosyasına bakın.

## 📞 İletişim

- **Proje**: [GitHub Repository](https://github.com/username/dream_interpreter_app)
- **Issues**: [GitHub Issues](https://github.com/username/dream_interpreter_app/issues)

## 🙏 Teşekkürler

- Flutter ekibine
- Açık kaynak topluluğuna
- Tüm katkıda bulunanlara

---

**⭐ Bu projeyi beğendiyseniz yıldız vermeyi unutmayın!**