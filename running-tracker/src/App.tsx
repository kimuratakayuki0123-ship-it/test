import React, { useState } from 'react';
import RunForm from './RunForm';
import RunList from './RunList';
import Stats from './Stats';
import { useRuns } from './useRuns';

type Tab = 'list' | 'add';

export default function App() {
  const { runs, addRun, deleteRun } = useRuns();
  const [tab, setTab] = useState<Tab>('list');

  function handleAdd(data: Parameters<typeof addRun>[0]) {
    addRun(data);
    setTab('list');
  }

  return (
    <div style={styles.root}>
      <header style={styles.header}>
        <span style={styles.logo}>🏃 RunTracker</span>
        <span style={styles.count}>{runs.length} runs</span>
      </header>

      <main style={styles.main}>
        {runs.length > 0 && <Stats runs={runs} />}

        <div style={styles.tabs}>
          <button onClick={() => setTab('list')} style={{ ...styles.tab, ...(tab === 'list' ? styles.tabActive : {}) }}>記録一覧</button>
          <button onClick={() => setTab('add')} style={{ ...styles.tab, ...(tab === 'add' ? styles.tabActive : {}) }}>+ 新しい記録</button>
        </div>

        {tab === 'add' ? (
          <RunForm onAdd={handleAdd} />
        ) : (
          <RunList runs={runs} onDelete={deleteRun} />
        )}
      </main>
    </div>
  );
}

const styles: Record<string, React.CSSProperties> = {
  root: { minHeight: '100vh', background: '#f5f5f7', fontFamily: '-apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif' },
  header: { background: 'linear-gradient(135deg, #e84393, #ff6b6b)', padding: '16px 20px', display: 'flex', justifyContent: 'space-between', alignItems: 'center' },
  logo: { color: '#fff', fontSize: 20, fontWeight: 800 },
  count: { color: 'rgba(255,255,255,0.85)', fontSize: 13 },
  main: { maxWidth: 480, margin: '0 auto', padding: '20px 16px' },
  tabs: { display: 'flex', gap: 8, marginBottom: 16 },
  tab: { flex: 1, padding: '10px', borderRadius: 10, border: '1px solid #ddd', background: '#fff', cursor: 'pointer', fontWeight: 600, fontSize: 14, color: '#555' },
  tabActive: { background: '#1a1a2e', color: '#fff', borderColor: '#1a1a2e' },
};
