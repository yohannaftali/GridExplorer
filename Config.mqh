//+------------------------------------------------------------------+
//|                                  Config for Grid Martingale Lite |
//|                               Copyright 2024-2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

#include "Bool.mqh"
#include "ConfigDataStructure.mqh"
#include "ConfigDataValue.mqh"
#include "EnumAppliedPrice.mqh"
#include "EnumOrderDirection.mqh"
#include "EnumTimeframes.mqh"
#include "Sql.mqh"

class CConfig {
 public:
  CConfig(int MAGIC_NUMBER);
  ~CConfig();

  bool onInit();
  void onDeInit();
  bool onTimer();
  bool updateConfigPauseBuy(bool buy);
  bool updateConfigPauseSell(bool sell);
  bool updateConfigPauseAll(bool buy, bool sell);
  bool updateConfigPauseNewGrid(bool newGrid);
  bool setCommandApplied();

  ConfigDataValue currentConfig[];

  string latestTableVersion;

  // Input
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
  ENUM_TIMEFRAMES rsiPeriodFirstGridFilter;
  int rsiLengthFirstGridFilter;
  ENUM_APPLIED_PRICE rsiAppliedPriceFirstGridFilter;
  bool rsiInverseFirstGridFilter;
  bool rsiInsideRangeFirstGridFilter;

  // - RSI for Filter Stage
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

  // C. Take Profit / Stop Loss
  // - Take Profit
  int tpByPointBuy;
  int tpByPointSell;
  double multiplierTpByPointBuy;
  double multiplierTpByPointSell;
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
  string comment;

  // Trading State
  bool pauseBuy;
  bool pauseSell;
  bool pauseNewGrid;

  // Command
  int commandAddBuy;
  int commandAddSell;
  bool commandCloseBuy;
  bool commandCloseSell;
  bool commandCloseAll;
  bool commandPauseBuy;
  bool commandPauseSell;
  bool commandPauseAll;
  bool commandResumeBuy;
  bool commandResumeSell;
  bool commandResumeAll;
  bool commandPreventNewGrid;
  bool commandAllowNewGrid;
  bool commandUpdateConfig;
  bool commandUpdateCommand;

 private:
  string broker;
  long accountId;
  string accountName;
  string server;
  string symbol;
  string rootSymbol;
  int magicNumber;
  string tradingDirectory;
  string configDirectory;
  string accountDirectory;
  string databaseFile;
  string tableConfig;

  // Migration default values
  // A. Strategy
  string configOrderDirection;
  // - First Grid
  string configFilterMacdFirst;
  string configFilterZigzagRangeFirst;
  string configFilterZigzagBreakoutFirst;
  string configFilterRsiOversoldFirst;
  string configFilterRsiOverboughtFirst;
  // - Stage 1
  string configTimeframe;
  string configUseEmaFilter1;
  string configUseHiLoFilter1;
  string configFilterRsiBuy1;
  string configFilterRsiSell1;
  string configFilterMacd1;
  string configUseZigzagRangeFilter1;
  // - Stage 2
  string configStageGrid2;
  string configTimeframe2;
  string configUseEmaFilter2;
  string configUseHiLoFilter2;
  string configFilterRsiBuy2;
  string configFilterRsiSell2;
  string configFilterMacd2;
  string configUseZigzagRangeFilter2;
  // - Stage 3
  string configStageGrid3;
  string configTimeframe3;
  string configUseEmaFilter3;
  string configUseHiLoFilter3;
  string configFilterRsiBuy3;
  string configFilterRsiSell3;
  string configFilterMacd3;
  string configUseZigzagRangeFilter3;
  // - EMA Direction for Filter Stage
  string configEmaDirectionPeriodFilter;
  string configEmaDirectionLengthFilter;
  string configEmaDirectionAppliedPriceFilter;
  string configEmaDirectionInverseFilter;
  // - HiLo for Filter Stage
  string configHiLoPeriodFilter;
  string configHiLoLengthFilter;
  string configHiLoInverseFilter;
  // - RSI for Filter First Grid
  string configRsiPeriodFirstGridFilter;
  string configRsiLengthFirstGridFilter;
  string configRsiAppliedPriceFirstGridFilter;
  string configRsiInverseFirstGridFilter;
  string configRsiInsideRangeFirstGridFilter;
  // - RSI for Filter Stage
  string configRsiPeriodFilter;
  string configRsiLengthFilter;
  string configRsiAppliedPriceFilter;
  string configRsiInverseFilter;
  // - MACD Momentum for Filter Stage
  string configMacdPeriodFilter;
  string configMacdFastPeriodFilter;
  string configMacdSlowPeriodFilter;
  string configMacdSignalPeriodFilter;
  string configMacdAppliedPriceFilter;
  // - Zigzag Range for First Grid
  string configZigzagPeriodFilter;
  string configZigzagDepthFilter;
  string configZigzagDeviationFilter;
  string configZigzagBackstepFilter;
  string configZigzagPivotNo;
  string configZigzagMinRangeFilter;
  string configZigzagMaxRangeFilter;
  string configZigzagRangeInverseFilter;

  // B. Volume
  string configBaseVolume;
  string configMultiplierGeometric;

  // C. Take Profit / Stop Loss
  // - Take Profit
  string configTpByPointBuy;
  string configTpByPointSell;
  string configMultiplierTpByPointBuy;
  string configMultiplierTpByPointSell;
  string configDailyTargetPercentage;
  // - Stop Loss
  string configSlByPercentage;
  string configStopTradingAfterSlUntilNextDay;
  string configMaxHoldingMinutes;
  // - Trailing TP/SL
  string configStartTrailingPoint;
  string configIntervalTimeTrailing;
  string configIntervalStepTrailingPoint;
  string configTrailingStopLossPoint;

  // D. Deviation Grid Step
  string configBaseStepPoint;
  string configMultiplierStep;

  // E. Condition to Stop New Order
  string configMaxGridBuy;
  string configMaxGridSell;
  string configSlippage;

  // F. Booster
  // - RSI for Booster
  string configRsiPeriodBoost;
  string configRsiLengthBoost;
  string configRsiAppliedPriceBoost;

  // - Condition to Boost Position Buy when RSI reached
  string configTimerOpenBuy;
  string configMinGridBoostBuy;
  string configMaxGridBoostBuy;
  string configRsiOversold;
  // - Condition to Boost Position Sell when RSI reached
  string configTimerOpenSell;
  string configMinGridBoostSell;
  string configMaxGridBoostSell;
  string configRsiOverbought;

  // G. Trading Hours
  string configUseTradingHours;
  string configMonHours;
  string configTueHours;
  string configWedHours;
  string configThuHours;
  string configFriHours;
  string configSatHours;
  string configSunHours;

  // H. Settings
  // - EA
  string configComment;

  // Trading State

  // Database
  bool createConfigDatabase();
  bool createConfigTable(int db, bool &tableExists);
  bool insertInitialConfig(int db);
  bool autoMigrateConfigTable();

  // Migration helpers
  bool initMigrationDefaults();
  bool applyMigrationForVersion(int db, int version);
  bool insertConfigArray(int db, ConfigDataStructure &configArray[]);
  void addConfigItem(ConfigDataStructure &configArray[], int id, string key, string label, string value, int groupId, string groupLabel);

  // Config
  bool getUpdateSignal(int db);
  bool getCommandSignal(int db);
  bool executeSignalQuery(int db, const string &sqlQuery);
  bool readConfig(int db);
  string getConfigValueByKey(int db, const string key);
  void applyConfig();
  void applyCommand();
  bool setConfigApplied(int db);
  void formatAccountName();

  bool config1(int db);
  bool config2(int db);
  bool config3(int db);
  bool config4(int db);
  bool config5(int db);
  bool config6(int db);
  bool config7(int db);
  bool config8(int db);
  bool config9(int db);
  bool config10(int db);
  // Set latestTableVersion to latest function version above
};

CConfig::CConfig(int _MAGIC_NUMBER) {
  latestTableVersion = "10";  // Must have config[LatestTableVersion] function
  broker = AccountInfoString(ACCOUNT_COMPANY);
  accountId = AccountInfoInteger(ACCOUNT_LOGIN);
  server = AccountInfoString(ACCOUNT_SERVER);
  accountName = AccountInfoString(ACCOUNT_NAME);
  formatAccountName();

  symbol = _Symbol;
  rootSymbol = StringSubstr(symbol, 0, 6);
  magicNumber = _MAGIC_NUMBER;  // Ensure no conflicting declarations or usage
  tradingDirectory = "GridMartingaleLite";
  configDirectory = tradingDirectory + "\\Config";
  accountDirectory = configDirectory + "\\" + IntegerToString(accountId) + "." + server;
  databaseFile = accountDirectory + "\\" + symbol + "." + IntegerToString(magicNumber) + ".sqlite";
  tableConfig = "config";
}

CConfig::~CConfig() {
  onDeInit();
}

