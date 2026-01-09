enum ENUM_INPUT_DATA {
  INPUT_DATA_DATABASE = 0,  // Input from Database
  INPUT_DATA_MENU = 1       // Input from Menu
};

const ENUM_INPUT_DATA StringToEnumInputData(const string s) {
  if (s == "INPUT_DATA_DATABASE") return INPUT_DATA_DATABASE;
  if (s == "INPUT_DATA_MENU") return INPUT_DATA_MENU;
  return INPUT_DATA_DATABASE;
}

const string EnumInputDataToString(const ENUM_INPUT_DATA e) {
  if (e == INPUT_DATA_DATABASE) return "INPUT_DATA_DATABASE";
  if (e == INPUT_DATA_MENU) return "INPUT_DATA_MENU";
  return "INPUT_DATA_DATABASE";
}