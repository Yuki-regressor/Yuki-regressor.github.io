import{Et as e,a as t,dt as n,ft as r,it as i,jt as a,kt as o,o as s,tt as c}from"./index-DZYz0VuI.js";var l=a(),u=o(),d=700,f=60,p=40;function m(){let a=(0,l.useRef)(null);return(0,l.useEffect)(()=>{let o=a.current;if(!o)return;let l=window.matchMedia(`(prefers-reduced-motion: reduce)`).matches,u=new e({alpha:!0,antialias:!1,powerPreference:`low-power`});u.setPixelRatio(Math.min(window.devicePixelRatio||1,1.5)),o.appendChild(u.domElement);let m=new n,h=new c(55,1,.1,200),g=new Float32Array(d*3),_=new Float32Array(d);for(let e=0;e<d;e++)g[e*3]=(Math.random()-.5)*70,g[e*3+1]=(Math.random()-.5)*p,g[e*3+2]=-Math.random()*f-4,_[e]=Math.random();let v=new s;v.setAttribute(`position`,new t(g,3)),v.setAttribute(`seed`,new t(_,1));let y={time:{value:0},scroll:{value:0},scale:{value:1}},b=new r({uniforms:y,transparent:!0,depthWrite:!1,blending:2,vertexShader:`
        attribute float seed;
        uniform float time, scroll, scale;
        varying float vTw;
        void main() {
          vec3 p = position;
          // slow upward drift and a lazy side sway, then wrap inside the box so the dust never runs out
          p.y = mod(p.y + time * (0.25 + seed * 0.35) + scroll + ${(p/2).toFixed(1)}, ${p.toFixed(1)}) - ${(p/2).toFixed(1)};
          p.x += sin(time * 0.3 + seed * 40.0) * 0.6;
          vec4 mv = modelViewMatrix * vec4(p, 1.0);
          gl_Position = projectionMatrix * mv;
          gl_PointSize = min(scale * (3.0 + seed * 6.0) * (60.0 / -mv.z), 90.0); // near motes become soft bokeh
          vTw = 0.55 + 0.45 * sin(time * (1.0 + seed * 2.0) + seed * 60.0); // twinkle
        }`,fragmentShader:`
        varying float vTw;
        void main() {
          float d = length(gl_PointCoord - 0.5);
          float a = smoothstep(0.5, 0.0, d);
          gl_FragColor = vec4(vec3(1.0, 0.82, 0.45) * (0.6 + a), a * a * vTw * 0.85);
        }`});m.add(new i(v,b));let x=()=>{let e=window.innerWidth,t=window.innerHeight;u.setSize(e,t,!1),h.aspect=e/t,h.updateProjectionMatrix(),y.scale.value=t/800};x(),window.addEventListener(`resize`,x);let S=0,C=performance.now(),w=()=>{y.time.value=l?0:(performance.now()-C)/1e3,y.scroll.value=window.scrollY*.012,u.render(m,h),S=requestAnimationFrame(w)};return w(),()=>{cancelAnimationFrame(S),window.removeEventListener(`resize`,x),v.dispose(),b.dispose(),u.dispose(),u.domElement.remove()}},[]),(0,u.jsx)(`div`,{ref:a,"aria-hidden":`true`,className:`pointer-events-none fixed inset-0 z-[5] [&>canvas]:block [&>canvas]:h-full [&>canvas]:w-full`})}export{m as default};