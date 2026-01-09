//+------------------------------------------------------------------+
//|                           Config Reader for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//| Init - variable - config - from menu                             |
//+------------------------------------------------------------------+
void readConfigFromMenu() {
  // A. Strategy
  orderDirection = ORDER_DIRECTION;
  // - First Grid
  filterMacdFirst = FILTER_MACD_FIRST;
  filterZigzagRangeFirst = FILTER_ZIGZAG_RANGE_FIRST;
  filterZigzagBreakoutFirst = FILTER_ZIGZAG_BREAKOUT_FIRST;
  filterRsiOversoldFirst = FILTER_RSI_OVERSOLD_FIRST;
  filterRsiOverboughtFirst = FILTER_RSI_OVERBOUGHT_FIRST;
  // - Stage 1
  timeframe = TIMEFRAME;
  useEmaFilter1 = USE_EMA_FILTER_1;
  useHiLoFilter1 = USE_HILO_FILTER_1;
  filterRsiBuy1 = FILTER_RSI_BUY_1;
  filterRsiSell1 = FILTER_RSI_SELL_1;
  filterMacd1 = FILTER_MACD_1;
  useZigzagRangeFilter1 = USE_ZIGZAG_RANGE_FILTER_1;
  // - Stage 2
  stageGrid2 = STAGE_GRID_2;
  timeframe2 = TIMEFRAME_2;
  useEmaFilter2 = USE_EMA_FILTER_2;
  useHiLoFilter2 = USE_HILO_FILTER_2;
  filterRsiBuy2 = FILTER_RSI_BUY_2;
  filterRsiSell2 = FILTER_RSI_SELL_2;
  filterMacd2 = FILTER_MACD_2;
  useZigzagRangeFilter2 = USE_ZIGZAG_RANGE_FILTER_2;
  // - Stage 3
  stageGrid3 = STAGE_GRID_3;
  timeframe3 = TIMEFRAME_3;
  useEmaFilter3 = USE_EMA_FILTER_3;
  useHiLoFilter3 = USE_HILO_FILTER_3;
  filterRsiBuy3 = FILTER_RSI_BUY_3;
  filterRsiSell3 = FILTER_RSI_SELL_3;
  filterMacd3 = FILTER_MACD_3;
  useZigzagRangeFilter3 = USE_ZIGZAG_RANGE_FILTER_3;
  // - EMA Direction for Filter Stage
  emaDirectionPeriodFilter = EMA_DIRECTION_PERIOD_FILTER;
  emaDirectionLengthFilter = EMA_DIRECTION_LENGTH_FILTER;
  emaDirectionAppliedPriceFilter = EMA_DIRECTION_APPLIED_PRICE_FILTER;
  emaDirectionInverseFilter = EMA_DIRECTION_INVERSE_FILTER;
  // - HiLo for Filter Stage
  hiLoPeriodFilter = HILO_PERIOD_FILTER;
  hiLoLengthFilter = HILO_LENGTH_FILTER;
  hiLoInverseFilter = HILO_INVERSE_FILTER;
  // - RSI for Filter First Grid
  rsiPeriodFirstGridFilter = RSI_PERIOD_FIRST_GRID_FILTER;
  rsiLengthFirstGridFilter = RSI_LENGTH_FIRST_GRID_FILTER;
  rsiAppliedPriceFirstGridFilter = RSI_APPLIED_PRICE_FIRST_GRID_FILTER;
  rsiInverseFirstGridFilter = RSI_INVERSE_FIRST_GRID_FILTER;
  rsiInsideRangeFirstGridFilter = RSI_INSIDE_RANGE_FIRST_GRID_FILTER;
  // - RSI for Filter Stage
  rsiPeriodFilter = RSI_PERIOD_FILTER;
  rsiLengthFilter = RSI_LENGTH_FILTER;
  rsiAppliedPriceFilter = RSI_APPLIED_PRICE_FILTER;
  rsiInverseFilter = RSI_INVERSE_FILTER;
  // - MACD Momentum for Filter Stage
  macdPeriodFilter = MACD_PERIOD_FILTER;
  macdFastPeriodFilter = MACD_FAST_PERIOD_FILTER;
  macdSlowPeriodFilter = MACD_SLOW_PERIOD_FILTER;
  macdSignalPeriodFilter = MACD_SIGNAL_PERIOD_FILTER;
  macdAppliedPriceFilter = MACD_APPLIED_PRICE_FILTER;
  // - Zigzag Range for Filter Stage
  zigzagPeriodFilter = ZIGZAG_PERIOD_FILTER;
  zigzagDepthFilter = ZIGZAG_DEPTH_FILTER;
  zigzagDeviationFilter = ZIGZAG_DEVIATION_FILTER;
  zigzagBackstepFilter = ZIGZAG_BACKSTEP_FILTER;
  zigzagPivotNo = ZIGZAG_PIVOT_NO;
  zigzagMinRangeFilter = ZIGZAG_MIN_RANGE_FILTER;
  zigzagMaxRangeFilter = ZIGZAG_MAX_RANGE_FILTER;
  zigzagRangeInverseFilter = ZIGZAG_RANGE_INVERSE_FILTER;
  // B. Volume
  baseVolume = BASE_VOLUME;
  multiplierGeometric = MULTIPLIER_GEOMETRIC;
  // C. Take Profit  / Stop Loss
  // - Take Profit
  tpByPointBuy = TP_BY_POINT_BUY;
  tpByPointSell = TP_BY_POINT_SELL;
  multiplierTpByPointBuy = MULTIPLIER_TP_BY_POINT_BUY;
  multiplierTpByPointSell = MULTIPLIER_TP_BY_POINT_SELL;
  modifyStepTpPoint = MODIFY_STEP_TP_POINT;
  dailyTargetPercentage = DAILY_TARGET_PERCENTAGE;
  // - Stop Loss
  slByPercentage = SL_BY_PERCENTAGE;
  maxHoldingMinutes = MAX_HOLDING_MINUTES;
  stopTradingAfterSlUntilNextDay = STOP_TRADING_AFTER_SL_UNTIL_NEXT_DAY;
  // - Trailing TP/SL
  startTrailingPoint = START_TRAILING_POINT;
  intervalTimeTrailing = INTERVAL_TIME_TRAILING;
  intervalStepTrailingPoint = INTERVAL_STEP_TRAILING_POINT;
  trailingStopLossPoint = TRAILING_STOP_LOSS_POINT;
  // D. Deviation Grid Step
  baseStepPoint = BASE_STEP_POINT;
  multiplierStep = MULTIPLIER_STEP;
  // E. Condition to Stop New Order
  maxGridBuy = MAX_GRID_BUY;
  maxGridSell = MAX_GRID_SELL;
  slippage = SLIPPAGE;
  // F. Booster
  // - RSI for Booster
  rsiPeriodBoost = RSI_PERIOD_BOOST;
  rsiLengthBoost = RSI_LENGTH_BOOST;
  rsiAppliedPriceBoost = RSI_APPLIED_PRICE_BOOST;
  // - Condition to Boost Position Buy when RSI reached
  timerOpenBuy = TIMER_OPEN_BUY;
  minGridBoostBuy = MIN_GRID_BOOST_BUY;
  maxGridBoostBuy = MAX_GRID_BOOST_BUY;
  rsiOversold = RSI_OVERSOLD;
  // - Condition to Boost Position Sell when RSI reached
  timerOpenSell = TIMER_OPEN_SELL;
  minGridBoostSell = MIN_GRID_BOOST_SELL;
  maxGridBoostSell = MAX_GRID_BOOST_SELL;
  rsiOverbought = RSI_OVERBOUGHT;
  // G. Trading Hours
  useTradingHours = USE_TRADING_HOURS;
  monHours = MON_HOURS;
  tueHours = TUE_HOURS;
  wedHours = WED_HOURS;
  thuHours = THU_HOURS;
  friHours = FRI_HOURS;
  satHours = SAT_HOURS;
  sunHours = SUN_HOURS;

  // H. Settings
  // - EA
  eaComment = COMMENT;
}

