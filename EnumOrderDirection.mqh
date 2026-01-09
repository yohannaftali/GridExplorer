enum ENUM_ORDER_DIRECTION {
  DIRECTION_BUY_ONLY = 1,   // Buy Only
  DIRECTION_SELL_ONLY = 2,  // Sell Only
  DIRECTION_BUY_SELL = 3    // Buy And Sell (recommended)
};

const ENUM_ORDER_DIRECTION StringToEnumOrderDirection(const string s) {
  if (s == "DIRECTION_BUY_ONLY") return DIRECTION_BUY_ONLY;
  if (s == "DIRECTION_SELL_ONLY") return DIRECTION_SELL_ONLY;
  if (s == "DIRECTION_BUY_SELL") return DIRECTION_BUY_SELL;
  return DIRECTION_BUY_ONLY;
}

const string EnumOrderDirectionToString(const ENUM_ORDER_DIRECTION e) {
  if (e == DIRECTION_BUY_ONLY) return "DIRECTION_BUY_ONLY";
  if (e == DIRECTION_SELL_ONLY) return "DIRECTION_SELL_ONLY";
  if (e == DIRECTION_BUY_SELL) return "DIRECTION_BUY_SELL";
  return "DIRECTION_BUY_ONLY";
}

const string EnumOrderDirectionToStringLabel(const ENUM_ORDER_DIRECTION e) {
  if (e == DIRECTION_BUY_ONLY) return "Buy Only";
  if (e == DIRECTION_SELL_ONLY) return "Sell Only";
  if (e == DIRECTION_BUY_SELL) return "Buy And Sell (recommended)";
  return "Buy Only";
}