String formatNumericString(double value) => value == value.roundToDouble()
    ? value.toInt().toString()
    : value.toString();
