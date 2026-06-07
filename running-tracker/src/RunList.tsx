import React, { useState } from 'react';
import { Run, SortField, SortOrder } from './types';
import { formatPace, formatDuration } from './utils';

interface Props {
  runs: Run[];
  onDelete: (id: string) => void;
}

export default function RunList({ runs, onDelete }: Props) {
  const [sortField, setSortField] = useState<SortField>('date');
  const [sortOrder, setSortOrder] = useState<SortOrder>('desc');
  const [search, setSearch] = useState('');

  function toggleSort(field: SortField) {
    if (sortField === field) setSortOrder(o => o === 'asc' ? 'desc' : 'asc');
    else { setSortField(field); setSortOrder('desc'); }
  }

  const filtered = runs
    .filter(r => !search || r.notes?.includes(search) || r.date.includes(search))
    .sort((a, b) => {
      const dir = sortOrder === 'asc' ? 1 : -1;
      if (sortField === 'date') return dir * a.date.localeCompare(b.date);
      return dir * ((a[sortField] ?? 0) - (b[sortField] ?? 0));
    });

  function SortBtn({ field, label }: { field: SortField; label: string }) {
    const active = sortField === field;
    return (
      <button onClick={() => toggleSort(field)} style={{ ...styles.sortBtn, ...(active ? styles.sortBtnActive : {}) }}>
        {label} {active ? (sortOrder === 'asc' ? '↑' : '↓') : ''}
      </button>
    );
  }

  return (
    <div>
      <div style={styles.toolbar}>
        <input
          type="text" placeholder="検索 (日付・メモ)" value={search}
          onChange={e => setSearch(e.target.value)} style={styles.search}
        />
        <div style={styles.sortRow}>
          <span style={{ fontSize: 12, color: '#888' }}>並び替え: </span>
          <SortBtn field="date" label="日付" />
          <SortBtn field="distance" label="距離" />
          <SortBtn field="duration" label="時間" />
          <SortBtn field="pace" label="ペース" />
        </div>
      </div>

      {filtered.length === 0 ? (
        <p style={{ textAlign: 'center', color: '#aaa', marginTop: 32 }}>記録がありません</p>
      ) : (
        <div style={styles.list}>
          {filtered.map(run => (
            <div key={run.id} style={styles.card}>
              <div style={styles.cardHeader}>
                <span style={styles.date}>{run.date}</span>
                <button onClick={() => onDelete(run.id)} style={styles.deleteBtn}>削除</button>
              </div>
              <div style={styles.metrics}>
                <Metric label="距離" value={`${run.distance.toFixed(2)} km`} highlight />
                <Metric label="タイム" value={formatDuration(run.duration)} />
                <Metric label="ペース" value={`${formatPace(run.pace!)} /km`} />
                <Metric label="消費カロリー" value={`${run.calories} kcal`} />
              </div>
              {run.notes && <p style={styles.notes}>{run.notes}</p>}
            </div>
          ))}
        </div>
      )}
    </div>
  );
}

function Metric({ label, value, highlight }: { label: string; value: string; highlight?: boolean }) {
  return (
    <div style={{ textAlign: 'center' }}>
      <p style={{ margin: 0, fontSize: 11, color: '#888', fontWeight: 600 }}>{label}</p>
      <p style={{ margin: '2px 0 0', fontSize: highlight ? 20 : 16, fontWeight: 700, color: highlight ? '#e84393' : '#1a1a2e' }}>{value}</p>
    </div>
  );
}

const styles: Record<string, React.CSSProperties> = {
  toolbar: { marginBottom: 16 },
  search: { width: '100%', padding: '8px 12px', borderRadius: 8, border: '1px solid #ddd', fontSize: 14, boxSizing: 'border-box', marginBottom: 8 },
  sortRow: { display: 'flex', gap: 6, alignItems: 'center', flexWrap: 'wrap' },
  sortBtn: { padding: '4px 10px', borderRadius: 20, border: '1px solid #ddd', background: '#fff', fontSize: 12, cursor: 'pointer', color: '#555' },
  sortBtnActive: { background: '#e84393', color: '#fff', borderColor: '#e84393' },
  list: { display: 'flex', flexDirection: 'column', gap: 12 },
  card: { background: '#fff', borderRadius: 12, padding: 16, boxShadow: '0 2px 8px rgba(0,0,0,0.08)' },
  cardHeader: { display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 12 },
  date: { fontWeight: 700, color: '#333', fontSize: 14 },
  deleteBtn: { background: 'none', border: 'none', color: '#ccc', cursor: 'pointer', fontSize: 12 },
  metrics: { display: 'grid', gridTemplateColumns: 'repeat(4, 1fr)', gap: 8 },
  notes: { margin: '12px 0 0', fontSize: 13, color: '#777', borderTop: '1px solid #f0f0f0', paddingTop: 8 },
};
