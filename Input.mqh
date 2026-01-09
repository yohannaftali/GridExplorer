//+------------------------------------------------------------------+
//|                                   Input for Grid Martingale Lite |
//|                               Copyright 2024-2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

#include "EnumInputData.mqh"
#include "EnumOrderDirection.mqh"

//+------------------------------------------------------------------+
//| Input                                                            |
//+------------------------------------------------------------------+
input group "Expert Advisor Config";
input ENUM_INPUT_DATA INPUT_DATA = INPUT_DATA_DATABASE;  // Input Data
input int MAGIC_NUMBER = 0;                              // EA Magic Number, 1 for BTC, 2 for XAU, 3 for EUR, 31 for clone 1 EUR

input group "Input Menu (Not Used if Using Database)";
input group "A. Strategy";
input ENUM_ORDER_DIRECTION ORDER_DIRECTION = DIRECTION_BUY_ONLY;  // Order Direction
input group "- First Grid Filter";
input bool FILTER_MACD_FIRST = false;             // Use MACD Momentum Filter to Open First Trade, false to disable
input bool FILTER_ZIGZAG_RANGE_FIRST = false;     // Use Zigzag Range Filter to Open First Trade, false to disable
input bool FILTER_ZIGZAG_BREAKOUT_FIRST = false;  // Use Zigzag Breakout Filter to Open First Trade, false to disable
input double FILTER_RSI_OVERSOLD_FIRST = 0;       // RSI Oversold Threshold for First Grid, 0 to disable
input double FILTER_RSI_OVERBOUGHT_FIRST = 100;   // RSI Overbought Threshold for First Grid, 100 to disable
input group "- Stage 1";
input ENUM_TIMEFRAMES TIMEFRAME = PERIOD_M1;   // Timeframe Period for Stage 1
input bool USE_EMA_FILTER_1 = false;           // EMA Filter for Stage 1, false to disable
input bool USE_HILO_FILTER_1 = false;          // HILO Filter for Stage 1, false to disable
input double FILTER_RSI_BUY_1 = 0;             // RSI Filter for Buy Stage 1 (Oversold), 0 to disable
input double FILTER_RSI_SELL_1 = 0;            // RSI Filter for Sell Stage 1 (Overbought), 0 to disable
input int FILTER_MACD_1 = 0;                   // MACD Momentum Filter to Open Trade for Stage 1, 0 to disable
input bool USE_ZIGZAG_RANGE_FILTER_1 = false;  // Use Zigzag Range Filter for Stage 1, false to disable
input group "- Stage 2";
input int STAGE_GRID_2 = 0;                     // Start grid for Stage 2, 0 to disable
input ENUM_TIMEFRAMES TIMEFRAME_2 = PERIOD_M5;  // Timeframe Period for Stage 2
input bool USE_EMA_FILTER_2 = false;            // EMA Filter for Stage 2, false to disable
input bool USE_HILO_FILTER_2 = false;           // HILO Filter for Stage 2, false to disable
input double FILTER_RSI_BUY_2 = 0;              // RSI Filter for Buy Stage 2 (Oversold), 0 to disable
input double FILTER_RSI_SELL_2 = 0;             // RSI Filter for Sell Stage 2 (Overbought), 0 to disable
input int FILTER_MACD_2 = 0;                    // MACD Momentum Filter to Open Trade for Stage 2, 0 to disable
input bool USE_ZIGZAG_RANGE_FILTER_2 = false;   // Use Zigzag Range Filter for Stage 2, false to disable
input group "- Stage 3";
input int STAGE_GRID_3 = 0;                      // Start Grid for Stage 3, 0 to disable
input ENUM_TIMEFRAMES TIMEFRAME_3 = PERIOD_M15;  // Timeframe Period for Stage 3
input bool USE_EMA_FILTER_3 = false;             // EMA Filter for Stage 3, false to disable
input bool USE_HILO_FILTER_3 = false;            // HILO Filter for Stage 3, false to disable
input double FILTER_RSI_BUY_3 = 0;               // RSI Filter for Buy Stage 3 (Oversold), 0 to disable
input double FILTER_RSI_SELL_3 = 0;              // RSI Filter for Sell Stage 3 (Overbought), 0 to disable
input int FILTER_MACD_3 = 0;                     // MACD Momentum Filter to Open Trade for Stage 3, 0 to disable
input bool USE_ZIGZAG_RANGE_FILTER_3 = false;    // Use Zigzag Range Filter for Stage 3, false to disable
input group "- EMA Direction for Filter Stage";
input ENUM_TIMEFRAMES EMA_DIRECTION_PERIOD_FILTER = PERIOD_M15;            // EMA Direction Period for Filter
input int EMA_DIRECTION_LENGTH_FILTER = 100;                               // EMA Direction Length for Filter
input ENUM_APPLIED_PRICE EMA_DIRECTION_APPLIED_PRICE_FILTER = PRICE_OPEN;  // EMA Direction Applied Price for Filter
input bool EMA_DIRECTION_INVERSE_FILTER = true;                            // EMA Direction inverse strategy, true = buy if above EMA, false = buy if below EMA
input group "HiLo for Filter Stage";
input ENUM_TIMEFRAMES HILO_PERIOD_FILTER = PERIOD_M3;  // EMA HiLo Period for Filter
input int HILO_LENGTH_FILTER = 3;                      // EMA HiLo Length for Filter
input bool HILO_INVERSE_FILTER = true;                 // EMA HiLo Inverse strategy
input group "- RSI for Filter First Grid";
input ENUM_TIMEFRAMES RSI_PERIOD_FIRST_GRID_FILTER = PERIOD_M15;             // RSI Period for first grid filter
input int RSI_LENGTH_FIRST_GRID_FILTER = 14;                                 // RSI Length for first grid filter
input ENUM_APPLIED_PRICE RSI_APPLIED_PRICE_FIRST_GRID_FILTER = PRICE_CLOSE;  // RSI Applied Price for first grid filter
input bool RSI_INVERSE_FIRST_GRID_FILTER = false;                            // RSI Inverse strategy for first grid, true = buy if below oversold
input bool RSI_INSIDE_RANGE_FIRST_GRID_FILTER = false;                       // RSI Inside Range strategy for first grid, true = buy if inside the range between oversold and overbought
input group "- RSI for Filter Stage";
input ENUM_TIMEFRAMES RSI_PERIOD_FILTER = PERIOD_M6;             // RSI Period for filter
input int RSI_LENGTH_FILTER = 5;                                 // RSI Length for filter
input ENUM_APPLIED_PRICE RSI_APPLIED_PRICE_FILTER = PRICE_OPEN;  // RSI Applied Price for filter
input bool RSI_INVERSE_FILTER = false;                           // RSI Inverse strategy, true = buy if below oversold
input group "- MACD Momentum for Filter First Grid and Stage";
input ENUM_TIMEFRAMES MACD_PERIOD_FILTER = PERIOD_H1;              // MACD Period for Filter
input int MACD_FAST_PERIOD_FILTER = 12;                            // MACD Fast Period for Filter
input int MACD_SLOW_PERIOD_FILTER = 26;                            // MACD Slow Period for Filter
input int MACD_SIGNAL_PERIOD_FILTER = 9;                           // MACD Signal Period for Filter
input ENUM_APPLIED_PRICE MACD_APPLIED_PRICE_FILTER = PRICE_CLOSE;  // MACD Applied Price for Filter
input group "- Zigzag Range for Filter First Grid and Stage";
input ENUM_TIMEFRAMES ZIGZAG_PERIOD_FILTER = PERIOD_H1;  // Zigzag Period for Filter
input int ZIGZAG_DEPTH_FILTER = 12;                      // Zigzag Depth for Filter
input int ZIGZAG_DEVIATION_FILTER = 5;                   // Zigzag Deviation for Filter
input int ZIGZAG_BACKSTEP_FILTER = 3;                    // Zigzag Backstep for Filter
input int ZIGZAG_PIVOT_NO = 3;                                  // Pivot No for Zigzag calculation
input double ZIGZAG_MIN_RANGE_FILTER = 10;               // Zigzag Min Range for Filter
input double ZIGZAG_MAX_RANGE_FILTER = 90;               // Zigzag Max Range for Filter
input bool ZIGZAG_RANGE_INVERSE_FILTER = false;          // Zigzag Range Inverse strategy

