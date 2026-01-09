//+------------------------------------------------------------------+
//|                        Global Variables for Grid Martingale Lite |
//|                               Copyright 2024-2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

#include "EnumAppliedPrice.mqh"
#include "EnumInputData.mqh"
#include "EnumOrderDirection.mqh"
#include "EnumTimeframes.mqh"

//+------------------------------------------------------------------+
//| Input Variables                                                  |
//+------------------------------------------------------------------+
// Expert Advisor Config
ENUM_INPUT_DATA inputData;
int magicNumber;

// A. Strategy
ENUM_ORDER_DIRECTION orderDirection;
// - First Grid
bool filterMacdFirst;
bool filterZigzagRangeFirst;
bool filterZigzagBreakoutFirst;
double filterRsiOversoldFirst;
double filterRsiOverboughtFirst;

// - Stage 1
ENUM_TIMEFRAMES timeframe;
bool useEmaFilter1;
bool useHiLoFilter1;
double filterRsiBuy1;   // Overbought stage 1 threshold, default 80
double filterRsiSell1;  // Oversold stage 1 threshold, default 20
int filterMacd1;
bool useZigzagRangeFilter1;

// - Stage 2
int stageGrid2;
ENUM_TIMEFRAMES timeframe2;
bool useEmaFilter2;
bool useHiLoFilter2;
double filterRsiBuy2;   // Overbought stage 2 threshold
double filterRsiSell2;  // Oversold stage 2 threshold
int filterMacd2;
bool useZigzagRangeFilter2;

// - Stage 3
int stageGrid3;
ENUM_TIMEFRAMES timeframe3;
bool useEmaFilter3;
bool useHiLoFilter3;
double filterRsiBuy3;   // Overbought stage 3 threshold
double filterRsiSell3;  // Oversold stage 3 threshold
int filterMacd3;
bool useZigzagRangeFilter3;

// - EMA Direction for Filter Stage
ENUM_TIMEFRAMES emaDirectionPeriodFilter;
int emaDirectionLengthFilter;
ENUM_APPLIED_PRICE emaDirectionAppliedPriceFilter;
bool emaDirectionInverseFilter;

// - HiLo for Filter Stage
ENUM_TIMEFRAMES hiLoPeriodFilter;
int hiLoLengthFilter;
bool hiLoInverseFilter;

// - RSI for Filter First Grid
// If rsi first grid filter is set, then first grid
// will be open if
// - Buy if RSI < filterRsiOversoldFirstGrid  (Oversold)
// - Sell if RSI > filterRsiOverboughtFirstGrid  (Overbought)
// But if rsiInverseFirstGridFilter = true will invert the strategy:
// - Buy if RSI > filterRsiOversoldFirstGrid  (Overbought)
// - Sell if RSI < filterRsiOverboughtFirstGrid  (Oversold)
// If rsiInsideRangeFirstGridFilter = true
// then first grid will be open if RSI is inside the range
// between filterRsiOversoldFirstGrid and filterRsiOverboughtFirstGrid
ENUM_TIMEFRAMES rsiPeriodFirstGridFilter;
int rsiLengthFirstGridFilter;
ENUM_APPLIED_PRICE rsiAppliedPriceFirstGridFilter;
bool rsiInverseFirstGridFilter;
bool rsiInsideRangeFirstGridFilter;

// - RSI for Filter Stage
// If set trade will:
// - Buy if RSI < filterRsiBuy  (Oversold)
// - Sell if RSI > filterRsiSell  (Overbought)
// If rsiInverseFilter = true will invert the strategy:
// - Buy if RSI > filterRsiBuy  (Overbought)
// - Sell if RSI < filterRsiSell  (Oversold)
ENUM_TIMEFRAMES rsiPeriodFilter;
int rsiLengthFilter;
ENUM_APPLIED_PRICE rsiAppliedPriceFilter;
bool rsiInverseFilter;

// - MACD Momentum for Filter First Grid and Stage
ENUM_TIMEFRAMES macdPeriodFilter;
int macdFastPeriodFilter;
int macdSlowPeriodFilter;
int macdSignalPeriodFilter;
ENUM_APPLIED_PRICE macdAppliedPriceFilter;

