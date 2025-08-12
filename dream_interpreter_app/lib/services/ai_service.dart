import 'dart:math';

class AIService {
  // Rüya türleri ve örnek yorumlar
  static const Map<String, List<String>> _dreamInterpretations = {
    'Uçma': [
      'Uçma rüyası, hayatınızda özgürlük ve sınırsızlık hissettiğinizi gösterir. Bu rüya genellikle kişisel gelişim ve yeni fırsatların habercisidir.',
      'Uçarken kendinizi hafif ve özgür hissetmeniz, günlük hayatınızdaki stres ve endişelerden kurtulduğunuzu işaret eder.',
      'Bu rüya, hedeflerinize ulaşma konusunda kendinize güvendiğinizi ve yüksek beklentileriniz olduğunu gösterir.',
    ],
    'Su': [
      'Su rüyası, duygularınızı ve bilinçaltınızı temsil eder. Temiz su, iç huzurunuzu ve temiz bir vicdana sahip olduğunuzu gösterir.',
      'Dalgalı su, hayatınızdaki değişiklikler ve duygusal dalgalanmaları işaret eder. Bu dönemde daha dikkatli olmanız gerekebilir.',
      'Sakin su, ruhsal dinginlik ve içsel dengeyi temsil eder. Hayatınızda huzurlu bir dönem yaşayacaksınız.',
    ],
    'Takip Edilme': [
      'Takip edilme rüyası, hayatınızda kaçmaya çalıştığınız bir sorun veya sorumluluk olduğunu gösterir.',
      'Bu rüya, geçmişte yaşadığınız olayların sizi hala etkilediğini ve bunlarla yüzleşmeniz gerektiğini işaret eder.',
      'Takip eden kişi, genellikle kendi korkularınızı veya endişelerinizi temsil eder.',
    ],
    'Ölüm': [
      'Ölüm rüyası, genellikle bir dönemin sona erdiğini ve yeni bir başlangıç yapacağınızı gösterir.',
      'Bu rüya, eski alışkanlıklarınızdan veya düşünce tarzınızdan kurtulduğunuzu işaret eder.',
      'Ölüm, değişim ve dönüşümün en güçlü sembollerinden biridir. Hayatınızda önemli bir değişiklik olacak.',
    ],
    'Ev': [
      'Ev rüyası, kendinizi ve iç dünyanızı temsil eder. Evin durumu, ruhsal halinizi yansıtır.',
      'Yeni bir ev, yeni bir yaşam tarzı veya yeni bir benlik keşfedeceğinizi gösterir.',
      'Eski ev, geçmişinizle olan bağlarınızı ve anılarınızı temsil eder.',
    ],
    'Araba': [
      'Araba rüyası, hayat yolculuğunuzu ve kontrol hissinizi temsil eder. Direksiyonda olmanız, hayatınızı kontrol ettiğinizi gösterir.',
      'Arabanın hızı, hayatınızın temposunu yansıtır. Hızlı araba, yoğun bir dönem yaşayacağınızı işaret eder.',
      'Araba kazası, hayatınızda beklenmedik bir değişiklik olacağını gösterir.',
    ],
    'Hayvan': [
      'Hayvan rüyası, içgüdülerinizi ve doğal davranışlarınızı temsil eder. Her hayvanın farklı bir anlamı vardır.',
      'Vahşi hayvanlar, kontrol edemediğiniz duygularınızı veya durumları işaret eder.',
      'Evcil hayvanlar, sadakat ve sevgi gibi pozitif duyguları temsil eder.',
    ],
    'Savaş': [
      'Savaş rüyası, iç çatışmalarınızı ve karar verme süreçlerinizi temsil eder.',
      'Bu rüya, hayatınızda önemli bir karar vermeniz gerektiğini ve bunun için mücadele ettiğinizi gösterir.',
      'Savaşı kazanmanız, sorunlarınızı çözeceğinizi ve başarıya ulaşacağınızı işaret eder.',
    ],
    'Düşme': [
      'Düşme rüyası, kontrol kaybı ve güvensizlik hissini temsil eder.',
      'Bu rüya, hayatınızda bir şeylerin planlandığı gibi gitmediğini ve kendinizi güvende hissetmediğinizi gösterir.',
      'Düşerken uyanmanız, bu durumla yüzleşmeye hazır olduğunuzu işaret eder.',
    ],
    'Diğer': [
      'Bu rüya, bilinçaltınızın size özel bir mesaj vermeye çalıştığını gösterir.',
      'Rüyanın detaylarını analiz ederek, hayatınızda hangi alanlarda değişiklik yapmanız gerektiğini anlayabilirsiniz.',
      'Her rüya, kişisel deneyimleriniz ve duygularınızla şekillenir.',
    ],
  };

