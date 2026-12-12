'use client';
import {useState} from 'react';
export default function Courses(){
const [code,setCode]=useState('');
const [checked,setChecked]=useState(false);
const [myCourse,setMyCourse]=useState('');
const courses=['BDS','BAMS','BHMS','BUMS','B.VSc','BPT','BMLT','BSc Nursing','GNM','ANM','D.Pharm','B.Pharm'];
function checkAccess(){
const codes:any={BDS111:'BDS',BDS222:'BDS',BAMS111:'BAMS',BAMS222:'BAMS',BHMS111:'BHMS',BUMS111:'BUMS',BVSC111:'B.VSc',BPT111:'BPT',BMLT111:'BMLT',BSCN111:'BSc Nursing',GNM111:'GNM',ANM111:'ANM',DPHARM111:'D.Pharm',BPHARM111:'B.Pharm'};
const c=codes[code.trim().toUpperCase()];
if(c){setMyCourse(c);setChecked(true);}else{alert('Invalid Access Code');}
}
return (<main style={{padding:20,fontFamily:'sans-serif',minHeight:'100vh',backgroundImage:"url('/crest.png')",backgroundSize:'500px',backgroundRepeat:'no-repeat',backgroundPosition:'center',backgroundAttachment:'fixed'}}>
<div style={{background:'rgba(255,255,255,0.92)',padding:20,borderRadius:12,maxWidth:600,margin:'auto'}}>
<h1>Brilzo Selection - Courses</h1>
<p>Enter your Access Code to view your course.</p>
<input value={code} onChange={e=>setCode(e.target.value)} placeholder='Enter Access Code' style={{padding:10,width:'70%'}} />
<button onClick={checkAccess} style={{padding:10,marginLeft:5,background:'black',color:'white',border:'none'}}>Check Access</button>
{checked && <div style={{marginTop:20}}>
{myCourse ? <p>✅ You have access to <b>{myCourse}</b></p> : <p>❌ No access yet. Please contact admin.</p>}
{courses.map((c:any)=>(<div key={c} style={{border:'1px solid #ddd',padding:15,marginTop:10,borderRadius:10}}><b>{c}</b></div>))}
</div>}
</div></main>); }
