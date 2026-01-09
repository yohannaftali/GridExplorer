//+------------------------------------------------------------------+
//|                     Handle Trading Time for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//| Tick - Minute - Daily Target Profit                              |
//+------------------------------------------------------------------+
void watchDailyTargetProfit(double profit) {
  if (dailyTargetPercentage <= 0) return;
  if (remainingTargetProfit <= 0) return;
  if (profit <= 0) return;

  if (profit >= remainingTargetProfit) {
    closeAllPosition();
    remainingTargetProfit = 0;
    dailyTargetFinished = true;
    Print("Daily Target Profit Reached: " + DoubleToString(profit, 2));
  }
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void recalculateTargetProfit() {
  if (remainingTargetProfit <= 0) return;
  Print("Trade Change detected, Recalculating Remaining Target Profit Today...");
  double historyProfit = sumHistoryTodayProfitAllPosition();
  remainingTargetProfit = todayTargetProfit - historyProfit;
  if (remainingTargetProfit < 0) {
    remainingTargetProfit = 0;
    dailyTargetFinished = true;
  }
  Print("Remaining Target Profit Today Recalculated: " + DoubleToString(remainingTargetProfit, 2));
}

//+------------------------------------------------------------------+
//| Tick - Daily - Reset Target Profit                               |
//+------------------------------------------------------------------+
void resetDailyTargetProfitVariable(double todayHistoryProfit) {
  dailyTargetFinished = false;
  if (dailyTargetPercentage == 0) {
    todayTargetProfit = 0;
    remainingTargetProfit = 0;
    dailyTargetFinished = true;
    return;
  }
  todayTargetProfit = dailyTargetPercentage * todayStartBalance / 100.0;
  remainingTargetProfit = todayTargetProfit - todayHistoryProfit;
  if (remainingTargetProfit <= 0) {
    remainingTargetProfit = 0;
    dailyTargetFinished = true;
  }
  Print("Today Target Profit: ", DoubleToString(todayTargetProfit, 2));
  Print("Remaining Target Profit: ", DoubleToString(remainingTargetProfit, 2));
}