//+------------------------------------------------------------------+
//|                     Handle Holding Time for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void watchHoldingTime() {
  if (maxHoldingMinutes <= 0) return;

  datetime now = TimeTradeServer();
  bool holdingTimeExceeded = false;
  for (int i = (PositionsTotal() - 1); i >= 0; i--) {
    if (!selectAllPosition(i)) continue;
    ulong ticket = positionInfo.Ticket();
    datetime timeOpen = (datetime)positionInfo.Time();
    int holdingMinutes = (int)((now - timeOpen) / 60);
    if (holdingMinutes > maxHoldingMinutes) {
      holdingTimeExceeded = true;
      break;
    }
  }
  
  if (holdingTimeExceeded) {
    closeAllPosition();
    Print("All positions closed due to exceeding max holding time of " + IntegerToString(maxHoldingMinutes) + " minutes.");
    if (stopTradingAfterSlUntilNextDay) {
      pauseUntilNextDay = true;
      Print("Trading paused until next day due to Stop Loss.");
    }
  }
}
