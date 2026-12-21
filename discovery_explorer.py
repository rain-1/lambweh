"""Build a self-contained discovery matrix explorer from the two result CSVs."""

import csv
import json
from pathlib import Path

BASE = Path(__file__).resolve().parent / "results/discovery"
METHODS = {
    "direct": ["Direct evaluation", "entries", "weak steps"],
    "shared": ["Shared evaluation", "nodes", "cycle length"],
    "iter": ["Iteration", "judgments", "invariants"],
    "probe": ["Probe order", "probes", ""],
    "flow": ["Control flow", "states / sites", ""],
    "ctl": ["Bounded environments", "states", "environments"],
    "index": ["Indexed induction", "entry steps", "lemma"],
    "pairs": ["Doubling pairs", "trace sum", "indices"],
    "lazy": ["Lazy flow", "cells", "policy"],
}


def build(base=BASE):
    attempts = {}
    with (base / "attempts.csv").open() as f:
        for r in csv.DictReader(f):
            key = r["id"], r["method"]
            if key in attempts:
                raise ValueError(key)
            attempts[key] = [
                r[k] for k in ("answer", "units", "steps", "nf_bits", "aux", "cpu_ns")
            ]
    data = []
    with (base / "matrix.csv").open() as f:
        for row in csv.DictReader(f):
            values = []
            for method in METHODS:
                entry = attempts.pop((row["id"], method))
                if entry[0] != row[method]:
                    raise ValueError(row)
                values.append(entry)
            if int(row["wins"]) != sum(v[0] in ("halt", "diverge") for v in values):
                raise ValueError(row)
            data.append(
                [row[k] for k in ("id", "input", "mode", "panel", "group", "reference")]
                + [values]
            )
    if attempts:
        raise ValueError("unmatched attempts")
    payload = json.dumps([METHODS, data], separators=(",", ":")).replace("<", "\\u003c")
    return HTML.replace("/*DATA*/", payload)


