import { Run } from './types';

export function calcPace(distance: number, duration: number): number {
  if (distance === 0) return 0;
  return duration / distance;
}

export function formatPace(pace: number): string {
  const min = Math.floor(pace);
  const sec = Math.round((pace - min) * 60);
  return `${min}:${sec.toString().padStart(2, '0')}`;
}

export function formatDuration(minutes: number): string {
  const h = Math.floor(minutes / 60);
  const m = minutes % 60;
  return h > 0 ? `${h}h ${m}m` : `${m}m`;
}

export function calcCalories(distance: number, durationMin: number): number {
  // Approx: 60 kcal/km for average runner
  return Math.round(distance * 60);
}

export function computeStats(runs: Run[]) {
  if (runs.length === 0) return null;
  const totalDistance = runs.reduce((s, r) => s + r.distance, 0);
  const totalDuration = runs.reduce((s, r) => s + r.duration, 0);
  const avgPace = totalDuration / totalDistance;
  const best = runs.reduce((b, r) => (r.pace! < b.pace! ? r : b));
  return { totalDistance, totalDuration, avgPace, best, count: runs.length };
}
