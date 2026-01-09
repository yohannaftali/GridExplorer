//+------------------------------------------------------------------+
//|                                     SQL for Grid Martingale Lite |
//|                               Copyright 2024-2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

const string sqlDropTable = "Drop Table %s";

const string sqlCreateConfigTable =
  "CREATE TABLE IF NOT EXISTS config("
  "  id    INT  NOT NULL,"
  "  key   TEXT NOT NULL,"
  "  label TEXT NOT NULL,"
  "  value TEXT NOT NULL,"
  "  groupId INT NOT NULL,"
  "  groupLabel TEXT NOT NULL,"
  "  PRIMARY KEY(ID) "
  ")STRICT;";

const string sqlInsertConfig = 
"INSERT INTO 'config'("
"  id,"
"  key,"
"  label,"
"  value,"
"  groupId,"
"  groupLabel) "
"VALUES (%d, '%s', '%s', '%s', %d, '%s');";

const string sqlUpdateTableVersion =
"UPDATE 'config' SET value = '%s' WHERE id = 116;";

const string sqlGetConfig = "SELECT key, value FROM 'config'";
const string sqlGetConfigByKey = "SELECT value FROM 'config' WHERE key = ?";
const string sqlGetUpdateSignal = "SELECT value FROM 'config' WHERE id = 999 LIMIT 1;";
const string sqlGetCommandSignal = "SELECT value FROM 'config' WHERE id = 991 LIMIT 1;";

const string sqlUpdateConfigApplied = "UPDATE 'config' SET value = '0' WHERE id = 999;";
const string sqlUpdateCommandApplied = "UPDATE 'config' SET value = '0' WHERE id = 991;";
const string sqlResetCommand = "UPDATE 'config' SET value = '0' WHERE groupId = 90;";
const string sqlUpdatePauseBuy = "UPDATE 'config' SET value = %s WHERE id = 801;";
const string sqlUpdatePauseSell = "UPDATE 'config' SET value = %s WHERE id = 802;";
const string sqlUpdatePauseNewGrid = "UPDATE 'config' SET value = %s WHERE id = 803;";
