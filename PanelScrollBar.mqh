// Scroll
const string SCROLLBAR = "GM_SCROLLBAR";
const string SCROLLBAR_ARROW_UP = "GM_SCROLLBAR_ARROW_UP";
const string SCROLLBAR_ARROW_DOWN = "GM_SCROLLBAR_ARROW_DOWN";
const string SCROLLBAR_TRACK = "GM_SCROLLBAR_TRACK";
const string SCROLLBAR_THUMB = "GM_SCROLLBAR_THUMB";

class CPanelScrollBar {
 public:
  CPanelScrollBar();
  ~CPanelScrollBar();

  void onInit(int x, int y, int panelWidth, int panelHeight, uint paragraphHeight);
  void updateContent(uint contentHeight);
  void updateThumb();
  int onChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam);
  void enable();
  void disable();
  uint getScrollOffset();
  void showScrollBar();
  void hideScrollBar();

  uint left;
  uint right;
  uint top;
  uint bottom;

  uint width;
  uint height;

  uint scrollOffset;
  uint maxScrollOffset;
  uint availableOffset;
  bool scrollEnabled;
  bool scrollState;     // Track if scrollbar is in drag mode
  bool thumbPressed;    // Track if thumb is being pressed/dragged
  int dragStartY;       // Y position where drag started
  int dragStartOffset;  // Scroll offset when drag started

  uint totalContentHeight;
  uint availableContentHeight;
  uint lineHeight;

 private:
  uint arrowWidth;
  uint arrowHeight;
  uint arrowUpX;
  uint arrowUpY;
  uint arrowDownX;
  uint arrowDownY;

  uint trackWidth;
  uint trackHeight;
  uint trackX;
  uint trackY;

  uint thumbWidth;
  uint thumbHeight;
  uint thumbX;
  uint thumbY;
  uint thumbOffsetX;
  uint thumbOffsetY;

  uint thumbStartY;
  uint thumbMaxY;

  // Action
  int scrollUp();
  int scrollDown();
  int scrollToPosition(uint position);
  int handleScroll(const int id, const long &lparam, const double &dparam, const string &sparam);
  int handleClickArrow(const int id, const long &lparam, const double &dparam, const string &sparam);
  void handleScrollThumb(const int id, const long &lparam, const double &dparam, const string &sparam);
  int handleClickThumb(const int id, const long &lparam, const double &dparam, const string &sparam);
  int handleClickTrack(const int id, const long &lparam, const double &dparam, const string &sparam);
  int handleScrollMouseMove(const int id, const long &lparam, const double &dparam, const string &sparam);
  int handleScrollKeyDown(const int id, const long &lparam, const double &dparam, const string &sparam);

  bool createRectangleLabel(string name, int width, int height, int x, int y);
  bool createButton(string name, int width, int height, int x, int y);
  void ScrollBar(string name, int width, int height, int x, int y);
  void ScrollBarArrowUp(string name, int width, int height, int x, int y);
  void ScrollBarArrowDown(string name, int width, int height, int x, int y);
  void ScrollBarTrack(string name, int width, int height, int x, int y);
  void ScrollBarThumb(string name, int width, int height, int x, int y);
};

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
CPanelScrollBar::CPanelScrollBar() {
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
CPanelScrollBar::~CPanelScrollBar() {
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanelScrollBar::onInit(int x, int y, int panelWidth, int panelHeight, uint paragraphHeight) {
  width = 38;
  height = panelHeight;
  thumbOffsetX = 2;
  thumbOffsetY = 2;
  scrollOffset = 0;
  maxScrollOffset = 0;
  scrollEnabled = false;
  scrollState = false;   // Initialize scroll state
  thumbPressed = false;  // Initialize thumb press state
  dragStartY = 0;        // Initialize drag start position
  dragStartOffset = 0;   // Initialize drag start offset

  left = x;
  top = y;
  right = x + width;
  bottom = y + height;

  arrowWidth = width;
  arrowHeight = width;

  trackWidth = width;
  trackHeight = height - (2 * arrowHeight);

  thumbWidth = width - (2 * thumbOffsetX);
  totalContentHeight = (uint)maxScrollOffset + (uint)height;
  thumbHeight = (uint)MathMax(30, (trackHeight - 2 * thumbOffsetY) * height / totalContentHeight);

  availableOffset = (uint)MathMax(0, (trackHeight - (2 * thumbOffsetY)) - thumbHeight);

  arrowUpX = left;
  arrowUpY = top;
  arrowDownX = left;
  arrowDownY = top + arrowHeight + trackHeight;

  trackX = left;
  trackY = top + arrowHeight;

  thumbX = left + thumbOffsetX;
  thumbStartY = trackY + thumbOffsetY;
  thumbMaxY = trackY + trackHeight - thumbHeight - thumbOffsetY;
  thumbY = thumbStartY;

  lineHeight = paragraphHeight;
  availableContentHeight = height - (lineHeight * 2);
  ChartSetInteger(0, CHART_EVENT_MOUSE_WHEEL, true);
  ChartSetInteger(0, CHART_EVENT_MOUSE_MOVE, true);  // Enable mouse move events for dragging
  ChartRedraw();
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanelScrollBar::enable() {
  scrollEnabled = true;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanelScrollBar::disable() {
  scrollEnabled = false;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanelScrollBar::updateContent(uint contentHeight) {
  maxScrollOffset = MathMax(0, contentHeight - availableContentHeight);
  totalContentHeight = maxScrollOffset + height;
  thumbHeight = (uint)MathMax(30, trackHeight * height / totalContentHeight);
  availableOffset = (uint)MathMax(0, (trackHeight - (2 * thumbOffsetY)) - thumbHeight);
  scrollEnabled = maxScrollOffset > 0;
  scrollOffset = MathMax(0, MathMin(scrollOffset, maxScrollOffset));
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanelScrollBar::updateThumb() {
  thumbY = maxScrollOffset > 0
               ? thumbStartY + (availableOffset * scrollOffset / maxScrollOffset)
               : thumbStartY;
  ScrollBarThumb(SCROLLBAR_THUMB, thumbWidth, thumbHeight, thumbX, thumbY);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
uint CPanelScrollBar::getScrollOffset() {
  return scrollOffset;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int CPanelScrollBar::onChartEvent(const int id, const long &lparam, const double &dparam, const string &sparam) {
  if (!scrollEnabled) return 0;
  return handleScroll(id, lparam, dparam, sparam);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int CPanelScrollBar::handleScroll(const int id, const long &lparam, const double &dparam, const string &sparam) {
  if (!scrollEnabled) return 0;

  // Handle mouse button release (must be first to catch release events)
  // handleScrollThumb(id, lparam, dparam, sparam);
  
  if (handleScrollKeyDown(id, lparam, dparam, sparam) != 0) {
    return 1;
  };
  
  if (handleClickArrow(id, lparam, dparam, sparam) != 0) {
    return 1;
  };

  // if (handleScrollMouseMove(id, lparam, dparam, sparam) != 0) {
  //   return 1;
  // };

  if (handleClickTrack(id, lparam, dparam, sparam) != 0) {
    return 1;
  }

  return 0;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int CPanelScrollBar::handleClickArrow(const int id, const long &lparam, const double &dparam, const string &sparam) {
  if (id != CHARTEVENT_OBJECT_CLICK) return 0;
  if (StringFind(sparam, "GM_SCROLLBAR_ARROW", 0) != 0) return 0;

  if (sparam == SCROLLBAR_ARROW_UP) {
    ObjectSetInteger(0, SCROLLBAR_ARROW_UP, OBJPROP_STATE, false);  // Reset button state
    return scrollUp();
  }

  if (sparam == SCROLLBAR_ARROW_DOWN) {
    ObjectSetInteger(0, SCROLLBAR_ARROW_DOWN, OBJPROP_STATE, false);  // Reset button state
    return scrollDown();
  }
  return 0;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanelScrollBar::handleScrollThumb(const int id, const long &lparam, const double &dparam, const string &sparam) {
  // Handle mouse button release (end drag operation)
  if (id == CHARTEVENT_MOUSE_MOVE && thumbPressed) {
    // Check if left mouse button is no longer pressed (button state = 0)
    if ((lparam & 0x0001) == 0) {  // Left mouse button released
      thumbPressed = false;
      scrollState = false;
    }
  }
  return;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int CPanelScrollBar::handleClickTrack(const int id, const long &lparam, const double &dparam, const string &sparam) {
  if (id != CHARTEVENT_OBJECT_CLICK) return 0;
  if (sparam != SCROLLBAR_TRACK) return 0;

  ObjectSetInteger(0, SCROLLBAR_TRACK, OBJPROP_STATE, false);

  int clickX = (int)lparam;
  int clickY = (int)dparam;
  int relativeY = clickY - (int)trackY;
  int targetOffset = (int)((relativeY * maxScrollOffset) / (int)trackHeight);
  return scrollToPosition(targetOffset);
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int CPanelScrollBar::handleClickThumb(const int id, const long &lparam, const double &dparam, const string &sparam) {
  if (id != CHARTEVENT_OBJECT_CLICK) return 0;
  if (sparam != SCROLLBAR_THUMB) return 0;

  ObjectSetInteger(0, SCROLLBAR_THUMB, OBJPROP_STATE, false);
  int clickX = (int)lparam;
  int clickY = (int)dparam;
  thumbPressed = true;
  scrollState = true;
  dragStartY = clickY;
  dragStartOffset = (int)scrollOffset;
  
  // Set pressed colors
  ObjectSetInteger(0, SCROLLBAR_THUMB, OBJPROP_BGCOLOR, clrDarkBlue);
  ObjectSetInteger(0, SCROLLBAR_THUMB, OBJPROP_BORDER_COLOR, clrNavy);
  ObjectSetInteger(0, SCROLLBAR_THUMB, OBJPROP_COLOR, clrWhite);
  ChartRedraw();
  return 1;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int CPanelScrollBar::handleScrollKeyDown(const int id, const long &lparam, const double &dparam, const string &sparam) {
  if (id != CHARTEVENT_KEYDOWN) return 0;

  if (lparam == 33) {  // Page Up key
    return scrollUp();
  }

  if (lparam == 34) {  // Page Down key
    return scrollDown();
  }

  if (lparam == 38) {  // Up Arrow key
    return scrollUp();
  }

  if (lparam == 40) {  // Down Arrow key
    return scrollDown();
  }

  return 0;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int CPanelScrollBar::handleScrollMouseMove(const int id, const long &lparam, const double &dparam, const string &sparam) {
  // Handle mouse move events for thumb hover detection and drag operations
  if (id != CHARTEVENT_MOUSE_MOVE) return 0;

  int result = 0;
  int mouseX = (int)dparam;  // dparam contains X coordinate
  int mouseY = (int)lparam;  // lparam contains Y coordinate

  // Handle drag operation if thumb is pressed
  if (thumbPressed && scrollState) {
    
    // Calculate new scroll position based on mouse movement
    int deltaY = mouseY - dragStartY;
    int newScrollOffset = dragStartOffset;
    
    if (availableOffset > 0) {
      newScrollOffset = dragStartOffset + (int)((deltaY * (int)maxScrollOffset) / (int)availableOffset);
    }

    // Constrain to valid range
    newScrollOffset = MathMax(0, MathMin(newScrollOffset, (int)maxScrollOffset));

    // Update position (remove the threshold check for more responsive dragging)
    if (newScrollOffset != (int)scrollOffset) {
      result = scrollToPosition((uint)newScrollOffset);
    }

    // Maintain pressed state during drag
    ObjectSetInteger(0, SCROLLBAR_THUMB, OBJPROP_BGCOLOR, clrDarkBlue);
    ObjectSetInteger(0, SCROLLBAR_THUMB, OBJPROP_BORDER_COLOR, clrNavy);
    ObjectSetInteger(0, SCROLLBAR_THUMB, OBJPROP_COLOR, clrWhite);
    ChartRedraw();
    return 1;  // Always consume mouse move events during drag
  }

  // Return special code to indicate mouse move in scroll area was handled
  if (mouseX >= (int)trackX - 10 && mouseX <= (int)trackX + (int)trackWidth + 10 &&
      mouseY >= (int)trackY - 10 && mouseY <= (int)trackY + (int)trackHeight + 10) {
    return 1;  // Prevent chart interaction in scroll area
  }

  return result;
}

//+------------------------------------------------------------------+
//| Scroll Up                                                        |
//+------------------------------------------------------------------+
int CPanelScrollBar::scrollUp() {
  if (!scrollEnabled) return 0;
  int newScrollOffest = (int)scrollOffset - ((int)lineHeight * 3);
  if (newScrollOffest < 0) {
    newScrollOffest = 0;
  }
  scrollOffset = (uint)newScrollOffest;  // Scroll 3 lines at a time
  return 1;
}

//+------------------------------------------------------------------+
//| Scroll Down                                                      |
//+------------------------------------------------------------------+
int CPanelScrollBar::scrollDown() {
  if (!scrollEnabled) return 0;
  scrollOffset = MathMin(maxScrollOffset, scrollOffset + (lineHeight * 3));  // Scroll 3 lines at a time
  return 1;
}

//+------------------------------------------------------------------+
//| Scroll to Position                                              |
//+------------------------------------------------------------------+
int CPanelScrollBar::scrollToPosition(uint position) {
  if (!scrollEnabled) return 0;
  scrollOffset = MathMax(0, MathMin(position, maxScrollOffset));
  return 1;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void CPanelScrollBar::showScrollBar() {
  if (!scrollEnabled) return;

  ScrollBar(SCROLLBAR, width, height, left, top);
  ScrollBarArrowUp(SCROLLBAR_ARROW_UP, arrowWidth, arrowHeight, arrowUpX, arrowUpY);
  ScrollBarArrowDown(SCROLLBAR_ARROW_DOWN, arrowWidth, arrowHeight, arrowDownX, arrowDownY);
  ScrollBarTrack(SCROLLBAR_TRACK, trackWidth, trackHeight, trackX, trackY);
  ScrollBarThumb(SCROLLBAR_THUMB, thumbWidth, thumbHeight, thumbX, thumbY);
  ChartRedraw();
}

void CPanelScrollBar::hideScrollBar() {
  ObjectDelete(0, SCROLLBAR);
  ObjectDelete(0, SCROLLBAR_ARROW_UP);
  ObjectDelete(0, SCROLLBAR_ARROW_DOWN);
  ObjectDelete(0, SCROLLBAR_TRACK);
  ObjectDelete(0, SCROLLBAR_THUMB);
}

void CPanelScrollBar::ScrollBar(string name, int w, int h, int x, int y) {
  if (!createRectangleLabel(name, w, h, x, y)) return;

  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, clrLightCyan);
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
  ObjectSetInteger(0, name, OBJPROP_ZORDER, 99);

  return;
}

void CPanelScrollBar::ScrollBarArrowUp(string name, int w, int h, int x, int y) {
  if (!createButton(name, w, h, x, y)) return;

  ObjectSetString(0, name, OBJPROP_TEXT, "▲");
  ObjectSetInteger(0, name, OBJPROP_FONTSIZE, 12);
  ObjectSetInteger(0, name, OBJPROP_COLOR, clrLightGray);
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, clrRoyalBlue);
  ObjectSetInteger(0, name, OBJPROP_STATE, false);
  ObjectSetInteger(0, name, OBJPROP_BACK, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
  ObjectSetInteger(0, name, OBJPROP_ZORDER, 102);

  ChartRedraw();
  return;
}

void CPanelScrollBar::ScrollBarArrowDown(string name, int w, int h, int x, int y) {
  if (!createButton(name, w, h, x, y)) return;

  ObjectSetString(0, name, OBJPROP_TEXT, "▼");
  ObjectSetInteger(0, name, OBJPROP_FONTSIZE, 12);
  ObjectSetInteger(0, name, OBJPROP_COLOR, clrLightGray);
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, clrRoyalBlue);
  ObjectSetInteger(0, name, OBJPROP_STATE, false);
  ObjectSetInteger(0, name, OBJPROP_BACK, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTABLE, false);
  ObjectSetInteger(0, name, OBJPROP_ZORDER, 102);

  return;
}

void CPanelScrollBar::ScrollBarTrack(string name, int w, int h, int x, int y) {
  if (!createButton(name, w, h, x, y)) return;

  ObjectSetString(0, name, OBJPROP_TEXT, "···");
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, clrLightCyan);
  ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, clrBlack);
  ObjectSetInteger(0, name, OBJPROP_COLOR, clrLightCyan);
  ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
  ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
  ObjectSetInteger(0, name, OBJPROP_BACK, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTABLE, true);
  ObjectSetInteger(0, name, OBJPROP_SELECTED, false);
  ObjectSetInteger(0, name, OBJPROP_HIDDEN, false);
  ObjectSetInteger(0, name, OBJPROP_STATE, false);
  ObjectSetInteger(0, name, OBJPROP_ZORDER, 100);
  return;
}

void CPanelScrollBar::ScrollBarThumb(string name, int w, int h, int x, int y) {
  if (!createButton(name, w, h, x, y)) return;

  ObjectSetString(0, name, OBJPROP_TEXT, "■■");  // Multiple squares for wider thumb
  ObjectSetInteger(0, name, OBJPROP_FONTSIZE, 10);
  ObjectSetInteger(0, name, OBJPROP_BGCOLOR, clrRoyalBlue);
  ObjectSetInteger(0, name, OBJPROP_BORDER_COLOR, clrGray);
  ObjectSetInteger(0, name, OBJPROP_COLOR, clrDodgerBlue);
  ObjectSetInteger(0, name, OBJPROP_CORNER, CORNER_LEFT_UPPER);
  ObjectSetInteger(0, name, OBJPROP_ANCHOR, ANCHOR_LEFT_UPPER);
  ObjectSetInteger(0, name, OBJPROP_BACK, false);
  ObjectSetInteger(0, name, OBJPROP_SELECTABLE, true);  // Allow interaction
  ObjectSetInteger(0, name, OBJPROP_SELECTED, false);
  ObjectSetInteger(0, name, OBJPROP_HIDDEN, false);  // Make visible for interaction
  ObjectSetInteger(0, name, OBJPROP_STATE, false);
  ObjectSetInteger(0, name, OBJPROP_ZORDER, 101);
  return;
}

bool CPanelScrollBar::createRectangleLabel(string name, int w, int h, int x, int y) {
  ObjectDelete(0, name);
  if (!ObjectCreate(0, name, OBJ_RECTANGLE_LABEL, 0, 0, 0)) return false;

  ObjectSetInteger(0, name, OBJPROP_XSIZE, w);
  ObjectSetInteger(0, name, OBJPROP_YSIZE, h);
  ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
  ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);

  return true;
}

bool CPanelScrollBar::createButton(string name, int w, int h, int x, int y) {
  ObjectDelete(0, name);
  if (!ObjectCreate(0, name, OBJ_BUTTON, 0, 0, 0)) return false;

  ObjectSetInteger(0, name, OBJPROP_XSIZE, w);
  ObjectSetInteger(0, name, OBJPROP_YSIZE, h);
  ObjectSetInteger(0, name, OBJPROP_XDISTANCE, x);
  ObjectSetInteger(0, name, OBJPROP_YDISTANCE, y);

  return true;
}