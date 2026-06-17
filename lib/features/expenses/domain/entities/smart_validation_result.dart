class SmartValidationResult {
  final bool exceedsBudget;
  final String message;
  final double remaining;

  const SmartValidationResult({
    required this.exceedsBudget,
    required this.message,
    required this.remaining,
  });

  const SmartValidationResult.ok(double remaining)
      : exceedsBudget = false,
        message = '',
        remaining = remaining;
}
