//+------------------------------------------------------------------+
//|                                 Command for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//| Command - apply command                                          |
//+------------------------------------------------------------------+
bool applyCommand() {
  if (!config.setCommandApplied()) return false;
  const int sender = 0;
  const int maxAdd = 5;
  int add = config.commandAddBuy;
  if (add > 0) {
    for (int i = 0; i < add && i < maxAdd; i++) {
      addBuy(sender);
    }
  }
  int sell = config.commandAddSell;
  if (sell > 0) {
    for (int i = 0; i < sell && i < maxAdd; i++) {
      addSell(sender);
    }
  }
  if (config.commandCloseBuy) closeBuy(sender);
  if (config.commandCloseSell) closeSell(sender);
  if (config.commandCloseAll) closeAll(sender);
  if (config.commandPauseBuy) commandPauseBuy(sender);
  if (config.commandPauseSell) commandPauseSell(sender);
  if (config.commandPauseAll) commandPauseAll(sender);
  if (config.commandResumeBuy) commandResumeBuy(sender);
  if (config.commandResumeSell) commandResumeSell(sender);
  if (config.commandResumeAll) commandResumeAll(sender);
  if (config.commandPreventNewGrid) preventNewGrid(sender);
  if (config.commandAllowNewGrid) allowNewGrid(sender);

  return true;
}


//+------------------------------------------------------------------+
//| Command - add buy - 901                                          |
//+------------------------------------------------------------------+
bool addBuy(int sender = 1) {
  if (orderDirection == DIRECTION_SELL_ONLY) return false;
  int grid = countOrder(POSITION_TYPE_BUY);
  return sendOrderBuy(grid, true);
}

//+------------------------------------------------------------------+
//| Command - add sell - 902                                         |
//+------------------------------------------------------------------+
bool addSell(int sender = 1) {
  if (orderDirection == DIRECTION_BUY_ONLY) return false;
  int grid = countOrder(POSITION_TYPE_SELL);
  return sendOrderSell(grid, true);
}

//+------------------------------------------------------------------+
//| Command - close buy - 911                                        |
//+------------------------------------------------------------------+
bool closeBuy(int sender = 1) {
  pauseBuy = true;
  closePosition(POSITION_TYPE_BUY);

  panel.showPanelCommand();
  panel.showResumeBuyButton();
  if (pauseSell) {
    panel.showResumeAllButton();
  } else {
    panel.showPauseAllButton();
  }
  if (sender == 1) {
    MessageBox("BUY position Cleared, trade for BUY paused", "Close Position Done", MB_OK);
  }
  config.updateConfigPauseBuy(pauseBuy);
  return true;
}

//+------------------------------------------------------------------+
//| Command - close sell - 912                                       |
//+------------------------------------------------------------------+
bool closeSell(int sender = 1) {
  pauseSell = true;
  closePosition(POSITION_TYPE_SELL);

  panel.showPanelCommand();
  panel.showResumeSellButton();
  if (pauseBuy) {
    panel.showResumeAllButton();
  } else {
    panel.showPauseAllButton();
  }
  if (sender == 1) {
    MessageBox("SELL position Cleared, trade for SELL paused", "Close Position Done", MB_OK);
  }
  config.updateConfigPauseSell(pauseSell);
  return true;
}

//+------------------------------------------------------------------+
//| Command - close all - 913                                       |
//+------------------------------------------------------------------+
bool closeAll(int sender = 1) {
  pauseBuy = true;
  pauseSell = true;
  closeAllPosition();
  panel.showPanelCommand();
  panel.showResumeBuyButton();
  panel.showResumeSellButton();
  panel.showResumeAllButton();
  if (sender == 1) {
    MessageBox("ALL position Cleared, ALL trade paused", "Close Position Done", MB_OK);
  }
  config.updateConfigPauseAll(pauseBuy, pauseSell);
  return true;
}

//+------------------------------------------------------------------+
//| Command - pause buy - 921                                        |
//+------------------------------------------------------------------+
bool commandPauseBuy(int sender = 1) {
  pauseBuy = true;

  panel.showPanelCommand();
  panel.showResumeBuyButton();
  if (pauseSell) {
    panel.showResumeAllButton();
  } else {
    panel.showPauseAllButton();
  }
  if (sender == 1) {
    MessageBox("trade for new BUY paused", "Pause new order done", MB_OK);
  }
  config.updateConfigPauseBuy(pauseBuy);
  return true;
}

//+------------------------------------------------------------------+
//| Command - pause sell - 922                                       |
//+------------------------------------------------------------------+
bool commandPauseSell(int sender = 1) {
  pauseSell = true;

  panel.showPanelCommand();
  panel.showResumeSellButton();
  if (pauseBuy) {
    panel.showResumeAllButton();
  } else {
    panel.showPauseAllButton();
  }
  if (sender == 1) {
    MessageBox("Trade for new SELL paused", "Pause new order done", MB_OK);
  }
  config.updateConfigPauseSell(pauseSell);
  return true;
}

//+------------------------------------------------------------------+
//| Command - pause all - 923                                        |
//+------------------------------------------------------------------+
bool commandPauseAll(int sender = 1) {
  pauseBuy = true;
  pauseSell = true;

  panel.showPanelCommand();
  panel.showResumeBuyButton();
  panel.showResumeSellButton();
  panel.showResumeAllButton();
  if (sender == 1) {
    MessageBox("ALL trade paused", "Pause new order done", MB_OK);
  }
  config.updateConfigPauseAll(pauseBuy, pauseSell);
  return true;
}

