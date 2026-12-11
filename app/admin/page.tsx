'use client';
import { useState } from 'react';

export default function Admin() {
  const [pass, setPass] = useState('');
  const [logged, setLogged] = useState(false);
  const [gmail, setGmail] = useState('');
  const [course, setCourse] = useState('NEET');
  const [msg, setMsg] = useState('');

  const login = () => {
    if (pass === 'Om') { setLogged(true); } else { alert('Galat Password'); }
  };

  const giveAccess = () => {
    if (!gmail) { alert('Gmail dalo'); return; }
    const list = JSON.parse(localStorage.getItem('brilzo_access') || '[]');
    const filtered = list.filter((x: any) => x.gmail !== gmail.toLowerCase());
    filtered.push({ gmail: gmail.toLowerCase(), course });
    localStorage.setItem('brilzo_access', JSON.stringify(filtered));
    setMsg(gmail + ' ko ' + course + ' ka access de diya ✅');
    setGmail('');
  };

  if (!logged) return <main style={{padding:40, textAlign:'center'}}><h1>Admin Login</h1><input type="password" placeholder="Password" value={pass} onChange={e=>setPass(e.target.value)} style={{padding:12, margin:10}} /><br/><button onClick={login} style={{padding:'12px 30px', background:'#000', color:'#fff'}}>Login</button></main>;

  return <main style={{padding:40, textAlign:'center'}}><h1>BRILZO Admin</h1><p>Gmail daalo, Course chuno, Access do</p><input placeholder="Student Gmail - jaise rahul@gmail.com" value={gmail} onChange={e=>setGmail(e.target.value)} style={{padding:12, width:'300px', margin:10}} /><br/><select value={course} onChange={e=>setCourse(e.target.value)} style={{padding:12, width:'300px'}}><option>NEET</option><option>CLAT</option><option>Govt Exam</option><option>4th Division</option></select><br/><button onClick={giveAccess} style={{padding:'12px 30px', background:'green', color:'#fff', marginTop:15}}>Access Do</button><p>{msg}</p></main>;
}
