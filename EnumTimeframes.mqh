const ENUM_TIMEFRAMES StringToEnumTimeframes(const string s) {
  if (s == "PERIOD_CURRENT") return PERIOD_CURRENT;
  if (s == "PERIOD_M1") return PERIOD_M1;
  if (s == "PERIOD_M2") return PERIOD_M2;
  if (s == "PERIOD_M3") return PERIOD_M3;
  if (s == "PERIOD_M4") return PERIOD_M4;
  if (s == "PERIOD_M5") return PERIOD_M5;
  if (s == "PERIOD_M6") return PERIOD_M6;
  if (s == "PERIOD_M10") return PERIOD_M10;
  if (s == "PERIOD_M12") return PERIOD_M12;
  if (s == "PERIOD_M15") return PERIOD_M15;
  if (s == "PERIOD_M20") return PERIOD_M20;
  if (s == "PERIOD_M30") return PERIOD_M30;
  if (s == "PERIOD_H1") return PERIOD_H1;
  if (s == "PERIOD_H2") return PERIOD_H2;
  if (s == "PERIOD_H3") return PERIOD_H3;
  if (s == "PERIOD_H4") return PERIOD_H4;
  if (s == "PERIOD_H6") return PERIOD_H6;
  if (s == "PERIOD_H8") return PERIOD_H8;
  if (s == "PERIOD_H12") return PERIOD_H12;
  if (s == "PERIOD_D1") return PERIOD_D1;
  if (s == "PERIOD_W1") return PERIOD_W1;
  if (s == "PERIOD_MN1") return PERIOD_MN1;
  return PERIOD_CURRENT;
}

const string EnumTimeFramesToString(ENUM_TIMEFRAMES e) {
  if(e == PERIOD_CURRENT) return "PERIOD_CURRENT";
  if(e == PERIOD_M1) return "PERIOD_M1";
  if(e == PERIOD_M2) return "PERIOD_M2";
  if(e == PERIOD_M3) return "PERIOD_M3";
  if(e == PERIOD_M4) return "PERIOD_M4";
  if(e == PERIOD_M5) return "PERIOD_M5";
  if(e == PERIOD_M6) return "PERIOD_M6";
  if(e == PERIOD_M10) return "PERIOD_M10";
  if(e == PERIOD_M12) return "PERIOD_M12";
  if(e == PERIOD_M15) return "PERIOD_M15";
  if(e == PERIOD_M20) return "PERIOD_M20";
  if(e == PERIOD_M30) return "PERIOD_M30";
  if(e == PERIOD_H1) return "PERIOD_H1";
  if(e == PERIOD_H2) return "PERIOD_H2";
  if(e == PERIOD_H3) return "PERIOD_H3";
  if(e == PERIOD_H4) return "PERIOD_H4";
  if(e == PERIOD_H6) return "PERIOD_H6";
  if(e == PERIOD_H8) return "PERIOD_H8";
  if(e == PERIOD_H12) return "PERIOD_H12";
  if(e == PERIOD_D1) return "PERIOD_D1";
  if(e == PERIOD_W1) return "PERIOD_W1";
  if(e == PERIOD_MN1) return "PERIOD_MN1";
  return "PERIOD_CURRENT";
}