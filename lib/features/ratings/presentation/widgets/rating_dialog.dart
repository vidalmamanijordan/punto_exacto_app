import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_exception.dart';
import '../providers/ratings_providers.dart';

/// Muestra el diálogo de calificación y maneja el envío.
/// Se llama una vez, típicamente al detectar que el usuario
/// llegó a su destino.
Future<void> showRatingDialog({
  required BuildContext context,
  required WidgetRef ref,
  required int placeId,
  required String placeName,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return _RatingSheet(placeId: placeId, placeName: placeName);
    },
  );
}

class _RatingSheet extends ConsumerStatefulWidget {
  final int placeId;
  final String placeName;

  const _RatingSheet({required this.placeId, required this.placeName});

  @override
  ConsumerState<_RatingSheet> createState() => _RatingSheetState();
}

class _RatingSheetState extends ConsumerState<_RatingSheet> {
  int _selectedStars = 0;
  final _commentController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_selectedStars == 0) return;

    setState(() => _isSubmitting = true);

    try {
      await ref
          .read(ratingsRepositoryProvider)
          .submitRating(
            placeId: widget.placeId,
            rating: _selectedStars,
            comment: _commentController.text,
          );

      if (!mounted) return;

      Navigator.of(context).pop();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Gracias por tu valoración!')),
      );
    } on ApiException catch (e) {
      setState(() => _isSubmitting = false);

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          Text(
            '¿Cómo fue tu experiencia en ${widget.placeName}?',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              final starValue = index + 1;

              return IconButton(
                iconSize: 36,
                onPressed: _isSubmitting
                    ? null
                    : () => setState(() => _selectedStars = starValue),
                icon: Icon(
                  starValue <= _selectedStars ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                ),
              );
            }),
          ),

          const SizedBox(height: 8),

          TextField(
            controller: _commentController,
            enabled: !_isSubmitting,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Cuéntanos más (opcional)',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 16),

          FilledButton(
            onPressed: (_selectedStars == 0 || _isSubmitting) ? null : _submit,
            child: _isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Enviar valoración'),
          ),

          TextButton(
            onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
            child: const Text('Ahora no'),
          ),
        ],
      ),
    );
  }
}
