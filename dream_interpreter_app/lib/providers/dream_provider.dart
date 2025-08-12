import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/dream.dart';
import '../services/ai_service.dart';

class DreamProvider extends ChangeNotifier {
  final AIService _aiService = AIService();
  
  List<Dream> _dreams = [];
  bool _isLoading = false;
  String? _error;
  Dream? _currentDream;
  
  List<Dream> get dreams => _dreams;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Dream? get currentDream => _currentDream;
  
  // Rüya yorumlama
  Future<void> interpretDream(String dreamDescription, String dreamType) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();
      
      final interpretation = await _aiService.interpretDream(dreamDescription, dreamType);
      
      final dream = Dream(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        description: dreamDescription,
        type: dreamType,
        interpretation: interpretation,
        timestamp: DateTime.now(),
        isFavorite: false,
      );
      
      _currentDream = dream;
      _dreams.insert(0, dream);
      
      // Yerel depolamaya kaydet
      await _saveDreams();
      
    } catch (e) {
      _error = 'Rüya yorumlanırken bir hata oluştu: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Rüya favorilere ekleme/çıkarma
  Future<void> toggleFavorite(String dreamId) async {
    final dreamIndex = _dreams.indexWhere((dream) => dream.id == dreamId);
    if (dreamIndex != -1) {
      _dreams[dreamIndex] = _dreams[dreamIndex].copyWith(
        isFavorite: !_dreams[dreamIndex].isFavorite,
      );
      await _saveDreams();
      notifyListeners();
    }
  }
  
  // Rüya silme
  Future<void> deleteDream(String dreamId) async {
    _dreams.removeWhere((dream) => dream.id == dreamId);
    await _saveDreams();
    notifyListeners();
  }
  
  // Favori rüyaları getir
  List<Dream> get favoriteDreams => _dreams.where((dream) => dream.isFavorite).toList();
  
  // Rüya türüne göre filtrele
  List<Dream> getDreamsByType(String type) {
    if (type == 'Tümü') return _dreams;
    return _dreams.where((dream) => dream.type == type).toList();
  }
  
  // Yerel depolamadan rüyaları yükle
  Future<void> loadDreams() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dreamsJson = prefs.getStringList('dreams') ?? [];
      
      _dreams = dreamsJson
          .map((json) => Dream.fromJson(json))
          .toList();
      _dreams.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      
      notifyListeners();
    } catch (e) {
      _error = 'Rüyalar yüklenirken hata oluştu: $e';
      notifyListeners();
    }
  }
  
  // Yerel depolamaya rüyaları kaydet
  Future<void> _saveDreams() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dreamsJson = _dreams.map((dream) => dream.toJson()).toList();
      await prefs.setStringList('dreams', dreamsJson);
    } catch (e) {
      _error = 'Rüyalar kaydedilirken hata oluştu: $e';
      notifyListeners();
    }
  }
  
  // Hata temizleme
  void clearError() {
    _error = null;
    notifyListeners();
  }
  
  // Mevcut rüyayı temizleme
  void clearCurrentDream() {
    _currentDream = null;
    notifyListeners();
  }
}