//+------------------------------------------------------------------+
//| On Init                                                          |
//+------------------------------------------------------------------+
bool CConfig::onInit() {
  if (!createConfigDatabase()) {
    Print("Error Create Config Database");
    return false;
  }

  if (!autoMigrateConfigTable()) {
    Print("Error Auto Migrate Config Table");
    return false;
  }

  int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READONLY | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    DatabaseClose(db);
    return false;
  }

  if (!readConfig(db)) {
    Print("Error Read Database");
    DatabaseClose(db);
    return false;
  }

  applyConfig();
  applyCommand();

  DatabaseClose(db);
  return true;
}

//+------------------------------------------------------------------+
//| On Timer                                                         |
//+------------------------------------------------------------------+
bool CConfig::onTimer() {
  int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READWRITE | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    DatabaseClose(db);
    return false;
  }

  bool updateSignal = getUpdateSignal(db);
  bool commandSignal = getCommandSignal(db);
  if (!(updateSignal || commandSignal)) {
    commandUpdateConfig = false;
    commandUpdateCommand = false;
    DatabaseClose(db);
    return true;
  };

  if (!readConfig(db)) {
    Print("Error Read Database");
    DatabaseClose(db);
    return false;
  };

  if (updateSignal) {
    applyConfig();
    if (!setConfigApplied(db)) {
      Print("Error Set Config Applied");
      DatabaseClose(db);
      return false;
    }
  }

  DatabaseClose(db);
  if (commandSignal) {
    applyCommand();
  }

  return true;
}

//+------------------------------------------------------------------+
//| On DeInit                                                          |
//+------------------------------------------------------------------+
void CConfig::onDeInit() {
}

//+------------------------------------------------------------------+
//| Create Database for Config                                       |
//+------------------------------------------------------------------+
bool CConfig::createConfigDatabase() {
  if (FileIsExist(databaseFile, FILE_COMMON)) return true;
  int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READWRITE | DATABASE_OPEN_CREATE | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    return false;
  }

  DatabaseTransactionBegin(db);
  bool tableExists = false;

  if (!createConfigTable(db, tableExists)) {
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  DatabaseTransactionCommit(db);
  DatabaseClose(db);
  return true;
}

//+------------------------------------------------------------------+
//| Create Config Table Structure                                    |
//+------------------------------------------------------------------+
bool CConfig::createConfigTable(int db, bool &tableExists) {
  if (DatabaseTableExists(db, tableConfig)) {
    tableExists = true;
    string sql = StringFormat(sqlDropTable, tableConfig);
    if (!DatabaseExecute(db, sql)) {
      PrintFormat("Failed to drop table %s with code %d", tableConfig, GetLastError());
      return false;
    }
  }

  if (!DatabaseTableExists(db, tableConfig)) {
    if (!DatabaseExecute(db, sqlCreateConfigTable)) {
      Print("DB: create the Config table failed with code ", GetLastError());
      return false;
    }
  }

  if (!insertInitialConfig(db)) {
    PrintFormat("%s: DatabaseExecute() failed with code %d", __FUNCTION__, GetLastError());
    return false;
  }

  return true;
}

//+------------------------------------------------------------------+
//| Initial Config                                                   |
//+------------------------------------------------------------------+
bool CConfig::insertInitialConfig(int db) {
  // Initialize migration default values
  if (!initMigrationDefaults()) {
    return false;
  }

  int currentVersion = 0;
  int targetVersion = (int)StringToInteger(latestTableVersion);

  for (int version = currentVersion; version < targetVersion; version++) {
    if (!applyMigrationForVersion(db, version + 1)) {
      DatabaseTransactionRollback(db);
      DatabaseClose(db);
      return false;
    }
  }

  return true;
}

//+------------------------------------------------------------------+
//| Get Config Value by Key                                          |
//+------------------------------------------------------------------+
string CConfig::getConfigValueByKey(int db, const string key) {
  const int request = DatabasePrepare(db, sqlGetConfigByKey);
  if (request == INVALID_HANDLE) {
    Print("DB: prepare failed with code ", GetLastError());
    return "";
  }

  if (!DatabaseBind(request, 0, key)) {
    Print("DB: bind failed with code ", GetLastError());
    DatabaseFinalize(request);
    return "";
  }

  struct ResultValue {
    string value;
  };

  ResultValue resultValue;
  string result = "";
  if (DatabaseReadBind(request, resultValue)) {
    result = resultValue.value;
  }
  DatabaseFinalize(request);
  return result;
}

