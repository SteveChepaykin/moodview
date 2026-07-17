final class QueryInputModel {
  QueryInputModel({
    required this.query,
    required this.modifiers,
  }); 

  final String query;
  final List<Modifier>? modifiers;
}

final class Modifier {
  Modifier({
    required this.productId,
    required this.amount,
    required this.groupId,
  });

  final String productId;
  final int amount;
  final String? groupId;
}