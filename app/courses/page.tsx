'use client';
import { useState } from 'react';

export default function Courses() {
  const [gmail, setGmail] = useState('');
  const [myCourse, setMyCourse] = useState('');
  const [checked, setChecked] = useState(false);

  const checkAccess = () => {
    const list = JSON.parse(localStorage.getItem('brilzo_access') || '[]');
    const found = list.find((x: any) => x.gmail === gmail.toLowerCase());
    if (found) {
      setMyCourse(found.course);
    } else {
      setMyCourse('');
    }
    setChecked(true);
  };

  const courses = ['NEET', 'CLAT', 'Govt Exam', 'Teaching exams'];

  return (
    <main style={{ padding: 40, textAlign: 'center', minHeight: '100vh', backgroundImage: "url('/crest.png')", backgroundSize: '500px', backgroundPosition: 'center', backgroundRepeat: 'no-repeat', backgroundAttachment: 'fixed' }}>
      <div style={{ background: 'rgba(255,255,255,0.85)', padding: 30, borderRadius: 15, maxWidth: 800, margin: '0 auto' }}>
        <h1>BRILZO Courses</h1>
        <p>Enter your gmail, to get into your course</p>
        <input placeholder="Enter your gmail" value={gmail} onChange={e => setGmail(e.target.value)} style={{ padding: 12, width: '300px' }} />
        <br />
        <button onClick={checkAccess} style={{ padding: '12px 30px', background: '#000', color: '#fff', marginTop: 10 }}>check your course</button>

        {checked && (
          <div style={{ marginTop: 30 }}>
            {myCourse ? (
              <p>✅ congratulations! You have access to <b>{myCourse}</b> welcome to Brilzo</p>
            ) : (
              <p>❌ Your gmail does not have access, please pay first to get access.</p>
            )}

            <div style={{ display: 'flex', gap: 15, justifyContent: 'center', marginTop: 20 }}>
              {courses.map(c => (
                <div key={c} style={{ border: '1px solid #ccc', padding: 20, borderRadius: 10, opacity: myCourse === c ? 1 : 0.4 }}>
                  <h3>{c}</h3>
                  <p>{myCourse === c ? '🙏 OPEN - ENTER' : '🔒 LOCK'}</p>
                </div>
              ))}
            </div>
          </div>
        )}
      </div>
    </main>
  );
}
