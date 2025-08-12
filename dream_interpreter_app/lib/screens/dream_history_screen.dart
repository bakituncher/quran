import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/dream_provider.dart';
import '../models/dream.dart';
import '../widgets/dream_card.dart';
import '../utils/theme.dart';

class DreamHistoryScreen extends StatefulWidget {
  const DreamHistoryScreen({super.key});

  @override
  State<DreamHistoryScreen> createState() => _DreamHistoryScreenState();
}

class _DreamHistoryScreenState extends State<DreamHistoryScreen> {
  String _selectedFilter = 'Tümü';
  String _searchQuery = '';

  final List<String> _filterOptions = [
    'Tümü',
    'Uçma', 'Su', 'Takip Edilme', 'Ölüm', 'Ev', 
    'Araba', 'Hayvan', 'Savaş', 'Düşme', 'Diğer'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFF8FAFC)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              _buildAppBar(),

              // Filtreler ve arama
              _buildFiltersAndSearch(),

              // Rüya listesi
              Expanded(
                child: _buildDreamList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: AppTheme.primaryGradient,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Icon(
                  Icons.history,
                  color: AppTheme.primaryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rüya Geçmişi',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Tüm rüya yorumlarınızı görüntüleyin',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersAndSearch() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Arama çubuğu
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Rüyalarınızda arama yapın...',
                hintStyle: GoogleFonts.poppins(
                  color: Colors.grey[500],
                  fontSize: 14,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.grey[500],
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
            ),
          )
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.3, end: 0, duration: 600.ms),

          const SizedBox(height: 20),

          // Filtre seçenekleri
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _filterOptions.length,
              itemBuilder: (context, index) {
                final option = _filterOptions[index];
                final isSelected = _selectedFilter == option;
                
                return Padding(
                  padding: EdgeInsets.only(
                    right: index == _filterOptions.length - 1 ? 0 : 12,
                  ),
                  child: FilterChip(
                    label: Text(
                      option,
                      style: GoogleFonts.poppins(
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() => _selectedFilter = option);
                    },
                    backgroundColor: Colors.white,
                    selectedColor: AppTheme.primaryColor,
                    checkmarkColor: Colors.white,
                    elevation: isSelected ? 4 : 1,
                    shadowColor: Colors.black.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                      side: BorderSide(
                        color: isSelected ? AppTheme.primaryColor : Colors.grey[300]!,
                        width: 1,
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: (index * 100).ms, duration: 400.ms)
                      .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), delay: (index * 100).ms, duration: 400.ms),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDreamList() {
    return Consumer<DreamProvider>(
      builder: (context, dreamProvider, child) {
        final filteredDreams = _getFilteredDreams(dreamProvider);
        
        if (filteredDreams.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: filteredDreams.length,
          itemBuilder: (context, index) {
            final dream = filteredDreams[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: DreamCard(dream: dream)
                  .animate()
                  .fadeIn(delay: (index * 100).ms, duration: 400.ms)
                  .slideX(begin: 0.3, end: 0, delay: (index * 100).ms, duration: 400.ms),
            );
          },
        );
      },
    );
  }

  List<Dream> _getFilteredDreams(DreamProvider dreamProvider) {
    List<Dream> dreams = dreamProvider.dreams;
    
    // Filtre uygula
    if (_selectedFilter != 'Tümü') {
      dreams = dreams.where((dream) => dream.type == _selectedFilter).toList();
    }
    
    // Arama uygula
    if (_searchQuery.isNotEmpty) {
      dreams = dreams.where((dream) {
        return dream.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               dream.type.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               dream.interpretation.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
    
    return dreams;
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              _getEmptyStateIcon(),
              size: 60,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 30),
          Text(
            _getEmptyStateTitle(),
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          Text(
            _getEmptyStateMessage(),
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  IconData _getEmptyStateIcon() {
    if (_searchQuery.isNotEmpty) {
      return Icons.search_off;
    }
    if (_selectedFilter != 'Tümü') {
      return Icons.filter_list_off;
    }
    return Icons.nightlight_round;
  }

  String _getEmptyStateTitle() {
    if (_searchQuery.isNotEmpty) {
      return 'Arama sonucu bulunamadı';
    }
    if (_selectedFilter != 'Tümü') {
      return 'Bu türde rüya yok';
    }
    return 'Henüz rüya yorumunuz yok';
  }

  String _getEmptyStateMessage() {
    if (_searchQuery.isNotEmpty) {
      return '"$_searchQuery" ile ilgili rüya bulunamadı.\nFarklı kelimeler deneyin.';
    }
    if (_selectedFilter != 'Tümü') {
      return 'Seçilen filtrede rüya bulunamadı.\nFarklı bir filtre seçin.';
    }
    return 'İlk rüyanızı yorumlamak için ana sayfaya gidin ve rüya yorumlama formunu kullanın.';
  }
}