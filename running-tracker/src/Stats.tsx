import React from 'react';
import { Run } from './types';
import { computeStats, formatPace, formatDuration } from './utils';

interface Props { runs: Run[] }

export default function Stats({ runs }: Props) {
  const stats = computeStats(runs);
  if (!stats) return null;

  const cards = [
    { label: '合計ラン', value: `${stats.count} 回` },
    { label: '合計距離', value: `${stats.totalDistance.toFixed(1)} km` },
    { label: '合計時間', value: formatDuration(stats.totalDuration) },
    { label: '平均ペース', value: `${formatPace(stats.avgPace)} /km` },
  ];

  return (
    <div style={styles.grid}>
      {cards.map(c => (
        <div key={c.label} style={styles.card}>
          <p style={styles.label}>{c.label}</p>
          <p style={styles.value}>{c.value}</p>
        </div>
      ))}
    </div>
  );
}

const styles: Record<string, React.CSSProperties> = {
  grid: { display: 'grid', gridTemplateColumns: 'repeat(2, 1fr)', gap: 12, marginBottom: 24 },
  card: { background: '#fff', borderRadius: 12, padding: '16px 20px', boxShadow: '0 2px 8px rgba(0,0,0,0.08)', textAlign: 'center' },
  label: { margin: 0, fontSize: 12, color: '#888', fontWeight: 600, textTransform: 'uppercase' },
  value: { margin: '6px 0 0', fontSize: 22, fontWeight: 700, color: '#1a1a2e' },
};
