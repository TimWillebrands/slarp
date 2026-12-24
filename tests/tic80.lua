-- script: lua
-- What the Lua of apps/tic80 makes of the language, and what the console gives back to it. tests/tic80.slarp plays this.
-- What has to come out is in the manual of Lua 5.3. That leaves the length of a list with holes open: there it is what this one makes.

local n,bad=0,0
local function eq(a,b,what)
 n=n+1
 if a~=b or type(a)~=type(b) then bad=bad+1 trace("WRONG "..what..": "..tostring(a)..", not "..tostring(b)) end
end

eq(tostring(1),"1","int") eq(tostring(1.0),"1.0","float") eq(tostring(-0.0),"-0.0","neg zero") eq(tostring(1e15),"1e+15","1e15")
eq(tostring(1e14),"1e+14","1e14")
eq(tostring(123456.789),"123456.789","dec") eq(tostring(0.1),"0.1",".1") eq(tostring(1/3),"0.33333333333333","third")
eq(tostring(1e100),"1e+100","1e100")
eq(tostring(12345678901234.0),"12345678901234.0","14 digits") eq(tostring(2^53),"9.007199254741e+15","2^53") eq(tostring(0.0001),"0.0001","1e-4")
eq(tostring(0.00001),"1e-05","1e-5")
eq(tostring(1/0),"inf","inf") eq(tostring(-1/0),"-inf","-inf") eq(tostring(nil),"nil","nil") eq(tostring(true),"true","true")
eq(tostring(3.14159265358979),"3.1415926535898","pi")
eq(7//2,3,"//") eq(-7//2,-4,"-//") eq(7//-2,-4,"//-") eq(7.5//2,3.0,"f//") eq(-7%3,2,"-%") eq(7%-3,-2,"%-") eq(-7.5%2,0.5,"f%")
eq(5.5%-2,-0.5,"f%-") eq(3%math.huge,3.0,"%inf") eq(-3%math.huge,math.huge,"-%inf")
eq(1/2,0.5,"/") eq(4/2,2.0,"/f") eq(2^10,1024.0,"^") eq(2^-1,0.5,"^-") eq(-2^2,-4.0,"-^") eq(2^3^2,512.0,"^^")
eq(string.format("%.10f",32^1.6),"256.0000000000","32^1.6") eq(8^(1/3),2.0,"cube root")
eq(5&3,1,"&") eq(5|3,7,"|") eq(5~3,6,"~") eq(~0,-1,"bnot") eq(1<<4,16,"<<") eq(-1>>60,15,">>") eq(1<<64,0,"<<64") eq(1<<-1,0,"<<-1")
eq(6.0&3,2,"f&") eq(0xFF,255,"hex") eq(0x7fffffffffffffff+1,-9223372036854775807-1,"wrap")
eq(1==1.0,true,"1==1.0") eq(1<1.5,true,"<") eq("a"<"b",true,"s<") eq("a"<"B",false,"s<") eq("abc"<"abcd",true,"s<") eq("Z"<="Z",true,"s<=")
eq(2>1,true,">") eq(2>=3,false,">=")
eq("a"..1 ..2.0,"a12.0","..") eq("x".."y".."z","xyz","...") eq(#"hello",5,"#s") eq(#{1,2,3},3,"#t") eq(#{1,2,nil},2,"#t nil") eq(#{n=1},0,"#n")
eq(not nil,true,"not") eq(not 0,false,"not 0") eq(nil and 1,nil,"and") eq(false or "x","x","or") eq(1 and 2,2,"and") eq(nil or false,false,"or")
eq(1 and nil or 3,3,"tern")
local a,b,c=(function() return 1,2,3 end)() eq(a+b+c,6,"multi") a,b,c=((function() return 1,2,3 end)()) eq(b,nil,"paren")
a,b=1,2 a,b=b,a eq(a,2,"swap") eq(b,1,"swap")
local i=1 local t={10,20,30} i,t[i]=i+1,99 eq(t[1],99,"assign order") eq(i,2,"assign")
t={f=function(self,x) return self.k*x end,k=4} eq(t:f(3),12,"method") function t.g(x) return x+1 end function t:h(x) return self.k+x end
eq(t.g(1),2,"t.g") eq(t:h(1),5,"t:h")
t={[1]="a",[2]="b",[3]="c"} eq(#t,3,"hash to list") t[2.0]="z" eq(t[2],"z","float key") t={} t[1.5]=1 eq(t[1.5],1,"1.5 key") t[false]=2
eq(t[false],2,"false key") t[-1]=3 eq(t[-1],3,"-1 key")
t={} for k=10,1,-1 do t[k]=k end eq(#t,10,"reverse") t[10]=nil eq(#t,9,"shrink") t[5]=nil eq(#t,9,"hole") t[9]=nil t[8]=nil t[7]=nil t[6]=nil
eq(#t,4,"trim over hole")
local s=0 for k,v in pairs({1,2,3,x=10,y=20}) do s=s+v end eq(s,36,"pairs") s="" for k,v in ipairs({"a","b",nil,"d"}) do s=s..k..v end
eq(s,"1a2b","ipairs")
t={} for k=1,100 do t["k"..k]=k end for k,v in pairs(t) do if v%2==0 then t[k]=nil end end s=0 for k,v in pairs(t) do s=s+v end
eq(s,2500,"clear while pairs")
t={1,2,3,4,5,6} for k,v in pairs(t) do t[k]=nil end eq(next(t),nil,"clear list")
s=0 for k=1,3 do s=s+k end eq(s,6,"for") for k=3,1 do s=0 end eq(s,6,"for none") s=0 for k=1,0,-.25 do s=s+k end eq(s,2.5,"for f")
s=0 for k=1,2.9 do s=s+k end eq(s,3,"for f limit") s="" for k=1.0,3 do s=s..k end eq(s,"1.02.03.0","for f start")
s=0 while true do s=s+1 if s>5 then break end end eq(s,6,"while") repeat local q=s s=s-1 until q<3 eq(s,1,"repeat")
s=0 for x=1,3 do for y=1,3 do if y==2 then goto continue end s=s+x*y ::continue:: end end eq(s,24,"goto") do
local k=0 ::top:: k=k+1 if k<5 then goto top end eq(k,5,"goto back") end
local fs={} for k=1,3 do fs[k]=function() k=k+1 return k end end eq(fs[1]()+fs[1]()+fs[2](),8,"closures")
local function counter() local c=0 return function() c=c+1 return c end,function() return c end end local inc,get=counter() inc() inc()
eq(get(),2,"shared")
fs={} do local k=0 while k<3 do k=k+1 local j=k fs[k]=function() j=j+10 return j end if k==2 then goto out end end ::out:: end
eq(fs[1](),11,"closure loop") eq(fs[2](),12,"closure goto") eq(fs[1](),21,"closure loop 2")
local k2=0 repeat local z=k2 fs[k2]=function() return z end k2=k2+1 until z>=2 eq(fs[0]()+fs[1]()+fs[2](),3,"repeat closure")
local function fib(x) if x<2 then return x end return fib(x-1)+fib(x-2) end eq(fib(20),6765,"fib")
local function sum(x) if x==0 then return 0 end return x+sum(x-1) end eq(sum(3000),4501500,"deep")
G=5 local function chg() G=7 return 1 end eq(G+chg(),6,"global before call") G=5 eq(G+1,6,"global op") G={v=1}
local function newg() G={v=100} return 5 end G.v=newg() eq(G.v,100,"global table held")
eq(math.floor(-1.5),-2,"floor") eq(math.ceil(-1.5),-1,"ceil") eq(math.ceil(1.2),2,"ceil") eq(math.floor(3),3,"floor i") eq(math.abs(-3),3,"abs")
eq(math.abs(-3.5),3.5,"abs f") eq(math.max(1,2.5,2),2.5,"max") eq(math.min(3,1,2),1,"min") eq(math.sqrt(16),4.0,"sqrt")
eq(math.atan(1,-1),2.3561944901923448,"atan") eq(math.atan(-1),-0.78539816339744828,"atan1") eq(math.sin(0),0.0,"sin") eq(math.cos(0),1.0,"cos")
eq(("hello"):sub(2,3),"el","sub") eq(("hello"):sub(-3),"llo","sub-") eq(("hello"):sub(4,2),"","sub empty") eq(("hello"):sub(0),"hello","sub0")
eq(("hello"):sub(-100,2),"he","sub-100") eq(("aBc1"):upper(),"ABC1","upper") eq(("AbC"):lower(),"abc","lower") eq(("A"):byte(),65,"byte")
eq(("abc"):byte(-1),99,"byte-") eq(("abc"):byte(10),nil,"byte none") eq(string.len("abc"),3,"len")
eq(("hello world"):find("wor"),7,"find") a,b=("hello world"):find("o w") eq(b,7,"find end")
eq(("a.b"):find(".",1,true),2,"plain") eq(("abc"):find("%l",2),2,"find init") eq(("ABC"):find("%l"),nil,"find none")
eq(("XIV"):match("^[IVX]+$"),"XIV","match") eq(("XIVa"):match("^[IVX]+$"),nil,"match none")
eq(("the king, of"):match("^[^,]+"),"the king","match set") eq(("  x"):match("%s*x"),"  x","match *") eq(("aaa"):match("a-$"),"aaa","match -")
eq(("color colour"):gsub("colou?r","X"),"X X","gsub ?") eq(("a-b"):match("[%w%-]+"),"a-b","set esc") eq(("x5y"):match("%d"),"5","digit")
eq(("ab12"):match("[a-z]+%d*"),"ab12","mix")
a,b=("hello world"):gsub("%a+",function(w) if w=="hello" then return w:upper() end end) eq(a,"HELLO world","gsub f") eq(b,2,"gsub n")
eq((("abc"):gsub("","-")),"-a-b-c-","gsub empty") eq((("abc"):gsub("b",{b="[x]"})),"a[x]c","gsub t")
eq((("abc"):gsub("%w","%0%0",2)),"aabbc","gsub %0") eq((("x y"):gsub("%a",function(q) return (("m"..q):gsub("m","n")) end)),"nx ny","gsub nested")
s="" for ln in string.gmatch("one\ntwo\n\nthree","[^\n]+") do s=s..ln.."," end eq(s,"one,two,three,","gmatch")
eq(string.format("%.1f",0.25),"0.2","f .25") eq(string.format("%.1f",0.35),"0.3","f .35") eq(string.format("%.1f",9.96),"10.0","f carry")
eq(string.format("%5.2f|%-4d|%04d|%s|%%|%x",3.14159,7,42,"s",255)," 3.14|7   |0042|s|%|ff","format") eq(string.format("%d",3.0),"3","%d")
eq(string.format("%.0f",2.5),"2","f0") eq(string.format("%05d",-42),"-0042","neg pad")
t={5,2,8,1,9,3} table.sort(t) s="" for _,v in ipairs(t) do s=s..v end eq(s,"123589","sort") table.sort(t,function(p,q) return p>q end)
s="" for _,v in ipairs(t) do s=s..v end eq(s,"985321","sort >")
t={1,2,3} table.insert(t,4) table.insert(t,1,0) eq(#t,5,"insert") eq(t[1],0,"insert at") eq(table.remove(t),4,"remove")
eq(table.remove(t,1),0,"remove at") eq(#t,3,"removed") eq(t[1],1,"shifted") eq(table.remove({}),nil,"remove none") t={"only"} table.remove(t,1)
eq(#t,0,"empty")
eq("\65\x42\z
   C\n\"\'\\",'AB'.."C\n\"'\\","escapes") eq([[
long]],"long","long") eq([==[a]]b]==],"a]]b","long =") --[[ a
comment ]] eq(1e2,100.0,"exp") eq(.5,0.5,".5") eq(3.,3.0,"3.")
t={(function() return 1,2,3 end)()} eq(#t,3,"open list") t={(function() return 1,2,3 end)(),9} eq(#t,2,"cut list")
t={0,(function() return 1,2 end)()} eq(t[3],2,"open tail") eq(math.max((function() return 1,5,2 end)()),5,"open args")
t={} for k=1,120 do t[k]=k end
local u={1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,x=1,56}
eq(#u,56,"over 50") eq(u[51],51,"51") eq(u[56],56,"56")
eq(type(print),"function","type f") eq(type(nil),"nil","type nil") eq(type({}),"table","type t") eq(type("") ,"string","type s")
eq(type(1.5),"number","type n") eq(type(true),"boolean","type b")
local x5=nil eq((x5 or {}).y,nil,"or index") eq(a and a or 5,a,"and or same") local z1=(1>2) eq(z1,false,"cmp value") z1=1>2 or 3
eq(z1,3,"cmp or") z1=not(1>2) eq(z1,true,"not cmp") z1=(a==b)==false eq(z1,true,"cmp cmp")
-- the collector: much garbage, with live things in all places
local keep={} for r=1,300 do local g={} for q=1,200 do g[q]={q,name="n"..q,f=function() return q+r end} end keep[r%7+1]=g end
local good=true for r=1,7 do for q=1,200 do local g=keep[r] if g then
local e=g[q] if e[1]~=q or e.name~="n"..q or e.f()<=q then good=false end end end end eq(good,true,"collector")
t={} for k=1,2000 do t[k]={v=(k*7919)%2003} end table.sort(t,function(p,q)
local junk={p,q,p.v.."x"} return p.v<q.v end) good=true for k=2,2000 do if t[k-1].v>t[k].v then good=false end end eq(good,true,"sort with garbage")
local tk={} local key1,key2={}, {} tk[key1]=1 tk[key2]=2 for r=1,30000 do local g={r} end eq(tk[key1]+tk[key2],3,"table keys move")
local rs=true for r=1,1000 do local v=math.random(3,5) if v<3 or v>5 or type(v)~="number" then rs=false end
local w=math.random() if w<0 or w>=1 then rs=false end end eq(rs,true,"random")

-- registers: what is before a call, after it, and what jumps over it
local function id(v) return v end
local function two(p,q) return p,q end
local function swap(p,q) p,q=id(p),id(q) return p,q end a,b=swap(2,47) eq(a,2,"calls to locals") eq(b,47,"calls to locals 2")
local function set3(p,q,r) p,q,r=id(p),two(q,r) return p*100+q*10+r end eq(set3(1,2,3),123,"call and open call to locals")
local function either(v) return "<"..(v and "yes" or (id("no")..">")) end eq(either(true),"<yes","join with jumps") eq(either(nil),"<no>","join with jumps 2")
local function last(v) local r=v and 0 or id(5) return r end eq(last(true),0,"jump over a call") eq(last(false),5,"jump to a call")
local function open(v) return v or two(1,2) end a,b=open(nil) eq(a,1,"call after or") eq(b,nil,"one of a call after or")
local function any(v,w) local r=id(v) or id(w) or id(false) return r end eq(any(false,3),3,"calls in or") eq(any(false,false),false,"calls in or 2")
t={id(1) and two(2,3)} eq(#t,1,"call after and in a list")

-- the console
cls(3) eq(pix(5,5),3,"pix") eq(pix(-1,0),0,"pix outside") pix(5,5,9) eq(pix(5,5),9,"pix with a color") pix(6.9,5.2,8) eq(pix(6,5),8,"pix cut")
clip(10,10,5,5) cls(7) eq(pix(9,9),3,"outside clip") eq(pix(10,10),7,"inside clip") clip() rect(0,0,2,1,12) eq(pix(1,0)*100+pix(2,0),1203,"rect")
eq(print("abc",0,0,15),18,"print") eq(print("abc",0,0,15,false,2),36,"print scale") eq(print("abc",0,0,15,true,1,true),12,"print small") eq(print(12.5),20,"print a number")
mset(3,4,77) eq(mget(3,4),77,"mget") eq(mget(-1,0),0,"mget outside") fset(5,2,true) eq(fget(5,2),true,"fget") eq(fget(5,1),false,"fget 2")
poke(0x4000,0xAB) eq(peek(0x4000),171,"peek") eq(peek4(0x8000),11,"peek4") eq(peek(0x8001,4),10,"peek with 4 bits") poke4(0x8000,1) eq(peek(0x4000),0xA1,"poke4")
memset(0x4000,5,3) memcpy(0x4010,0x4000,2) eq(peek(0x4011)*10+peek(0x4012),50,"memcpy")
eq(pmem(3),0,"pmem") eq(pmem(3,4000000000),0,"pmem gives the old one") eq(pmem(3),4000000000,"pmem kept") pmem(3,-1) eq(pmem(3),0xFFFFFFFF,"pmem -1")
eq(vbank(1),0,"vbank") eq(vbank(0),1,"vbank back") eq(btn(0),false,"btn") eq(btn(),0,"btn all") eq(btnp(0),false,"btnp") eq(btnp(),0,"btnp all") eq(key(1),false,"key")
eq(type(time()),"number","time")
-- numbers that are far too large only have to come to an end
circ(120,68,1e300,2) rect(0/0,1/0,-1/0,1<<62,1) line(1e30,-1e30,0,0/0,3) spr(-5,1e9,2.5) print(nil,"x",{},true)

function BOOT() trace(n.." checks, "..bad.." wrong") end
local frame=0
function TIC()
 frame=frame+1
 if frame==1 then trace("BOOT was first") end
 if frame==3 then trace("up "..tostring(btn(0))..", all "..btn()..", just now "..tostring(btnp(0))) exit() end
end
function SCN(l) if frame==1 and (l==0 or l==135) then trace("line "..l) end end
function BDR(l) if frame==1 and (l==0 or l==143) then trace("line "..l.." with the border") end end
