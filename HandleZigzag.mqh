//+------------------------------------------------------------------+
//|                           Handle Zigzag for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//| Return whether New Bar for Period ZigZag                         |
//+------------------------------------------------------------------+
bool isNewBarZigzag() {
  static datetime lastZigzag;
  if (!isUseZigzag()) return false;
  return lastZigzag != (lastZigzag = iTime(_Symbol, zigzagPeriodFilter, 0));
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool isUseZigzag() {
  return (
      filterZigzagRangeFirst ||
      filterZigzagBreakoutFirst ||
      useZigzagRangeFilter1 ||
      useZigzagRangeFilter2 ||
      useZigzagRangeFilter3);
}

//+------------------------------------------------------------------+
//| Filter Zigzag Range First Grid Buy                               |
//| Will open buy if price > highestRange or < lowestRange           |
//| But if zigzagRangeInverseFilter is true                          |
//| Will open buy if price < highestRange and > lowestRange          |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterZigzagRangeFirstGridBuy() {
  if (!filterZigzagRangeFirst) return false;
  double price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
  return filterZigzagRange(price);
}

//+------------------------------------------------------------------+
//| Filter Zigzag Range First Grid Sell                              |
//| Will open sell if price > highestRange or < lowestRange          |
//| But if zigzagRangeInverseFilter is true                          |
//| Will open sell if price < highestRange and > lowestRange         |
//| Return true if not allowed to open sell                          |
//| Return false if allowed to open sell                             |
//+------------------------------------------------------------------+
bool filterZigzagRangeFirstGridSell() {
  if (!filterZigzagRangeFirst) return false;
  double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);
  return filterZigzagRange(price);
}

//+------------------------------------------------------------------+
//| Filter Zigzag Range First Grid Buy/Sell                          |
//| Will open buy/sell if price > highestRange or < lowestRange      |
//| But if zigzagRangeInverseFilter is true                          |
//| Will open buy/sell if price < highestRange and > lowestRange     |
//| Return true if not allowed to open buy/sell                      |
//| Return false if allowed to open buy/sell                         |
//+------------------------------------------------------------------+
bool filterZigzagRange(double price) {
  if (!zigzagRangeInverseFilter) {
    if (price > highestRange) return true;
    if (price < lowestRange) return true;
    return false;
  }
  if (price >= highestRange) return false;
  if (price <= lowestRange) return false;
  return false;
}

//+------------------------------------------------------------------+
//| Filter Zigzag Breakout First Grid Buy                            |
//| Will open buy if price > highestRange (breakout resistance       |
//| detected)                                                        |
//| But if zigzagRangeInverseFilter is true                          |
//| Will open buy if price < lowestRange (breakout support detected) |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterZigzagBreakoutFirstGridBuy() {
  if (!filterZigzagBreakoutFirst) return false;
  double price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
  if (!zigzagRangeInverseFilter) {
    if (price < highestRange) return true;
    return false;
  }
  if (price > lowestRange) return true;
  return false;
}

//+------------------------------------------------------------------+
//| Filter Zigzag Breakout First Grid Sell                           |
//| Will open sell if price < lowestRange (breakout support          |
//| detected)                                                        |
//| But if zigzagRangeInverseFilter is true                          |
//| Will open sell if price > highestRange (breakout resistance      |
//| detected)                                                        |
//| Return true if not allowed to open sell                          |
//| Return false if allowed to open sell                             |
//+------------------------------------------------------------------+
bool filterZigzagBreakoutFirstGridSell() {
  if (!filterZigzagBreakoutFirst) return false;
  double price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
  if (!zigzagRangeInverseFilter) {
    if (price > lowestRange) return true;
    return false;
  }
  if (price < highestRange) return true;
  return false;
}

//+------------------------------------------------------------------+
//| Filter Zigzag Range First Grid Buy                               |
//| Will open buy if price > highestRange or < lowestRange           |
//| But if zigzagRangeInverseFilter is true                          |
//| Will open buy if price < highestRange and > lowestRange          |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterZigzagRangeStageBuy() {
  if (!useZigzagRangeFilter1 && !useZigzagRangeFilter2 && !useZigzagRangeFilter3) return false;
  double price = SymbolInfoDouble(_Symbol, SYMBOL_ASK);

  if (stageGrid3 > 0 && lastGridBuy > stageGrid3) {
    if (!useZigzagRangeFilter3) return false;
    return filterZigzagRange(price);
  } else if (stageGrid2 > 0 && lastGridBuy > stageGrid2) {
    if (!useZigzagRangeFilter2) return false;
    return filterZigzagRange(price);
  }
  if (!useZigzagRangeFilter1) return false;
  return filterZigzagRange(price);
}

