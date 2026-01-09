const ENUM_APPLIED_PRICE StringToEnumAppliedPrice(const string s) {
  if (s == "PRICE_CLOSE") return PRICE_CLOSE;
  if (s == "PRICE_OPEN") return PRICE_OPEN;
  if (s == "PRICE_HIGH") return PRICE_HIGH;
  if (s == "PRICE_LOW") return PRICE_LOW;
  if (s == "PRICE_MEDIAN") return PRICE_MEDIAN;
  if (s == "PRICE_TYPICAL") return PRICE_TYPICAL;
  if (s == "PRICE_WEIGHTED") return PRICE_WEIGHTED;
  return PRICE_CLOSE;
}

const string EnumAppliedPriceToString(ENUM_APPLIED_PRICE e) {
  if (e == PRICE_CLOSE) return "PRICE_CLOSE";
  if (e == PRICE_OPEN) return "PRICE_OPEN";
  if (e == PRICE_HIGH) return "PRICE_HIGH";
  if (e == PRICE_LOW) return "PRICE_LOW";
  if (e == PRICE_MEDIAN) return "PRICE_MEDIAN";
  if (e == PRICE_TYPICAL) return "PRICE_TYPICAL";
  if (e == PRICE_WEIGHTED) return "PRICE_WEIGHTED";
  return "PRICE_CLOSE";
}