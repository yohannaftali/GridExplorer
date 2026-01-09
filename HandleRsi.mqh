//+------------------------------------------------------------------+
//|                              Handle RSI for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//| Filter RSI First Grid Buy                                        |
//| Will open buy if RSI < filterRsiOversoldFirst                    |
//| But if rsiInvereseFirstGridFilter is true                        |
//| Will open buy if RSI > filterRsiOverboughtFirst                  |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterRsiFirstGridBuy() {
  if (filterRsiOversoldFirst == 0 && filterRsiOverboughtFirst == 100) return false;
  double rsi = getHandleValue(rsiHandleFirstGridFilter);
  if (!rsiInverseFirstGridFilter) {
    if (rsi >= filterRsiOversoldFirst) return false;
    return true;
  }
  if (rsi <= filterRsiOversoldFirst) return false;
  return true;
}

//+------------------------------------------------------------------+
//| Filter RSI First Grid Sell                                       |
//| Will open sell if RSI > filterRsiOverboughtFirst                 |
//| But if rsiInvereseFirstGridFilter is true                        |
//| Will open sell if RSI < filterRsiOversoldFirst                   |
//| Return true if not allowed to open sell                          |
//| Return false if allowed to open sell                             |
//+------------------------------------------------------------------+
bool filterRsiFirstGridSell() {
  if (filterRsiOversoldFirst == 0 && filterRsiOverboughtFirst == 100) return false;
  double rsi = getHandleValue(rsiHandleFirstGridFilter);
  if (!rsiInverseFirstGridFilter) {
    if (rsi <= filterRsiOverboughtFirst) return false;
    return true;
  }
  if (rsi >= filterRsiOversoldFirst) return false;
  return true;
}

//+------------------------------------------------------------------+
//| Filter RSI First Grid Range                                      |
//| Will open buy/sell if RSI > filterRsiOversoldFirst and           |
//| RSI < filterRsiOverboughtFirst                                   |
//| But if rsiInvereseFirstGridFilter is true                        |
//| Will open buy/sell if RSI < filterRsiOversoldFirst or            |
//| RSI > filterRsiOverboughtFirst                                   |
//| Return true if not allowed to open buy/sell                      |
//| Return false if allowed to open buy/sell                         |
//+------------------------------------------------------------------+
bool filterRsiFirstGridRange() {
  if (filterRsiOversoldFirst == 0 && filterRsiOverboughtFirst == 100) return false;
  double rsi = getHandleValue(rsiHandleFirstGridFilter);
  if (!rsiInverseFirstGridFilter) {
    if (rsi <= filterRsiOversoldFirst) return true;
    if (rsi >= filterRsiOverboughtFirst) return true;
    return false;
  }
  if (rsi >= filterRsiOversoldFirst) return true;
  if (rsi <= filterRsiOverboughtFirst) return true;
  return false;
}

//+------------------------------------------------------------------+
//| Filter RSI Buy                                                   |
//| Will activate if oversold is set (filterRsiBuy 1-3)              |
//| Will open buy if rsi < oversold                                  |
//| Will not open buy if rsi >= oversold                             |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterRsiBuy() {
  if (filterRsiBuy1 == 0 && filterRsiBuy2 == 0 && filterRsiBuy3 == 0) return false;

  double rsi = getHandleValue(rsiHandleFilter);
  // Print("Will open buy if rsi < oversold");
  // Print("- grid: " + IntegerToString(grid));
  // Print("- rsi: " + DoubleToString(rsi));

  if (stageGrid3 > 0 && lastGridBuy > stageGrid3) {
    // Stage 3
    if (filterRsiBuy3 == 0) return false;

    // Print("Stage 3 Oversold: " + DoubleToString(filterRsiBuy3));
    if (rsi < filterRsiBuy3) return false;

    // Not Open Buy if RSI >= Filter RSI Buy 3
    // Print("- Not open buy, rsi >= oversold");
    return true;
  } else if (stageGrid2 > 0 && lastGridBuy > stageGrid2) {
    // Stage 2
    if (filterRsiBuy2 == 0) return false;

    // Print("Stage 2 Oversold: " + DoubleToString(filterRsiBuy2));
    if (rsi < filterRsiBuy2) return false;

    // Not Open Buy if RSI >= Filter RSI Buy 2
    // Print("- Not open buy, rsi >= oversold");
    return true;
  }
  // Stage 1
  if (filterRsiBuy1 == 0) return false;

  // Print("Stage 1 Oversold: " + DoubleToString(filterRsiBuy1));
  if (rsi < filterRsiBuy1) return false;

  // Print("- Not open buy, rsi >= oversold");
  // Not Open Buy if RSI >= Filter RSI Buy 1
  return true;
}

//+------------------------------------------------------------------+
//| Filter RSI Sell                                                  |
//| Will activate if overbought is set (filterRsiSell 1-3)           |
//| Will open sell if rsi > overbought                               |
//| Will not open sell if rsi <= overbought                          |
//| Return true if not allowed to open sell                          |
//| Return false if allowed to open sell                             |
//+------------------------------------------------------------------+
bool filterRsiSell() {
  if (filterRsiSell1 == 0 && filterRsiSell2 == 0 && filterRsiSell3 == 0) return false;

  double rsi = getHandleValue(rsiHandleFilter);
  // Print("Will open sell if rsi > overbought");
  // Print("- grid: " + IntegerToString(grid));
  // Print("- rsi: " + DoubleToString(rsi));
  if (stageGrid3 > 0 && lastGridSell > stageGrid3) {
    // Stage 3
    if (filterRsiSell3 == 0) return false;

    // Print("Stage 3 Overbought: " + DoubleToString(filterRsiSell3));
    if (rsi > filterRsiSell3) return false;

    // Not Open Sell if RSI <= Filter RSI Sell 3
    // Print("- Not open sell, rsi <= overbought");
    return true;
  } else if (stageGrid2 > 0 && lastGridSell > stageGrid2) {
    // Stage 2
    if (filterRsiSell2 == 0) return false;

    // Print("Stage 2 Overbought: " + DoubleToString(filterRsiSell2));
    if (rsi > filterRsiSell2) return false;

    // Not Open Sell if RSI <= Filter RSI Sell 2
    // Print("- Not open sell, rsi <= overbought");
    return true;
  }
  // Stage 1
  if (filterRsiSell1 == 0) return false;

  // Print("Stage 1 Overbought: " + DoubleToString(filterRsiSell1));
  if (rsi > filterRsiSell1) return false;

  // Not Open Sell if RSI <= Filter RSI Sell 1
  // Print("- Not open sell, rsi <= overbought");
  return true;
}