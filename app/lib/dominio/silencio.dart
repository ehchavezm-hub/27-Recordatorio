/// Horario silencioso en minutos desde la medianoche. Puede cruzar la medianoche.
bool enSilencio(int minuto, int desde, int hasta) {
  if (desde == hasta) return false;
  return desde < hasta
      ? minuto >= desde && minuto < hasta
      : minuto >= desde || minuto < hasta;
}
