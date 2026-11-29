import {readFile} from 'node:fs/promises';
import {standardSolutionTitle} from '../shared/source-identity.mjs';

// Serves the SPA shell (public/index.html) for app routes with per-page <head>.
// The SPA never sets document.title or canonical itself, so what we write here is what
// search engines and link previews see.
const site='https://daechiskills.com';
const uuid=/^[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}$/i;
const esc=s=>String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));

// Editorial /n/ pages that have a server-rendered article. The article is the canonical URL.
export const editorialArticles={
 'quartic-kice-240621':{file:'skills-quartic-kice-240621.html',path:'/skills/quartic-kice-240621',exam:'2024년 6월 고3 평가원 수학 공통 21번'},
 'complex-rotation':{file:'skills-complex-rotation.html',path:'/skills/complex-rotation',exam:'2026년 6월 고1 교육청 수학 25번'},
 'kice-2024-09-10':{file:'optimized-kice-2024-09-10.html',path:'/optimized-solutions/kice-2024-09-10',exam:'2024년 9월 고3 평가원 수학 공통 10번'},
 'education-2025-06-g2-29':{file:'optimized-education-2025-06-g2-29.html',path:'/optimized-solutions/education-2025-06-g2-29',exam:'2025년 6월 고2 교육청 수학 29번'}
};

const publicFile=name=>new URL('../public/'+name,import.meta.url);
const pick=(html,re)=>{const m=re.exec(html);return m?m[1].replace(/&quot;/g,'"').replace(/&#39;/g,"'").replace(/&lt;/g,'<').replace(/&gt;/g,'>').replace(/&amp;/g,'&'):'';};

export function applyHead(shell,{title,description,canonical,image,index=true,body}){
 let h=shell;
 const set=(re,value)=>{h=h.replace(re,(m,a,b)=>a+esc(value)+b);};
 set(/(<title>)[^<]*(<\/title>)/,title);
 set(/(<meta name="description" content=")[^"]*(")/,description);
 set(/(<meta property="og:title" content=")[^"]*(")/,title);
 set(/(<meta property="og:description" content=")[^"]*(")/,description);
 set(/(<meta name="twitter:title" content=")[^"]*(")/,title);
 set(/(<meta name="twitter:description" content=")[^"]*(")/,description);
 if(image){set(/(<meta property="og:image" content=")[^"]*(")/,image);set(/(<meta property="og:image:secure_url" content=")[^"]*(")/,image);set(/(<meta name="twitter:image" content=")[^"]*(")/,image);}
 if(canonical){set(/(<link rel="canonical" href=")[^"]*(")/,canonical);set(/(<meta property="og:url" content=")[^"]*(")/,canonical);}
 else{h=h.replace(/\s*<link rel="canonical" href="[^"]*" \/>/,'');}
 if(!index)h=h.replace(/(<meta name="viewport")/,'<meta name="robots" content="noindex,follow" />\n  $1');
 if(body)h=h.replace(/(<div id="app">)[\s\S]*?(<\/div>\s*<div id="toast")/,(m,a,b)=>a+body+b);
 return h;
}

export function createAppShellHandler({backendUrl,key,fetcher=fetch,loadFile}={}){
 // Static files are bundled with the function (vercel.json includeFiles); fall back to the CDN copy.
 const load=(name,origin)=>loadFile?loadFile(name):readFile(publicFile(name),'utf8').catch(async()=>{const r=await fetcher(new URL('/'+name,origin),{cache:'no-store'});if(!r.ok)throw Error('SHELL_UNAVAILABLE');return r.text();});
 async function problem(id){
  if(!backendUrl||!key)return null;
  const url=new URL('/rest/v1/problems',backendUrl);
  for(const [k,v]of Object.entries({select:'id,title,grade,subject,unit,source,source_details',id:'eq.'+id,public:'eq.true',withdrawn:'eq.false',limit:1}))url.searchParams.set(k,v);
  const r=await fetcher(url,{headers:{apikey:key},signal:AbortSignal.timeout(6000),cache:'no-store'});
  if(!r.ok)return null;return (await r.json())[0]||null;
 }
 const respond=(html,cache)=>new Response(html,{headers:{'Content-Type':'text/html; charset=utf-8','Cache-Control':cache,'X-Content-Type-Options':'nosniff'}});
 return async request=>{
  const u=new URL(request.url),shell=await load('index.html',u.origin),view=u.searchParams.get('view')||'',slug=u.searchParams.get('slug')||'';
  if(view==='locker')return respond(applyHead(shell,{title:'내 서재 | DAECHI SKILLS',description:'내가 올린 손풀이와 모은 풀이를 확인하는 개인 서재입니다.',canonical:'',index:false}),'private, no-store');
  if(view==='note'){
   const a=editorialArticles[slug];
   if(a){
    let article='';try{article=await load(a.file,u.origin);}catch{}
    const description=pick(article,/<meta name="description" content="([^"]*)"/)||a.exam+' 풀이입니다.';
    const image=pick(article,/<meta property="og:image" content="([^"]*)"/);
    const headline=pick(article,/<h1>([^<]*)<\/h1>/);
    const title=a.exam+' 풀이'+(headline&&!headline.includes(a.exam)?' · '+headline:'')+' | DAECHI SKILLS';
    const body=`<main class="shell page-wrap"><h1>${esc(a.exam)}</h1><p>${esc(description)}</p><p><a href="${a.path}">풀이 전문 읽기</a> · <a href="/skills">대치동 스킬</a> · <a href="/exams">시험별 손풀이</a></p></main>`;
    return respond(applyHead(shell,{title,description,canonical:site+a.path,image,body}),'public, max-age=0, must-revalidate, s-maxage=300');
   }
   if(uuid.test(slug)){
    let p=null;try{p=await problem(slug);}catch{}
    if(p){
     const name=standardSolutionTitle(p)||p.title+' 손풀이';
     const description=name+'의 문제와 공개 손풀이를 확인하고 비교해 보세요.';
     const body=`<main class="shell page-wrap"><h1>${esc(name)}</h1><p>${esc(description)}</p><p><a href="/problems/${esc(p.id)}">문제와 손풀이 보기</a> · <a href="/exams">시험별 손풀이</a></p></main>`;
     return respond(applyHead(shell,{title:name+' | DAECHI SKILLS',description,canonical:site+'/problems/'+p.id,body}),'public, max-age=0, must-revalidate, s-maxage=300');
    }
   }
  }
  return respond(applyHead(shell,{title:'DAECHI SKILLS',description:'내 손풀이를 PDF·이미지로 보관하고, 좋은 손풀이를 탐색하고 수집하는 수학 아카이브.',canonical:'',index:false}),'private, no-store');
 };
}