//+------------------------------------------------------------------+
//| Migrate Config Data to Current Version                           |
//+------------------------------------------------------------------+
bool CConfig::autoMigrateConfigTable() {
  int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READWRITE | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    return false;
  }

  DatabaseTransactionBegin(db);

  // Get current table version
  string tableVersion = getConfigValueByKey(db, "tableVersion");
  Print("Table Version: " + tableVersion);
  if (tableVersion == "") {
    tableVersion = "1";  // If tableVersion is not set, assume version 1
  }
  if (tableVersion == latestTableVersion) {
    DatabaseTransactionCommit(db);
    DatabaseClose(db);
    return true;  // No migration needed
  }

  // Initialize default config values
  if (!initMigrationDefaults()) {
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  // Apply migrations sequentially from current version to latest
  int currentVersion = (int)StringToInteger(tableVersion);
  int targetVersion = (int)StringToInteger(latestTableVersion);

  for (int version = currentVersion; version < targetVersion; version++) {
    if (!applyMigrationForVersion(db, version + 1)) {
      DatabaseTransactionRollback(db);
      DatabaseClose(db);
      return false;
    }
  }

  // Update table version to latest
  string updateTableVersionSql = StringFormat(sqlUpdateTableVersion, latestTableVersion);
  if (!DatabaseExecute(db, updateTableVersionSql)) {
    Print(GetLastError());
    Print(updateTableVersionSql);
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  DatabaseTransactionCommit(db);
  DatabaseClose(db);
  return true;
}

//+------------------------------------------------------------------+
//| Update Config Pause Buy                                          |
//+------------------------------------------------------------------+
bool CConfig::updateConfigPauseBuy(bool buy) {
  int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READWRITE | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    return false;
  }

  DatabaseTransactionBegin(db);
  string sql = StringFormat(sqlUpdatePauseBuy, BoolToString(buy));
  Print("Executing SQL for pauseBuy: ", sql);
  if (!DatabaseExecute(db, sql)) {
    Print(GetLastError());
    Print(sql);
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  DatabaseTransactionCommit(db);
  DatabaseClose(db);
  Print("Successfully updated pauseBuy in the database");
  return true;
}

//+------------------------------------------------------------------+
//| Update Config Pause Sell                                         |
//+------------------------------------------------------------------+
bool CConfig::updateConfigPauseSell(bool sell) {
  int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READWRITE | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    return false;
  }

  DatabaseTransactionBegin(db);
  string sql = StringFormat(sqlUpdatePauseSell, BoolToString(sell));
  Print("Executing SQL for pauseSell: ", sql);
  if (!DatabaseExecute(db, sql)) {
    Print(GetLastError());
    Print(sql);
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  DatabaseTransactionCommit(db);
  DatabaseClose(db);
  Print("Successfully updated pauseSell in the database");
  return true;
}

//+------------------------------------------------------------------+
//| Update Config Pause Buy and Sell                                 |
//+------------------------------------------------------------------+
bool CConfig::updateConfigPauseAll(bool buy, bool sell) {
  const int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READWRITE | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    return false;
  }

  DatabaseTransactionBegin(db);
  const string sqlBuy = StringFormat(sqlUpdatePauseBuy, BoolToString(buy));
  Print("Executing SQL for pauseBuy: ", sqlBuy);
  if (!DatabaseExecute(db, sqlBuy)) {
    Print(GetLastError());
    Print(sqlBuy);
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  const string sqlSell = StringFormat(sqlUpdatePauseSell, BoolToString(sell));
  Print("Executing SQL for pauseSell: ", sqlSell);
  if (!DatabaseExecute(db, sqlSell)) {
    Print(GetLastError());
    Print(sqlSell);
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  DatabaseTransactionCommit(db);
  DatabaseClose(db);
  Print("Successfully updated pauseBuy and pauseSell in the database");
  return true;
}

//+------------------------------------------------------------------+
//| Update Config Pause New Grid                                     |
//+------------------------------------------------------------------+
bool CConfig::updateConfigPauseNewGrid(bool newGrid) {
  const int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READWRITE | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    return false;
  }

  DatabaseTransactionBegin(db);
  const string sql = StringFormat(sqlUpdatePauseNewGrid, BoolToString(newGrid));
  Print("Executing SQL for pauseNewGrid: ", sql);
  if (!DatabaseExecute(db, sql)) {
    Print(GetLastError());
    Print(sql);
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  DatabaseTransactionCommit(db);
  DatabaseClose(db);
  Print("Successfully updated pauseNewGrid in the database");
  return true;
}

//+------------------------------------------------------------------+
//| Get Update Signal                                                |
//+------------------------------------------------------------------+
bool CConfig::getUpdateSignal(int db) {
  return executeSignalQuery(db, sqlGetUpdateSignal);
}

//+------------------------------------------------------------------+
//| Get Command Signal                                               |
//+------------------------------------------------------------------+
bool CConfig::getCommandSignal(int db) {
  return executeSignalQuery(db, sqlGetCommandSignal);
}

//+------------------------------------------------------------------+
//| Execute Signal Query                                             |
//+------------------------------------------------------------------+
bool CConfig::executeSignalQuery(int db, const string &sqlQuery) {
  const int request = DatabasePrepare(db, sqlQuery);
  if (request == INVALID_HANDLE) {
    Print("DB: prepare failed with code ", GetLastError());
    DatabaseFinalize(request);
    return false;
  }

  struct ResultValue {
    string value;
  };

  ResultValue resultValue;
  bool signal = false;
  while (DatabaseReadBind(request, resultValue)) {
    if (resultValue.value == "1") {
      signal = true;
      break;
    }
  }

  DatabaseFinalize(request);
  return signal;
}

//+------------------------------------------------------------------+
//| Read Config from Database                                        |
//+------------------------------------------------------------------+
bool CConfig::readConfig(int db) {
  const int request = DatabasePrepare(db, sqlGetConfig);
  if (request == INVALID_HANDLE) {
    Print("DB: prepare failed with code ", GetLastError());
    DatabaseFinalize(request);
    return false;
  }

  ConfigDataValue configDataValue;
  ArrayRemove(currentConfig, 0, WHOLE_ARRAY);
  for (int i = 0; DatabaseReadBind(request, configDataValue); i++) {
    ArrayResize(currentConfig, i + 1, i + 2);
    currentConfig[i] = configDataValue;
  }
  DatabaseFinalize(request);
  return true;
}

//+------------------------------------------------------------------+
//| Apply Config                                                     |
//+------------------------------------------------------------------+
void CConfig::applyConfig() {
  for (int i = 0; i < ArraySize(currentConfig); i++) {
    const string key = currentConfig[i].key;
    const string value = currentConfig[i].value;
    // A. Strategy
    if (key == "orderDirection") orderDirection = StringToEnumOrderDirection(value);
    // - First Grid
    if (key == "filterMacdFirst") filterMacdFirst = StringToBool(value);
    if (key == "filterZigzagRangeFirst") filterZigzagRangeFirst = StringToBool(value);
    if (key == "filterZigzagBreakoutFirst") filterZigzagBreakoutFirst = StringToBool(value);
    if (key == "filterRsiOversoldFirst") filterRsiOversoldFirst = StringToDouble(value);
    if (key == "filterRsiOverboughtFirst") filterRsiOverboughtFirst = StringToDouble(value);
    // - Stage 1
    if (key == "timeframe") timeframe = StringToEnumTimeframes(value);
    if (key == "useEmaFilter1") useEmaFilter1 = StringToBool(value);
    if (key == "useHiLoFilter1") useHiLoFilter1 = StringToBool(value);
    if (key == "filterRsiBuy1") filterRsiBuy1 = StringToDouble(value);
    if (key == "filterRsiSell1") filterRsiSell1 = StringToDouble(value);
    if (key == "filterMacd1") filterMacd1 = (int)StringToInteger(value);
    if (key == "useZigzagRangeFilter1") useZigzagRangeFilter1 = StringToBool(value);
    // - Stage 2
    if (key == "stageGrid2") stageGrid2 = (int)StringToInteger(value);
    if (key == "timeframe2") timeframe2 = StringToEnumTimeframes(value);
    if (key == "useEmaFilter2") useEmaFilter2 = StringToBool(value);
    if (key == "useHiLoFilter2") useHiLoFilter2 = StringToBool(value);
    if (key == "filterRsiBuy2") filterRsiBuy2 = StringToDouble(value);
    if (key == "filterRsiSell2") filterRsiSell2 = StringToDouble(value);
    if (key == "filterMacd2") filterMacd2 = (int)StringToInteger(value);
    if (key == "useZigzagRangeFilter2") useZigzagRangeFilter2 = StringToBool(value);
    // - Stage 3
    if (key == "stageGrid3") stageGrid3 = (int)StringToInteger(value);
    if (key == "timeframe3") timeframe3 = StringToEnumTimeframes(value);
    if (key == "useEmaFilter3") useEmaFilter3 = StringToBool(value);
    if (key == "useHiLoFilter3") useHiLoFilter3 = StringToBool(value);
    if (key == "filterRsiBuy3") filterRsiBuy3 = StringToDouble(value);
    if (key == "filterRsiSell3") filterRsiSell3 = StringToDouble(value);
    if (key == "filterMacd3") filterMacd3 = (int)StringToInteger(value);
    if (key == "useZigzagRangeFilter3") useZigzagRangeFilter3 = StringToBool(value);
    // - EMA Direction for Filter Stage
    if (key == "emaDirectionPeriodFilter") emaDirectionPeriodFilter = StringToEnumTimeframes(value);
    if (key == "emaDirectionLengthFilter") emaDirectionLengthFilter = (int)StringToInteger(value);
    if (key == "emaDirectionAppliedPriceFilter") emaDirectionAppliedPriceFilter = StringToEnumAppliedPrice(value);
    if (key == "emaDirectionInverseFilter") emaDirectionInverseFilter = StringToBool(value);
    // - HiLo for Filter Stage
    if (key == "hiLoPeriodFilter") hiLoPeriodFilter = StringToEnumTimeframes(value);
    if (key == "hiLoLengthFilter") hiLoLengthFilter = (int)StringToInteger(value);
    if (key == "hiLoInverseFilter") hiLoInverseFilter = StringToBool(value);
    // - RSI for Filter First Grid
    if (key == "rsiPeriodFirstGridFilter") rsiPeriodFirstGridFilter = StringToEnumTimeframes(value);
    if (key == "rsiLengthFirstGridFilter") rsiLengthFirstGridFilter = (int)StringToInteger(value);
    if (key == "rsiAppliedPriceFirstGridFilter") rsiAppliedPriceFirstGridFilter = StringToEnumAppliedPrice(value);
    if (key == "rsiInverseFirstGridFilter") rsiInverseFirstGridFilter = StringToBool(value);
    if (key == "rsiInsideRangeFirstGridFilter") rsiInsideRangeFirstGridFilter = StringToBool(value);
    // - RSI for Filter Stage
    if (key == "rsiPeriodFilter") rsiPeriodFilter = StringToEnumTimeframes(value);
    if (key == "rsiLengthFilter") rsiLengthFilter = (int)StringToInteger(value);
    if (key == "rsiAppliedPriceFilter") rsiAppliedPriceFilter = StringToEnumAppliedPrice(value);
    if (key == "rsiInverseFilter") rsiInverseFilter = StringToBool(value);
    // - MACD Momentum for Filter Stage
    if (key == "macdPeriodFilter") macdPeriodFilter = StringToEnumTimeframes(value);
    if (key == "macdFastPeriodFilter") macdFastPeriodFilter = (int)StringToInteger(value);
    if (key == "macdSlowPeriodFilter") macdSlowPeriodFilter = (int)StringToInteger(value);
    if (key == "macdSignalPeriodFilter") macdSignalPeriodFilter = (int)StringToInteger(value);
    if (key == "macdAppliedPriceFilter") macdAppliedPriceFilter = StringToEnumAppliedPrice(value);
    // - Zigzag Range for First Grid
    if (key == "zigzagPeriodFilter") zigzagPeriodFilter = StringToEnumTimeframes(value);
    if (key == "zigzagDepthFilter") zigzagDepthFilter = (int)StringToInteger(value);
    if (key == "zigzagDeviationFilter") zigzagDeviationFilter = (int)StringToInteger(value);
    if (key == "zigzagBackstepFilter") zigzagBackstepFilter = (int)StringToInteger(value);
    if (key == "zigzagPivotNo") zigzagPivotNo = (int)StringToInteger(value);
    if (key == "zigzagMinRangeFilter") zigzagMinRangeFilter = StringToDouble(value);
    if (key == "zigzagMaxRangeFilter") zigzagMaxRangeFilter = StringToDouble(value);
    if (key == "zigzagRangeInverseFilter") zigzagRangeInverseFilter = StringToBool(value);

    // B. Volume
    if (key == "baseVolume") baseVolume = StringToDouble(value);
    if (key == "multiplierGeometric") multiplierGeometric = StringToDouble(value);

    // C. Take Profit / Stop Loss
    // - Take Profit
    if (key == "tpByPointBuy") tpByPointBuy = (int)StringToInteger(value);
    if (key == "tpByPointSell") tpByPointSell = (int)StringToInteger(value);
    if (key == "multiplierTpByPointBuy") multiplierTpByPointBuy = StringToDouble(value);
    if (key == "multiplierTpByPointSell") multiplierTpByPointSell = StringToDouble(value);
    if (key == "dailyTargetPercentage") dailyTargetPercentage = StringToDouble(value);
    // - Stop Loss
    if (key == "slByPercentage") slByPercentage = StringToDouble(value);
    if (key == "maxHoldingMinutes") maxHoldingMinutes = (int)StringToInteger(value);
    if (key == "stopTradingAfterSlUntilNextDay") stopTradingAfterSlUntilNextDay = StringToBool(value);
    // - Trailing
    if (key == "startTrailingPoint") startTrailingPoint = (int)StringToInteger(value);
    if (key == "intervalTimeTrailing") intervalTimeTrailing = (int)StringToInteger(value);
    if (key == "intervalStepTrailingPoint") intervalStepTrailingPoint = (int)StringToInteger(value);
    if (key == "trailingStopLossPoint") trailingStopLossPoint = (int)StringToInteger(value);

    // D. Deviation Grid Step
    if (key == "baseStepPoint") baseStepPoint = StringToDouble(value);
    if (key == "multiplierStep") multiplierStep = StringToDouble(value);

    // E. Condition to Stop New Order
    if (key == "maxGridBuy") maxGridBuy = (int)StringToInteger(value);
    if (key == "maxGridSell") maxGridSell = (int)StringToInteger(value);
    if (key == "slippage") slippage = (int)StringToInteger(value);

    // F. Booster
    // - RSI for Booster
    if (key == "rsiPeriodBoost") rsiPeriodBoost = StringToEnumTimeframes(value);
    if (key == "rsiLengthBoost") rsiLengthBoost = (int)StringToInteger(value);
    if (key == "rsiAppliedPriceBoost") rsiAppliedPriceBoost = StringToEnumAppliedPrice(value);
    // - Condition to Boost Position Buy when RSI reached
    if (key == "timerOpenBuy") timerOpenBuy = (int)StringToInteger(value);
    if (key == "minGridBoostBuy") minGridBoostBuy = (int)StringToInteger(value);
    if (key == "maxGridBoostBuy") maxGridBoostBuy = (int)StringToInteger(value);
    if (key == "rsiOversold") rsiOversold = StringToDouble(value);
    // - Condition to Boost Position Sell when RSI reached
    if (key == "timerOpenSell") timerOpenSell = (int)StringToInteger(value);
    if (key == "minGridBoostSell") minGridBoostSell = (int)StringToInteger(value);
    if (key == "maxGridBoostSell") maxGridBoostSell = (int)StringToInteger(value);
    if (key == "rsiOverbought") rsiOverbought = StringToDouble(value);

    // G. Trading Hours
    if (key == "useTradingHours") useTradingHours = StringToBool(value);
    if (key == "monHours") monHours = value;
    if (key == "tueHours") tueHours = value;
    if (key == "wedHours") wedHours = value;
    if (key == "thuHours") thuHours = value;
    if (key == "friHours") friHours = value;
    if (key == "satHours") satHours = value;
    if (key == "sunHours") sunHours = value;

    // H. Settings
    // - EA
    if (key == "comment") comment = value;

    // Trading State
    if (key == "pauseBuy") pauseBuy = StringToBool(value);
    if (key == "pauseSell") pauseSell = StringToBool(value);
    if (key == "pauseNewGrid") pauseNewGrid = StringToBool(value);
    if (key == "commandUpdateConfig") commandUpdateConfig = StringToBool(value);
  }
}

//+------------------------------------------------------------------+
//| Apply Config                                                     |
//+------------------------------------------------------------------+
void CConfig::applyCommand() {
  for (int i = 0; i < ArraySize(currentConfig); i++) {
    const string key = currentConfig[i].key;
    const string value = currentConfig[i].value;
    if (key == "commandAddBuy") commandAddBuy = (int)StringToInteger(value);
    if (key == "commandAddSell") commandAddSell = (int)StringToInteger(value);
    if (key == "commandCloseBuy") commandCloseBuy = StringToBool(value);
    if (key == "commandCloseSell") commandCloseSell = StringToBool(value);
    if (key == "commandCloseAll") commandCloseAll = StringToBool(value);
    if (key == "commandPauseBuy") commandPauseBuy = StringToBool(value);
    if (key == "commandPauseSell") commandPauseSell = StringToBool(value);
    if (key == "commandPauseAll") commandPauseAll = StringToBool(value);
    if (key == "commandResumeBuy") commandResumeBuy = StringToBool(value);
    if (key == "commandResumeSell") commandResumeSell = StringToBool(value);
    if (key == "commandResumeAll") commandResumeAll = StringToBool(value);
    if (key == "commandPreventNewGrid") commandPreventNewGrid = StringToBool(value);
    if (key == "commandAllowNewGrid") commandAllowNewGrid = StringToBool(value);
    if (key == "commandUpdateCommand") commandUpdateCommand = StringToBool(value);
  }
}

//+------------------------------------------------------------------+
//| Set Config already Applied                                       |
//+------------------------------------------------------------------+
bool CConfig::setConfigApplied(int db) {
  DatabaseTransactionBegin(db);

  Print("Executing SQL for config applied: ", sqlUpdateConfigApplied);
  if (!DatabaseExecute(db, sqlUpdateConfigApplied)) {
    Print(GetLastError());
    Print(sqlUpdateConfigApplied);
    DatabaseTransactionRollback(db);
    return false;
  }

  DatabaseTransactionCommit(db);
  Print("Successfully updated commandUpdateConfig");
  return true;
}

//+------------------------------------------------------------------+
//| Set Command already Applied                                      |
//+------------------------------------------------------------------+
bool CConfig::setCommandApplied() {
  const int db = DatabaseOpen(databaseFile, DATABASE_OPEN_READWRITE | DATABASE_OPEN_COMMON);
  if (db == INVALID_HANDLE) {
    Print("DB: ", databaseFile, " open failed with code ", GetLastError());
    DatabaseClose(db);
    return false;
  }

  DatabaseTransactionBegin(db);

  Print("Executing SQL for reset commands: ", sqlResetCommand);
  if (!DatabaseExecute(db, sqlResetCommand)) {
    Print(GetLastError());
    Print(sqlResetCommand);
    Print("Error Reset Command");
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  Print("Executing SQL for reset command applied: ", sqlUpdateCommandApplied);
  if (!DatabaseExecute(db, sqlUpdateCommandApplied)) {
    Print(GetLastError());
    Print(sqlUpdateCommandApplied);
    Print("Error Set Update Signal");
    DatabaseTransactionRollback(db);
    DatabaseClose(db);
    return false;
  }

  DatabaseTransactionCommit(db);
  DatabaseClose(db);
  Print("Successfully apply command");
  return true;
}

//+------------------------------------------------------------------+
//| Replace Special Characters and Format to CapitalCamelCase        |
//+------------------------------------------------------------------+
void CConfig::formatAccountName() {
  // Replace special characters with spaces
  string specialCharacters = "`-=~!@#$%^&*()_+[]{}\\|;':\",./<>?";
  for (int i = 0; i < StringLen(specialCharacters); i++) {
    StringReplace(accountName, StringSubstr(specialCharacters, i, 1), " ");
  }

  // Remove extra spaces
  while (StringFind(accountName, "  ") != -1) {
    StringReplace(accountName, "  ", " ");
  }

  // Trim leading and trailing spaces
  StringTrimRight(accountName);
  StringTrimLeft(accountName);

  string sep = " ";                           // A separator as a character
  ushort u_sep = StringGetCharacter(sep, 0);  // The code of the separator character
  string words[];                             // An array to get strings

  // Split the string into substrings
  int wordCount = StringSplit(accountName, u_sep, words);

  // Check if the string is empty
  if (wordCount == 0) {
    accountName = "AccountName";
    return;
  }

  // Capitalize the first letter of each word and concatenate them without spaces
  accountName = "";
  for (int i = 0; i < wordCount; i++) {
    string word = words[i];
    if (StringLen(word) == 0) continue;
    string firstLetter = StringSubstr(words[i], 0, 1);
    StringToUpper(firstLetter);
    string restOfWord = StringLen(words[i]) > 1 ? StringSubstr(words[i], 1, StringLen(words[i]) - 1) : "";
    string newWord = firstLetter + restOfWord;
    accountName += newWord;
  }
}

//+------------------------------------------------------------------+
//| Initialize Migration Default Values                              |
//+------------------------------------------------------------------+
bool CConfig::initMigrationDefaults() {
  double balance = AccountInfoDouble(ACCOUNT_BALANCE);

  // A. Strategy
  configOrderDirection = EnumOrderDirectionToString(DIRECTION_BUY_ONLY);
  // - First Grid Filter
  configFilterMacdFirst = BoolToString(false);
  configFilterZigzagRangeFirst = BoolToString(false);
  configFilterZigzagBreakoutFirst = BoolToString(false);
  configFilterRsiOversoldFirst = "0";
  configFilterRsiOverboughtFirst = "100";
  // - Stage 1
  configTimeframe = EnumTimeFramesToString(PERIOD_M1);
  configUseEmaFilter1 = BoolToString(false);
  configUseHiLoFilter1 = BoolToString(false);
  configFilterRsiBuy1 = "0";
  configFilterRsiSell1 = "0";
  configFilterMacd1 = "0";
  configUseZigzagRangeFilter1 = BoolToString(false);
  // - Stage 2
  configStageGrid2 = "0";
  configTimeframe2 = EnumTimeFramesToString(PERIOD_M5);
  configUseEmaFilter2 = BoolToString(false);
  configUseHiLoFilter2 = BoolToString(false);
  configFilterRsiBuy2 = "0";
  configFilterRsiSell2 = "0";
  configFilterMacd2 = "0";
  configUseZigzagRangeFilter2 = BoolToString(false);
  // - Stage 3
  configStageGrid3 = "0";
  configTimeframe3 = EnumTimeFramesToString(PERIOD_M15);
  configUseEmaFilter3 = BoolToString(false);
  configUseHiLoFilter3 = BoolToString(false);
  configFilterRsiBuy3 = "0";
  configFilterRsiSell3 = "0";
  configFilterMacd3 = "0";
  configUseZigzagRangeFilter3 = BoolToString(false);
  // - EMA Direction for Filter Stage
  configEmaDirectionPeriodFilter = EnumTimeFramesToString(PERIOD_M15);
  configEmaDirectionLengthFilter = "100";
  configEmaDirectionAppliedPriceFilter = EnumAppliedPriceToString(PRICE_OPEN);
  configEmaDirectionInverseFilter = BoolToString(true);
  // - HiLo for Filter Stage
  configHiLoPeriodFilter = EnumTimeFramesToString(PERIOD_M3);
  configHiLoLengthFilter = "3";
  configHiLoInverseFilter = BoolToString(true);
  // - RSI for Filter First Grid
  configRsiPeriodFirstGridFilter = EnumTimeFramesToString(PERIOD_H1);
  configRsiLengthFirstGridFilter = "14";
  configRsiAppliedPriceFirstGridFilter = EnumAppliedPriceToString(PRICE_CLOSE);
  configRsiInverseFirstGridFilter = BoolToString(false);
  configRsiInsideRangeFirstGridFilter = BoolToString(false);
  // - RSI for Filter Stage
  configRsiPeriodFilter = EnumTimeFramesToString(PERIOD_H1);
  configRsiLengthFilter = "7";
  configRsiAppliedPriceFilter = EnumAppliedPriceToString(PRICE_CLOSE);
  configRsiInverseFilter = BoolToString(false);
  // - MACD Momentum for Filter Stage
  configMacdPeriodFilter = EnumTimeFramesToString(PERIOD_H1);
  configMacdFastPeriodFilter = "12";
  configMacdSlowPeriodFilter = "26";
  configMacdSignalPeriodFilter = "9";
  configMacdAppliedPriceFilter = EnumAppliedPriceToString(PRICE_CLOSE);
  // - Zigzag Range for Filter Stage
  configZigzagPeriodFilter = EnumTimeFramesToString(PERIOD_H1);
  configZigzagDepthFilter = "12";
  configZigzagDeviationFilter = "5";
  configZigzagBackstepFilter = "3";
  configZigzagPivotNo = "3";
  configZigzagMinRangeFilter = "10";
  configZigzagMaxRangeFilter = "90";
  configZigzagRangeInverseFilter = BoolToString(false);

  // B. Volume
  configBaseVolume = "0.01";
  configMultiplierGeometric = "1";

  // C. Take Profit / Stop Loss
  // - Take Profit
  configTpByPointBuy = "0";
  configTpByPointSell = "0";
  configMultiplierTpByPointBuy = "1.0";
  configMultiplierTpByPointSell = "1.0";
  configDailyTargetPercentage = "0";
  // - Stop Loss
  configSlByPercentage = "0";
  configMaxHoldingMinutes = "0";
  configStopTradingAfterSlUntilNextDay = BoolToString(false);
  // - Trailing
  configStartTrailingPoint = "0";
  configIntervalTimeTrailing = "0";
  configIntervalStepTrailingPoint = "0";
  configTrailingStopLossPoint = "0";

  // D. Deviation Grid Step
  configBaseStepPoint = "0.0";
  configMultiplierStep = "1.0";

  // E. Condition to Stop New Order
  configMaxGridBuy = "0";
  configMaxGridSell = "0";
  configSlippage = "100";

  // F. Booster
  // - RSI for Booster
  configRsiPeriodBoost = EnumTimeFramesToString(PERIOD_M15);
  configRsiLengthBoost = "7";
  configRsiAppliedPriceBoost = EnumAppliedPriceToString(PRICE_CLOSE);

  // - Condition to Boost Position Buy when RSI reached
  configTimerOpenBuy = "0";
  configMinGridBoostBuy = "0";
  configMaxGridBoostBuy = "0";
  configRsiOversold = "0";
  // - Condition to Boost Position Sell when RSI reached
  configTimerOpenSell = "0";
  configMinGridBoostSell = "0";
  configMaxGridBoostSell = "0";
  configRsiOverbought = "0.0";

  // G. Trading Hours
  configUseTradingHours = BoolToString(false);
  configMonHours = "00:00-23:59";
  configTueHours = "00:00-23:59";
  configWedHours = "00:00-23:59";
  configThuHours = "00:00-23:59";
  configFriHours = "";
  configSatHours = "";
  configSunHours = "";

  // H. Settings
  // - EA
  configComment = "Please Check Symbol";

  if (rootSymbol == "BTCUSD") {
    configOrderDirection = EnumOrderDirectionToString(DIRECTION_BUY_ONLY);
    configSlippage = "100";
    configComment = rootSymbol;

    if (magicNumber == 8 || magicNumber == 88 || magicNumber == 888) {
      int noOfPair = 2;  // BTC and XAU
      double allocatedBalancePerPair = balance / noOfPair;
      double baseLot = 0.15;
      double baseBalance = 300000;
      double lot = NormalizeDouble((allocatedBalancePerPair / baseBalance) * baseLot, 2);
      configBaseVolume = DoubleToString(lot, 2);
      configMultiplierGeometric = "1.2";
      configTpByPointBuy = "12500";
      configMultiplierTpByPointBuy = "1.1";
      configBaseStepPoint = "1000";
      configMultiplierStep = "1.1";
      configMaxGridBuy = "16";
      configStageGrid2 = "10";
      configStageGrid3 = "15";
      configUseEmaFilter1 = BoolToString(true);
      configUseHiLoFilter1 = BoolToString(true);
      configRsiPeriodFilter = EnumTimeFramesToString(PERIOD_M6);
      configRsiLengthFilter = "5";
      configRsiAppliedPriceFilter = EnumAppliedPriceToString(PRICE_OPEN);
      configFilterRsiBuy1 = "15";
      configFilterRsiBuy2 = "30";
      configFilterRsiBuy3 = "20";
      configFilterRsiSell1 = "85";
      configFilterRsiSell2 = "70";
      configFilterRsiSell3 = "80";
      configFilterMacd1 = "0";
      configFilterMacd2 = "3";
      configFilterMacd3 = "3";
      configUseTradingHours = BoolToString(true);
    }
    if (magicNumber == 1 || magicNumber == 11 || magicNumber == 111) {
      int noOfPair = 3;  // BTC, XAU and EUR
      double allocatedBalancePerPair = balance / noOfPair;
      double baseLot = 0.01;
      double baseBalance = 200000;
      double lot = NormalizeDouble((allocatedBalancePerPair / baseBalance) * baseLot, 2);
      configBaseVolume = DoubleToString(lot, 2);
      configMultiplierGeometric = "1.05";
      configTpByPointBuy = "10000";
      configMultiplierTpByPointBuy = "1.01";
      configBaseStepPoint = "1000";
      configMultiplierStep = "1";
      configMaxGridBuy = "80";
      configStageGrid2 = "60";
      configStageGrid3 = "80";
      configFilterMacd2 = "2";
      configFilterMacd3 = "3";
      configTimerOpenBuy = "0";
      configMinGridBoostBuy = "60";
      configMaxGridBoostBuy = "70";
      configRsiOversold = "19";
    }
  }

  if (rootSymbol == "XAUUSD") {
    configOrderDirection = EnumOrderDirectionToString(DIRECTION_BUY_ONLY);
    configSlippage = _Digits == 2 ? "3" : "30";
    configComment = rootSymbol;

    if (magicNumber == 9 || magicNumber == 99 || magicNumber == 999) {
      int noOfPair = 2;  // BTC and XAU
      double allocatedBalancePerPair = balance / noOfPair;
      double baseLot = 0.25;
      double baseBalance = 300000;
      double lot = NormalizeDouble((allocatedBalancePerPair / baseBalance) * baseLot, 2);
      configBaseVolume = DoubleToString(lot, 2);
      configMultiplierGeometric = "1.2";
      configTpByPointBuy = _Digits == 2 ? "300" : "3000";
      configMultiplierTpByPointBuy = "1.2";
      configBaseStepPoint = _Digits == 2 ? "16" : "160";
      configMultiplierStep = "1.25";
      configMaxGridBuy = "16";
      configStageGrid2 = "10";
      configStageGrid3 = "15";
      configUseEmaFilter1 = BoolToString(true);
      configUseHiLoFilter1 = BoolToString(true);
      configRsiPeriodFilter = EnumTimeFramesToString(PERIOD_M6);
      configRsiLengthFilter = "5";
      configRsiAppliedPriceFilter = EnumAppliedPriceToString(PRICE_OPEN);
      configFilterRsiBuy1 = "15";
      configFilterRsiBuy2 = "30";
      configFilterRsiBuy3 = "20";
      configFilterRsiSell1 = "85";
      configFilterRsiSell2 = "70";
      configFilterRsiSell3 = "80";
      configFilterMacd1 = "0";
      configFilterMacd2 = "3";
      configFilterMacd3 = "3";
      configUseTradingHours = BoolToString(true);
    }
    if (magicNumber == 2 || magicNumber == 22 || magicNumber == 222) {
      int noOfPair = 3;  // BTC, XAU and EUR
      double allocatedBalancePerPair = balance / noOfPair;
      double baseLot = 0.01;
      double baseBalance = 200000;
      double lot = NormalizeDouble((allocatedBalancePerPair / baseBalance) * baseLot, 2);
      configBaseVolume = DoubleToString(lot, 2);
      configMultiplierGeometric = "1.04";
      configTpByPointBuy = _Digits == 2 ? "90" : "900";
      configMultiplierTpByPointBuy = "1.01";
      configBaseStepPoint = _Digits == 2 ? "8" : "75";
      configMultiplierStep = "1";
      configMaxGridBuy = "80";
      configStageGrid2 = "0";
      configStageGrid3 = "80";
      configFilterMacd2 = "2";
      configFilterMacd3 = "3";
      configTimerOpenBuy = "21";
      configMinGridBoostBuy = "60";
      configMaxGridBoostBuy = "80";
      configRsiOversold = "19";
    }
  }

  if (rootSymbol == "EURUSD") {
    configOrderDirection = EnumOrderDirectionToString(DIRECTION_BUY_SELL);
    configSlippage = "100";
    configComment = rootSymbol;

    if (magicNumber == 3 || magicNumber == 33 || magicNumber == 333) {
      int noOfPair = 3;  // BTC, XAU and EUR
      double allocatedBalancePerPair = balance / noOfPair;
      double baseLot = 0.01;
      double baseBalance = 200000;
      double lot = NormalizeDouble((allocatedBalancePerPair / baseBalance) * baseLot, 2);
      configBaseVolume = DoubleToString(lot, 2);
      configMultiplierGeometric = "1.055";
      configTpByPointBuy = "70";
      configTpByPointSell = "60";
      configMultiplierTpByPointBuy = "1";
      configMultiplierTpByPointSell = "1";
      configBaseStepPoint = "0";
      configMultiplierStep = "1";
      configMaxGridBuy = "125";
      configMaxGridSell = "125";
      configStageGrid2 = "100";
      configStageGrid3 = "125";
      configFilterMacd2 = "2";
      configFilterMacd3 = "3";
    }
  }

  return true;
}

//+------------------------------------------------------------------+
//| Apply Migration for Specific Version                             |
//+------------------------------------------------------------------+
bool CConfig::applyMigrationForVersion(int db, int version) {
  ConfigDataStructure configArray[];

  switch (version) {
    case 1:
      return config1(db);
      break;

    case 2:
      return config2(db);
      break;

    case 3:
      return config3(db);
      break;

    case 4:
      return config4(db);
      break;

    case 5:
      return config5(db);
      break;

    case 6:
      return config6(db);
      break;

    case 7:
      return config7(db);
      break;
    case 8:
      return config8(db);
      break;
    case 9:
      return config9(db);
      break;
    case 10:
      return config10(db);
      break;

    default:
      Print("Unknown migration version: ", version);
      return false;
  }

  return insertConfigArray(db, configArray);
}

bool CConfig::config1(int db) {
  ConfigDataStructure configArray[];

  // Account
  addConfigItem(configArray, 101, "broker", "Broker", broker, 10, "Account");
  addConfigItem(configArray, 102, "accountId", "Account ID", IntegerToString(accountId), 10, "Account");
  addConfigItem(configArray, 103, "accountName", "Account Name", accountName, 10, "Account");
  addConfigItem(configArray, 104, "server", "Server", server, 10, "Account");
  addConfigItem(configArray, 105, "pair", "Pair", symbol, 10, "Account");
  addConfigItem(configArray, 106, "magicNumber", "Magic Number", IntegerToString(magicNumber), 10, "Account");

  // Database
  addConfigItem(configArray, 111, "tradingDirectory", "Trading Directory", tradingDirectory, 11, "Database");
  addConfigItem(configArray, 112, "configDirectory", "Config Directory", configDirectory, 11, "Database");
  addConfigItem(configArray, 113, "accountDirectory", "Account Directory", accountDirectory, 11, "Database");
  addConfigItem(configArray, 114, "databaseFile", "Database File", databaseFile, 11, "Database");
  addConfigItem(configArray, 115, "tableConfig", "Config Table", tableConfig, 11, "Database");

  // A. Strategy
  addConfigItem(configArray, 201, "orderDirection", "Order Direction", configOrderDirection, 20, "Strategy");
  addConfigItem(configArray, 202, "timeframe", "Timeframe Period for Stage 1", configTimeframe, 20, "Strategy");

  // B. Volume
  addConfigItem(configArray, 301, "baseVolume", "Fixed Base Volume (a1), set 0 to use dynamic base volume", configBaseVolume, 30, "Volume");
  addConfigItem(configArray, 302, "multiplierGeometric", "Geometric: Volume Scale Multiplier (r = ratio), an = a1*r^(n-1)", configMultiplierGeometric, 30, "Volume");

  // C. Take Profit / Stop Loss
  // - Take Profit
  addConfigItem(configArray, 401, "tpByPointBuy", "Buy Take Profit by Point (Point), 0 to disable", configTpByPointBuy, 40, "Take Profit");
  addConfigItem(configArray, 402, "tpByPointSell", "Sell Take Profit by Point (Point), 0 to disable", configTpByPointSell, 40, "Take Profit");
  addConfigItem(configArray, 403, "multiplierTpByPointBuy", "Buy Take Profit Scale Multiplier (m), an = a1*m^(n-1), 1 for fixed take profit", configMultiplierTpByPointBuy, 40, "Take Profit");
  addConfigItem(configArray, 404, "multiplierTpByPointSell", "Sell Take Profit Scale Multiplier (m), an = a1*m^(n-1), 1 for fixed take profit", configMultiplierTpByPointSell, 40, "Take Profit");

  // D. Deviation Grid Step
  addConfigItem(configArray, 501, "baseStepPoint", "Price Deviation", configBaseStepPoint, 50, "Deviation Grid Step");
  addConfigItem(configArray, 502, "multiplierStep", "Grid Step Scale Multiplier", configMultiplierStep, 50, "Deviation Grid Step");

  // E. Condition to Stop New Order
  addConfigItem(configArray, 503, "maxGridBuy", "Maximum Grid Buy", configMaxGridBuy, 50, "Condition to Stop New Order");
  addConfigItem(configArray, 504, "maxGridSell", "Maximum Grid Sell", configMaxGridSell, 50, "Condition to Stop New Order");
  addConfigItem(configArray, 505, "slippage", "Slippage (Point)", configSlippage, 50, "Condition to Stop New Order");

  // F. Booster
  // - RSI for Booster
  addConfigItem(configArray, 601, "rsiPeriodBoost", "RSI Period for booster", configRsiPeriodBoost, 60, "Booster");
  addConfigItem(configArray, 602, "rsiLengthBoost", "RSI Length for booster", configRsiLengthBoost, 60, "Booster");
  addConfigItem(configArray, 603, "rsiAppliedPriceBoost", "RSI Applied Price for booster", configRsiAppliedPriceBoost, 60, "Booster");

  // F. Booster
  // - Condition to Boost Position Buy when RSI reached
  addConfigItem(configArray, 611, "timerOpenBuy", "Open new buy position in timeframe every n seconds, 0 to disable", configTimerOpenBuy, 61, "Booster - Buy");
  addConfigItem(configArray, 612, "minGridBoostBuy", "No of minimum grid to activate boost, 0 to disable", configMinGridBoostBuy, 61, "Booster - Buy");
  addConfigItem(configArray, 613, "maxGridBoostBuy", "No of maximum grid adding boost, 0 to disable", configMaxGridBoostBuy, 61, "Booster - Buy");
  addConfigItem(configArray, 614, "rsiOversold", "RSI Oversold Threshold", configRsiOversold, 61, "Booster - Buy");

  // - Condition to Boost Position Sell when RSI reached
  addConfigItem(configArray, 621, "timerOpenSell", "Open new sell position in timeframe every n seconds, 0 to disable", configTimerOpenSell, 62, "Booster - Sell");
  addConfigItem(configArray, 622, "minGridBoostSell", "No of minimum grid to activate boost, 0 to disable", configMinGridBoostSell, 62, "Booster - Sell");
  addConfigItem(configArray, 623, "maxGridBoostSell", "No of maximum grid adding boost, 0 to disable", configMaxGridBoostSell, 62, "Booster - Sell");
  addConfigItem(configArray, 624, "rsiOverbought", "RSI Overbought Threshold", configRsiOverbought, 62, "Booster - Sell");

  // H. Settings
  addConfigItem(configArray, 702, "comment", "COMMENT", configComment, 70, "Settings");

  // Trading State
  addConfigItem(configArray, 801, "pauseBuy", "Pause Buy", BoolToString(true), 80, "Trading State");
  addConfigItem(configArray, 802, "pauseSell", "Pause Sell", BoolToString(true), 80, "Trading State");
  addConfigItem(configArray, 803, "pauseNewGrid", "Prevent New Grid", BoolToString(false), 80, "Trading State");

  // Command
  addConfigItem(configArray, 901, "commandAddBuy", "Add Buy", "0", 90, "Command");
  addConfigItem(configArray, 902, "commandAddSell", "Add Sell", "0", 90, "Command");

  addConfigItem(configArray, 911, "commandCloseBuy", "Close Buy", "0", 90, "Command");
  addConfigItem(configArray, 912, "commandCloseSell", "Close Sell", "0", 90, "Command");
  addConfigItem(configArray, 913, "commandCloseAll", "Close All", "0", 90, "Command");

  addConfigItem(configArray, 921, "commandPauseBuy", "Pause Buy", "0", 90, "Command");
  addConfigItem(configArray, 922, "commandPauseSell", "Pause Sell", "0", 90, "Command");
  addConfigItem(configArray, 923, "commandPauseAll", "Pause All", "0", 90, "Command");

  addConfigItem(configArray, 931, "commandResumeBuy", "Resume Buy", "0", 90, "Command");
  addConfigItem(configArray, 932, "commandResumeSell", "Resume Sell", "0", 90, "Command");
  addConfigItem(configArray, 933, "commandResumeAll", "Resume All", "0", 90, "Command");

  addConfigItem(configArray, 941, "commandPreventNewGrid", "Prevent New Grid After TP", "0", 90, "Command");
  addConfigItem(configArray, 942, "commandAllowNewGrid", "Allow New Grid After TP", "0", 90, "Command");

  addConfigItem(configArray, 991, "commandUpdateCommand", "Signal Command", BoolToString(false), 99, "Command - Signal");
  addConfigItem(configArray, 999, "commandUpdateConfig", "Signal Config", BoolToString(false), 99, "Command - Signal");

  return insertConfigArray(db, configArray);
}

bool CConfig::config2(int db) {
  ConfigDataStructure configArray[];

  // Database
  addConfigItem(configArray, 116, "tableVersion", "Table Version", latestTableVersion, 11, "Database");

  // A. Strategy
  // - Stage 2
  addConfigItem(configArray, 203, "stageGrid2", "Grid for Stage 2, 0 to disable", configStageGrid2, 20, "Strategy");
  addConfigItem(configArray, 204, "timeframe2", "Timeframe Period for Stage 2", configTimeframe2, 20, "Strategy");
  // - Stage 3
  addConfigItem(configArray, 205, "stageGrid3", "Grid for Stage 3, 0 to disable", configStageGrid3, 20, "Strategy");
  addConfigItem(configArray, 206, "timeframe3", "Timeframe Period for Stage 3", configTimeframe3, 20, "Strategy");

  return insertConfigArray(db, configArray);
}

bool CConfig::config3(int db) {
  ConfigDataStructure configArray[];

  // A. Strategy
  // - Stage 1
  addConfigItem(configArray, 207, "filterRsiBuy1", "RSI Buy Filter Stage 1", configFilterRsiBuy1, 20, "Strategy");
  addConfigItem(configArray, 208, "filterRsiSell1", "RSI Sell Filter Stage 1", configFilterRsiSell1, 20, "Strategy");
  // - Stage 2
  addConfigItem(configArray, 209, "filterRsiBuy2", "RSI Buy Filter Stage 2", configFilterRsiBuy2, 20, "Strategy");
  addConfigItem(configArray, 210, "filterRsiSell2", "RSI Sell Filter Stage 2", configFilterRsiSell2, 20, "Strategy");
  // - Stage 3
  addConfigItem(configArray, 211, "filterRsiBuy3", "RSI Buy Filter Stage 3", configFilterRsiBuy3, 20, "Strategy");
  addConfigItem(configArray, 212, "filterRsiSell3", "RSI Sell Filter Stage 3", configFilterRsiSell3, 20, "Strategy");
  // - RSI for Filter Stage
  addConfigItem(configArray, 213, "rsiPeriodFilter", "RSI Period for Filter Stage", configRsiPeriodFilter, 20, "Strategy");
  addConfigItem(configArray, 214, "rsiLengthFilter", "RSI Length for Filter Stage", configRsiLengthFilter, 20, "Strategy");
  addConfigItem(configArray, 215, "rsiAppliedPriceFilter", "RSI Applied Price for Filter Stage", configRsiAppliedPriceFilter, 20, "Strategy");
  // - Trailing
  addConfigItem(configArray, 216, "startTrailingPoint", "Start Trailing Point", configStartTrailingPoint, 20, "Strategy");
  addConfigItem(configArray, 217, "intervalTimeTrailing", "Interval Time Trailing (seconds)", configIntervalTimeTrailing, 20, "Strategy");
  addConfigItem(configArray, 218, "intervalStepTrailingPoint", "Interval Step Trailing Point", configIntervalStepTrailingPoint, 20, "Strategy");
  addConfigItem(configArray, 219, "trailingStopLossPoint", "Trailing Stop Loss Point", configTrailingStopLossPoint, 20, "Strategy");

  return insertConfigArray(db, configArray);
}

bool CConfig::config4(int db) {
  ConfigDataStructure configArray[];

  // A. Strategy
  // - Stage 1
  addConfigItem(configArray, 220, "filterMacd1", "MACD Momentum Filter Stage 1", configFilterMacd1, 20, "Strategy");
  // - Stage 2
  addConfigItem(configArray, 221, "filterMacd2", "MACD Momentum Filter Stage 2", configFilterMacd2, 20, "Strategy");
  // - Stage 3
  addConfigItem(configArray, 222, "filterMacd3", "MACD Momentum Filter Stage 3", configFilterMacd3, 20, "Strategy");
  // - MACD Momentum for Filter Stage
  addConfigItem(configArray, 223, "macdPeriodFilter", "MACD Period for Filter Stage", configMacdPeriodFilter, 20, "Strategy");
  addConfigItem(configArray, 224, "macdFastPeriodFilter", "MACD Fast Period for Filter Stage", configMacdFastPeriodFilter, 20, "Strategy");
  addConfigItem(configArray, 225, "macdSlowPeriodFilter", "MACD Slow Period for Filter Stage", configMacdSlowPeriodFilter, 20, "Strategy");
  addConfigItem(configArray, 226, "macdSignalPeriodFilter", "MACD Signal Period for Filter Stage", configMacdSignalPeriodFilter, 20, "Strategy");
  addConfigItem(configArray, 227, "macdAppliedPriceFilter", "MACD Applied Price for Filter Stage", configMacdAppliedPriceFilter, 20, "Strategy");

  return insertConfigArray(db, configArray);
}

bool CConfig::config5(int db) {
  ConfigDataStructure configArray[];

  // A. Strategy
  addConfigItem(configArray, 228, "filterMacdFirst", "MACD Momentum Filter First", configFilterMacdFirst, 20, "Strategy");

  return insertConfigArray(db, configArray);
}

bool CConfig::config6(int db) {
  ConfigDataStructure configArray[];

  // A. Strategy
  // - Stage 1
  addConfigItem(configArray, 229, "useEmaFilter1", "EMA Filter for Stage 1", configUseEmaFilter1, 20, "Strategy");
  addConfigItem(configArray, 230, "useHiLoFilter1", "HILO Filter for Stage 1", configUseHiLoFilter1, 20, "Strategy");
  // - Stage 2
  addConfigItem(configArray, 231, "useEmaFilter2", "EMA Filter for Stage 2", configUseEmaFilter2, 20, "Strategy");
  addConfigItem(configArray, 232, "useHiLoFilter2", "HILO Filter for Stage 2", configUseHiLoFilter2, 20, "Strategy");
  // - Stage 3
  addConfigItem(configArray, 233, "useEmaFilter3", "EMA Filter for Stage 3", configUseEmaFilter3, 20, "Strategy");
  addConfigItem(configArray, 234, "useHiLoFilter3", "HILO Filter for Stage 3", configUseHiLoFilter3, 20, "Strategy");
  // - EMA Direction for Filter Stage
  addConfigItem(configArray, 235, "emaDirectionPeriodFilter", "EMA Direction Period for Filter", configEmaDirectionPeriodFilter, 20, "Strategy");
  addConfigItem(configArray, 236, "emaDirectionLengthFilter", "EMA Direction Length for Filter", configEmaDirectionLengthFilter, 20, "Strategy");
  addConfigItem(configArray, 237, "emaDirectionAppliedPriceFilter", "EMA Direction Applied Price", configEmaDirectionAppliedPriceFilter, 20, "Strategy");
  addConfigItem(configArray, 238, "emaDirectionInverseFilter", "EMA Direction inverse strategy", configEmaDirectionInverseFilter, 20, "Strategy");
  // - HiLo for Filter Stage
  addConfigItem(configArray, 239, "hiLoPeriodFilter", " EMA HiLo Period for Filter", configHiLoPeriodFilter, 20, "Strategy");
  addConfigItem(configArray, 240, "hiLoLengthFilter", "EMA HiLo Length for Filter", configHiLoLengthFilter, 20, "Strategy");
  addConfigItem(configArray, 241, "hiLoInverseFilter", "EMA HiLo Inverse strategy", configHiLoInverseFilter, 20, "Strategy");

  // C. Take Profit / Stop Loss
  // - Take Profit
  addConfigItem(configArray, 405, "dailyTargetPercentage", "Daily target percentage", configDailyTargetPercentage, 40, "Take Profit");
  // - Stop Loss
  addConfigItem(configArray, 406, "slByPercentage", "Stop Loss by Percentage Balance", configSlByPercentage, 40, "Take Profit");
  addConfigItem(configArray, 407, "stopTradingAfterSlUntilNextDay", "After Stop Loss prevent trading until next day", configStopTradingAfterSlUntilNextDay, 40, "Take Profit");

  // G. Trading Hours
  addConfigItem(configArray, 651, "useTradingHours", "Use Trading Hours Filter", configUseTradingHours, 65, "Trading Hours");
  addConfigItem(configArray, 652, "monHours", "Monday", configMonHours, 65, "Trading Hours");
  addConfigItem(configArray, 653, "tueHours", "Tuesday", configTueHours, 65, "Trading Hours");
  addConfigItem(configArray, 654, "wedHours", "Wednesday", configWedHours, 65, "Trading Hours");
  addConfigItem(configArray, 655, "thuHours", "Thursday", configThuHours, 65, "Trading Hours");
  addConfigItem(configArray, 656, "friHours", "Friday", configFriHours, 65, "Trading Hours");
  addConfigItem(configArray, 657, "satHours", "Saturday", configSatHours, 65, "Trading Hours");
  addConfigItem(configArray, 658, "sunHours", "Sunday", configSunHours, 65, "Trading Hours");

  return insertConfigArray(db, configArray);
}

bool CConfig::config7(int db) {
  ConfigDataStructure configArray[];

  // C. Take Profit / Stop Loss
  // - Stop Loss
  addConfigItem(configArray, 408, "maxHoldingMinutes", "Maximum Holding Minutes", configMaxHoldingMinutes, 40, "Take Profit");

  return insertConfigArray(db, configArray);
}

bool CConfig::config8(int db) {
  ConfigDataStructure configArray[];

  // A. Strategy
  addConfigItem(configArray, 242, "filterZigzagRangeFirst", "Zigzag Range Filter First", configFilterZigzagRangeFirst, 20, "Strategy");
  addConfigItem(configArray, 243, "filterZigzagBreakoutFirst", "Zigzag Breakout Filter First", configFilterZigzagBreakoutFirst, 20, "Strategy");
  // - Stage 1
  addConfigItem(configArray, 244, "useZigzagRangeFilter1", "Zigzag Range Filter for Stage 1", configUseZigzagRangeFilter1, 20, "Strategy");
  // - Stage 2
  addConfigItem(configArray, 245, "useZigzagRangeFilter2", "Zigzag Range Filter for Stage 2", configUseZigzagRangeFilter2, 20, "Strategy");
  // - Stage 3
  addConfigItem(configArray, 246, "useZigzagRangeFilter3", "Zigzag Range Filter for Stage 3", configUseZigzagRangeFilter3, 20, "Strategy");
  // RSI for Filter Stage
  addConfigItem(configArray, 247, "rsiInverseFilter", "RSI Inverse strategy", configRsiInverseFilter, 20, "Strategy");
  // - Zigzag Range for Filter Stage
  addConfigItem(configArray, 248, "zigzagPeriodFilter", "Zigzag Period for Filter Stage", configZigzagPeriodFilter, 20, "Strategy");
  addConfigItem(configArray, 249, "zigzagDepthFilter", "Zigzag Depth for Filter Stage", configZigzagDepthFilter, 20, "Strategy");
  addConfigItem(configArray, 250, "zigzagDeviationFilter", "Zigzag Deviation for Filter Stage", configZigzagDeviationFilter, 20, "Strategy");
  addConfigItem(configArray, 251, "zigzagBackstepFilter", "Zigzag Backstep for Filter Stage", configZigzagBackstepFilter, 20, "Strategy");
  addConfigItem(configArray, 252, "zigzagMinRangeFilter", "Zigzag Minimum Range for Filter Stage", configZigzagMinRangeFilter, 20, "Strategy");
  addConfigItem(configArray, 253, "zigzagMaxRangeFilter", "Zigzag Maximum Range for Filter Stage", configZigzagMaxRangeFilter, 20, "Strategy");
  addConfigItem(configArray, 254, "zigzagRangeInverseFilter", "Zigzag Range Inverse strategy", configZigzagRangeInverseFilter, 20, "Strategy");

  return insertConfigArray(db, configArray);
}

bool CConfig::config9(int db) {
  ConfigDataStructure configArray[];

  // A. Strategy
  // - First Grid
  addConfigItem(configArray, 255, "filterRsiOversoldFirst", "RSI Oversold for First Grid", configFilterRsiOversoldFirst, 20, "Strategy");
  addConfigItem(configArray, 256, "filterRsiOverboughtFirst", "RSI Overbought for First Grid", configFilterRsiOverboughtFirst, 20, "Strategy");
  // - RSI for First Grid
  addConfigItem(configArray, 267, "rsiPeriodFirstGridFilter", "RSI Period for First Grid", configRsiPeriodFirstGridFilter, 20, "Strategy");
  addConfigItem(configArray, 268, "rsiLengthFirstGridFilter", "RSI Length for First Grid", configRsiLengthFirstGridFilter, 20, "Strategy");
  addConfigItem(configArray, 269, "rsiAppliedPriceFirstGridFilter", "RSI Applied Price for First Grid", configRsiAppliedPriceFirstGridFilter, 20, "Strategy");
  addConfigItem(configArray, 270, "rsiInverseFirstGridFilter", "RSI Inverse strategy for First Grid", configRsiInverseFirstGridFilter, 20, "Strategy");
  addConfigItem(configArray, 271, "rsiInsideRangeFirstGridFilter", "RSI Inside Range Filter for First Grid", configRsiInsideRangeFirstGridFilter, 20, "Strategy");

  return insertConfigArray(db, configArray);
}

bool CConfig::config10(int db) {
  ConfigDataStructure configArray[];

  // A. Strategy
  // - Zigzag Range for First Grid and Stage
  addConfigItem(configArray, 272, "zigzagPivotNo", "Zigzag Pivot No", configZigzagPivotNo, 20, "Strategy");

  return insertConfigArray(db, configArray);
}

//+------------------------------------------------------------------+
//| Insert Config Array into Database                                |
//+------------------------------------------------------------------+
bool CConfig::insertConfigArray(int db, ConfigDataStructure &configArray[]) {
  for (uint i = 0; i < configArray.Size(); i++) {
    string sql = StringFormat(sqlInsertConfig, configArray[i].id, configArray[i].key, configArray[i].label, configArray[i].value, configArray[i].groupId, configArray[i].groupLabel);
    if (!DatabaseExecute(db, sql)) {
      Print(GetLastError());
      Print(sql);
      return false;
    }
  }
  return true;
}

//+------------------------------------------------------------------+
//| Add Config Item to Array (JavaScript-like push behavior)        |
//+------------------------------------------------------------------+
void CConfig::addConfigItem(ConfigDataStructure &configArray[], int id, string key, string label, string value, int groupId, string groupLabel) {
  int currentSize = ArraySize(configArray);
  ArrayResize(configArray, currentSize + 1);
  configArray[currentSize] = ConfigDataStructure(id, key, label, value, groupId, groupLabel);
}