HTML = r"""<!doctype html>
<html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Lambweh · Discovery matrix</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#f6f5f0;color:#183737;font:15px/1.5 system-ui,sans-serif}
main{max-width:1390px;margin:auto;padding:28px 4vw}h1{font:normal clamp(36px,5vw,62px)/1.07 Georgia,serif;margin:12px 0}
h2{font-size:18px;margin:0 0 10px}p{margin:6px 0 16px}.small,small{font-size:13px;color:#516766}
.kicker{font:600 12px monospace;letter-spacing:2px;color:#08645d}button,input,select{font:inherit;color:inherit;cursor:pointer;background:white;border:1px solid #b6c4bd;padding:7px 10px;border-radius:6px}input[type=search]{cursor:text;width:100%}
button:disabled{opacity:.45;cursor:default}button:hover:enabled,.active{background:#e2eee8}button:focus-visible,input:focus-visible,select:focus-visible{outline:3px solid #db963f}
header,.flex{display:flex;align-items:center;justify-content:space-between;gap:8px;flex-wrap:wrap}
.filters{display:grid;grid-template-columns:2fr repeat(4,1fr);gap:10px;margin:20px 0}
label{font-size:13px;font-weight:600;display:block}select,input{font-weight:400;display:block;width:100%;margin-top:4px}
.stats{color:white;background:#123e40;padding:15px 20px;display:grid;grid-template-columns:repeat(4,1fr);gap:12px;border-radius:12px;margin:12px 0 16px;font-size:13px}
.stats b{font:normal 32px Georgia,serif;display:block;color:#ffdf9a}
.grid{display:grid;grid-template-columns:minmax(0,5fr) minmax(0,6fr);gap:16px;margin:16px 0}
section{padding:17px;background:#fff;border:1px solid #dfe4df;border-radius:12px;min-width:0}
.scroll{overflow:auto}table{border-collapse:collapse;width:100%;font-size:13px;white-space:nowrap;font-variant-numeric:tabular-nums}
th{text-align:left;color:#536969;font-weight:600}th,td{padding:8px 6px;border-bottom:1px solid #e8ede7;text-align:right}
td:first-child,th:first-child{text-align:left}td button{font:inherit;padding:4px 7px;text-align:left}button.pick{font-family:monospace}
td:first-child label{display:flex;gap:7px;align-items:center}input[type=checkbox]{margin:0;width:16px;height:16px;accent-color:#08675f}
.halt{color:#006651;background:#d9f3e7}.diverge{color:#8f3830;background:#ffe4d8}.unknown,.skip{color:#607271}
mark{padding:2px 6px;border-radius:4px;background:transparent}code{overflow-wrap:anywhere;white-space:normal}
#bits{display:block;background:#f1f5f1;padding:10px;border-radius:7px;font:14px/1.6 monospace;margin:8px 0}
.dim{opacity:.52}#detail p{margin:8px 0}#detail td{max-width:205px;white-space:normal;overflow-wrap:anywhere}
#results .scroll{max-height:490px}#results thead{position:sticky;top:0;background:white;z-index:1}
@media(max-width:1000px){.grid{grid-template-columns:1fr}.filters{grid-template-columns:1fr 1fr}.filters label:first-child{grid-column:span 2}}
@media(max-width:560px){main{padding:18px 10px}.stats{grid-template-columns:1fr 1fr}section{padding:11px}}
</style>
<main>
<header><span class="kicker">LAMBWEH / DISCOVERY</span><button id="reset">Reset all</button></header>
<h1>Which proofs travel?</h1>
<p>Choose methods to compare their reach on closed binary lambda terms. Select a program below to inspect every attempt.</p>
<div class="filters">
<label>Find by bits, ID or group<input id="search" type="search" placeholder="Try 01000110 or mystery"></label>
<label>Question<select id="mode"><option value="">Both modes</option><option value="head">Weak head</option><option value="full">Full normalization</option></select></label>
<label>Panel<select id="panel"></select></label>
<label>Reference<select id="ref"><option value="">Any verdict</option><option>halt</option><option>diverge</option><option>unknown</option></select></label>
<label>Selected methods<select id="match"><option value="">All cases</option><option value="miss">Unanswered</option><option value="sole">One winner</option><option value="multi">Multiple winners</option><option value="any">Any answer</option></select></label>
</div>
<div class="stats" id="stats" aria-live="polite"></div>
<div class="grid">
<section><div class="flex"><h2>Method coverage</h2><div><button id="all">All</button> <button id="none">None</button></div></div>
<p class="small">Wins include proposals on open references. Sole means only one selected method answered. Off methods show potential wins on the displayed rows.</p>
<div class="scroll"><table><thead><tr><th>Include</th><th>Wins</th><th>Sole</th><th>Median units</th><th>µs / try</th></tr></thead><tbody id="methods"></tbody></table></div>
<p class="small">Units differ by method and cover winning attempts only. Mean CPU time includes misses. Lazy flow ran in batches without individual timings.</p>
</section>
<section id="detail"></section>
</div>
<section id="results"><div class="flex"><h2>Case browser</h2><div><button id="prev">Previous</button> <span id="page"></span> <button id="next">Next</button></div></div>
<p class="small">H = halt · D = diverge · – = unknown · × = skipped. The reference is the frozen benchmark label. A miss does not change it.</p>
<div class="scroll"><table><thead id="labels"></thead><tbody id="cases"></tbody></table></div></section>
<p class="small">One row per question. Related programs can occur more than once. These panels were selected to compare techniques and are not a uniform sample of all programs. Search and calculations stay in this file.</p>
</main>
<script>
"use strict";
const [info,raw]=/*DATA*/;
const keys=Object.keys(info), rows=raw.map(([id,b,mode,panel,group,ref,a])=>({id,b,mode,panel,group,ref,a}));
const win=v=>v[0]==="halt"||v[0]==="diverge";
const esc=s=>String(s).replaceAll("&","&amp;").replaceAll("<","&lt;").replaceAll(">","&gt;").replaceAll('"',"&quot;");
const fmt=n=>n.toLocaleString("en-US"), $=id=>document.getElementById(id);
const badge=v=>'<mark class="'+esc(v)+'">'+esc(v)+'</mark>';
const selected=new Set(keys);
let page=0,focusId="",perPage=40;
function subset(query,mode,panel,ref,match){
 return rows.filter(r=>(!mode||r.mode===mode)&&(!panel||r.panel===panel)&&(!ref||r.ref===ref)&&
 (!query||[r.b,r.id,r.group].some(v=>v.toLowerCase().includes(query)))).map(r=>{
 const hits=r.a.flatMap((v,i)=>selected.has(keys[i])&&win(v)?[keys[i]]:[]);
 return {...r,hits};
 }).filter(r=>!match||({miss:r.hits.length===0,sole:r.hits.length===1,multi:r.hits.length>1,any:r.hits.length>0})[match]);
}
function metric(list,i){
 const tried=list.map(r=>r.a[i]), units=tried.filter(win).map(v=>Number(v[1])).sort((a,b)=>a-b);
 const cpu=tried.filter(v=>v[5]!=="").map(v=>Number(v[5]));
 const n=units.length;
 return [n,list.filter(r=>r.hits.length===1&&r.hits[0]===keys[i]).length,
 n?fmt((units[Math.floor((n-1)/2)]+units[Math.floor(n/2)])/2):"—",
 cpu.length?(cpu.reduce((a,b)=>a+b,0)/cpu.length/1000).toFixed(1):"—"];
}
function detail(r){
 if(!r){$("detail").textContent="No matching cases. Try changing a filter.";return}
 const a=r.a.map(([v,u,steps,nf,aux,ns],i)=>{
 const [name,unit,desc]=info[keys[i]];
 const details=[u!==""?u+" "+unit:"",aux!==""?desc+" "+aux:"",steps!==""?steps+" steps":"",nf!==""?nf+" output bits":""].filter(Boolean).join(" · ");
 return '<tr class="'+(selected.has(keys[i])?"":"dim")+'"><td>'+esc(name)+'</td><td>'+badge(v)+'</td><td>'+esc(details||"—")+'</td><td>'+(ns?(ns/1000).toFixed(1):"—")+'</td></tr>';
 }).join("");
 $("detail").innerHTML='<h2>Selected program · '+r.b.length+' bits</h2><code id="bits">'+esc(r.b)+'</code><p>'+esc(r.mode+" / "+r.panel+" / "+r.group)+' · reference '+badge(r.ref)+'</p><small>'+esc(r.id)+'</small><div class="scroll"><table><thead><tr><th>Method</th><th>Answer</th><th>Work</th><th>µs</th></tr></thead><tbody>'+a+'</tbody></table></div>';
}
function draw(){
 const list=subset($("search").value.trim().toLowerCase(),$("mode").value,$("panel").value,$("ref").value,$("match").value);
 const solved=list.filter(r=>r.hits.length),proposed=solved.filter(r=>r.ref==="unknown").length;
 $("stats").innerHTML=[[list.length,"Questions"],[solved.length-proposed,"Reference matches"],[proposed,"Open proposals"],[list.length-solved.length,"Unanswered"]].map(([n,s])=>"<div><b>"+fmt(n)+"</b>"+s+"</div>").join("");
 $("methods").innerHTML=keys.map((k,i)=>'<tr><td><label><input type="checkbox" data-method="'+k+'" '+(selected.has(k)?"checked":"")+'>'+esc(info[k][0])+'</label></td>'+metric(list,i).map((v,j)=>'<td title="'+(j===2?info[k][1]:"")+'">'+(j===1&&!selected.has(k)?"—":v)+'</td>').join("")+'</tr>').join("");
 const pages=Math.max(1,Math.ceil(list.length/perPage));
 page=Math.min(page,pages-1);
 $("page").textContent=(page+1)+" / "+pages;$("prev").disabled=!page;$("next").disabled=page===pages-1;
 const visible=list.slice(page*perPage,(page+1)*perPage);
 const item=visible.find(r=>r.id===focusId)||visible[0];focusId=item?.id||"";
 detail(item);
 $("labels").innerHTML="<tr><th>Program</th><th>Mode</th><th>Group</th><th>Ref</th><th>Wins</th>"+keys.filter(k=>selected.has(k)).map(k=>"<th>"+k+"</th>").join("")+"</tr>";
 $("cases").innerHTML=visible.map(r=>'<tr class="'+(r.id===focusId?"active":"")+'"><td><button class="pick" data-id="'+esc(r.id)+'">'+esc(r.b)+'</button></td><td>'+esc(r.mode)+'</td><td>'+esc(r.group)+'</td><td>'+badge(r.ref)+'</td><td>'+r.hits.length+'</td>'+r.a.map(([v],i)=>selected.has(keys[i])?'<td class="'+esc(v)+'">'+({unknown:"–",skip:"×",halt:"H",diverge:"D"})[v]+'</td>':"").join("")+'</tr>').join("");
}
$("panel").innerHTML='<option value="">All panels</option>'+[...new Set(rows.map(r=>r.panel))].sort().map(v=>"<option>"+esc(v)+"</option>").join("");
function change(){page=0;focusId="";draw();$("results").querySelector(".scroll").scrollTop=0}
for(const id of ["search","mode","panel","ref","match"])$(id).oninput=change;
$("methods").onchange=e=>{const k=e.target.dataset.method;if(k){e.target.checked?selected.add(k):selected.delete(k);change();$("methods").querySelector('[data-method="'+k+'"]').focus()}};
$("none").onclick=()=>{selected.clear();change()};
$("all").onclick=()=>{keys.forEach(k=>selected.add(k));change()};
$("reset").onclick=()=>{for(const id of ["search","mode","panel","ref","match"])$(id).value="";$("all").onclick()};
$("cases").onclick=e=>{if(e.target.dataset.id){focusId=e.target.dataset.id;draw()}};
for(const [id,d] of [["next",1],["prev",-1]])$(id).onclick=()=>{page+=d;draw();$("results").querySelector(".scroll").scrollTop=0};
draw();
</script></html>"""


if __name__ == "__main__":
    path = BASE / "explorer.html"
    path.write_text(build())
    print(path)
