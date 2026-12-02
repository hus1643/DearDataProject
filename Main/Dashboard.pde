class Dashboard {
  int mode = 0; // 0 = All, 1 = Rush Hour, 2 = Non-Rush

  boolean isVisible(Bike b) {
    boolean isRush = (b.hour == 8 || b.hour == 16);
    if (mode == 1) return isRush;
    if (mode == 2) return !isRush;
    return true;
  }
}
