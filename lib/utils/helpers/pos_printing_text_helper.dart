class PosPrintingRelated {
  static String formatLeftRightEdge(String left, String right, {int totalWidth = 32}) {
    final combined = "$left: $right";
    if (combined.length > totalWidth) {
      int availableRight = totalWidth - (left.length + 2);
      String trimmedRight = right.length > availableRight
          ? right.substring(right.length - availableRight)
          : right;
      return "$left:${' ' * (totalWidth - (left.length + 2 + trimmedRight.length))}$trimmedRight";
    }

    int spaces = totalWidth - (left.length + 2 + right.length);
    return "$left:${' ' * spaces}$right";
  }
}