//+------------------------------------------------------------------+
//| Command - resume buy - 931                                       |
//+------------------------------------------------------------------+
bool commandResumeBuy(int sender = 1) {
  pauseBuy = false;

  panel.showPanelCommand();
  panel.showPauseBuyButton();
  panel.showPauseAllButton();
  if (sender == 1) {
    MessageBox("trade for new BUY resumed", "Resume trade done", MB_OK);
  }
  config.updateConfigPauseBuy(pauseBuy);
  return true;
}

//+------------------------------------------------------------------+
//| Command - resume sell - 932                                      |
//+------------------------------------------------------------------+
bool commandResumeSell(int sender = 1) {
  pauseSell = false;

  panel.showPanelCommand();
  panel.showPauseSellButton();
  panel.showPauseAllButton();
  if (sender == 1) {
    MessageBox("trade for new SELL resumed", "Resume trade done", MB_OK);
  }
  config.updateConfigPauseSell(pauseSell);
  return true;
}

//+------------------------------------------------------------------+
//| Command - resume all - 933                                       |
//+------------------------------------------------------------------+
bool commandResumeAll(int sender = 1) {
  pauseBuy = false;
  pauseSell = false;

  panel.showPanelCommand();
  panel.showPauseBuyButton();
  panel.showPauseSellButton();
  panel.showPauseAllButton();
  if (sender == 1) {
    MessageBox("ALL trade resumed", "Resume trade done", MB_OK);
  }
  config.updateConfigPauseAll(pauseBuy, pauseSell);
  return true;
}

//+------------------------------------------------------------------+
//| Command - prevent new grid - 941                                 |
//+------------------------------------------------------------------+
bool preventNewGrid(int sender = 1) {
  pauseNewGrid = true;

  panel.showPanelCommand();
  panel.showResumeNewGridButton();
  if (sender == 1) {
    MessageBox("New grid will be prevented", "Prevent new grid done", MB_OK);
  }
  config.updateConfigPauseNewGrid(pauseNewGrid);
  return true;
}

//+------------------------------------------------------------------+
//| Command - continuous new grid - 942                              |
//+------------------------------------------------------------------+
bool allowNewGrid(int sender = 1) {
  pauseNewGrid = false;

  panel.showPanelCommand();
  panel.showPauseNewGridButton();
  if (sender == 1) {
    MessageBox("New grid will be allowed", "Allow new grid done", MB_OK);
  }
  config.updateConfigPauseNewGrid(pauseNewGrid);
  return true;
}

//+------------------------------------------------------------------+
//| Command - modify tp by point buy up - 951                        |
//+------------------------------------------------------------------+
bool modifyTpByPointBuyUp(int sender = 1) {
  modifyTpByPointBuy(modifyStepTpPoint);
  if (sender == 1) {
    MessageBox("BUY TP modified", "Modify TP Buy done", MB_OK);
  }
  return true;
}

//+------------------------------------------------------------------+
//| Command - modify tp by point buy down - 952                      |
//+------------------------------------------------------------------+
bool modifyTpByPointBuyDown(int sender = 1) {
  modifyTpByPointBuy(-modifyStepTpPoint);
  if (sender == 1) {
    MessageBox("BUY TP modified", "Modify TP Buy done", MB_OK);
  }
  return true;
}

//+------------------------------------------------------------------+
//| Command - modify tp by point sell up - 953                       |
//+------------------------------------------------------------------+
bool modifyTpByPointSellUp(int sender = 1) {
  modifyTpByPointSell(modifyStepTpPoint);
  if (sender == 1) {
    MessageBox("SELL TP modified", "Modify TP Sell done", MB_OK);
  }
  return true;
}

//+------------------------------------------------------------------+
//| Command - modify tp by point sell up - 953                       |
//+------------------------------------------------------------------+
bool modifyTpByPointSellDown(int sender = 1) {
  modifyTpByPointSell(-modifyStepTpPoint);
  if (sender == 1) {
    MessageBox("SELL TP modified", "Modify TP Sell done", MB_OK);
  }
  return true;
}

//+------------------------------------------------------------------+
//| Command - modify tp by point - buy                               |
//+------------------------------------------------------------------+
void modifyTpByPointBuy(double change) {
  tpByPointBuy = (int)(tpByPointBuy + change);
  if (tpByPointBuy < 0) {
    tpByPointBuy = 0;
  }
  marginPriceByPointBuy = tpByPointBuy * symbolPoint;
  Print("New TP By Point Buy: " + IntegerToString(tpByPointBuy));
  if (tpByPointBuy == 0) return;
  modifyPositionBuy();
}

//+------------------------------------------------------------------+
//| Command - modify tp by point - sell                              |
//+------------------------------------------------------------------+
void modifyTpByPointSell(double change) {
  tpByPointSell = (int)(tpByPointSell + change);
  if (tpByPointSell < 0) {
    tpByPointSell = 0;
  }
  marginPriceByPointSell = tpByPointSell * symbolPoint;
  Print("New TP By Point Sell: " + IntegerToString(tpByPointSell));
  if (tpByPointSell == 0) return;
  modifyPositionSell();
}
