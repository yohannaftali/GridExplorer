const bool StringToBool(string s) {
  if(s == "true" || s == "True" || s == "1") return true;
  return false;
}

const string BoolToString(bool b) {
  if(b) return "1";
  return "0";
}

const string BoolToStringLabel(bool b) {
  if(b) return "true";
  return "false";
}