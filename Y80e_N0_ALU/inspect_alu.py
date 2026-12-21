import sys,re,collections
s=open(sys.argv[1],encoding="utf-8",errors="replace").read()
pat=r"\bALU\s+(\S+)\s*\((.*?)\);\s*defparam\s+\S+\.ALU_MODE\s*=\s*(\d+);"
rows=[]
for name,body,mode in re.findall(pat,s,re.S):
 p=dict(re.findall(r"\.(\w+)\s*\(\s*([^()]+?)\s*\)",body)); rows.append((name,mode,p))
print("ALU count/modes:",len(rows),dict(collections.Counter(r[1] for r in rows)))
byout={p.get("COUT"):n for n,m,p in rows if p.get("COUT")}
prev={n:byout.get(p.get("CIN")) for n,m,p in rows}
for n in prev:
 chain=[n]; q=prev[n]
 while q and q not in chain: chain.append(q); q=prev.get(q)
 if len(chain)>=16 and not any(prev[x]==n for x in prev): print("chain",len(chain)," -> ".join(reversed(chain)))
lengths=[]
for n in prev:
 chain=[n]; q=prev[n]
 while q and q not in chain: chain.append(q); q=prev.get(q)
 lengths.append(len(chain))
print('Longest logical chain:',max(lengths,default=0))
