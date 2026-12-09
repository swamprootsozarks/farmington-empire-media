const RELAY='https://farmingtonempiremedia.com/relay';
async function article(){
  const [tab]=await chrome.tabs.query({active:true,currentWindow:true});
  const [res]=await chrome.scripting.executeScript({target:{tabId:tab.id},func:()=>{
    const text=(document.querySelector('article')||document.body).innerText.slice(0,4000);
    return {title:document.title,url:location.href,text};
  }});
  return res.result;
}
document.getElementById('clip').onclick=async()=>{
  const a=await article(); const station=document.getElementById('channel').value;
  const status=document.getElementById('status'); status.textContent='Sending…';
  const ws=new WebSocket('wss://farmingtonempiremedia.com/relay/ws');
  ws.onopen=()=>ws.send(JSON.stringify({type:'hello',person:'paul'}));
  ws.onmessage=async(e)=>{
    const m=JSON.parse(e.data);
    if(m.type==='hello-ok'||m.type==='welcome'){ ws.send(JSON.stringify({type:'sync-request',station,afterSeq:0})); }
    if(m.type==='sync-blocks'){
      const blocks=m.blocks||[]; const prev=blocks.length?blocks[blocks.length-1]:{seq:0,hash:'GENESIS'};
      const seq=prev.seq+1, ts=Date.now(), speaker='paul';
      const text=a.title+' — '+a.url+'\n'+a.text.slice(0,1500);
      const data=new TextEncoder().encode([station,seq,prev.hash,ts,speaker,text].join('|'));
      const hash=[...new Uint8Array(await crypto.subtle.digest('SHA-256',data))].map(b=>b.toString(16).padStart(2,'0')).join('');
      ws.send(JSON.stringify({type:'block',block:{station,seq,prev:prev.hash,ts,speaker,text,kind:'article',hash,id:station+':'+seq+':'+hash.slice(0,12)}}));
      status.textContent='Sent to '+station; ws.close();
    }
  };
  ws.onerror=()=>status.textContent='Relay connection failed — sign in at farmingtonempiremedia.com/relay first';
};
document.getElementById('read').onclick=async()=>{
  const a=await article(); const status=document.getElementById('status'); status.textContent='Reading…';
  const res=await fetch(RELAY+'/voice',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({speaker:'paul',text:(a.title+'. '+a.text).slice(0,950)})});
  const {audio}=await res.json();
  new Audio('data:audio/mpeg;base64,'+audio).play();
  status.textContent='Playing in your cloned voice';
};
