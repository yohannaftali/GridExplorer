//+------------------------------------------------------------------+
//|                                 Command for Grid Martingale Lite |
//|                                    Copyright 2024, Yohan Naftali |
//|                                              https://yohanli.com |
//+------------------------------------------------------------------+

#include "Bool.mqh"
#include "GlobalVariables.mqh"
#include "PanelScrollBar.mqh"
#include "PanelVariables.mqh"

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
class CPanel {
 public:
  CPanel();
  ~CPanel();
  void onInit();
  void onDeInit();
  void showCommand();
  void showConfig();
  int onChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam);

  int showPanelCommand();
  int showPanelConfig();

  void showAddBuyButton();
  void showAddSellButton();
  void showCloseBuyButton();
  void showCloseSellButton();
  void showCloseAllButton();
  void showPauseBuyButton();
  void showResumeBuyButton();
  void showPauseSellButton();
  void showResumeSellButton();
  void showPauseAllButton();
  void showResumeAllButton();
  void showPauseNewGridButton();
  void showResumeNewGridButton();
  void showModifyTpPointUpBuyButton();
  void showModifyTpPointUpSellButton();
  void showModifyTpPointDownBuyButton();
  void showModifyTpPointDownSellButton();

 private:
  struct InfoText {
   public:
    string name;
    string label;
    string value;
    color labelColor;
    color valueColor;
  };

  struct ConfigItem {
   public:
    string variable;
    string label;
    string value;

    // Constructor
    ConfigItem(string var = "", string lbl = "", string val = "") {
      variable = var;
      label = lbl;
      value = val;
    }
  };

  enum ENUM_TAB_POSITION {
    TAB_POSITION_COMMAND = 1,
    TAB_POSITION_CONFIG = 2,
    TAB_POSITION_CLOSE = 3
  };

  ENUM_TAB_POSITION tabPosition;
  ENUM_TAB_POSITION lastTabPosition;

  void ActionButton(string name, string label, int width, int height, int x, int y, color bgColor, color textColor);
  void BasePanel(string name, int width, int height, int x, int y);
  void TabPanel(string name, int width, int height, int x, int y);
  void TabButton(string name, string label, int width, int height, int x, int y);
  void TextLabel(string name, string label, int x, int y, color textColor, int fontSize);
  void deleteAllObject();
  void deleteCommandObject();
  void deleteConfigObject();
  void renameTabButton(string buttonName, string label, color bgColor);
  void dimTabButton(string name);
  void highlightTabButton(string name);
  void addRow(string tag, InfoText &text, uint yFromTop);
  void addConfigItem(ConfigItem &items[], string variable, string label, string value);

  int togglePanel();
  int hidePanel();
  int showPanel();

  // Command
  bool actionPauseBuy();
  bool actionPauseSell();
  bool actionPauseAll();

  bool actionResumeBuy();
  bool actionResumeSell();
  bool actionResumeAll();

  bool actionAddBuy();
  bool actionAddSell();
  bool actionCloseBuy();
  bool actionCloseSell();
  bool actionCloseAll();

  bool actionPreventNewGrid();
  bool actionAllowNewGrid();

  bool actionModifyTpPointBuy();
  bool actionModifyTpPointSell();

  CPanelScrollBar panelScrollBar;

  struct TextSize {
    uint height;  // store text height
    uint width;   // store text width

    // Copy constructor to fix deprecation warning
    TextSize(const TextSize &other) {
      height = other.height;
      width = other.width;
    }

    // Default constructor
    TextSize() {
      height = 0;
      width = 0;
    }
  };

  uint paragraphHeight;
  uint paragraphSpace;

  uint tabHeight;
  uint tabWidth;
  uint panelWidth;
  uint panelHeightCommand;
  uint panelHeightConfig;
  uint leftMargin;
  uint topMargin;

  uint actionButtonWidth;
  uint actionButtonHeight;
  uint longButtonWidth;

  uint leftStart;
  uint topStart;
  uint rightStart;
  uint valueStart;

  TextSize GetTextSize(string text, uint fontSize);

  color basePanelColor;
  color tabPanelColor;
  color tabButtonActiveColor;
  color tabButtonInactiveColor;
  color tabButtonShowColor;
  color tabButtonHideColor;
  color labelColor;
  color valueColor;
};

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
CPanel::CPanel() {
  uint normalFontSize = 8;
  string tabText = "xACommandAx";
  string marginText = "AB";
  string longText = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrs";
  string labelText = "ABCDEFGHIJKLMNOPQR";
  TextSize tabSize = GetTextSize(tabText, normalFontSize);
  TextSize marginSize = GetTextSize(marginText, normalFontSize);
  TextSize longSize = GetTextSize(longText, normalFontSize);
  TextSize labelSize = GetTextSize(labelText, normalFontSize);

  paragraphHeight = (int)MathCeil(longSize.height * 1.2);
  paragraphSpace = (int)MathCeil(longSize.height * 0.6);
  tabHeight = paragraphHeight;
  tabWidth = tabSize.width;

  // Padding
  uint leftPadding = marginSize.width;
  uint topPadding = marginSize.height;

  // Margin
  leftMargin = marginSize.width * 2;
  topMargin = paragraphHeight * 2;

  // Panel
  panelWidth = longSize.width + (leftPadding * 2);
  panelHeightCommand = (paragraphHeight * 20) + (topPadding * 2);
  panelHeightConfig = (paragraphHeight * 20) + (topPadding * 2);

  // Action Button Command
  actionButtonWidth = (int)MathFloor(longSize.width / 2) - (int)(paragraphSpace / 2);
  actionButtonHeight = (int)(paragraphHeight * 1.25);
  longButtonWidth = longSize.width;

  // Start info
  leftStart = leftMargin + leftPadding;
  topStart = topMargin + tabHeight + topPadding;
  rightStart = leftStart + actionButtonWidth + paragraphSpace;
  valueStart = leftStart + labelSize.width;

  // Theme
  basePanelColor = clrDarkSlateBlue;
  tabPanelColor = clrBurlyWood;
  tabButtonActiveColor = clrRoyalBlue;
  tabButtonInactiveColor = clrSlateGray;
  tabButtonShowColor = clrLime;
  tabButtonHideColor = clrOrangeRed;
  labelColor = clrWheat;
  valueColor = clrLightSkyBlue;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
CPanel::~CPanel() {
  onDeInit();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::onInit() {
  deleteAllObject();
  TabPanel(TOOLBAR_TAB_PANEL, panelWidth, tabHeight, leftMargin, topMargin);
  TabButton(TOOLBAR_COMMAND_TAB, "Command", tabWidth, tabHeight, leftMargin, topMargin);
  TabButton(TOOLBAR_CONFIG_TAB, "Config", tabWidth, tabHeight, leftMargin + tabWidth, topMargin);
  TabButton(TOOLBAR_CLOSE_TAB, "Show", tabWidth, tabHeight, leftMargin + panelWidth - tabWidth, topMargin);
  renameTabButton(TOOLBAR_CLOSE_TAB, "Show", tabButtonShowColor);
  tabPosition = TAB_POSITION_CLOSE;
  lastTabPosition = TAB_POSITION_COMMAND;
  panelScrollBar.onInit(leftMargin + panelWidth - 38, topMargin + tabHeight, panelWidth, panelHeightConfig, paragraphHeight);
  ChartRedraw();
}

void CPanel::onDeInit() {
  deleteAllObject();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showCommand() {
  BasePanel(COMMAND_TAB_PANEL, panelWidth, panelHeightCommand, leftMargin, topMargin + tabHeight);
  if (!pauseBuy) {
    showPauseBuyButton();
  } else {
    showResumeBuyButton();
  }
  if (!pauseSell) {
    showPauseSellButton();
    ;
  } else {
    showResumeSellButton();
  }

  if (pauseBuy && pauseSell) {
    showResumeAllButton();
  } else {
    showPauseAllButton();
  }

  if (pauseNewGrid) {
    showResumeNewGridButton();
  } else {
    showPauseNewGridButton();
  }

  showAddBuyButton();
  showAddSellButton();
  showCloseBuyButton();
  showCloseSellButton();
  showCloseAllButton();

  if (inputData == INPUT_DATA_MENU) {
    if (tpByPointBuy > 0) {
      showModifyTpPointUpBuyButton();
      showModifyTpPointDownBuyButton();
    }

    if (tpByPointSell > 0) {
      showModifyTpPointUpSellButton();
      showModifyTpPointDownSellButton();
    }
  }
}

void CPanel::showConfig() {
  BasePanel(CONFIG_TAB_PANEL, panelWidth, panelHeightConfig, leftMargin, topMargin + tabHeight);

  // Create config items array dynamically
  ConfigItem configItems[];

  // Expert Advisor Config
  addConfigItem(configItems, "INPUT_DATA", "Input Data", EnumInputDataToString(inputData));
  addConfigItem(configItems, "MAGIC_NUMBER", "Magic Number", IntegerToString(magicNumber));
  // A. Strategy
  addConfigItem(configItems, "TITLE_STRATEGY", "A. STRATEGY", "");
  addConfigItem(configItems, "ORDER_DIRECTION", "Order Direction", EnumOrderDirectionToStringLabel(orderDirection));
  addConfigItem(configItems, "FILTER_MACD_FIRST", "MACD Filter for First Trade", BoolToStringLabel(filterMacdFirst));
  // - Stage 1
  addConfigItem(configItems, "TITLE_STAGE_1", "- Stage 1", "");
  addConfigItem(configItems, "TIMEFRAME", "Timeframe Stage 1", EnumTimeFramesToString(timeframe));
  addConfigItem(configItems, "USE_EMA_FILTER_1", "Use EMA Filter Stage 1", BoolToStringLabel(useEmaFilter1));
  addConfigItem(configItems, "USE_HILO_FILTER_1", "Use HILO Filter Stage 1", BoolToStringLabel(useHiLoFilter1));
  addConfigItem(configItems, "FILTER_RSI_BUY_1", "RSI Filter for Buy Stage 1", DoubleToString(filterRsiBuy1));
  addConfigItem(configItems, "FILTER_RSI_SELL_1", "RSI Filter for Sell Stage 1", DoubleToString(filterRsiSell1));
  addConfigItem(configItems, "FILTER_MACD_1", "MACD Filter for Stage 1", IntegerToString(filterMacd1));
  // - Stage 2
  addConfigItem(configItems, "TITLE_STAGE_2", "- Stage 2", "");
  addConfigItem(configItems, "STAGE_GRID_2", "Start Grid Stage 2", IntegerToString(stageGrid2));
  addConfigItem(configItems, "TIMEFRAME2", "Timeframe Stage 2", EnumTimeFramesToString(timeframe2));
  addConfigItem(configItems, "USE_EMA_FILTER_2", "Use EMA Filter Stage 2", BoolToStringLabel(useEmaFilter2));
  addConfigItem(configItems, "USE_HILO_FILTER_2", "Use HILO Filter Stage 2", BoolToStringLabel(useHiLoFilter2));
  addConfigItem(configItems, "FILTER_RSI_BUY_2", "RSI Filter for Buy Stage 2", DoubleToString(filterRsiBuy2));
  addConfigItem(configItems, "FILTER_RSI_SELL_2", "RSI Filter for Sell Stage 2", DoubleToString(filterRsiSell2));
  addConfigItem(configItems, "FILTER_MACD_2", "MACD Filter for Stage 2", IntegerToString(filterMacd2));
  // - Stage 3
  addConfigItem(configItems, "TITLE_STAGE_3", "- Stage 3", "");
  addConfigItem(configItems, "STAGE_GRID_3", "Start Grid Stage 3", IntegerToString(stageGrid3));
  addConfigItem(configItems, "TIMEFRAME3", "Timeframe Stage 3", EnumTimeFramesToString(timeframe3));
  addConfigItem(configItems, "USE_EMA_FILTER_3", "Use EMA Filter Stage 3", BoolToStringLabel(useEmaFilter3));
  addConfigItem(configItems, "USE_HILO_FILTER_3", "Use HILO Filter Stage 3", BoolToStringLabel(useHiLoFilter3));
  addConfigItem(configItems, "FILTER_RSI_BUY_3", "RSI Filter for Buy Stage 3", DoubleToString(filterRsiBuy3));
  addConfigItem(configItems, "FILTER_RSI_SELL_3", "RSI Filter for Sell Stage 3", DoubleToString(filterRsiSell3));
  addConfigItem(configItems, "FILTER_MACD_3", "MACD Filter for Stage 3", IntegerToString(filterMacd3));
  // - EMA for Filter Stage
  addConfigItem(configItems, "TITLE_EMA_FILTER", "- EMA Filter for Stage", "");
  addConfigItem(configItems, "EMA_PERIOD_FILTER", "EMA Direction Period Filter", EnumTimeFramesToString(emaDirectionPeriodFilter));
  addConfigItem(configItems, "EMA_DIRECTION_LENGTH_FILTER", "EMA Direction Length Filter", IntegerToString(emaDirectionLengthFilter));
  addConfigItem(configItems, "EMA_DIRECTION_APPLIED_PRICE_FILTER", "EMA Direction Applied Price Filter", EnumAppliedPriceToString(emaDirectionAppliedPriceFilter));
  addConfigItem(configItems, "EMA_DIRECTION_INVERSE_FILTER", "EMA Direction Inverse Filter", BoolToStringLabel(emaDirectionInverseFilter));
  // - HILO for Filter Stage
  addConfigItem(configItems, "TITLE_HILO_FILTER", "- HILO Filter for Stage", "");
  addConfigItem(configItems, "HILO_PERIOD_FILTER", "HILO Period Filter", EnumTimeFramesToString(hiLoPeriodFilter));
  addConfigItem(configItems, "HILO_LENGTH_FILTER", "HILO Length Filter", IntegerToString(hiLoLengthFilter));
  addConfigItem(configItems, "HILO_INVERSE_FILTER", "HILO Inverse Filter", BoolToStringLabel(hiLoInverseFilter));
  // - RSI for Filter Stage
  addConfigItem(configItems, "TITLE_RSI_FILTER", "- RSI Filter for Stage", "");
  addConfigItem(configItems, "RSI_PERIOD_FILTER", "RSI Period Filter", EnumTimeFramesToString(rsiPeriodFilter));
  addConfigItem(configItems, "RSI_LENGTH_FILTER", "RSI Length Filter", IntegerToString(rsiLengthFilter));
  addConfigItem(configItems, "RSI_APPLIED_PRICE_FILTER", "RSI Applied Price Filter", EnumAppliedPriceToString(rsiAppliedPriceFilter));
  // - MACD Momentum for Filter Stage
  addConfigItem(configItems, "TITLE_MACD_FILTER", "- MACD Filter for Stage", "");
  addConfigItem(configItems, "MACD_PERIOD_FILTER", "MACD Period", EnumTimeFramesToString(macdPeriodFilter));
  addConfigItem(configItems, "MACD_FAST_PERIOD_FILTER", "MACD Fast Period", IntegerToString(macdFastPeriodFilter));
  addConfigItem(configItems, "MACD_SLOW_PERIOD_FILTER", "MACD Slow Period", IntegerToString(macdSlowPeriodFilter));
  addConfigItem(configItems, "MACD_SIGNAL_PERIOD_FILTER", "MACD Signal Period", IntegerToString(macdSignalPeriodFilter));
  addConfigItem(configItems, "MACD_APPLIED_PRICE_FILTER", "MACD Applied Price", EnumAppliedPriceToString(macdAppliedPriceFilter));
  // B. Volume
  addConfigItem(configItems, "TITLE_VOLUME", "B. Volume", "");
  addConfigItem(configItems, "BASE_VOLUME", "Base Volume", DoubleToString(baseVolume, 2));
  addConfigItem(configItems, "MULTIPLIER_GEOMETRIC", "Multiplier Geometric", DoubleToString(multiplierGeometric, 3));
  // C. Take Profit / Stop Loss
  addConfigItem(configItems, "TITLE_TP_SL", "C. TAKE PROFIT / STOP LOSS", "");
  // - Take Profit
  addConfigItem(configItems, "TITLE_TP", "- Take Profit", "");
  addConfigItem(configItems, "TP_BY_POINT_BUY", "TP by Point Buy", IntegerToString(tpByPointBuy));
  addConfigItem(configItems, "TP_BY_POINT_SELL", "TP by Point Sell", IntegerToString(tpByPointSell));
  addConfigItem(configItems, "MULTIPLIER_TP_BY_POINT_BUY", "Multiplier TP by Point Buy", DoubleToString(multiplierTpByPointBuy, 2));
  addConfigItem(configItems, "MULTIPLIER_TP_BY_POINT_SELL", "Multiplier TP by Point Sell", DoubleToString(multiplierTpByPointSell, 2));
  addConfigItem(configItems, "DAILY_TARGET_PERCENTAGE", "Daily Target Percentage (%)", DoubleToString(dailyTargetPercentage, 2));
  addConfigItem(configItems, "MODIFY_STEP_TP_POINT", "Modify Step TP Point", DoubleToString(modifyStepTpPoint, 2));
  // - Stop Loss
  addConfigItem(configItems, "TITLE_SL", "- Stop Loss", "");
  addConfigItem(configItems, "STOP_LOSS_PERCENTAGE", "Stop Loss Percentage (%)", DoubleToString(slByPercentage, 2));
  addConfigItem(configItems, "MAX_HOLDING_MINUTES", "Stop Loss if over max holding time in minutes", IntegerToString(maxHoldingMinutes));
  addConfigItem(configItems, "STOP_TRADING_UNTIL_NEXT_DAY", "Stop Trading Until Next Day", BoolToStringLabel(stopTradingAfterSlUntilNextDay));
  // - Trailing
  addConfigItem(configItems, "TITLE_TRAILING", "- Trailing", "");
  addConfigItem(configItems, "START_TRAILING_POINT", "Start Trailing Point", IntegerToString(startTrailingPoint));
  addConfigItem(configItems, "INTERVAL_TIME_TRAILING", "Interval Time Trailing", IntegerToString(intervalTimeTrailing));
  addConfigItem(configItems, "INTERVAL_STEP_TRAILING_POINT", "Interval Step Trailing Point", IntegerToString(intervalStepTrailingPoint));
  addConfigItem(configItems, "TRAILING_STOP_LOSS_POINT", "Trailing Stop Loss Point", IntegerToString(trailingStopLossPoint));
  // D. Deviation Grid Step
  addConfigItem(configItems, "TITLE_DEVIATION_GRID_STEP", "D. DEVIATION GRID STEP", "");
  addConfigItem(configItems, "BASE_STEP_POINT", "Base Step Point", DoubleToString(baseStepPoint, 2));
  addConfigItem(configItems, "MULTIPLIER_STEP", "Multiplier Step", DoubleToString(multiplierStep, 2));
  // E. Condition to Stop New Order
  addConfigItem(configItems, "TITLE_CONDITION_STOP_NEW_ORDER", "E. CONDITION TO STOP NEW ORDER", "");
  addConfigItem(configItems, "MAX_GRID_BUY", "Max Grid Buy", IntegerToString(maxGridBuy));
  addConfigItem(configItems, "MAX_GRID_SELL", "Max Grid Sell", IntegerToString(maxGridSell));
  addConfigItem(configItems, "SLIPPAGE", "Slippage", IntegerToString(slippage));
  // F. Booster
  addConfigItem(configItems, "TITLE_BOOSTER", "F. BOOSTER", "");
  // - RSI for Booster
  addConfigItem(configItems, "TITLE_RSI_BOOST", "- RSI for Booster", "");
  addConfigItem(configItems, "RSI_PERIOD_BOOST", "RSI Period Boost", EnumTimeFramesToString(rsiPeriodBoost));
  addConfigItem(configItems, "RSI_LENGTH_BOOST", "RSI Length Boost", IntegerToString(rsiLengthBoost));
  addConfigItem(configItems, "RSI_APPLIED_PRICE_BOOST", "RSI Applied Price Boost", EnumAppliedPriceToString(rsiAppliedPriceBoost));
  // - Condition to Boost Position Buy when RSI reached
  addConfigItem(configItems, "TITLE_CONDITION_BOOST_BUY", "- Condition to Boost Position Buy when RSI reached", "");
  addConfigItem(configItems, "TIMER_OPEN_BUY", "Timer Open Buy", IntegerToString(timerOpenBuy));
  addConfigItem(configItems, "MIN_GRID_BOOST_BUY", "Min Grid Boost Buy", IntegerToString(minGridBoostBuy));
  addConfigItem(configItems, "MAX_GRID_BOOST_BUY", "Max Grid Boost Buy", IntegerToString(maxGridBoostBuy));
  addConfigItem(configItems, "RSI_OVERSOLD", "RSI Oversold", DoubleToString(rsiOversold, 2));
  // - Condition to Boost Position Sell when RSI reached
  addConfigItem(configItems, "TITLE_CONDITION_BOOST_SELL", "- Condition to Boost Position Sell when RSI reached", "");
  addConfigItem(configItems, "TIMER_OPEN_SELL", "Timer Open Sell", IntegerToString(timerOpenSell));
  addConfigItem(configItems, "MIN_GRID_BOOST_SELL", "Min Grid Boost Sell", IntegerToString(minGridBoostSell));
  addConfigItem(configItems, "MAX_GRID_BOOST_SELL", "Max Grid Boost Sell", IntegerToString(maxGridBoostSell));
  addConfigItem(configItems, "RSI_OVERBOUGHT", "RSI Overbought", DoubleToString(rsiOverbought, 2));
  // G. Trading Hours
  addConfigItem(configItems, "TITLE_TRADING_HOURS", "G. TRADING HOURS", "");
  addConfigItem(configItems, "USE_TRADING_HOURS", "Use Trading Hours", BoolToStringLabel(useTradingHours));
  addConfigItem(configItems, "MON_HOURS", "Monday Hours", monHours);
  addConfigItem(configItems, "TUE_HOURS", "Tuesday Hours", tueHours);
  addConfigItem(configItems, "WED_HOURS", "Wednesday Hours", wedHours);
  addConfigItem(configItems, "THU_HOURS", "Thursday Hours", thuHours);
  addConfigItem(configItems, "FRI_HOURS", "Friday Hours", friHours);
  addConfigItem(configItems, "SAT_HOURS", "Saturday Hours", satHours);
  addConfigItem(configItems, "SUN_HOURS", "Sunday Hours", sunHours);
  // H. Settings
  addConfigItem(configItems, "TITLE_SETTINGS", "H. SETTINGS", "");
  // - EA
  addConfigItem(configItems, "COMMENT", "Comment", eaComment);
  // Trading State
  addConfigItem(configItems, "PAUSE_BUY", "Pause Buy", BoolToStringLabel(pauseBuy));
  addConfigItem(configItems, "PAUSE_SELL", "Pause Sell", BoolToStringLabel(pauseSell));
  addConfigItem(configItems, "PAUSE_NEW_GRID", "Pause New Grid", BoolToStringLabel(pauseNewGrid));

  // Calculate total content height and update scroll limits
  uint totalContentHeight = ArraySize(configItems) * paragraphHeight;
  panelScrollBar.updateContent(totalContentHeight);

  // Loop through configItems and directly create display rows with scroll offset
  uint y = topStart - panelScrollBar.getScrollOffset();
  for (int i = 0; i < ArraySize(configItems); i++) {
    // Only create visible items (within panel bounds) - fix overflow by 1 paragraph
    if (y >= (topStart - paragraphHeight) && y <= (topStart + panelHeightConfig - paragraphHeight)) {
      InfoText displayText;
      displayText.name = configItems[i].variable;
      displayText.label = configItems[i].label;
      displayText.value = configItems[i].value;
      displayText.labelColor = labelColor;
      displayText.valueColor = valueColor;

      addRow(CONFIG_TAG, displayText, y);
    }
    y += paragraphHeight;
  }

  // Show scroll buttons if scrolling is enabled
  panelScrollBar.showScrollBar();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int CPanel::onChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam) {
  if (panelScrollBar.onChartEvent(id, lparam, dparam, sparam) != 0) {
    deleteConfigObject();
    showConfig();
    panelScrollBar.updateThumb();
    ChartRedraw();
    return 0;
  }

  if (sparam == TOOLBAR_COMMAND_TAB) {
    ObjectSetInteger(0, TOOLBAR_COMMAND_TAB, OBJPROP_STATE, false);
    return showPanelCommand();
  }

  if (sparam == TOOLBAR_CONFIG_TAB) {
    ObjectSetInteger(0, TOOLBAR_CONFIG_TAB, OBJPROP_STATE, false);
    return showPanelConfig();
  }

  if (sparam == TOOLBAR_CLOSE_TAB) {
    ObjectSetInteger(0, TOOLBAR_CLOSE_TAB, OBJPROP_STATE, false);
    return togglePanel();
  }

  // Mapping Command Button
  if (sparam == ADD_BUY_BUTTON) {
    ObjectSetInteger(0, ADD_BUY_BUTTON, OBJPROP_STATE, false);
    if (!actionAddBuy()) return 0;
    return 901;
  }
  if (sparam == ADD_SELL_BUTTON) {
    ObjectSetInteger(0, ADD_SELL_BUTTON, OBJPROP_STATE, false);
    if (!actionAddSell()) return 0;
    return 902;
  }

  if (sparam == CLOSE_BUY_BUTTON) {
    ObjectSetInteger(0, CLOSE_BUY_BUTTON, OBJPROP_STATE, false);
    if (!actionCloseBuy()) return 0;
    return 911;
  }
  if (sparam == CLOSE_SELL_BUTTON) {
    ObjectSetInteger(0, CLOSE_SELL_BUTTON, OBJPROP_STATE, false);
    if (!actionCloseSell()) return 0;
    return 912;
  }
  if (sparam == CLOSE_ALL_BUTTON) {
    ObjectSetInteger(0, CLOSE_ALL_BUTTON, OBJPROP_STATE, false);
    if (!actionCloseAll()) return 0;
    return 913;
  }

  if (sparam == PAUSE_BUY_BUTTON) {
    ObjectSetInteger(0, PAUSE_BUY_BUTTON, OBJPROP_STATE, false);
    if (!actionPauseBuy()) return 0;
    return 921;
  }
  if (sparam == PAUSE_SELL_BUTTON) {
    ObjectSetInteger(0, PAUSE_SELL_BUTTON, OBJPROP_STATE, false);
    if (!actionPauseSell()) return 0;
    return 922;
  }
  if (sparam == PAUSE_ALL_BUTTON) {
    ObjectSetInteger(0, PAUSE_ALL_BUTTON, OBJPROP_STATE, false);
    if (!actionPauseAll()) return 0;
    return 923;
  }

  if (sparam == RESUME_BUY_BUTTON) {
    ObjectSetInteger(0, RESUME_BUY_BUTTON, OBJPROP_STATE, false);
    if (!actionResumeBuy()) return 0;
    return 931;
  }
  if (sparam == RESUME_SELL_BUTTON) {
    ObjectSetInteger(0, RESUME_SELL_BUTTON, OBJPROP_STATE, false);
    if (!actionResumeSell()) return 0;
    return 932;
  }
  if (sparam == RESUME_ALL_BUTTON) {
    ObjectSetInteger(0, RESUME_ALL_BUTTON, OBJPROP_STATE, false);
    if (!actionResumeAll()) return 0;
    return 933;
  }

  if (sparam == PREVENT_NEW_GRID_BUTTON) {
    ObjectSetInteger(0, PREVENT_NEW_GRID_BUTTON, OBJPROP_STATE, false);
    if (!actionPreventNewGrid()) return 0;
    return 941;
  }
  if (sparam == ALLOW_NEW_GRID_BUTTON) {
    ObjectSetInteger(0, ALLOW_NEW_GRID_BUTTON, OBJPROP_STATE, false);
    if (!actionAllowNewGrid()) return 0;
    return 942;
  }

  if (sparam == MODIFY_POINT_UP_BUY_BUTTON) {
    ObjectSetInteger(0, MODIFY_POINT_UP_BUY_BUTTON, OBJPROP_STATE, false);
    if (!actionModifyTpPointBuy()) return 0;
    return 951;
  }
  if (sparam == MODIFY_POINT_DOWN_BUY_BUTTON) {
    ObjectSetInteger(0, MODIFY_POINT_DOWN_BUY_BUTTON, OBJPROP_STATE, false);
    if (!actionModifyTpPointBuy()) return 0;
    return 952;
  }

  if (sparam == MODIFY_POINT_UP_SELL_BUTTON) {
    ObjectSetInteger(0, MODIFY_POINT_UP_SELL_BUTTON, OBJPROP_STATE, false);
    if (!actionModifyTpPointSell()) return 0;
    return 961;
  }
  if (sparam == MODIFY_POINT_DOWN_SELL_BUTTON) {
    ObjectSetInteger(0, MODIFY_POINT_DOWN_SELL_BUTTON, OBJPROP_STATE, false);
    if (!actionModifyTpPointSell()) return 0;
    return 962;
  }

  return 0;
}

//+------------------------------------------------------------------+
//| Show Hide Panel                                                  |
//+------------------------------------------------------------------+
int CPanel::togglePanel() {
  if (tabPosition != TAB_POSITION_CLOSE) return hidePanel();
  return showPanel();
}

int CPanel::showPanel() {
  renameTabButton(TOOLBAR_CLOSE_TAB, "Hide", tabButtonHideColor);
  if (lastTabPosition == TAB_POSITION_COMMAND) return showPanelCommand();
  if (lastTabPosition == TAB_POSITION_CONFIG) return showPanelConfig();
  return showPanelCommand();
}

int CPanel::hidePanel() {
  panelScrollBar.disable();
  lastTabPosition = tabPosition;
  tabPosition = TAB_POSITION_CLOSE;

  deleteCommandObject();
  deleteConfigObject();
  // Reset config tab text when hiding panel
  ObjectSetString(0, TOOLBAR_CONFIG_TAB, OBJPROP_TEXT, "Config");
  renameTabButton(TOOLBAR_CLOSE_TAB, "Show", tabButtonShowColor);
  dimTabButton(TOOLBAR_COMMAND_TAB);
  dimTabButton(TOOLBAR_CONFIG_TAB);
  ChartRedraw();
  return 3;
}

int CPanel::showPanelCommand() {
  panelScrollBar.disable();
  if (tabPosition == TAB_POSITION_COMMAND) return 0;
  lastTabPosition = tabPosition;
  tabPosition = TAB_POSITION_COMMAND;

  if (lastTabPosition == TAB_POSITION_CONFIG) {
    deleteConfigObject();
    // Reset config tab text when switching away
    ObjectSetString(0, TOOLBAR_CONFIG_TAB, OBJPROP_TEXT, "Config");
  }
  showCommand();
  renameTabButton(TOOLBAR_CLOSE_TAB, "Hide", tabButtonHideColor);
  highlightTabButton(TOOLBAR_COMMAND_TAB);
  dimTabButton(TOOLBAR_CONFIG_TAB);

  ChartRedraw();
  return 1;
}

int CPanel::showPanelConfig() {
  panelScrollBar.enable();
  if (tabPosition == TAB_POSITION_CONFIG) return 0;
  lastTabPosition = tabPosition;
  tabPosition = TAB_POSITION_CONFIG;

  if (lastTabPosition == TAB_POSITION_COMMAND) {
    deleteCommandObject();
  }
  showConfig();
  renameTabButton(TOOLBAR_CLOSE_TAB, "Hide", tabButtonHideColor);
  highlightTabButton(TOOLBAR_CONFIG_TAB);
  dimTabButton(TOOLBAR_COMMAND_TAB);
  ChartRedraw();
  return 2;
}

//+------------------------------------------------------------------+
//| Show Hide Command Buttons                                        |
//+------------------------------------------------------------------+
void CPanel::showAddBuyButton() {
  string name = ADD_BUY_BUTTON;
  string label = "Add Buy";
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart;
  color bgColor = clrMediumSeaGreen;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showAddSellButton() {
  string name = ADD_SELL_BUTTON;
  string label = "Add Sell";
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = rightStart;
  uint y = topStart;
  color bgColor = clrMediumVioletRed;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showCloseBuyButton() {
  string name = CLOSE_BUY_BUTTON;
  string label = "Close Buy";
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (1 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrRed;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showCloseSellButton() {
  string name = CLOSE_SELL_BUTTON;
  string label = "Close Sell";
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = rightStart;
  uint y = topStart + (1 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrCrimson;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showCloseAllButton() {
  string name = CLOSE_ALL_BUTTON;
  string label = "Close All";
  uint width = longButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (2 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrRed;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showPauseBuyButton() {
  ObjectDelete(0, RESUME_BUY_BUTTON);

  string name = PAUSE_BUY_BUTTON;
  string label = "Pause Buy";
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (3 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrOrangeRed;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);

  ChartRedraw();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showResumeBuyButton() {
  ObjectDelete(0, PAUSE_BUY_BUTTON);

  string name = RESUME_BUY_BUTTON;
  string label = "Resume Buy";
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (3 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrGreen;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);

  ChartRedraw();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showPauseSellButton() {
  ObjectDelete(0, RESUME_SELL_BUTTON);

  string name = PAUSE_SELL_BUTTON;
  string label = "Pause Sell";
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = rightStart;
  uint y = topStart + (3 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrCrimson;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);

  ChartRedraw();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showResumeSellButton() {
  ObjectDelete(0, PAUSE_SELL_BUTTON);

  string name = RESUME_SELL_BUTTON;
  string label = "Resume Sell";
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = rightStart;
  uint y = topStart + (3 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrTeal;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);

  ChartRedraw();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showPauseAllButton() {
  ObjectDelete(0, RESUME_ALL_BUTTON);

  string name = PAUSE_ALL_BUTTON;
  string label = "Pause All";
  uint width = longButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (4 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrFireBrick;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);

  ChartRedraw();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showResumeAllButton() {
  ObjectDelete(0, PAUSE_ALL_BUTTON);

  string name = RESUME_ALL_BUTTON;
  string label = "Resume All";
  uint width = longButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (4 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrDarkGreen;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);

  ChartRedraw();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showPauseNewGridButton() {
  ObjectDelete(0, ALLOW_NEW_GRID_BUTTON);

  string name = PREVENT_NEW_GRID_BUTTON;
  string label = "Prevent New Grid";
  uint width = longButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (5 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrYellow;
  color textColor = clrBlack;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);

  ChartRedraw();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::showResumeNewGridButton() {
  ObjectDelete(0, PREVENT_NEW_GRID_BUTTON);

  string name = ALLOW_NEW_GRID_BUTTON;
  string label = "Allow New Grid";
  uint width = longButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (5 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrTeal;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);

  ChartRedraw();
}

//+------------------------------------------------------------------+
//| Show Modify Point - Up - Buy                                     |
//+------------------------------------------------------------------+
void CPanel::showModifyTpPointUpBuyButton() {
  string name = MODIFY_POINT_UP_BUY_BUTTON;
  string label = "Modify TP by Point Buy Up +" + DoubleToString(modifyStepTpPoint, 2);
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (6 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrDarkOliveGreen;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//| Show Modify Point - Up - Sell                                    |
//+------------------------------------------------------------------+
void CPanel::showModifyTpPointUpSellButton() {
  string name = MODIFY_POINT_UP_SELL_BUTTON;
  string label = "Modify TP by Point Sell Up +" + DoubleToString(modifyStepTpPoint, 2);
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = rightStart;
  uint y = topStart + (6 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrSeaGreen;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//| Show Modify Point - Down - Buy                                   |
//+------------------------------------------------------------------+
void CPanel::showModifyTpPointDownBuyButton() {
  string name = MODIFY_POINT_DOWN_BUY_BUTTON;
  string label = "Modify TP by Point Buy Down -" + DoubleToString(modifyStepTpPoint, 2);
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = leftStart;
  uint y = topStart + (7 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrDarkSlateBlue;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//| Show Modify Point - Down - Sell                                  |
//+------------------------------------------------------------------+
void CPanel::showModifyTpPointDownSellButton() {
  string name = MODIFY_POINT_DOWN_SELL_BUTTON;
  string label = "Modify TP by Point Sell Down -" + DoubleToString(modifyStepTpPoint, 2);
  uint width = actionButtonWidth;
  uint height = actionButtonHeight;
  uint x = rightStart;
  uint y = topStart + (7 * (actionButtonHeight + paragraphSpace));
  color bgColor = clrDarkSlateGray;
  color textColor = clrWhite;
  ActionButton(name, label, width, height, x, y, bgColor, textColor);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionAddBuy() {
  ObjectSetInteger(0, ADD_BUY_BUTTON, OBJPROP_STATE, false);
  return true;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionAddSell() {
  ObjectSetInteger(0, ADD_SELL_BUTTON, OBJPROP_STATE, false);
  return true;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionCloseBuy() {
  int confirmation = MessageBox("Are you sure to close BUY position? and pause BUY", "Close BUY", MB_OKCANCEL);
  if (confirmation != IDOK) return false;
  return true;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionCloseSell() {
  int confirmation = MessageBox("Are you sure to close SELL position? and pause SELL", "Close SELL", MB_OKCANCEL);
  if (confirmation != IDOK) return false;
  return true;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionCloseAll() {
  int confirmation = MessageBox("Are you sure to close ALL position? and pause ALL", "Close ALL", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionPauseBuy() {
  int confirmation = MessageBox("Are you sure to pause BUY new order?", "Pause BUY", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionPauseSell() {
  int confirmation = MessageBox("Are you sure to pause SELL new order?", "Pause SELL", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionPauseAll() {
  int confirmation = MessageBox("Are you sure to pause ALL new order?", "Pause ALL", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//| 931                                                              |
//+------------------------------------------------------------------+
bool CPanel::actionResumeBuy() {
  int confirmation = MessageBox("Are you sure to resume trade for BUY?", "Resume BUY", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//| 932                                                              |
//+------------------------------------------------------------------+
bool CPanel::actionResumeSell() {
  int confirmation = MessageBox("Are you sure to resume trade for SELL?", "Resume SELL", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//| 933                                                              |
//+------------------------------------------------------------------+
bool CPanel::actionResumeAll() {
  int confirmation = MessageBox("Are you sure to resume ALL trade?", "Resume ALL", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//| 941                                                              |
//+------------------------------------------------------------------+
bool CPanel::actionPreventNewGrid() {
  int confirmation = MessageBox("Are you sure to pause new grid?", "Pause new grid", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//| 942                                                              |
//+------------------------------------------------------------------+
bool CPanel::actionAllowNewGrid() {
  int confirmation = MessageBox("Are you sure to let continuous new grid?", "Continuous new grid", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionModifyTpPointBuy() {
  int confirmation = MessageBox("Are you sure to modify take profit BUY by point?", "Modify TP Buy", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool CPanel::actionModifyTpPointSell() {
  int confirmation = MessageBox("Are you sure to modify take profit SELL by point?", "Modify TP Sell", MB_OKCANCEL);
  return (confirmation == IDOK);
}

//+------------------------------------------------------------------+
//| Create Button Wrapper                                            |
//+------------------------------------------------------------------+
void CPanel::ActionButton(string name, string label, int width, int height, int x, int y, color bgColor, color textColor) {
  ObjectDelete(0, name);
  if (!ObjectCreate(0, name, OBJ_BUTTON, 0, 0, 0)) return;
  ObjectSetString(0, name, OBJPROP_TEXT, label);
  ObjectSetInteger(0, name, OBJPROP_XSIZE, width);
  ObjectSetInteger(0, name, OBJPROP_YSIZE, height);
  ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
  ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
  ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, bgColor);
  ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, bgColor);
  ObjectSetInteger(0, name, OBJPROP_COLOR, textColor);
  ObjectSetInteger(0, name, OBJPROP_STATE, false);
  ObjectSetInteger(0, name, OBJPROP_FONTSIZE, 8);
  ObjectSetInteger(0, name, OBJPROP_ZORDER, 100);
  ObjectSetInteger(0, name, OBJPROP_BACK, false);
}

//+------------------------------------------------------------------+
//|Create Rectangle chart object                                     |
//+------------------------------------------------------------------+
void CPanel::BasePanel(string name, int width, int height, int x, int y) {
  ObjectDelete(0, name);
  if (!ObjectCreate(0, name, OBJ_RECTANGLE_LABEL, 0, 0, 0)) return;
  ObjectSetInteger(0, name, OBJPROP_XSIZE, width);
  ObjectSetInteger(0, name, OBJPROP_YSIZE, height);
  ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
  ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, basePanelColor);
  ObjectSetInteger(0, name, OBJPROP_BORDER_TYPE, BORDER_SUNKEN);
  ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
  ObjectSetInteger(0, name, OBJPROP_COLOR, clrBlack);
  ObjectSetInteger(0, name, OBJPROP_STYLE, STYLE_SOLID);
  ObjectSetInteger(0, name, OBJPROP_WIDTH, 0);
  ObjectSetInteger(0, name, OBJPROP_BACK, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTED, false);
  ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
  ObjectSetInteger(0, name, OBJPROP_STATE, false);
  ChartRedraw();
  return;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::TabPanel(string name, int width, int height, int x, int y) {
  ObjectDelete(0, name);
  if (!ObjectCreate(0, name, OBJ_RECTANGLE_LABEL, 0, 0, 0)) return;
  ObjectSetInteger(0, name, OBJPROP_XSIZE, width);
  ObjectSetInteger(0, name, OBJPROP_YSIZE, height);
  ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
  ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, tabPanelColor);
  ObjectSetInteger(0, name, OBJPROP_BORDER_TYPE, BORDER_SUNKEN);
  ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
  ObjectSetInteger(0, name, OBJPROP_COLOR, clrBlack);
  ObjectSetInteger(0, name, OBJPROP_STYLE, STYLE_SOLID);
  ObjectSetInteger(0, name, OBJPROP_WIDTH, 0);
  ObjectSetInteger(0, name, OBJPROP_BACK, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTED, false);
  ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
  ObjectSetInteger(0, name, OBJPROP_STATE, false);
  ChartRedraw();
  return;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::TabButton(string name, string label, int width, int height, int x, int y) {
  ObjectDelete(0, name);
  if (!ObjectCreate(0, name, OBJ_BUTTON, 0, 0, 0)) return;
  ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
  ObjectSetString(0, name, OBJPROP_TEXT, label);
  ObjectSetInteger(0, name, OBJPROP_XSIZE, width);
  ObjectSetInteger(0, name, OBJPROP_YSIZE, height);
  ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
  ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, tabButtonInactiveColor);
  ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, clrBlack);
  ObjectSetInteger(0, name, OBJPROP_COLOR, clrWhite);
  ObjectSetInteger(0, name, OBJPROP_STYLE, STYLE_SOLID);
  ObjectSetInteger(0, name, OBJPROP_WIDTH, 0);
  ObjectSetInteger(0, name, OBJPROP_BACK, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTED, false);
  ObjectSetInteger(0, name, OBJPROP_HIDDEN, true);
  ObjectSetInteger(0, name, OBJPROP_STATE, false);
  ChartRedraw();
  return;
}

void CPanel::TextLabel(string name, string label, int x, int y, color textColor, int fontSize) {
  ObjectDelete(0, name);
  if (!ObjectCreate(0, name, OBJ_LABEL, 0, 0, 0)) return;
  ObjectSetString(0, name, OBJPROP_TEXT, label);
  ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
  ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
  ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);
  ObjectSetInteger(0, name, OBJPROP_COLOR, textColor);
  ObjectSetInteger(0, name, OBJPROP_FONTSIZE, fontSize);
  ChartRedraw();
  return;
}

void CPanel::addRow(string tag, InfoText &text, uint yFromTop) {
  string name = text.name;
  string label = text.label;
  string value = text.value;
  color textLabelColor = text.labelColor;
  color textValueColor = text.valueColor;
  string labelName = tag + "_" + name + "_LABEL";
  string valueName = tag + "_" + name + "_VALUE";
  uint fontSize = 8;
  TextLabel(labelName, label, leftStart, yFromTop, textLabelColor, fontSize);
  if (value != "") {
    TextLabel(valueName, value, valueStart, yFromTop, textValueColor, fontSize);
  }
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::deleteAllObject() {
  ObjectsDeleteAll(0, SYSTEM_TAG, -1, -1);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::deleteCommandObject() {
  ObjectsDeleteAll(0, COMMAND_TAG, -1, -1);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::deleteConfigObject() {
  ObjectsDeleteAll(0, CONFIG_TAG, -1, -1);
  panelScrollBar.hideScrollBar();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanel::renameTabButton(string buttonName, string label, color bgColor) {
  ObjectSetString(0, buttonName, OBJPROP_TEXT, label);
  ObjectSetInteger(0, buttonName, OBJPROP_BGCOLOR, bgColor);
}

void CPanel::dimTabButton(string name) {
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, tabButtonInactiveColor);
}

void CPanel::highlightTabButton(string name) {
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, tabButtonActiveColor);
}

//+------------------------------------------------------------------+
//| Add Config Item to Array (Dynamic)                              |
//+------------------------------------------------------------------+
void CPanel::addConfigItem(ConfigItem &items[], string variable, string label, string value) {
  int size = ArraySize(items);
  ArrayResize(items, size + 1);
  items[size] = ConfigItem(variable, label, value);
}

//+------------------------------------------------------------------+
//| Get Text Size                                                    |
//+------------------------------------------------------------------+
CPanel::TextSize CPanel::GetTextSize(string text, uint fontSize) {
  TextSize size;
  TextSetFont("Arial", (-1 * fontSize) - 100);
  TextGetSize(text, size.width, size.height);
  return size;
}
