struct ConfigDataStructure {
  int id;
  string key;
  string label;
  string value;
  int groupId;
  string groupLabel;
  
  // Constructor
  ConfigDataStructure(int _id, string _key, string _label, string _value, int _groupId, string _groupLabel) {
    id = _id;
    key = _key;
    label = _label;
    value = _value;
    groupId = _groupId;
    groupLabel = _groupLabel;
  }
  
  // Default constructor
  ConfigDataStructure() {
    id = 0;
    key = "";
    label = "";
    value = "";
    groupId = 0;
    groupLabel = "";
  }
};