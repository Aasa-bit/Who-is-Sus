import 'localized_text.dart';

class SecretWord {
  final String id;
  final String categoryId;
  final LocalizedText label;
  final LocalizedText hint;
  final String imageAsset;

  const SecretWord({
    required this.id,
    required this.categoryId,
    required this.label,
    required this.hint,
    required this.imageAsset,
  });
}
