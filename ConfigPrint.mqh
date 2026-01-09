//+------------------------------------------------------------------+
//|                            Config Print for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//| Init - variable - config - print                                 |
//+------------------------------------------------------------------+
void printCurrentConfig() {
  Print("Magic Number: " + IntegerToString(magicNumber));
  Print("A. Strategy");
  Print("Order Direction: " + EnumToString(orderDirection));
  Print("- First Grid");
  Print("Filter MACD First Trade: " + BoolToString(filterMacdFirst));
  Print("Filter Zigzag Range First Trade: " + BoolToString(filterZigzagRangeFirst));
  Print("Filter Zigzag Breakout First Trade: " + BoolToString(filterZigzagBreakoutFirst));
  Print("Filter RSI Oversold First Trade: " + DoubleToString(filterRsiOversoldFirst, 2));
  Print("Filter RSI Overbought First Trade: " + DoubleToString(filterRsiOverboughtFirst, 2));
  Print("- Stage 1");
  Print("Timeframe: " + EnumToString(timeframe));
  Print("Use EMA Filter: " + BoolToString(useEmaFilter1));
  Print("Use HiLo Filter: " + BoolToString(useHiLoFilter1));
  Print("Filter RSI Buy 1: " + DoubleToString(filterRsiBuy1, 2));
  Print("Filter RSI Sell 1: " + DoubleToString(filterRsiSell1, 2));
  Print("Filter MACD 1: " + IntegerToString(filterMacd1));
  Print("Use Zigzag Range Filter: " + BoolToString(useZigzagRangeFilter1));
  Print("- Stage 2");
  Print("Stage Grid 2: " + IntegerToString(stageGrid2));
  Print("Timeframe 2: " + EnumToString(timeframe2));
  Print("Use EMA Filter: " + BoolToString(useEmaFilter2));
  Print("Use HiLo Filter: " + BoolToString(useHiLoFilter2));
  Print("Filter RSI Buy 2: " + DoubleToString(filterRsiBuy2, 2));
  Print("Filter RSI Sell 2: " + DoubleToString(filterRsiSell2, 2));
  Print("Filter MACD 2: " + IntegerToString(filterMacd2));
  Print("Use Zigzag Range Filter: " + BoolToString(useZigzagRangeFilter2));
  Print("- Stage 3");
  Print("Stage Grid 3: " + IntegerToString(stageGrid3));
  Print("Timeframe 3: " + EnumToString(timeframe3));
  Print("Use EMA Filter: " + BoolToString(useEmaFilter3));
  Print("Use HiLo Filter: " + BoolToString(useHiLoFilter3));
  Print("Filter RSI Buy 3: " + DoubleToString(filterRsiBuy3, 2));
  Print("Filter RSI Sell 3: " + DoubleToString(filterRsiSell3, 2));
  Print("Filter MACD 3: " + IntegerToString(filterMacd3));
  Print("Use Zigzag Range Filter: " + BoolToString(useZigzagRangeFilter3));
  Print("- EMA Direction for Filter Stage");
  Print("EMA Direction Period Filter: " + EnumToString(emaDirectionPeriodFilter));
  Print("EMA Direction Length Filter: " + IntegerToString(emaDirectionLengthFilter));
  Print("EMA Direction Applied Price Filter: " + EnumToString(emaDirectionAppliedPriceFilter));
  Print("EMA Direction Inverse Filter: " + BoolToString(emaDirectionInverseFilter));
  Print("- HiLo for Filter Stage");
  Print("HiLo Period Filter: " + EnumToString(hiLoPeriodFilter));
  Print("HiLo Length Filter: " + IntegerToString(hiLoLengthFilter));
  Print("HiLo Inverse Filter: " + BoolToString(hiLoInverseFilter));
  Print("- RSI for Filter First Grid");
  Print("RSI Period First: " + EnumToString(rsiPeriodFirstGridFilter));
  Print("RSI Length First: " + IntegerToString(rsiLengthFirstGridFilter));
  Print("RSI Applied Price First: " + EnumToString(rsiAppliedPriceFirstGridFilter));
  Print("RSI Inverse First: " + BoolToString(rsiInverseFirstGridFilter));
  Print("RSI Inside Range First: " + BoolToString(rsiInsideRangeFirstGridFilter));
  Print("- RSI for Filter Stage");
  Print("RSI Period Filter: " + EnumToString(rsiPeriodFilter));
  Print("RSI Length Filter: " + IntegerToString(rsiLengthFilter));
  Print("RSI Applied Price Filter: " + EnumToString(rsiAppliedPriceFilter));
  Print("RSI Inverse Filter: " + BoolToString(rsiInverseFilter));
  Print("- MACD Momentum for Filter First Grid and Stage");
  Print("Filter MACD Period: " + EnumToString(macdPeriodFilter));
  Print("Filter MACD Fast Period: " + IntegerToString(macdFastPeriodFilter));
  Print("Filter MACD Slow Period: " + IntegerToString(macdSlowPeriodFilter));
  Print("Filter MACD Signal Period: " + IntegerToString(macdSignalPeriodFilter));
  Print("Filter MACD Applied Price: " + EnumToString(macdAppliedPriceFilter));
  Print("- Zigzag Range for Filter First Grid and Stage");
  Print("Zigzag Period Filter: " + EnumToString(zigzagPeriodFilter));
  Print("Zigzag Depth Filter: " + IntegerToString(zigzagDepthFilter));
  Print("Zigzag Deviation Filter: " + IntegerToString(zigzagDeviationFilter));
  Print("Zigzag Backstep Filter: " + IntegerToString(zigzagBackstepFilter));
  Print("Zigzag Pivot No: " + IntegerToString(zigzagPivotNo));
  Print("Zigzag Min Range Filter: " + DoubleToString(zigzagMinRangeFilter, 2));
  Print("Zigzag Max Range Filter: " + DoubleToString(zigzagMaxRangeFilter, 2));
  Print("Zigzag Range Inverse Filter: " + BoolToString(zigzagRangeInverseFilter));

  Print("B. Volume");
  Print("Base Volume: " + DoubleToString(baseVolume, digitVolume));
  Print("Multiplier Geometric: " + DoubleToString(multiplierGeometric, 4));
  Print("C. Take Profit / Stop Loss");
  Print("- Take Profit");
  Print("TP By Point Buy: " + IntegerToString((int)tpByPointBuy));
  Print("TP By Point Sell: " + IntegerToString((int)tpByPointSell));
  Print("Multiplier TP By Point Buy: " + DoubleToString(multiplierTpByPointBuy));
  Print("Multiplier TP By Point Sell: " + DoubleToString(multiplierTpByPointSell));
  Print("Daily Target Percentage: " + DoubleToString(dailyTargetPercentage));
  Print("Modify Step TP Point: " + DoubleToString(modifyStepTpPoint));
  Print("- Stop Loss");
  Print("SL By Percentage: " + DoubleToString(slByPercentage));
  Print("SL if Over Max Holding Time in Minutes: " + IntegerToString(maxHoldingMinutes));
  Print("Stop Trading After SL Until Next Day: " + BoolToString(stopTradingAfterSlUntilNextDay));
  Print("- Trailing TP/SL");
  Print("Start Trailing Point: " + IntegerToString(startTrailingPoint));
  Print("Interval Time Trailing: " + IntegerToString(intervalTimeTrailing));
  Print("Interval Step Trailing Point: " + IntegerToString(intervalStepTrailingPoint));
  Print("Trailing Stop Loss Point: " + DoubleToString(trailingStopLossPoint));
  Print("D. Deviation Grid Step");
  Print("Base Step Point: " + DoubleToString(baseStepPoint));
  Print("Multiplier Step: " + DoubleToString(multiplierStep));
  Print("E. Condition to Stop New Order");
  Print("Max Grid Buy: " + IntegerToString(maxGridBuy));
  Print("Max Grid Sell: " + IntegerToString(maxGridSell));
  Print("Slippage: " + IntegerToString(slippage));
  Print("F. Booster");
  Print("- RSI for Booster");
  Print("RSI Period Boost: " + EnumToString(rsiPeriodBoost));
  Print("RSI Length Boost: " + IntegerToString(rsiLengthBoost));
  Print("RSI Applied Price Boost: " + EnumToString(rsiAppliedPriceBoost));
  Print("- Condition to Boost Position Buy when RSI reached");
  Print("Timer Open Buy: " + IntegerToString(timerOpenBuy));
  Print("Min Grid Boost Buy: " + IntegerToString(minGridBoostBuy));
  Print("Max Grid Boost Buy: " + IntegerToString(maxGridBoostBuy));
  Print("RSI Oversold: " + DoubleToString(rsiOversold));
  Print("- Condition to Boost Position Sell when RSI reached");
  Print("Timer Open Sell: " + IntegerToString(timerOpenSell));
  Print("Min Grid Boost Sell: " + IntegerToString(minGridBoostSell));
  Print("Max Grid Boost Sell: " + IntegerToString(maxGridBoostSell));
  Print("RSI Overbought: " + DoubleToString(rsiOverbought));
  Print("G. Trading Hours");
  Print("Use Trading Hours: " + BoolToString(useTradingHours));
  Print("Mon Hours: " + monHours);
  Print("Tue Hours: " + tueHours);
  Print("Wed Hours: " + wedHours);
  Print("Thu Hours: " + thuHours);
  Print("Fri Hours: " + friHours);
  Print("Sat Hours: " + satHours);
  Print("Sun Hours: " + sunHours);
  Print("H. Settings");
  Print("- EA");
  Print("Comment: " + eaComment);
  Print("Trading State");
  Print("Pause Buy: " + BoolToString(pauseBuy));
  Print("Pause Sell: " + BoolToString(pauseSell));
  Print("Pause New Grid: " + BoolToString(pauseNewGrid));
}
