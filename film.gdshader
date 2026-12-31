shader_type canvas_item;
render_mode unshaded;
uniform sampler2D gambar : hint_screen_texture, filter_linear, repeat_disable;
uniform float gangguan = 0.0;
uniform float gelap = 0.0;
uniform float hujan = 0.0;
uniform float menu = 0.0;
float acak(vec2 titik){
 return fract(52.982 * fract(dot(titik, vec2(0.06711056,0.00583715))));
}
void fragment(){
 vec2 uv = SCREEN_UV;
 float derau = acak(FRAGCOORD.xy + floor(TIME*24.)*19.);
 uv.x += (acak(vec2(floor(uv.y*170.),floor(TIME*28.)))-0.5)*gangguan*0.027;
 vec2 simpang = (uv-.5)*(.002+gangguan*.018);
 vec3 dasar=texture(gambar,uv).rgb;
 dasar.r=texture(gambar,uv+simpang).r;
 dasar.b=texture(gambar,uv-simpang).b;
 float terang=dot(dasar,vec3(.23,.69,.08));
 dasar=mix(vec3(terang),dasar,.83);
 dasar=(dasar-.17)*1.15+.164;
 dasar*=1.-.54*smoothstep(.29,.74,length(uv-.5));
 dasar+=vec3(.005,.009,.013);
 dasar+=(derau-.5)*(.043+gangguan*.17);
 if (hujan>0.){
  vec2 jalur=vec2((uv.x+uv.y*.13)*270.,uv.y*6.);
  float ac=acak(vec2(floor(jalur.x),3.0));
  jalur.y-=TIME*(3.+ac*2.)+ac*240.;
  float rintik=(1.-smoothstep(0.,.15,abs(fract(jalur.x)-.5)))*(1.-smoothstep(0.,.14,fract(jalur.y)));
  dasar+=vec3(.13,.15,.17)*rintik*step(.72,ac);
 }
 dasar*=1.-menu*.86*(1.-smoothstep(.02,.68,uv.x));
 COLOR=vec4(dasar*(1.-gelap),1.);
}

