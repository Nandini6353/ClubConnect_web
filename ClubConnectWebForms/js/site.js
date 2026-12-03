(()=>{const $=s=>document.querySelector(s),$$=(s,r=document)=>[...r.querySelectorAll(s)],st={tag:($('.chip.on[data-tag]')||{dataset:{}}).dataset.tag||'all',date:''};
const items=()=>$$('.fi');
function apply(){const q=($('[data-search]')?.value||'').toLowerCase().trim();
 items().forEach(e=>{e.style.display=e.textContent.toLowerCase().includes(q)&&(st.tag=='all'||(e.dataset.tags||'').split('|').includes(st.tag))&&(!st.date||e.dataset.date==st.date)?'':'none'});
 const n=items().filter(e=>e.style.display!='none').length,m=$('#none');if(m)m.style.display=n?'none':''}
$$('[data-search]').forEach(i=>i.addEventListener('input',apply));
$$('.chip[data-tag]').forEach(b=>b.addEventListener('click',()=>{st.tag=b.dataset.tag;$$('.chip[data-tag]').forEach(x=>x.classList.toggle('on',x==b));apply()}));
const cal=$('#cal');if(cal){let y=2026,m=2;const ev=new Set(items().map(e=>e.dataset.date));
 const draw=()=>{const f=new Date(y,m,1).getDay(),n=new Date(y,m+1,0).getDate();
  let h='<div class="row"><b>'+new Date(y,m).toLocaleString('en',{month:'long',year:'numeric'})+'</b><span><button class="cn" data-d="-1">&lt;</button><button class="cn" data-d="1">&gt;</button></span></div><div class="cg">'+'SMTWTFS'.split('').map(d=>'<i>'+d+'</i>').join('');
  for(let i=0;i<f;i++)h+='<i></i>';
  for(let d=1;d<=n;d++){const k=y+'-'+String(m+1).padStart(2,'0')+'-'+String(d).padStart(2,'0');h+='<button class="cd'+(ev.has(k)?' ev':'')+(st.date==k?' sel':'')+'" data-k="'+k+'">'+d+'</button>'}
  cal.innerHTML=h+'</div><small>Highlighted dates have events. Click a date to filter, click again to clear.</small>'};
 cal.addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;
  if(b.dataset.d){m+=+b.dataset.d;if(m<0){m=11;y--}if(m>11){m=0;y++}}else{st.date=st.date==b.dataset.k?'':b.dataset.k;apply()}draw()});draw()}
$$('[data-pane]').forEach(b=>b.addEventListener('click',()=>{$$('[data-pane]').forEach(x=>x.classList.toggle('on',x==b));$$('.pane').forEach(p=>p.hidden=p.id!=b.dataset.pane)}));
apply();
})();
