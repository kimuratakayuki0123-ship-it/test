import React, { useState } from 'react';

interface Props {
  onAdd: (data: { date: string; distance: number; duration: number; notes?: string }) => void;
}

export default function RunForm({ onAdd }: Props) {
  const today = new Date().toISOString().split('T')[0];
  const [date, setDate] = useState(today);
  const [distance, setDistance] = useState('');
  const [hours, setHours] = useState('');
  const [minutes, setMinutes] = useState('');
  const [notes, setNotes] = useState('');
  const [error, setError] = useState('');

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    const dist = parseFloat(distance);
    const h = parseInt(hours || '0', 10);
    const m = parseInt(minutes || '0', 10);
    const dur = h * 60 + m;
    if (!dist || dist <= 0) return setError('距離を正しく入力してください');
    if (dur <= 0) return setError('時間を正しく入力してください');
    setError('');
    onAdd({ date, distance: dist, duration: dur, notes: notes || undefined });
    setDistance('');
    setHours('');
    setMinutes('');
    setNotes('');
  }

  return (
    <form onSubmit={handleSubmit} style={styles.form}>
      <h2 style={styles.title}>ランを記録する</h2>
      {error && <p style={styles.error}>{error}</p>}
      <div style={styles.row}>
        <label style={styles.label}>日付</label>
        <input type="date" value={date} onChange={e => setDate(e.target.value)} style={styles.input} required />
      </div>
      <div style={styles.row}>
        <label style={styles.label}>距離 (km)</label>
        <input
          type="number" step="0.01" min="0" placeholder="5.00"
          value={distance} onChange={e => setDistance(e.target.value)}
          style={styles.input} required
        />
      </div>
      <div style={styles.row}>
        <label style={styles.label}>タイム</label>
        <div style={{ display: 'flex', gap: 8 }}>
          <input type="number" min="0" placeholder="時間" value={hours} onChange={e => setHours(e.target.value)} style={{ ...styles.input, width: 80 }} />
          <input type="number" min="0" max="59" placeholder="分" value={minutes} onChange={e => setMinutes(e.target.value)} style={{ ...styles.input, width: 80 }} />
        </div>
      </div>
      <div style={styles.row}>
        <label style={styles.label}>メモ</label>
        <input type="text" placeholder="コンディションなど" value={notes} onChange={e => setNotes(e.target.value)} style={styles.input} />
      </div>
      <button type="submit" style={styles.button}>記録する</button>
    </form>
  );
}

const styles: Record<string, React.CSSProperties> = {
  form: { background: '#fff', borderRadius: 12, padding: 24, boxShadow: '0 2px 8px rgba(0,0,0,0.08)' },
  title: { margin: '0 0 16px', fontSize: 18, color: '#1a1a2e' },
  row: { marginBottom: 14 },
  label: { display: 'block', fontSize: 13, color: '#666', marginBottom: 4, fontWeight: 600 },
  input: { width: '100%', padding: '8px 12px', borderRadius: 8, border: '1px solid #ddd', fontSize: 15, boxSizing: 'border-box' },
  button: { width: '100%', padding: '10px', background: '#e84393', color: '#fff', border: 'none', borderRadius: 8, fontSize: 16, cursor: 'pointer', fontWeight: 700, marginTop: 4 },
  error: { color: 'red', fontSize: 13, margin: '0 0 10px' },
};