//+------------------------------------------------------------------+
//| Filter Zigzag Range First Grid Sell                              |
//| Will open sell if price > highestRange or < lowestRange          |
//| But if zigzagRangeInverseFilter is true                          |
//| Will open sell if price < highestRange and > lowestRange         |
//| Return true if not allowed to open sell                          |
//| Return false if allowed to open sell                             |
//+------------------------------------------------------------------+
bool filterZigzagRangeStageSell() {
  if (!useZigzagRangeFilter1 && !useZigzagRangeFilter2 && !useZigzagRangeFilter3) return false;
  double price = SymbolInfoDouble(_Symbol, SYMBOL_BID);

  if (stageGrid3 > 0 && lastGridSell > stageGrid3) {
    if (!useZigzagRangeFilter3) return false;
    return filterZigzagRange(price);
  } else if (stageGrid2 > 0 && lastGridSell > stageGrid2) {
    if (!useZigzagRangeFilter2) return false;
    return filterZigzagRange(price);
  }
  if (!useZigzagRangeFilter1) return false;
  return filterZigzagRange(price);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void calculateZigzag() {
  if (!isUseZigzag()) return;

  int barCalc = BarsCalculated(zigzagHandleFilter);

  // Highest
  double highest[];
  ArrayResize(highest, zigzagPivotNo + 1);
  double bufferHigh[];
  ArrayResize(bufferHigh, barCalc);
  CopyBuffer(zigzagHandleFilter, 1, 0, barCalc, bufferHigh);
  ArraySetAsSeries(bufferHigh, true);

  int index = 0;
  int iH = 0;
  for (int i = 0; i < barCalc; i++) {
    if (index == (zigzagPivotNo + 1)) break;
    if (bufferHigh[i] != EMPTY_VALUE && bufferHigh[i] > 0) {
      highest[index] = bufferHigh[i];
      if (index == 0) {
        iH = i + 1;
      }
      index++;
    }
  }

  double lowest[];
  ArrayResize(lowest, zigzagPivotNo + 1);
  double bufferLow[];
  ArrayResize(bufferLow, barCalc);
  CopyBuffer(zigzagHandleFilter, 2, 0, barCalc, bufferLow);
  ArraySetAsSeries(bufferLow, true);

  index = 0;
  int iL = 0;
  for (int i = 0; i < barCalc; i++) {
    if (index == (zigzagPivotNo + 1)) break;
    if (bufferLow[i] != EMPTY_VALUE && bufferLow[i] > 0) {
      lowest[index] = bufferLow[i];
      if (index == 0) {
        iL = i + 1;
      }
      index++;
    }
  }

  bool isTrendUp = iH < iL;

  int startMax = isTrendUp ? 1 : 0;
  int endMax = isTrendUp ? zigzagPivotNo + 1 : zigzagPivotNo;
  int highestIndex = ArrayMaximum(highest, startMax, endMax);
  int lowestHighestIndex = ArrayMinimum(highest, startMax, endMax);

  resistance = highest[highestIndex];
  double lowestResistance = highest[lowestHighestIndex];

  resistance = NormalizeDouble(resistance, Digits());

  int startMin = isTrendUp ? 0 : 1;
  int endMin = isTrendUp ? zigzagPivotNo : zigzagPivotNo + 1;
  int lowestIndex = ArrayMinimum(lowest, startMin, endMin);
  int highestLowestIndex = ArrayMaximum(lowest, startMin, endMin);

  support = lowest[lowestIndex];
  double highestSupport = lowest[highestLowestIndex];
  support = NormalizeDouble(support, Digits());

  double range = MathAbs(resistance - support);
  lowestRange = support + (range * zigzagMinRangeFilter / 100);
  highestRange = support + (range * zigzagMaxRangeFilter / 100);

  Print("Zigzag Support: " + DoubleToString(support, _Digits));
  Print("Zigzag Resistance: " + DoubleToString(resistance, _Digits));
  Print("Zigzag Range: " + DoubleToString(range, _Digits));
  Print("Zigzag Lowest Range: " + DoubleToString(lowestRange, _Digits));
  Print("Zigzag Highest Range: " + DoubleToString(highestRange, _Digits));
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void calculateZigzagWithoutPivot() {
  if (!isUseZigzag()) return;

  int barCalc = BarsCalculated(zigzagHandleFilter);

  double bufferLow[];
  ArrayResize(bufferLow, barCalc);
  ArraySetAsSeries(bufferLow, true);
  CopyBuffer(zigzagHandleFilter, 2, 0, barCalc, bufferLow);

  for (int i = 0; i < barCalc; i++) {
    if (bufferLow[i] != EMPTY_VALUE && bufferLow[i] > 0) {
      support = bufferLow[i];
      break;
    }
  }

  double bufferHigh[];
  ArrayResize(bufferHigh, barCalc);
  ArraySetAsSeries(bufferHigh, true);
  CopyBuffer(zigzagHandleFilter, 1, 0, barCalc, bufferHigh);

  for (int i = 0; i < barCalc; i++) {
    if (bufferHigh[i] != EMPTY_VALUE && bufferHigh[i] > 0) {
      resistance = bufferHigh[i];
      break;
    }
  }

  support = NormalizeDouble(support, _Digits);
  resistance = NormalizeDouble(resistance, _Digits);

  double range = MathAbs(resistance - support);
  lowestRange = support + (range * zigzagMinRangeFilter / 100);
  highestRange = support + (range * zigzagMaxRangeFilter / 100);

  Print("Zigzag Support: " + DoubleToString(support, _Digits));
  Print("Zigzag Resistance: " + DoubleToString(resistance, _Digits));
  Print("Zigzag Range: " + DoubleToString(range, _Digits));
  Print("Zigzag Lowest Range: " + DoubleToString(lowestRange, _Digits));
  Print("Zigzag Highest Range: " + DoubleToString(highestRange, _Digits));
}