input group "B. Volume";
input double BASE_VOLUME = 0.01;            // Fixed Base Volume (a1), set 0 to use dynamic base volume
input double MULTIPLIER_GEOMETRIC = 1.055;  // Geometric: Volume Scale Multiplier (r = ratio), an = a1*r^(n-1)

input group "C. Take Profit / Stop Loss";
input group "- Take Profit";
input int TP_BY_POINT_BUY = 100;               // Buy Take Profit by Point (Point), 0 to disable
input int TP_BY_POINT_SELL = 100;              // Sell Take Profit by Point (Point), 0 to disable
input double MULTIPLIER_TP_BY_POINT_BUY = 1;   // Buy Take Profit Scale Multiplier (m), an = a1*m^(n-1), 1 for fixed take profit
input double MULTIPLIER_TP_BY_POINT_SELL = 1;  // Sell Take Profit Scale Multiplier (m), an = a1*m^(n-1), 1 for fixed take profit
input double MODIFY_STEP_TP_POINT = 10;        // Step Modify Take Profit by Point
input double DAILY_TARGET_PERCENTAGE = 0;      // Daily target percentage (%), 0 to disable
input group "- Stop Loss";
input double SL_BY_PERCENTAGE = 0;                        // Stop Loss by Percentage Balance (%), 0 to disable
input int MAX_HOLDING_MINUTES = 0;                        // Stop Loss if over max holding time in minutes, 0 to disable
input bool STOP_TRADING_AFTER_SL_UNTIL_NEXT_DAY = false;  // After Stop Loss prevent trading until next day, false to disable
input group "- Trailing";
input int START_TRAILING_POINT = 0;          // Activate trailing trigger in Point above average price (Point), 0 to disable
input int INTERVAL_TIME_TRAILING = 0;        // Interval Time Trailing in seconds, 0 to to use every tick
input int INTERVAL_STEP_TRAILING_POINT = 0;  // Interval Step Trailing in points, 0 to disable
input int TRAILING_STOP_LOSS_POINT = 0;      // Stop Loss trailing in Point (Point)