//+------------------------------------------------------------------+
//| Init - variable - config - from database                         |
//+------------------------------------------------------------------+
void readConfigFromDatabase() {
  // A. Strategy
  orderDirection = config.orderDirection;
  // - First Grid
  filterMacdFirst = config.filterMacdFirst;
  filterZigzagRangeFirst = config.filterZigzagRangeFirst;
  filterZigzagBreakoutFirst = config.filterZigzagBreakoutFirst;
  filterRsiOversoldFirst = config.filterRsiOversoldFirst;
  filterRsiOverboughtFirst = config.filterRsiOverboughtFirst;
  // - Stage 1
  timeframe = config.timeframe;
  useEmaFilter1 = config.useEmaFilter1;
  useHiLoFilter1 = config.useHiLoFilter1;
  filterRsiBuy1 = config.filterRsiBuy1;
  filterRsiSell1 = config.filterRsiSell1;
  filterMacd1 = config.filterMacd1;
  useZigzagRangeFilter1 = config.useZigzagRangeFilter1;
  // - Stage 2
  stageGrid2 = config.stageGrid2;
  timeframe2 = config.timeframe2;
  useEmaFilter2 = config.useEmaFilter2;
  useHiLoFilter2 = config.useHiLoFilter2;
  filterRsiBuy2 = config.filterRsiBuy2;
  filterRsiSell2 = config.filterRsiSell2;
  filterMacd2 = config.filterMacd2;
  useZigzagRangeFilter2 = config.useZigzagRangeFilter2;
  // - Stage 3
  stageGrid3 = config.stageGrid3;
  timeframe3 = config.timeframe3;
  useEmaFilter3 = config.useEmaFilter3;
  useHiLoFilter3 = config.useHiLoFilter3;
  filterRsiBuy3 = config.filterRsiBuy3;
  filterRsiSell3 = config.filterRsiSell3;
  filterMacd3 = config.filterMacd3;
  useZigzagRangeFilter3 = config.useZigzagRangeFilter3;
  // - EMA Direction for Filter Stage
  emaDirectionPeriodFilter = config.emaDirectionPeriodFilter;
  emaDirectionLengthFilter = config.emaDirectionLengthFilter;
  emaDirectionAppliedPriceFilter = config.emaDirectionAppliedPriceFilter;
  emaDirectionInverseFilter = config.emaDirectionInverseFilter;
  // - HiLo for Filter Stage
  hiLoPeriodFilter = config.hiLoPeriodFilter;
  hiLoLengthFilter = config.hiLoLengthFilter;
  hiLoInverseFilter = config.hiLoInverseFilter;
  // - RSI for Filter First Grid
  rsiPeriodFirstGridFilter = config.rsiPeriodFirstGridFilter;
  rsiLengthFirstGridFilter = config.rsiLengthFirstGridFilter;
  rsiAppliedPriceFirstGridFilter = config.rsiAppliedPriceFirstGridFilter;
  rsiInverseFirstGridFilter = config.rsiInverseFirstGridFilter;
  rsiInsideRangeFirstGridFilter = config.rsiInsideRangeFirstGridFilter;
  // - RSI for Filter Stage
  rsiPeriodFilter = config.rsiPeriodFilter;
  rsiLengthFilter = config.rsiLengthFilter;
  rsiAppliedPriceFilter = config.rsiAppliedPriceFilter;
  rsiInverseFilter = config.rsiInverseFilter;
  // - MACD Momentum for Filter Stage
  macdPeriodFilter = config.macdPeriodFilter;
  macdFastPeriodFilter = config.macdFastPeriodFilter;
  macdSlowPeriodFilter = config.macdSlowPeriodFilter;
  macdSignalPeriodFilter = config.macdSignalPeriodFilter;
  macdAppliedPriceFilter = config.macdAppliedPriceFilter;
  // - Zigzag Range for First Grid
  zigzagPeriodFilter = config.zigzagPeriodFilter;
  zigzagDepthFilter = config.zigzagDepthFilter;
  zigzagDeviationFilter = config.zigzagDeviationFilter;
  zigzagBackstepFilter = config.zigzagBackstepFilter;
  zigzagPivotNo = config.zigzagPivotNo;
  zigzagMinRangeFilter = config.zigzagMinRangeFilter;
  zigzagMaxRangeFilter = config.zigzagMaxRangeFilter;
  zigzagRangeInverseFilter = config.zigzagRangeInverseFilter;

  // B. Volume
  baseVolume = config.baseVolume;
  multiplierGeometric = config.multiplierGeometric;

  // C. Take Profit / Stop Loss
  // Take Profit
  tpByPointBuy = config.tpByPointBuy;
  tpByPointSell = config.tpByPointSell;
  multiplierTpByPointBuy = config.multiplierTpByPointBuy;
  multiplierTpByPointSell = config.multiplierTpByPointSell;
  dailyTargetPercentage = config.dailyTargetPercentage;
  modifyStepTpPoint = 0;
  // - Stop Loss
  slByPercentage = config.slByPercentage;
  maxHoldingMinutes = config.maxHoldingMinutes;
  stopTradingAfterSlUntilNextDay = config.stopTradingAfterSlUntilNextDay;
  // - Trailing
  startTrailingPoint = config.startTrailingPoint;
  intervalTimeTrailing = config.intervalTimeTrailing;
  intervalStepTrailingPoint = config.intervalStepTrailingPoint;
  trailingStopLossPoint = config.trailingStopLossPoint;

  // D. Deviation Grid Step
  baseStepPoint = config.baseStepPoint;
  multiplierStep = config.multiplierStep;

  // E. Condition to Stop New Order
  maxGridBuy = config.maxGridBuy;
  maxGridSell = config.maxGridSell;
  slippage = config.slippage;

  // F. Booster
  // - RSI for Booster
  rsiPeriodBoost = config.rsiPeriodBoost;
  rsiLengthBoost = config.rsiLengthBoost;
  rsiAppliedPriceBoost = config.rsiAppliedPriceBoost;
  // - Condition to Boost Position Buy when RSI reached
  timerOpenBuy = config.timerOpenBuy;
  minGridBoostBuy = config.minGridBoostBuy;
  maxGridBoostBuy = config.maxGridBoostBuy;
  rsiOversold = config.rsiOversold;
  // - Condition to Boost Position Sell when RSI reached
  timerOpenSell = config.timerOpenSell;
  minGridBoostSell = config.minGridBoostSell;
  maxGridBoostSell = config.maxGridBoostSell;
  rsiOverbought = config.rsiOverbought;

  // G. Trading Hours
  useTradingHours = config.useTradingHours;
  monHours = config.monHours;
  tueHours = config.tueHours;
  wedHours = config.wedHours;
  thuHours = config.thuHours;
  friHours = config.friHours;
  satHours = config.satHours;
  sunHours = config.sunHours;

  // H. Settings
  // - EA
  eaComment = config.comment;

  // Trading State
  pauseBuy = config.pauseBuy;
  pauseSell = config.pauseSell;
  pauseNewGrid = config.pauseNewGrid;
}
