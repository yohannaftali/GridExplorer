//+------------------------------------------------------------------+
//|                             Handle HiLo for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5


//+------------------------------------------------------------------+
//| Filter EMA Direction Buy                                         |
//| Will activate if useEmaFilter in the stage is set                |
//| Will open buy if price < ema                                     |
//| Will not open buy if price >= ema                                |
//| Reverse direction in emaDirectionInverseFilter is true           |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterEmaDirectionBuy() {
  if (!useEmaFilter1 && !useEmaFilter2 && !useEmaFilter3) return false;

  double emaValue = getHandleValue(emaDirectionHandleFilter);
  double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
  // if (!emaDirectionInverseFilter) {
  //   Print("Will open buy if price < ema");
  // } else {
  //   Print("Will open buy if price > ema");
  // }
  // Print("- grid: " + IntegerToString(grid));
  // Print("- ema: " + DoubleToString(emaValue));
  // Print("- price: " + DoubleToString(price));
  if (stageGrid3 > 0 && lastGridBuy > stageGrid3) {
    // Stage 3
    if (!useEmaFilter3) return false;
    if (!emaDirectionInverseFilter) {
      // Will open buy if price < ema
      if (price >= emaValue) return false;
      return true;
    }
    // Will open buy if price > ema
    if (price <= emaValue) return false;
    return true;
  } else if (stageGrid2 > 0 && lastGridBuy > stageGrid2) {
    // Stage 2
    if (!useEmaFilter2) return false;
    if (!emaDirectionInverseFilter) {
      // Will open buy if price < ema
      if (price >= emaValue) return false;
      return true;
    }
    // Will open buy if price > ema
    if (price <= emaValue) return false;
    return true;
  }
  // Stage 1
  if (!useEmaFilter1) return false;
  if (!emaDirectionInverseFilter) {
    // Will open buy if price < ema
    if (price >= emaValue) return false;
    return true;
  }
  // Will open buy if price > ema
  if (price <= emaValue) return false;
  return true;
}

//+------------------------------------------------------------------+
//| Filter EMA Direction Sell                                        |
//| Will activate if useEmaFilter in the stage is set                |
//| Will open sell if price > ema                                    |
//| Will not open sell if price =< ema                               |
//| Reverse direction in emaDirectionInverseFilter is true           |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterEmaDirectionSell() {
  if (!useEmaFilter1 && !useEmaFilter2 && !useEmaFilter3) return false;

  double emaValue = getHandleValue(emaDirectionHandleFilter);
  double price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
  // if (!emaDirectionInverseFilter) {
  //   Print("Will open sell if price > ema");
  // } else {
  //   Print("Will open sell if price < ema");
  // }
  // Print("- grid: " + IntegerToString(grid));
  // Print("- ema: " + DoubleToString(emaValue));
  // Print("- price: " + DoubleToString(price));
  if (stageGrid3 > 0 && lastGridSell > stageGrid3) {
    // Stage 3
    if (!useEmaFilter3) return false;
    if (!emaDirectionInverseFilter) {
      // Will open sell if price > ema
      if (price <= emaValue) return false;
      return true;
    }
    // Will open sell if price < ema
    if (price >= emaValue) return false;
    return true;
  } else if (stageGrid2 > 0 && lastGridSell > stageGrid2) {
    // Stage 2
    if (!useEmaFilter2) return false;
    if (!emaDirectionInverseFilter) {
      // Will open sell if price > ema
      if (price <= emaValue) return false;
      return true;
    }
    if (price >= emaValue) return false;
    return true;
  }
  // Stage 1
  if (!useEmaFilter1) return false;
  if (!emaDirectionInverseFilter) {
    // Will open sell if price > ema
    if (price <= emaValue) return false;
    return true;
  }
  // Will open sell if price < ema
  if (price >= emaValue) return false;
  return true;
}
