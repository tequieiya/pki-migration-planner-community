#!/usr/bin/env python3
"""Read-only public deployment HTTP header and static asset verification."""
import argparse, urllib.request, urllib.parse, ssl
p=argparse.ArgumentParser();p.add_argument('url',help='Public HTTPS base URL, e.g. https://example.pages.dev/');a=p.parse_args()
u=urllib.parse.urlparse(a.url)
if u.scheme!='https' or not u.netloc or u.username or u.password: p.error('A public HTTPS URL is required')
origin=f'{u.scheme}://{u.netloc}'
for path in ['/','/app.js','/style.css']:
 req=urllib.request.Request(origin+path,headers={'User-Agent':'PKI-Planner-Deployment-Check/1.0'})
 try:
  with urllib.request.urlopen(req,timeout=12,context=ssl.create_default_context()) as r:
   headers=r.headers; body=r.read(1024*1024); print(path,'HTTP',r.status,'bytes sampled',len(body))
   if path=='/':
    csp=headers.get('Content-Security-Policy',''); print('CSP',csp or 'MISSING')
    for token in ["default-src 'none'","connect-src 'none'","script-src 'self'","object-src 'none'"]:
     print('PASS' if token in csp else 'FAIL',token)
    for name in ['X-Content-Type-Options','Referrer-Policy','Permissions-Policy']:
     print(name,headers.get(name,'MISSING'))
 except Exception as e: print('FAIL',path,str(e))
print('Note: this does not inspect runtime network traffic or prove absence of data exfiltration.')