input group "D. Deviation Grid Step";
input double BASE_STEP_POINT = 0;  // Price Deviation in Points to Open Next Grid (a1), 0 to disable
input double MULTIPLIER_STEP = 1;  // Grid Step Scale Multiplier (s), an = a1*s^(n-1), 1 for fixed distance

input group "E. Condition to Stop New Order";
input int MAX_GRID_BUY = 50;   // Maximum Grid Buy Position, 0 to disable
input int MAX_GRID_SELL = 50;  // Maximum Grid Sell Position, 0 to disable
input int SLIPPAGE = 100;      // Slippage (Point)

input group "F. Booster";
input group "- RSI for Booster";
input ENUM_TIMEFRAMES RSI_PERIOD_BOOST = PERIOD_M15;             // RSI Period for booster
input int RSI_LENGTH_BOOST = 7;                                  // RSI Length for booster
input ENUM_APPLIED_PRICE RSI_APPLIED_PRICE_BOOST = PRICE_CLOSE;  // RSI Applied Price for booster
input group "- Condition to Boost Position Buy when RSI reached";
input int TIMER_OPEN_BUY = 0;       // Open new buy position in timeframe every n seconds, 0 to disable
input int MIN_GRID_BOOST_BUY = 20;  // No of minimum grid to activate boost, 0 to disable
input int MAX_GRID_BOOST_BUY = 0;   // No of maximum grid adding boost, 0 to disable
input double RSI_OVERSOLD = 10;     // RSI Oversold Threshold
input group "- Condition to Boost Position Sell when RSI reached";
input int TIMER_OPEN_SELL = 0;       // Open new sell position in timeframe every n seconds, 0 to disable
input int MIN_GRID_BOOST_SELL = 20;  // No of minimum grid to activate boost, 0 to disable
input int MAX_GRID_BOOST_SELL = 0;   // No of maximum grid adding boost, 0 to disable
input double RSI_OVERBOUGHT = 90;    // RSI Overbought Threshold

input group "G. Trading Hours";
input bool USE_TRADING_HOURS = false;  // Use Trading Hours Filter, false to disable
input string MON_HOURS = "";           // Monday, leave blank to disable trading
input string TUE_HOURS = "";           // Tuesday, leave blank to disable trading
input string WED_HOURS = "";           // Wednesday, leave blank to disable trading
input string THU_HOURS = "";           // Thursday, leave blank to disable trading
input string FRI_HOURS = "";           // Friday, leave blank to disable trading
input string SAT_HOURS = "";           // Saturday, leave blank to disable trading
input string SUN_HOURS = "";           // Sunday, leave blank to disable trading

input group "H. Settings";
input group "- EA";
input string COMMENT = "GM_M1";  // EA Comment