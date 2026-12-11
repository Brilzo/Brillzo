''use client';
import { useState } from 'react';

export default function Courses() {
  const [gmail, setGmail] = useState('');
  const [myCourse, setMyCourse] = useState('');
  const [checked, setChecked] = useState(false);

  const checkAccess = () => {
    const list = JSON.parse(localStorage.getItem('brilzo_access') || '[]');
    const found = list.find((x: any) => x.gmail === gmail.toLowerCase());
    if (found) { setMyCourse(found.course); } else { setMyCourse(''); }
    setChecked(true);
  };

  const courses = ['NEET', 'CLAT', 'Govt Exam', '4th Division'];

  return <main style={{padding:40, textAlign:'center'}}><h1>BRILZO Courses</h1><p>Apni Gmail dalo, apna course kholo</p><input placeholder="Apni Gmail dalo" value={gmail} onChange={e=>setGmail(e.target.value)} style={{padding:12, width:'300px'}} /><br/><button onClick={checkAccess} style={{padding:'12px 30px', background:'#000', color:'#fff', marginTop:10}}>Course Dekho</button>{checked && <div style={{marginTop:30}}>{myCourse ? <p>✅ Tumko <b>{myCourse}</b> ka access mila hai</p> : <p>❌ Is Gmail ko abhi access nahi mila hai. Payment karke apni Gmail bhejo.</p>}<div style={{display:'flex', gap:15, justifyContent:'center', marginTop:20}}>{courses.map(c=><div key={c} style={{border:'1px solid #ccc', padding:20, borderRadius:10, opacity: myCourse===c ? 1 : 0.4}}><h3>{c}</h3><p>{myCourse===c ? '🔓 OPEN - Andar jao' : '🔒 LOCK'}</p></div>)}</div></div>}</main>;
}
