//+------------------------------------------------------------------+
//|                        Handle Stop Loss for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void watchStopLoss(double profit) {
  if (slByPercentage <= 0) return;
  if (todayStartBalance <= 0) return;
  if (todayMaxDrawdown <= 0) return;
  if (profit >= 0) return;

  double drawdown = fabs(profit);  
  if (drawdown < todayMaxDrawdown) return;

  // Stop Loss Triggered
  closeAllPosition();
  if (stopTradingAfterSlUntilNextDay) {
    pauseUntilNextDay = true;
    Print("Trading paused until next day due to Stop Loss.");
  }
}

//+------------------------------------------------------------------+
//| Tick - Daily - Reset Max Drawdown                                |
//+------------------------------------------------------------------+
void resetDailyMaxDrawdownVariable() {
  todayMaxDrawdown = 0;
  if (slByPercentage <= 0) return;

  todayMaxDrawdown = slByPercentage > 0 ? slByPercentage * todayStartBalance / 100 : 0;
  Print("Today Max Drawdown: ", DoubleToString(todayMaxDrawdown, 2));
}
