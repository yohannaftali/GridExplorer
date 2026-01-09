//+------------------------------------------------------------------+
//|                             Handle MACD for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//| Filter MACD First Grid Buy                                       |
//| Will not open buy if bullish momentum squeezed (light green)     |
//| Return true if not allowed to open buy                           |
//| Return false if allowed to open buy                              |
//+------------------------------------------------------------------+
bool filterMacdFirstGridBuy() {
  if (!filterMacdFirst) return false;
  if (!isBullishSqueezed(0)) return false;
  // Do not open first grid when bullish momentum is squeezed
  return true;
}

//+------------------------------------------------------------------+
//| Filter MACD First Grid Sell                                      |
//| Will not open sell if bearish momentum squeezed (light red)      |
//| Return true if not allowed to open sell                          |
//| Return false if allowed to open sell                             |
//+------------------------------------------------------------------+
bool filterMacdFirstGridSell() {
  if (!filterMacdFirst) return false;
  if (!isBearishSqueezed(0)) return false;
  // Do not open first grid when bearish momentum is squeezed
  return true;
}

//+------------------------------------------------------------------+
//| Filter MACD Mommentum Buy                                        |
//+------------------------------------------------------------------+
bool filterMacdMomentumBuy() {
  if (filterMacd1 == 0 && filterMacd2 == 0 && filterMacd3 == 0) return false;

  if (stageGrid3 > 0 && lastGridBuy > stageGrid3) {
    // Stage 3
    if (filterMacd3 == 0) return false;
    if (isBearishSqueezed(filterMacd3)) return false;  // Only buy when bearish momentum is squeezed
    return true;                                       // Not open buy position
  } else if (stageGrid2 > 0 && lastGridBuy > stageGrid2) {
    // Stage 2
    if (filterMacd2 == 0) return false;
    if (isBearishSqueezed(filterMacd2)) return false;  // Only buy when bearish momentum is squeezed
    return true;                                       // Not open buy position
  } else {
    // Stage 1
    if (filterMacd1 == 0) return false;
    if (isBearishSqueezed(filterMacd1)) return false;  // Only buy when bearish momentum is squeezed
    return true;                                       // Not open buy position
  }
  return false;
}

//+------------------------------------------------------------------+
//| Filter MACD Mommentum Sell                                       |
//+------------------------------------------------------------------+
bool filterMacdMomentumSell() {
  if (filterMacd1 == 0 && filterMacd2 == 0 && filterMacd3 == 0) return false;

  if (stageGrid3 > 0 && lastGridSell > stageGrid3) {
    // Stage 3
    if (filterMacd3 == 0) return false;
    if (isBullishSqueezed(filterMacd3)) return false;  // Only sell when bullish momentum is squeezed
    return true;                                       // Not open sell position
  } else if (stageGrid2 > 0 && lastGridSell > stageGrid2) {
    // Stage 2
    if (filterMacd2 == 0) return false;
    if (isBullishSqueezed(filterMacd2)) return false;  // Only sell when bullish momentum is squeezed
    return true;                                       // Not open sell position
  } else {
    // Stage 1
    if (filterMacd1 == 0) return false;
    if (isBullishSqueezed(filterMacd1)) return false;  // Only sell when bullish momentum is squeezed
    return true;                                       // Not open sell position
  }
  return false;
}


//+------------------------------------------------------------------+
//| Get Handle Value                                                 |
//+------------------------------------------------------------------+
double getHandleValue(int handle, int number = 0, int shift = 0) {
  int count = 1;
  double buffer[];
  ArrayResize(buffer, count);
  ArraySetAsSeries(buffer, true);
  CopyBuffer(handle, number, shift, count, buffer);
  double value = buffer[0];
  return value;
}

//+------------------------------------------------------------------+
//| Get Handle Value MACD Main                                       |
//+------------------------------------------------------------------+
double getMacdMainValue(int handle, int shift = 0) {
  return getHandleValue(handle, 0, shift);
}

//+------------------------------------------------------------------+
//| Get Handle Value MACD Signal                                     |
//+------------------------------------------------------------------+
double getMacdSignalValue(int handle, int shift = 0) {
  return getHandleValue(handle, 1, shift);
}

//+------------------------------------------------------------------+
//| Bearish Squeezed                                                 |
//+------------------------------------------------------------------+
int isBearishSqueezed(int shift = 0) {
  for (int i = 0; i <= shift; i++) {
    int typeMomentum = getTypeMomentum(i);
    if (typeMomentum != 4) return false;
  }
  Print("- Bearish Momentum Squeezed for " + IntegerToString(shift + 1) + " bars");
  return true;
}

//+------------------------------------------------------------------+
//| Bullish Squeezed                                                 |
//+------------------------------------------------------------------+
int isBullishSqueezed(int shift = 0) {
  for (int i = 0; i <= shift; i++) {
    int typeMomentum = getTypeMomentum(i);
    Print("Type Momentum Shift " + IntegerToString(i) + " is " + IntegerToString(typeMomentum));
    if (typeMomentum != 2) return false;
  }
  Print("- Bullish Momentum Squeezed for " + IntegerToString(shift + 1) + " bars");
  return true;
}

//+------------------------------------------------------------------+
//| Get Type MACD                                                    |
//+------------------------------------------------------------------+
int getTypeMomentum(int shift = 0) {
  double macdMain = getMacdMainValue(macdHandleFilter, shift);
  double macdSignal = getMacdSignalValue(macdHandleFilter, shift);
  double macdMainPrevious = getMacdMainValue(macdHandleFilter, shift + 1);
  double macdSignalPrevious = getMacdSignalValue(macdHandleFilter, shift + 1);
  double histogram = macdMain - macdSignal;
  double histogramPrevious = macdMainPrevious - macdSignalPrevious;
  Print("Calculate Type Momentum MACD for : " + IntegerToString(shift));
  Print("- Main TF-1: " + DoubleToString(macdMainPrevious, 2));
  Print("- Signal TF-1: " + DoubleToString(macdSignalPrevious, 2));
  Print("- Histogram TF-1:" + DoubleToString(histogramPrevious, 2));
  Print("- Main: " + DoubleToString(macdMain, 2));
  Print("- Signal: " + DoubleToString(macdSignal, 2));
  Print("- Histogram:" + DoubleToString(histogram, 2));

  if (histogram > 0 && histogram > histogramPrevious) {
    // Bullish momentum released - Dark Green
    // Current histogram > 0 and previous histogram lower than current
    Print("- Dark Green");
    return 1;
  }
  if (histogram > 0 && histogram <= histogramPrevious) {
    // Bullish momentum squeezed - Light Green
    // Current histogram > 0 but previous is higher than current
    Print("- Light Green");
    return 2;
  }
  if (histogram <= 0 && histogram < histogramPrevious) {
    // Bearish momentum released - Dark Red
    // Current histogram <= 0 and previous higher than current
    Print("- Dark Red");
    return 3;
  }
  if (histogram <= 0 && histogram >= histogramPrevious) {
    // Bearish momentum squeezed - Light Red
    // Current histogram <= 0 and previous lower than current
    Print("- Light Red");
    return 4;
  }
  Print("- Neutral");
  return 0;
}