// - Zigzag Range for First Grid and Stage
ENUM_TIMEFRAMES zigzagPeriodFilter;
int zigzagDepthFilter;
int zigzagDeviationFilter;
int zigzagBackstepFilter;
int zigzagPivotNo;
double zigzagMinRangeFilter;
double zigzagMaxRangeFilter;
bool zigzagRangeInverseFilter;

// B. Volume
double baseVolume;
double multiplierGeometric;

// C. Take Profit
// - Take Profit
int tpByPointBuy;
int tpByPointSell;
double multiplierTpByPointBuy;
double multiplierTpByPointSell;
double modifyStepTpPoint;
double dailyTargetPercentage;

// - Stop Loss
double slByPercentage;
int maxHoldingMinutes;
bool stopTradingAfterSlUntilNextDay;

// - Trailing
int startTrailingPoint;
int intervalTimeTrailing;
int intervalStepTrailingPoint;
int trailingStopLossPoint;

// D. Deviation Grid Step
double baseStepPoint;
double multiplierStep;

// E. Condition to Stop New Order
int maxGridBuy;
int maxGridSell;
int slippage;

// F. Booster
// - RSI for Booster
ENUM_TIMEFRAMES rsiPeriodBoost;
int rsiLengthBoost;
ENUM_APPLIED_PRICE rsiAppliedPriceBoost;

// - Condition to Boost Position Buy when RSI reached
int timerOpenBuy;
int minGridBoostBuy;
int maxGridBoostBuy;
double rsiOversold;

// - Condition to Boost Position Sell when RSI reached
int timerOpenSell;
int minGridBoostSell;
int maxGridBoostSell;
double rsiOverbought;

// G. Trading Hours
bool useTradingHours;
string monHours;
string tueHours;
string wedHours;
string thuHours;
string friHours;
string satHours;
string sunHours;

// H. Settings
// - EA
string eaComment;

//+------------------------------------------------------------------+
//| Trading State                                                    |
//+------------------------------------------------------------------+
bool pauseBuy;
bool pauseSell;
bool pauseNewGrid;
bool useBuy;
bool useSell;
bool pauseUntilNextDay;
bool dailyTargetFinished;

//+------------------------------------------------------------------+
//| Symbol Related                                                   |
//+------------------------------------------------------------------+
int digitVolume;
double symbolPoint;

//+------------------------------------------------------------------+
//| Open Trade Related                                               |
//+------------------------------------------------------------------+
double support;
double highestRange;
double resistance;
double lowestRange;

int maxGridSinceReset;
int maxGridToday;
int maxGridTodayBuy;
int maxGridTodaySell;
double actualMaxDrawdown;

//+------------------------------------------------------------------+
//| Take Profit Related                                              |
//+------------------------------------------------------------------+
double marginPriceByPointBuy;
double marginPriceByPointSell;
double lastTpBuy;
double lastTpSell;
double lastAvgBuy;
double lastAvgSell;
double todayStartBalance;
double todayTargetProfit;
double remainingTargetProfit;
double todayMaxDrawdown;
int lastGridBuy;
int lastGridSell;
int lastTotalGrid;

//+------------------------------------------------------------------+
//| Trailing Related                                                 |
//+------------------------------------------------------------------+
bool useTrailing;
double startTrailingPrice;
double intervalStepTrailingPrice;
double trailingStopLossPrice;

int timerWaitTrailingBuy;
int timerWaitTrailingSell;
bool trailingBuy;
bool trailingSell;
double lastSlPriceBuy;
double lastSlPriceSell;

//+------------------------------------------------------------------+
//| Booster Related                                                  |
//+------------------------------------------------------------------+
int timerBuy;
int timerSell;

//+------------------------------------------------------------------+
//| Handle Related                                                   |
//+------------------------------------------------------------------+
int rsiHandleBoost;
int emaDirectionHandleFilter;
int hiEmaHandleFilter;
int loEmaHandleFilter;
int rsiHandleFirstGridFilter;
int rsiHandleFilter;
int macdHandleFilter;
int zigzagHandleFilter;

//+------------------------------------------------------------------+
//| Trading Time Related                                             |
//+------------------------------------------------------------------+
struct TradingTime {
  int startHour;
  int startMinute;
  int endHour;
  int endMinute;
};
int dayOfWeek;
TradingTime todayTradingTime[];
