//+------------------------------------------------------------------+
//|                              Handle EMA for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5


//+------------------------------------------------------------------+
//| Filter HiLo Buy                                                  |
//| Will activate if useHiloFilter in the stage is set               |
//| Will open buy if price < loValue                                 |
//| Will not open buy if price >= loValue                            |
//| If Reverse direction in hiLoDirectionInverseFilter is true       |
//| Will open buy if price > loValue                                 |
//| Will not open buy if price <= loValue                            |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterHiLoBuy() {
  if (!useHiLoFilter1 && !useHiLoFilter2 && !useHiLoFilter3) return false;

  double hiValue = getHandleValue(hiEmaHandleFilter);
  double loValue = getHandleValue(loEmaHandleFilter);
  double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
  // if (!hiLoInverseFilter) {
  //   Print("Will open buy if price < lo");
  // } else {
  //   Print("Will open buy if price > lo");
  // }
  // Print("- grid: " + IntegerToString(grid));
  // Print("- hiValue: " + DoubleToString(hiValue));
  // Print("- loValue: " + DoubleToString(loValue));
  // Print("- price: " + DoubleToString(price));
  if (stageGrid3 > 0 && lastGridBuy > stageGrid3) {
    // Stage 3
    if (!useHiLoFilter3) return false;
    if (!hiLoInverseFilter) {
      if (price >= loValue) return false;
      return true;
    }
    if (price <= hiValue) return false;
    return true;
  } else if (stageGrid2 > 0 && lastGridBuy > stageGrid2) {
    // Stage 2
    if (!useHiLoFilter2) return false;
    if (!hiLoInverseFilter) {
      if (price >= loValue) return false;
      return true;
    }
    if (price <= hiValue) return false;
    return true;
  }
  // Stage 1
  if (!useHiLoFilter1) return false;
  if (!hiLoInverseFilter) {
    if (price >= loValue) return false;
    return true;
  }
  if (price <= hiValue) return false;
  return true;
}

//+------------------------------------------------------------------+
//| Filter HiLo Sell                                                 |
//| Will activate if useHiloFilter in the stage is set               |
//| Will open sell if price > hiValue                                |
//| Will not open sell if price <= hiValue                           |
//| If Reverse direction in hiLoDirectionInverseFilter is true       |
//| Will open sell if price < hiValue                                |
//| Will not open sell if price >= hiValue                           |
//| Return true if not allowed to open sell                          |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterHiLoSell() {
  if (!useHiLoFilter1 && !useHiLoFilter2 && !useHiLoFilter3) return false;

  double hiValue = getHandleValue(hiEmaHandleFilter);
  double loValue = getHandleValue(loEmaHandleFilter);
  double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
  // if (!hiLoInverseFilter) {
  //   Print("Will open sell if price > hi");
  // } else {
  //   Print("Will open sell if price < hi");
  // }
  // Print("- grid: " + IntegerToString(grid));
  // Print("- hiValue: " + DoubleToString(hiValue));
  // Print("- loValue: " + DoubleToString(loValue));
  // Print("- price: " + DoubleToString(price));
  if (stageGrid3 > 0 && lastGridSell > stageGrid3) {
    // Stage 3
    if (!useHiLoFilter3) return false;
    if (!hiLoInverseFilter) {
      if (price <= hiValue) return false;
      return true;
    }
    if (price >= loValue) return false;
    return true;
  } else if (stageGrid2 > 0 && lastGridSell > stageGrid2) {
    // Stage 2
    if (!useHiLoFilter2) return false;
    if (!hiLoInverseFilter) {
      if (price <= hiValue) return false;
      return true;
    }
    if (price >= loValue) return false;
    return true;
  }
  // Stage 1
  if (!useHiLoFilter1) return false;
  if (!hiLoInverseFilter) {
    if (price <= hiValue) return false;
    return true;
  }
  if (price >= loValue) return false;
  return true;
}
