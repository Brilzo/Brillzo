'use client';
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

  return <main style={{padding:40, textAlign:'center', minHeight:'100vh', backgroundImage:"url('/crest.png')", backgroundSize:'500px', backgroundPosition:'center', backgroundRepeat:'no-repeat', backgroundAttachment:'fixed'}}><div style={{background:'rgba(255,255,255,0.85)', padding:30, borderRadius:15, maxWidth:800, margin:'0 auto'}}><h1>BRILZO Courses</h1><p>Enter your Gmail to access your course</p><input placeholder="Enter your Gmail" value={gmail} onChange={e=>setGmail(e.target.value)} style={{padding:12, width:'300px'}} /><br/><button onClick={checkAccess} style={{padding:'12px 30px', background:'#000', color:'#fff', marginTop:10}}>View Course</button>{checked && <div style={{marginTop:30}}>{myCourse ? <p>✅ You have access to <b>{myCourse}</b></p> : 
