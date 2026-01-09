//+------------------------------------------------------------------+
//|                     Handle Trading Time for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5


//+------------------------------------------------------------------+
//| Tick - Daily - Today Trading Time                                |
//+------------------------------------------------------------------+
void handleTradingTime() {
  if (!useTradingHours) {
    ArrayResize(todayTradingTime, 0);
    return;
  }
  Print("New Day: Resetting daily parameters.");
  datetime currentTime = TimeTradeServer();
  Print("Today date: ", TimeToString(currentTime, TIME_DATE));
  MqlDateTime currentStruct;
  TimeToStruct(currentTime, currentStruct);
  Print("Today: ", currentStruct.year, "-", currentStruct.mon, "-", currentStruct.day, " Time: ", currentStruct.hour, ":", currentStruct.min, ":", currentStruct.sec);
  dayOfWeek = currentStruct.day_of_week;
  Print("Day of Week: ", dayOfWeek);
  switch (dayOfWeek) {
    case 0:
      Print("- Today is Sunday");
      parseStringToHour(sunHours);
      break;
    case 1:
      Print("- Today is Monday");
      parseStringToHour(monHours);
      break;
    case 2:
      Print("- Today is Tuesday");
      parseStringToHour(tueHours);
      break;
    case 3:
      Print("- Today is Wednesday");
      parseStringToHour(wedHours);
      break;
    case 4:
      Print("- Today is Thursday");
      parseStringToHour(thuHours);
      break;
    case 5:
      Print("- Today is Friday");
      parseStringToHour(friHours);
      break;
    case 6:
      Print("- Today is Saturday");
      parseStringToHour(satHours);
      break;
    default:
      ArrayResize(todayTradingTime, 0);
      break;
  }
}

//+------------------------------------------------------------------+
//| Tick - Daily - Parse Trading Time Sring                          |
//+------------------------------------------------------------------+
void parseStringToHour(string hours) {
  ArrayResize(todayTradingTime, 0);
  if (hours == "") return;

  string parts[];
  StringSplit(hours, ';', parts);

  ArrayResize(todayTradingTime, 0);
  for (int i = 0; i < ArraySize(parts); i++) {
    string timeParts[];
    StringSplit(parts[i], '-', timeParts);
    if (ArraySize(timeParts) != 2) continue;
    string startParts[];
    StringSplit(timeParts[0], ':', startParts);
    if (ArraySize(startParts) != 2) continue;
    string endParts[];
    StringSplit(timeParts[1], ':', endParts);
    if (ArraySize(endParts) != 2) continue;
    TradingTime tt;
    tt.startHour = (int)StringToInteger(startParts[0]);
    tt.startMinute = (int)StringToInteger(startParts[1]);
    tt.endHour = (int)StringToInteger(endParts[0]);
    tt.endMinute = (int)StringToInteger(endParts[1]);

    // MQL5 array handling - resize and add element
    int size = ArraySize(todayTradingTime);
    ArrayResize(todayTradingTime, size + 1);
    todayTradingTime[size] = tt;
  }
}
