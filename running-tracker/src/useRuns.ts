import { useState, useCallback } from 'react';
import { Run } from './types';
import { calcPace, calcCalories } from './utils';

const STORAGE_KEY = 'running-tracker-runs';

function load(): Run[] {
  try {
    return JSON.parse(localStorage.getItem(STORAGE_KEY) || '[]');
  } catch {
    return [];
  }
}

function save(runs: Run[]) {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(runs));
}

export function useRuns() {
  const [runs, setRuns] = useState<Run[]>(load);

  const addRun = useCallback((data: Omit<Run, 'id' | 'pace' | 'calories'>) => {
    const pace = calcPace(data.distance, data.duration);
    const calories = calcCalories(data.distance, data.duration);
    const run: Run = { ...data, id: crypto.randomUUID(), pace, calories };
    setRuns(prev => {
      const next = [run, ...prev];
      save(next);
      return next;
    });
  }, []);

  const deleteRun = useCallback((id: string) => {
    setRuns(prev => {
      const next = prev.filter(r => r.id !== id);
      save(next);
      return next;
    });
  }, []);

  return { runs, addRun, deleteRun };
}
