export interface Run {
  id: string;
  date: string;
  distance: number; // km
  duration: number; // minutes
  pace?: number; // min/km (calculated)
  calories?: number;
  notes?: string;
}

export type SortField = 'date' | 'distance' | 'duration' | 'pace';
export type SortOrder = 'asc' | 'desc';
