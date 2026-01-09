//+------------------------------------------------------------------+
//|                                   Utils for Grid Martingale Lite |
//|                                    Copyright 2025, Yohan Naftali |
//|                                  https://github.com/yohannaftali |
//+------------------------------------------------------------------+

// Part of GridMartingaleLite.mq5

//+------------------------------------------------------------------+
//| Get Digit of given number                                        |
//+------------------------------------------------------------------+
int getDigit(double number) {
  int d = 0;
  double p = 1;
  while (MathRound(number * p) / p != number) {
    p = MathPow(10, ++d);
  }
  return d;
}