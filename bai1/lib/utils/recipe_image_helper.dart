import 'package:flutter/material.dart';

class RecipeImageHelper {
  // Màu sắc và icon phù hợp cho từng món ăn
  static Widget getRecipeImage(String recipeName, String? imageUrl, {double? width, double? height}) {
    // Nếu có URL và hợp lệ, thử load từ URL, nếu không thì dùng placeholder
    if (imageUrl != null && imageUrl.isNotEmpty && imageUrl.startsWith('http')) {
      return Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return getPlaceholderImage(recipeName, width: width, height: height);
        },
        errorBuilder: (context, error, stackTrace) {
          return getPlaceholderImage(recipeName, width: width, height: height);
        },
      );
    }
    return getPlaceholderImage(recipeName, width: width, height: height);
  }
  
  static Widget getPlaceholderImage(String recipeName, {double? width, double? height}) {
    final size = width ?? height ?? 100.0;
    
    Map<String, Map<String, dynamic>> recipeConfig = {
      'Phở Bò': {
        'color': Colors.brown.shade300,
        'icon': Icons.restaurant,
        'gradient': [Colors.brown.shade400, Colors.brown.shade200],
      },
      'Cơm Tấm Sườn Nướng': {
        'color': Colors.orange.shade300,
        'icon': Icons.set_meal,
        'gradient': [Colors.orange.shade400, Colors.orange.shade200],
      },
      'Bánh Xèo': {
        'color': Colors.yellow.shade300,
        'icon': Icons.breakfast_dining,
        'gradient': [Colors.yellow.shade400, Colors.yellow.shade200],
      },
      'Gỏi Cuốn': {
        'color': Colors.green.shade300,
        'icon': Icons.eco,
        'gradient': [Colors.green.shade400, Colors.green.shade200],
      },
      'Bún Chả': {
        'color': Colors.red.shade300,
        'icon': Icons.local_fire_department,
        'gradient': [Colors.red.shade400, Colors.red.shade200],
      },
      'Chè Trôi Nước': {
        'color': Colors.pink.shade300,
        'icon': Icons.cake,
        'gradient': [Colors.pink.shade400, Colors.pink.shade200],
      },
    };
    
    final config = recipeConfig[recipeName] ?? {
      'color': Colors.grey.shade300,
      'icon': Icons.fastfood,
      'gradient': [Colors.grey.shade400, Colors.grey.shade200],
    };
    
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: config['gradient'] as List<Color>,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              config['icon'] as IconData,
              size: size * 0.4,
              color: Colors.white,
            ),
            const SizedBox(height: 8),
            Builder(
              builder: (context) {
                final w = width;
                if (w != null && w > 150.0) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      recipeName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}