  // Rüya yorumlama
  Future<String> interpretDream(String description, String type) async {
    // Gerçek bir AI servisi için burada API çağrısı yapılır
    // Şimdilik örnek yorumlar kullanıyoruz
    
    await Future.delayed(Duration(seconds: 2 + Random().nextInt(3))); // Gerçekçi gecikme
    
    final interpretations = _dreamInterpretations[type] ?? _dreamInterpretations['Diğer']!;
    final randomInterpretation = interpretations[Random().nextInt(interpretations.length)];
    
    // Rüya açıklamasına göre özelleştirilmiş yorum
    String personalizedInterpretation = _personalizeInterpretation(description, randomInterpretation);
    
    return personalizedInterpretation;
  }

  // Rüya açıklamasına göre yorumu özelleştir
  String _personalizeInterpretation(String description, String baseInterpretation) {
    String personalized = baseInterpretation;
    
    // Rüya açıklamasındaki anahtar kelimelere göre özelleştirme
    if (description.toLowerCase().contains('korku') || description.toLowerCase().contains('endişe')) {
      personalized += '\n\nBu rüyada yaşadığınız korku, günlük hayatınızdaki endişelerinizin bir yansımasıdır. Bu duygularla yüzleşmek, onları aşmanın ilk adımıdır.';
    }
    
    if (description.toLowerCase().contains('mutlu') || description.toLowerCase().contains('güzel')) {
      personalized += '\n\nRüyanızda yaşadığınız pozitif duygular, hayatınızda güzel gelişmeler olacağını işaret eder. Bu enerjiyi koruyun ve hayatınıza yansıtın.';
    }
    
    if (description.toLowerCase().contains('aile') || description.toLowerCase().contains('arkadaş')) {
      personalized += '\n\nAileniz ve arkadaşlarınızla ilgili rüyalar, sosyal ilişkilerinizin önemini vurgular. Bu bağları güçlendirmeye odaklanın.';
    }
    
    if (description.toLowerCase().contains('iş') || description.toLowerCase().contains('okul')) {
      personalized += '\n\nİş veya eğitim hayatınızla ilgili rüyalar, bu alanlarda gelişim göstereceğinizi ve yeni fırsatlar yakalayacağınızı işaret eder.';
    }
    
    // Bilimsel açıklama ekle
    personalized += '\n\n💡 Bilimsel Not: Rüyalar, beynin günlük deneyimleri işleme ve bilinçaltı süreçleri yönetme şeklidir. REM uykusu sırasında oluşan rüyalar, hafıza konsolidasyonu ve duygusal işleme ile ilgilidir.';
    
    return personalized;
  }

  // Rüya türlerini getir
  List<String> getDreamTypes() {
    return _dreamInterpretations.keys.toList();
  }

  // Rüya analizi için ipuçları
  List<String> getDreamAnalysisTips() {
    return [
      'Rüyanızı uyandıktan hemen sonra not edin',
      'Rüyada hissettiğiniz duygulara odaklanın',
      'Tekrarlayan temaları takip edin',
      'Günlük hayatınızla bağlantı kurmaya çalışın',
      'Rüya günlüğü tutun',
      'Uyku düzeninizi iyileştirin',
      'Stres seviyenizi kontrol edin',
      'Meditasyon yapmayı deneyin',
    ];
  }
}