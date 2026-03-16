extension StringExtensions on String {
  String capitalize() =>
      (trim().isEmpty)
          ? this
          : trim()[0].toUpperCase() + trim().toLowerCase().substring(1);
}
