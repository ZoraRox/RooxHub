--// Protected by Zerofuscator v1.0 [https://dsc.gg/zeroimpact]

return setmetatable({}, {__call=function()
local LDExp        = math.ldexp or function(a,b) return a * 2 ^ b end;
local Floor        = math and math.floor or function(n) return n - (n % 1) end;
local PCall = pcall;
local Frexp        = math and math.frexp;
local GetFEnv      = getfenv or function() return _ENV end;
local TypeOf = typeof;
local Find         = string.find;
local ToNumber = tonumber;
local GetMetatable = getmetatable;
local Byte         = string.byte;
local Rawequal = rawequal;
local Gsub         = string.gsub;
local Unpack = unpack or table.unpack;
local Tostring = tostring;
local Concat       = table.concat;
local Dbg = debug;
local Rawget = rawget;
local CoYield      = coroutine.yield;
local _W0_ = workspace;
local CoResume     = coroutine.resume;
local Insert       = table.insert;
local Rawset = rawset;
local Sort         = table.sort;
local CoCreate     = coroutine.create;
local Sub          = string.sub;
local Setfenv = setfenv;
local Next = next;
local Type = type;
local _I0_ = Instance;
local Setmetatable = setmetatable;
local Char         = string.char;
local Select       = select;
local Error = error;
local _G0_ = game;
local Xpcall = xpcall;
local _rqT = {};
local function _rqRaw(a, b)
  local ta = Type(a);
  if ta ~= Type(b) then return false end;
  if ta == 'nil' then return true end;
  if ta == 'number' and (a ~= a or b ~= b) then return false end;
  _rqT[a] = true;
  local r = (_rqT[b] == true);
  _rqT[a] = nil;
  return r;
end;
local _H0_ = {
  [14]=(CFrame and CFrame.fromMatrix or nil),
  [15]=Tostring,
  [9]=(Type(table)=='table' and table.unpack or nil),
  [7]=(utf8 and utf8.nfcnormalize or nil),
  [6]=Char,
  [19]=(Dbg and Dbg.info or nil),
  [10]=Unpack,
  [3]=(_I0_ and _I0_.new or nil),
  [4]=GetMetatable,
  [21]=(buffer and buffer.tostring or nil),
  [13]=_I0_,
  [22]=_W0_,
  [23]=(task and task.spawn or nil),
  [20]=TypeOf,
  [11]=ToNumber,
  [8]=_G0_,
  [18]=Setmetatable,
  [16]=(buffer and buffer.readstring or nil),
  [1]=(Random and Random.new or nil),
  [12]=(buffer and buffer.writeu32 or nil),
  [2]=(Vector3 and Vector3.new or nil),
  [17]=(Color3 and Color3.fromRGB or nil),
  [5]=Concat
};
local HasB32 = Type(bit32)=='table' and bit32.rshift~=nil and bit32.extract~=nil and bit32.band~=nil and bit32.lshift~=nil and bit32.bxor~=nil;
local HasBuf = (Type(buffer)=='table' and buffer.create and buffer.writeu8 and buffer.writeu16 and buffer.readu32 and buffer.fromstring and buffer.tostring and buffer.writeu32 and buffer.copy and buffer.readu8 and buffer.readstring and buffer.readu16) and true or false;
local B32Xor = HasB32 and bit32.bxor or nil;
local _BF_ = HasBuf and {[13]=buffer.writeu16,[6]=buffer.readu16,[9]=buffer.writeu8,[15]=buffer.readu32,[12]=buffer.readstring,[1]=buffer.create,[18]=buffer.copy,[11]=buffer.readu8,[4]=(Type(table)=='table' and table.create or nil),[3]=buffer.fromstring,[14]=buffer.writeu32,[19]=buffer.readf64} or {};
local CHR_ = {};
for _ci = 0, 255 do CHR_[_ci] = Char(_ci) end;
local POW2_ = {[0] = 1};
for _pi = 1, 32 do POW2_[_pi] = POW2_[_pi - 1] * 2 end;
local ZI_ST_TAG, _EMPTY, _UV_K = {}, {}, {};
local _UV_MT = {
  [Char(95)..'_index'] = function(s, k) local v = Rawget(s, _UV_K)[k]; return v[1][v[2]]; end,
  ['_'..'_newindex'] = function(s, k, x) local v = Rawget(s, _UV_K)[k]; v[1][v[2]] = x; end,
  [Char(95)..'_metatable'] = false,
};
local B85Alphabet;
local B85_LUT, B85_PBUF;
local ByteString, P_HASH_, P_HASH2_;
local _baseEnv, _atCore, _atSnap;
local _atW, _atSeal, _atW3b, _atO, _atRan = {0,0,0,0,0,0}, {}, {0,0,0,0}, {0,0,0,0}, 0;
local BitXOR, gBit, _R, _CloseUV, LZSSDecompress, Base85Decode, PayloadHash, _g0Run, _dc, _chkH0, _AT_PING, _atGuard, _OVM_EXEC;
PayloadHash = function(s)
  local h1,h2=1603176433,1831333709;local n=#s;
  local full=n-(n%4);
  if HasBuf and HasB32 then
    local bFrom,bRu32,bRu8=_BF_[3],_BF_[15],_BF_[11];
    local bxor,rsh=B32Xor,bit32.rshift;
    local flr=Floor;
    local b=bFrom(s);local i=0;local full16=n-(n%16);
    while i<full16 do
      local w0=bRu32(b,i);local w1=bRu32(b,i+4);local w2=bRu32(b,i+8);local w3=bRu32(b,i+12);
      h1=(h1*86341+w0*12735+w1*34081+w2+34)%4294532141;
      h2=(bxor(h2,h1)*126501+w3*60167+w2*46067+w1+w0+86)%4294532141;
      i=i+16;
    end
    while i<full do
      local w=bRu32(b,i);
      local x=bxor(h1,w);
      h1=(x*86341+bxor(h2,rsh(x,10))+34)%4294532141;
      h2=(bxor(h2,(h1%65536)*60167)*126501+(w%60443)+86)%4294532141;
      i=i+4;
    end
    while i<n do
      local c=bRu8(b,i);
      h1=(bxor(h1,c*257)*86341+h2+48)%4294532141;
      h2=(bxor(h2,h1%65536)*126501+c+79)%4294532141;
      i=i+1;
    end
    for _=1,7 do
      h1=(bxor(h1,flr(h2/65536)+(h2%65536)*65536)*86341+h2+222)%4294532141;
      h2=(bxor(h2,rsh(h1,10))*126501+h1+231)%4294532141;
    end
    return h1,h2;
  end
  local i=1;local full16=n-(n%16);local p24=POW2_[24];
  while i<=full16 do
    local a0,b0,c0,d0,a1,b1,c1,d1,a2,b2,c2,d2,a3,b3,c3,d3=Byte(s,i,i+15);
    local w0=a0+b0*256+c0*65536+d0*p24;
    local w1=a1+b1*256+c1*65536+d1*p24;
    local w2=a2+b2*256+c2*65536+d2*p24;
    local w3=a3+b3*256+c3*65536+d3*p24;
    h1=(h1*86341+w0*12735+w1*34081+w2+34)%4294532141;
    h2=(BitXOR(h2,h1)*126501+w3*60167+w2*46067+w1+w0+86)%4294532141;
    i=i+16;
  end
  while i<=full do
    local a,b,c,d=Byte(s,i,i+3);
    local w=a+b*256+c*65536+d*p24;
    local x=BitXOR(h1,w);
    h1=(x*86341+BitXOR(h2,Floor(x/1024))+34)%4294532141;
    h2=(BitXOR(h2,(h1%65536)*60167)*126501+(w%60443)+86)%4294532141;
    i=i+4;
  end
  while i<=n do
    local c=Byte(s,i);
    h1=(BitXOR(h1,c*257)*86341+h2+48)%4294532141;
    h2=(BitXOR(h2,h1%65536)*126501+c+79)%4294532141;
    i=i+1;
  end
  for _=1,7 do
    h1=(BitXOR(h1,Floor(h2/65536)+(h2%65536)*65536)*86341+h2+222)%4294532141;
    h2=(BitXOR(h2,Floor(h1/1024))*126501+h1+231)%4294532141;
  end
  return h1,h2;
end;
_chkH0 = function()
  if _H0_[20]==nil then return false end;
  local function _envPure(_e, _k, _exp)
    if Type(_e)~='table' then return false end;
    local _kI, _kN = Char(95)..'_index', '__n'..'ewindex';
    local _cur, _hops, _seen = _e, 0, {};
    local _found, _locked, _hasMt = false, false, false;
    while _cur ~= nil do
      if _hops > 12 or _seen[_cur] or Type(_cur)~='table' then return false end;
      _seen[_cur] = true;
      if not _found and _rqRaw(Rawget(_cur, _k), _exp) then _found = true end;
      local _mt = GetMetatable(_cur);
      if _mt == nil then break end;
      _hasMt = true;
      if _G0_ ~= nil and 'string'==Type(_mt) and _mt == GetMetatable(_G0_) then
        _locked = true;
        break;
      end;
      if Type(_mt)~='table' or Type(Rawget(_mt, _kI))=='function' or 'function'==Type(Rawget(_mt, _kN)) then return false end;
      local _nxt = Rawget(_mt, _kI);
      if _nxt == nil then break end;
      if 'table'~=Type(_nxt) then return false end;
      _cur = _nxt;
      _hops = _hops + 1;
    end;
    if _hasMt and not _rqRaw(_atW[10], _e) then
      local _ak = {};
      local _cm, _tg = _atW[11], nil;
      local _recal = (_cm == nil or _cm < 10);
      local _cd;
      _cd = Setmetatable({}, { [_kI] = function(_, _ck) if _ck <= 0 then local _ = _tg[_ak]; _tg[_ak] = 1; return 1 end; return _cd[_ck - 1] end });
      local function _cPr(_x) _tg = _x; local _ok = PCall(function() return _cd[_cm - 1] end); if _ok then Rawset(_x, _ak, nil) end; return _ok end;
      if not _recal and not _cPr(Setmetatable({}, { [_kI] = {} })) then _recal = true end;
      if _recal then
        _cm = 0;
        local _cc;
        _cc = Setmetatable({}, { [_kI] = function(_, _ck) _cm = _ck; return _cc[_ck + 1] end });
        PCall(function() return _cc[1] end);
        if _cm < 10 then return false end;
        if not _cPr(Setmetatable({}, { [_kI] = {} })) or _cPr(Setmetatable({}, { [_kI] = function() return nil end })) then return false end;
        if _atW[11] == nil then _atW[11] = _cm end;
      end;
      if not _cPr(_e) then return false end;
      _atW[10] = _e;
    end;
    if _locked and not _found then
      _found = _rqRaw(_e[_k], _exp);
    end;
    return _found;
  end;
  if not _envPure(_baseEnv, 'game', _H0_[8]) or not _envPure(_baseEnv, 'pcall', PCall) then return false end;
  if not _rqRaw(_baseEnv.game,_H0_[8]) or not _rqRaw(_baseEnv.workspace,_H0_[22]) or not _rqRaw(_baseEnv.Instance,_H0_[13]) or not _rqRaw(_baseEnv.typeof,_H0_[20]) then return false end;
  if _H0_[3] and (not _baseEnv.Instance or not _rqRaw(_baseEnv.Instance.new,_H0_[3])) then return false end;
  if _H0_[2] and (not _baseEnv.Vector3 or not _rqRaw(_baseEnv.Vector3.new,_H0_[2])) then return false end;
  if _H0_[14] and (not _baseEnv.CFrame or not _rqRaw(_baseEnv.CFrame.fromMatrix,_H0_[14])) then return false end;
  if _H0_[17] and (not _baseEnv.Color3 or not _rqRaw(_baseEnv.Color3.fromRGB,_H0_[17])) then return false end;
  if _H0_[1] and (not _baseEnv.Random or not _rqRaw(_baseEnv.Random.new,_H0_[1])) then return false end;
  if _H0_[7] and (not _baseEnv.utf8 or not _rqRaw(_baseEnv.utf8.nfcnormalize,_H0_[7])) then return false end;
  if _H0_[19] and (not Dbg or not _rqRaw(Dbg.info,_H0_[19])) then return false end;
  if _H0_[23] and (not _baseEnv.task or not _rqRaw(_baseEnv.task.spawn,_H0_[23])) then return false end;
  if (_baseEnv.unpack~=nil and not _rqRaw(_baseEnv.unpack,_H0_[10])) or (_H0_[9]~=nil and (Type(table)~='table' or not _rqRaw(table.unpack,_H0_[9]))) then return false end;
  if not _rqRaw(_baseEnv.tostring,_H0_[15]) or not _rqRaw(_baseEnv.setmetatable,_H0_[18]) or not _rqRaw(_baseEnv.getmetatable,_H0_[4]) then return false end;
  if _H0_[16] and (Type(buffer)~='table' or not _rqRaw(buffer.readstring,_H0_[16]) or not _rqRaw(buffer.tostring,_H0_[21]) or not _rqRaw(buffer.writeu32,_H0_[12])) then return false end;
  if not (Type(table)=='table') or not _rqRaw(table.concat,_H0_[5]) or not _rqRaw(_baseEnv.tonumber,_H0_[11]) or 'table'~=Type(string) or not _rqRaw(string.char,_H0_[6]) then return false end;
  return true;
end;
_atGuard = function(_zd1,_zd2,fn,idx)
  local entered,replayed,closed=false,false,false;
  local res=false;
  local wit=0;
  local wit2=0;
  local ok,ret,wout,wout2=PCall(function()
    if entered then replayed=true; return nil end;
    entered=true;
    local a,b,c=fn();
    res=a;
    wit=b or 0;
    wit2=c or 0;
    closed=true;
    return _atSeal,wit,wit2;
  end);
  if not entered or replayed or not closed or not ok or not Rawequal(ret,_atSeal) or not _rqRaw(ret,_atSeal) then
    Error('Cn');
    return;
  end;
  _atRan=_atRan+1;
  if res==true then
    _atO[idx]=1;
    _atW[idx]=wit;
    if idx==3 then _atW3b=wit2 end;
  else
    Error('Cn');
  end;
end;
do local _t = {'rxsct', 925, 37}; local _q = (#_t[1] * 807 + _t[2] + _t[3]) % 60161; if _q == -1 then _atO[1] = 0 end; end;
_R = function(...) return {...}, Select('#', ...) end;
_CloseUV = function(lv, st, lo)
    for r, u in Next, lv do
        if r >= lo then
            u[3] = st[r]; u[1] = u; u[2] = 3;
            lv[r] = nil;
        end;
    end;
end;
LZSSDecompress = function(s)
  local expected=Byte(s,1)+(Byte(s,2)*256)+(Byte(s,3)*65536)+(Byte(s,4)*POW2_[24]);
  if expected<0 or expected>POW2_[24] then error('w6') end
  if expected==0 then return '' end
  if HasBuf then
    local bFrom,bCreate,bRu8,bRu16,bWu8,bCopy,bRstr=_BF_[3],_BF_[1],_BF_[11],_BF_[6],_BF_[9],_BF_[18],_BF_[12];
    local inB=bFrom(s);local sLen=#s;local p=4;
    local outB=bCreate(expected);local outLen=0;
    while outLen<expected do
      if p>=sLen then error('Dd') end
      local fl=bRu8(inB,p);p=p+1;
      if fl==255 and p+8<=sLen and outLen+8<=expected then
        bCopy(outB,outLen,inB,p,8);p=p+8;outLen=outLen+8;
      else
      for _=1,8 do
        if outLen>=expected then break end
        local _fb=fl%2;fl=(fl-_fb)*0.5;
        if _fb==1 then
          if p>=sLen then error('Dd') end
          bWu8(outB,outLen,bRu8(inB,p));p=p+1;outLen=outLen+1;
        else
          if p+1>=sLen then error('Dd') end
          local _pr=bRu16(inB,p);p=p+2;
          local lo=_pr%256;local hi=(_pr-lo)*0.00390625;
          local _c0=hi%16;local distance=lo+(hi-_c0)*16+1;local count=_c0+3;
          local at=outLen-distance;if at<0 then error('LMD') end
          local rem=expected-outLen;if count>rem then count=rem end
          if distance>=count then
            bCopy(outB,outLen,outB,at,count);outLen=outLen+count;
          else
            local _dn=0;
            while _dn<count do
              local _st=count-_dn;if _st>distance then _st=distance end
              bCopy(outB,outLen,outB,outLen-distance,_st);outLen=outLen+_st;_dn=_dn+_st;
            end
          end
        end
        
      end
      end
    end
    return bRstr(outB,0,expected);
  end
  local p=5;local out={};local outLen=0;local chr=CHR_;
  while outLen<expected do
    local fl=Byte(s,p);if not fl then error('Dd') end;p=p+1;
    for _=1,8 do
      if outLen>=expected then break end
      if fl%2==1 then
        local v=Byte(s,p);if not v then error('Dd') end;p=p+1;
        outLen=outLen+1;out[outLen]=chr[v];
      else
        local lo,hi=Byte(s,p,p+1);if not hi then error('Dd') end;p=p+2;
        local distance=lo+Floor(hi/16)*256+1;local count=hi%16+3;
        for _k=1,count do
          local at=outLen-distance+1;if at<1 or not out[at] then error('LMD') end
          outLen=outLen+1;out[outLen]=out[at];
          if outLen>=expected then break end
        end
      end
      fl=Floor(fl/2);
      
    end
  end
  return Concat(out);
end;
_AT_PING = function()
  local _cTag = Char(91,67,93);
  local BufCreate,BufFromStr,BufReadU8,BufReadU16,BufReadU32,BufWriteU8,BufWriteU16,BufWriteU32,BufReadStr,BufCopy = _BF_[1],_BF_[3],_BF_[11],_BF_[6],_BF_[15],_BF_[9],_BF_[13],_BF_[14],_BF_[12],_BF_[18];
  if not (Type(string)=='table') or Type(table)~='table' or not (Type(coroutine)=='table') then return false,0 end;
  local function _envPure(_e, _k, _exp)
    if Type(_e)~='table' then return false end;
    local _kI, _kN = Char(95)..'_index', '__n'..'ewindex';
    local _cur, _hops, _seen = _e, 0, {};
    local _found, _locked, _hasMt = false, false, false;
    while _cur ~= nil do
      if _hops > 12 or _seen[_cur] or Type(_cur)~='table' then return false end;
      _seen[_cur] = true;
      if not _found and _rqRaw(Rawget(_cur, _k), _exp) then _found = true end;
      local _mt = GetMetatable(_cur);
      if _mt == nil then break end;
      _hasMt = true;
      if _G0_ ~= nil and 'string'==Type(_mt) and _mt == GetMetatable(_G0_) then
        _locked = true;
        break;
      end;
      if Type(_mt)~='table' or Type(Rawget(_mt, _kI))=='function' or 'function'==Type(Rawget(_mt, _kN)) then return false end;
      local _nxt = Rawget(_mt, _kI);
      if _nxt == nil then break end;
      if 'table'~=Type(_nxt) then return false end;
      _cur = _nxt;
      _hops = _hops + 1;
    end;
    if _hasMt and not _rqRaw(_atW[10], _e) then
      local _ak = {};
      local _cm, _tg = _atW[11], nil;
      local _recal = (_cm == nil or _cm < 10);
      local _cd;
      _cd = Setmetatable({}, { [_kI] = function(_, _ck) if _ck <= 0 then local _ = _tg[_ak]; _tg[_ak] = 1; return 1 end; return _cd[_ck - 1] end });
      local function _cPr(_x) _tg = _x; local _ok = PCall(function() return _cd[_cm - 1] end); if _ok then Rawset(_x, _ak, nil) end; return _ok end;
      if not _recal and not _cPr(Setmetatable({}, { [_kI] = {} })) then _recal = true end;
      if _recal then
        _cm = 0;
        local _cc;
        _cc = Setmetatable({}, { [_kI] = function(_, _ck) _cm = _ck; return _cc[_ck + 1] end });
        PCall(function() return _cc[1] end);
        if _cm < 10 then return false end;
        if not _cPr(Setmetatable({}, { [_kI] = {} })) or _cPr(Setmetatable({}, { [_kI] = function() return nil end })) then return false end;
        if _atW[11] == nil then _atW[11] = _cm end;
      end;
      if not _cPr(_e) then return false end;
      _atW[10] = _e;
    end;
    if _locked and not _found then
      _found = _rqRaw(_e[_k], _exp);
    end;
    return _found;
  end;
  _atW[10] = nil;
  if not _envPure(_baseEnv, 'pcall', PCall) or not _envPure(_baseEnv, 'type', Type) then return false,0 end;
  if _atW[7]~=nil and (TypeOf==nil or TypeOf(_atW[7])~=_atW[8] or _atW[7][_atW[9]]~=true) then return false,0 end;
  if Type(Dbg)=='table' and Type(Dbg.info)=='function' then
    local _niF2;
    local _niLv = 5 - 3;
    local function _niCb() local _nk; _baseEnv[_nk] = 1 end;
    local _niOk = Xpcall(_niCb, function() _niF2 = Dbg.info(_niLv,'f') end);
    if _niOk or not _rqRaw(_niF2, _niCb) then return false,0 end;
  end;
  local sCnt=0;
  for i=1,#_atSnap do
    local e=_atSnap[i];
    local c=e[1][e[2]];
    if c~=nil and (not Rawequal(c,e[3]) or not _rqRaw(c,e[3])) then return false,0 end;
    sCnt=sCnt+1;
  end;
  if Type(math)~='table' or not _rqRaw(math.floor,Floor) or not _rqRaw(math.frexp,Frexp) then return false,0 end;
  if math.ldexp~=nil and not _rqRaw(math.ldexp,LDExp) then return false,0 end;
  if _baseEnv.unpack~=nil and not _rqRaw(_baseEnv.unpack,Unpack) then return false,0 end;
  if _H0_[9]~=nil and not _rqRaw(table.unpack,_H0_[9]) then return false,0 end;
  if _baseEnv.getfenv~=nil and not _rqRaw(_baseEnv.getfenv,GetFEnv) then return false,0 end;
  if _baseEnv.setfenv~=nil and not _rqRaw(_baseEnv.setfenv,Setfenv) then return false,0 end;
  if not _rqRaw(coroutine.create,CoCreate) or not _rqRaw(coroutine.resume,CoResume) or not _rqRaw(coroutine.yield,CoYield) then return false,0 end;
  if not _rqRaw(string.byte,Byte) or not _rqRaw(string.sub,Sub) or not _rqRaw(string.gsub,Gsub) or not _rqRaw(table.sort,Sort) or not _rqRaw(table.insert,Insert) then return false,0 end;
  if B32Xor and ('table'~=Type(bit32) or not _rqRaw(bit32.bxor,B32Xor)) then return false,0 end;
  if HasBuf and (not (Type(buffer)=='table') or not _rqRaw(buffer.create,BufCreate) or not _rqRaw(buffer.fromstring,BufFromStr) or not _rqRaw(buffer.readu8,BufReadU8) or not _rqRaw(buffer.readu16,BufReadU16) or not _rqRaw(buffer.readu32,BufReadU32) or not _rqRaw(buffer.writeu8,BufWriteU8) or not _rqRaw(buffer.writeu16,BufWriteU16) or not _rqRaw(buffer.writeu32,BufWriteU32) or not _rqRaw(buffer.readstring,BufReadStr) or not _rqRaw(buffer.copy,BufCopy) or (_H0_[21]~=nil and not _rqRaw(buffer.tostring,_H0_[21]))) then return false,0 end;
  if 'function'==Type(Setfenv) and (PCall(Setfenv,Type,{}) or PCall(Setfenv,Rawget,{}) or PCall(Setfenv,Rawequal,{}) or PCall(Setfenv,Unpack,{}) or (_H0_[9]~=nil and PCall(Setfenv,_H0_[9],{})) or PCall(Setfenv,Tostring,{}) or PCall(Setfenv,Concat,{}) or PCall(Setfenv,ToNumber,{}) or PCall(Setfenv,Char,{}) or PCall(Setfenv,Setfenv,{}) or ('table'==Type(Dbg) and not (Type(Dbg.info)~='function') and (PCall(Setfenv,Dbg.info,{}) or (HasBuf and (PCall(Setfenv,BufReadStr,{}) or PCall(Setfenv,BufWriteU32,{})))))) then return false,0 end;
  local cCnt=0;
  if 'table'==Type(Dbg) then
    if not (Type(Dbg.info)~='function') then
      if math.ldexp~=nil and (Dbg.info(LDExp,'s')~=_cTag or Dbg.info(LDExp,'l')~=-1) then return false,0 end;
      if B32Xor and (Dbg.info(B32Xor,'s')~=_cTag or Dbg.info(B32Xor,'l')~=-1) then return false,0 end;
      if Dbg.info(CoCreate,'s')~=_cTag or Dbg.info(CoResume,'s')~=_cTag or Dbg.info(CoYield,'s')~=_cTag then return false,0 end;
      if _H0_[9]~=nil and (Dbg.info(_H0_[9],'s')~=_cTag or Dbg.info(_H0_[9],'l')~=-1) then return false,0 end;
      if Dbg.info(Dbg.info,'s')~=_cTag or Dbg.info(Dbg.info,'l')~=-1 then return false,0 end;
      if HasBuf and (Dbg.info(BufCreate,'s')~=_cTag or Dbg.info(BufFromStr,'s')~=_cTag or Dbg.info(BufReadU8,'s')~=_cTag or Dbg.info(BufReadU16,'s')~=_cTag or Dbg.info(BufReadU32,'s')~=_cTag or Dbg.info(BufWriteU8,'s')~=_cTag or Dbg.info(BufWriteU16,'s')~=_cTag or Dbg.info(BufWriteU32,'s')~=_cTag or Dbg.info(BufReadStr,'s')~=_cTag or Dbg.info(BufCopy,'s')~=_cTag or Dbg.info(buffer.tostring,'s')~=_cTag or Dbg.info(BufReadStr,'l')~=-1 or Dbg.info(buffer.tostring,'l')~=-1 or Dbg.info(BufWriteU32,'l')~=-1) then return false,0 end;
      if B32Xor and bit32.byteswap and (Dbg.info(bit32.byteswap,'s')~=_cTag or Dbg.info(bit32.byteswap,'l')~=-1) then return false,0 end;
      if _baseEnv.setfenv~=nil and (Dbg.info(Setfenv,'s')~=_cTag or Dbg.info(Setfenv,'l')~=-1) then return false,0 end;
      if string.pack and (Dbg.info(string.pack,'s')~=_cTag or Dbg.info(string.pack,'l')~=-1) then return false,0 end;
      if Dbg.info(Floor,'s')~=_cTag or Dbg.info(Floor,'l')~=-1 then return false,0 end;
      if HasBuf and buffer.writef32 and (Dbg.info(buffer.writef32,'s')~=_cTag or Dbg.info(buffer.writef32,'l')~=-1) then return false,0 end;
      if _baseEnv.getfenv~=nil and (Dbg.info(GetFEnv,'s')~=_cTag or Dbg.info(GetFEnv,'l')~=-1) then return false,0 end;
      if Dbg.info(Frexp,'s')~=_cTag or Dbg.info(Frexp,'l')~=-1 then return false,0 end;
      if HasBuf and buffer.readf32 and (Dbg.info(buffer.readf32,'s')~=_cTag or Dbg.info(buffer.readf32,'l')~=-1) then return false,0 end;
      for i=1,#_atCore do
        local f=_atCore[i];
        if not (Type(f)=='function') or Dbg.info(f,'s')~=_cTag or Dbg.info(f,'l')~=-1 then return false,0 end;
        cCnt=cCnt+1;
      end;
    elseif 'function'==Type(Dbg.getinfo) then
      local di=Dbg.getinfo(Dbg.getinfo,'S');
      if not di or di.what~='C' then return false,0 end;
      local df=Dbg.getinfo(Floor,'S');
      if not df or df.what~='C' then return false,0 end;
      local dfx=Dbg.getinfo(Frexp,'S');
      if not dfx or dfx.what~='C' then return false,0 end;
      if math.ldexp~=nil then local dlx=Dbg.getinfo(LDExp,'S'); if not dlx or dlx.what~='C' then return false,0 end end;
      if _baseEnv.getfenv~=nil then local dge=Dbg.getinfo(GetFEnv,'S'); if not dge or dge.what~='C' then return false,0 end end;
      if _baseEnv.setfenv~=nil then local dse=Dbg.getinfo(Setfenv,'S'); if not dse or dse.what~='C' then return false,0 end end;
      if _H0_[9]~=nil then local dtu=Dbg.getinfo(_H0_[9],'S'); if not dtu or dtu.what~='C' then return false,0 end end;
      local dc=Dbg.getinfo(CoCreate,'S');
      if not dc or dc.what~='C' then return false,0 end;
      for i=1,#_atCore do
        local inf=Dbg.getinfo(_atCore[i],'S');
        if not inf or inf.what~='C' then return false,0 end;
        cCnt=cCnt+1;
      end;
    else
      for i=1,#_atCore do if Type(_atCore[i])~='function' then return false,0 end; cCnt=cCnt+1; end;
    end;
  else
    for i=1,#_atCore do if Type(_atCore[i])~='function' then return false,0 end; cCnt=cCnt+1; end;
  end;
  return true,(sCnt*37+cCnt*43+650);
end;
do local _t = {'w68c4degdxx', 185, 677}; local _q = (#_t[1] * 373 + _t[2] + _t[3]) % 60161; if _q == -1 then _atO[1] = 0 end; end;
Base85Decode = function(s)
  local _bR=49+36;
  if not B85_LUT then
    if not B85Alphabet then B85Alphabet='iG)>S2s^rRqntX-PwD[j'..'8kBW:cT3Cf0MQ/17e&%d.<#bVI6'..'Y{(?a@*FJx}Ay=ou4pKmlg5h'..'LEU$Z!+O]vNHz9'; end;
    B85_LUT={};
    local _bi=1; while _bi<=#B85Alphabet do B85_LUT[Byte(B85Alphabet,_bi)]=_bi-1; _bi=_bi+1; end;
    if HasBuf then
      local _tCr=_BF_[4];
      B85_PBUF=_tCr and _tCr(65536,0) or {};
      local _pb=B85_PBUF;
      local _bs={};
      for _i=1,_bR do _bs[_i]=Byte(B85Alphabet,_i) end;
      for _i=1,_bR do
        local _ci=_bs[_i];
        local _iv=(_i-1)*_bR;
        for _j=1,_bR do
          _pb[_ci+_bs[_j]*256]=_iv+(_j-1);
        end;
      end;
    end;
  end;
  local len=#s;
  if len==0 then return '' end;
  local rem=len%5;
  local full=len-rem;
  local remB=rem>1 and (rem-1) or 0;
  local outSz=Floor(full/5)*4+remB;
  local _bR3=_bR*_bR*_bR;
  if not (HasBuf and HasB32) then
  local out={};local o=0;local lut=B85_LUT;local chr=CHR_;local flr=Floor;
  local p=1;
  while p<=full do
    local c0,c1,c2,c3,c4=Byte(s,p,p+4);
    local v=(((lut[c0]*_bR+lut[c1])*_bR+lut[c2])*_bR+lut[c3])*_bR+lut[c4];
    local b0=v%256;v=flr(v/256);
    local b1=v%256;v=flr(v/256);
    local b2=v%256;v=flr(v/256);
    o=o+1;out[o]=chr[b0];o=o+1;out[o]=chr[b1];o=o+1;out[o]=chr[b2];o=o+1;out[o]=chr[v%256];
    p=p+5;
  end;
  if rem>1 then
    local v=0;
    for j=1,rem do v=v*_bR+lut[Byte(s,full+j)] end;
    for j=1,remB do o=o+1;out[o]=chr[v%256];v=flr(v/256); end;
  end;
  return Concat(out);
  end;
    local bFrom,bCreate,bRu32,bRu8,bWu32,bWu8,bRstr=_BF_[3],_BF_[1],_BF_[15],_BF_[11],_BF_[14],_BF_[9],_BF_[12];
    local flr=Floor;
    local _inv16=1/65536;
    local inB=bFrom(s);local outB=bCreate(outSz+4);local pb=B85_PBUF;local lut=B85_LUT;
    local o=0;
    local p=0;
    while p<full do
      local w=bRu32(inB,p);
      local _lo=w%65536;
      local p0=pb[_lo];
      local p1=pb[(w-_lo)*_inv16];
      bWu32(outB,o,_bR3*p0+_bR*p1+lut[bRu8(inB,p+4)]);
      o=o+4;p=p+5;
    end;
    if rem>1 then
      local v=0;
      for j=0,rem-1 do v=v*_bR+lut[bRu8(inB,full+j)] end;
      for j=0,remB-1 do bWu8(outB,o,v%256);v=flr(v/256);o=o+1; end;
    end;
    return bRstr(outB,0,outSz);
end;
do local _s = 'f47usdnxvdz'; local _h = 47591; for _i = 1, #_s do _h = (_h * 695 + Byte(_s, _i)) % 60161 end; if _h < 0 then _atW[1] = _h end; end;
_OVM_EXEC = function(_pkt)
  local BufCreate,BufFromStr,BufReadU8,BufReadU16,BufReadU32,BufWriteU8,BufWriteU16,BufWriteU32,BufReadStr,BufCopy = _BF_[1],_BF_[3],_BF_[11],_BF_[6],_BF_[15],_BF_[9],_BF_[13],_BF_[14],_BF_[12],_BF_[18];
  local _bsRef, _atPingFn = _pkt[11], _pkt[83];
  local OR;
  local OT = {[31]={},[10]={},[21]={},[18]={},[14]={},[1]={},[6]={},[23]={},[7]={},[17]={},[11]={},[9]={}};
  do
    local _ph,_ph2,_w1,_w2,_w3,_w4,_w3k,_ran,_o1,_o2,_o3,_o4 = _pkt[37],_pkt[67],_pkt[62],_pkt[25],_pkt[50],_pkt[88],_pkt[68],_pkt[93],_pkt[19],_pkt[87],_pkt[3],_pkt[61];
    local _k0,_k1,_k2,_k3 = 0,0,0,0;
    if Type(_w3k) == 'table' then _k0,_k1,_k2,_k3 = _w3k[1] or 0,_w3k[2] or 0,_w3k[3] or 0,_w3k[4] or 0 end;
    OR = {[64]=Byte(_bsRef,82815),[10]=_o2,[69]=Byte(_bsRef,74023),[19]=_ran,[8]=0,[51]=_ph,[29]=_w4,[71]=Byte(_bsRef,104285),[18]=_w1,[56]=_k2,[66]=_k1,[55]=Byte(_bsRef,50113),[39]=_k0,[59]=Byte(_bsRef,80056),[81]=Byte(_bsRef,5366),[30]=Byte(_bsRef,24294),[74]=_w3,[45]=Byte(_bsRef,45935),[67]=_o1,[49]=Byte(_bsRef,81615),[65]=0,[72]=_k3,[42]=_w2,[35]=Byte(_bsRef,70930),[76]=Byte(_bsRef,79158),[80]=Byte(_bsRef,57275),[12]=Byte(_bsRef,92747),[58]=_o4,[37]=0,[48]=Byte(_bsRef,56405),[78]=0,[38]=Byte(_bsRef,86725),[28]=_ph2,[34]=Byte(_bsRef,74158),[15]=_o3};
    local _oc = Base85Decode(':OJo**Xwn(RX}Q1OIZO:1SX{wiM=acj*77@W3t[JEqQl7]%%XJP507((d-W:p3U73rZwR7IO*yWtXEV!^yh&Zd*EZ0oR6W?Z}Q^gb06fdm2k/f42E2Hq9]Y]mz>3%No0uySL@*8^yA%DBOU/cR#1.E(0}wW0WXXg3(JHjI78=Z7h7n](#]jVCGD//D@cwYZfi@+cuyYYrW/O%P&eW3$]Q+}MFuPX{unE:6f?HlNujjAZzPt#E2:+TB>XZ9=gVInPQ]lL8/E}Nb?La8c+UiUnQhKf{j(&5vBk+0<rWL$C*CkLyD{e$a*UzUA^(T(o.9y?qZ[OxcAIyQpuxX/!4PoEkeHdAXmL4/PA%W/g0Zqi^6ShtQv8V1RQ?9:/p6h*p]C?l&QAa-GNN$>.9>]tsni/zDJAj*p8%=W]R-Vh4V<:GnD^%MCDA*u]=LWjVMgtDD[@c-M41cjFjd?gqUD^[xRzsU#}Po[glv?.!v9w$x}XsC?0p5#FO(LF%AH)e0oJF@Ns?AfGDZw*Fiou*M5hypLbzuAk9wyQgq3Oj/in?HJ5ifzs{H?XYn?Qy3sF^Cum4!:U#68gkO#DLm/aIe{<h]jNQ*+{Gz/i85I.}o>/A0<g</t=5A-}2oM3fA@zRAY^kJ$?pcd2RF)byo{k0xnaw/]GTVwVldA+>8(JC(ZW%i$h5^.}vCajMyh/)$$l3w/DP#4edo3ZFl!iCo.Am?}CRM=v2NXA4akumXCeaK{pYcc2!tq]X$gIO4lyEpA7yEAHQR]9!(B?@bqV$=y}5rb8(m{^zm4bXByCBXqC]95^7Yh%>FMM3G-1Qk>JN!pu0(9^N5/a3.:69!L.=!a@}*g[c-)kGe?p[>6(X}%7KZIEKm3/05ETDJTO0.YkD-4*v3D4h9ate(jpf^zls/pgmK$OR+.v9u!g]%f!r5ZT)y7iERwo6LGzrAl4/^x}IZR#iE4qp39');
    local _od = Base85Decode('3%ODocfX<OQsQ0W[s?ok#Bs}I?Y)&gcL*O2x%^H=F#LR*N[oTrE=#%*!8s/1tw$QEP$SrUF}jGu3+wfQK{Dxya$^iLGi(mj1(@-L<-7Mf8SCG2pZYlcqt^!uGVd}0AcraJxxv[ygEwDnbjIvuuBSo}UuD5-[m)GRL$0*xuA$3nT#EUor5qXL>7X3k<->m?idI)<=QBn-}YM%e7}=N#/t-:b5B-H$1K[<-+Y8TVdqYIuhz}LZ5x@cg-jFJpuI-+a8Lj:%Q3Tr0N+SPRrp/q^1u+8v?wOYcT>LC7CCz{/l[F^=:I/wxFe&EBvVTd1AeF>U/QSt9h%+mtb:?HEY[[-b/>yufhtzu:wN5{21Z1#&W=OL@l@d>N5zRhchZrfGn#tcA)HW=dxF[-nojMhGXfOt8q+a}fXt)Sw]JGDeSMA]S<P%kE-UY/e1sruQdYbE.qb4J8@oknid?7ia<hn@3D+#pElA=O1o!I0VqvxWM]7(+SnyeEB!/PWZQbhx4=#mRon^<+C>X3Jlp/h8bT-xr+*k:lMB+d#^7PjTO+x=fR-ETmn(8TOcaPWYpP#r<K+3MupF$5}06=X.^*2oy}7ZCy[R75/>O<Tlw]=yD!xld/%7y@n2{/.5]Dw8C8^<H3WP(S<Yl%t.ex:9>C]4+OaEl9>f%NxfSKab)n0ee<I@KlHzGPkh]FsSWk%*qeWr??!VEaY2[u1sO!d}]H7x4CL6}/4*dVJ&CX*fMf8xQ!y55M(d[<KIig3}+K6Ji&(7bI:gTwIxux%%27)p:Et)6g2i#jaX)6EK:<tY?%UE2-<f5YP<K8(C9KSY#l2#I-7lJj}:Q^a}!(3N)V$aP]E}VyhqR0{Y&Vav96Jvkn%!5euLu!e8sAX3lFimiq^N6nhSO4)^tt3)wP.w<c}&k&Dhc<aiX^&ViGtBZ1Xpnt&SA]D%0k<2bzv?rD>sEghjZBkh<6s6cI2lNR7tbBeJr:1h9X!&Ui9ZJ2aXr:EIv8HG(!Nmi}WH:crn{I.F-5vVYh13his#EYzO}8}8!ZFijGRb8P=%ml(BQJE%([Rftps&I7XCI3#[9+V<jq^lk%o3{hL7?f*W.QsF83>k7v3GfcXZA]dH)7Rt1sfF]8rKe]pcaP<.[-qI}:C%S*Q3olNR5-1$@MM1H740O?=-rEwk^<Ge3&.XA1X+y{tDE+@Fu+VZik#[ykUAz1MK5RNyh8kV/2sp)lhd9/XR7@)Bmi*AgX3t)iuuy/uWBW:W<pV$OCb#rALW/:GqyaHk):3ajrkZVs^K:+Or!q)o%Pg}z%?IH%WivdO-C[s>w(@OwMgkiaIVMqywHK/]pXEt9pe:OU#)pQ!?ZXx)[329P0c*8xUg}/+d8P9j*C&tOaii$V}K(<Ljs{#MLfW*5REu&U)aalW8zez(Q8:d3d974vD#bjL*b.nkdszogbh:Da{wx7BGyDy9&xv.X2yoQ1qzd#DCz$^E0>(NPrvg5oR?4xAV^O/c$z[Ww^ozeNsZNyB3s&vz3SfUp&:rj[8UH{j[Wg9Kv4q:cw(#G+CubuN[v5ov2d*EQo(E&vky3RQ7RhQ(!i)5my=KAfAJqJ-1Ko32GDXWZ6!TdVF7vA4?OdQQBIj+Wsd{!mYd<zT-MHyzIq2*q]vIcaCNliwxJMk*AJ3{W.p!BVDm6X:t!/&OVu2s@wDJX1h[CK^5(Q&5*DD3$+7W#SjX9uU&4MVDK>0MbL+F[1/&rMH[j7}l}4WlGNMr{@EVtHmSD]8rU9E7jAZB8@B]jP5po(fNvOMum&<]v<C/$GbkZ?8t:8tf:]i(nVnvyQxFH00e7xZOPS:[V2wz-A1t9]J{7)T)Oci7ETNV*x/E/Oa+@N:Cx/AUg@C%vO>&eF^Xyeg8DA>3]&nn}0-6z!0/eIu*CMa^]X<sWV[RcoN$jsIC7]o?Qh^44X]U$50eoYfB8-guy4!d:tPI+Q[4$B*{(GI&ODGFxQA^1bZwFHMCb+PhPW#/xzT0(xeu}xxz8IXPrSTIt(?cdoDVX1}(}1hx==T.s56{2nvcE/uLb?0Wra>=*(gg9!}fQ%:D!-+kHA:[2v?+Bd.+3NI^7kWean-Oosmjg=hwv{By4P&/<=>zi:f5{lSaZ/?{RcVWIXcbfYfJXr-jv1VdN1(?>hZ}=sctIyT5VUsCgMm!AO*aH?8^c+-K.50-hV+c7<x0B2z[#bC3moaPc&vOv)sotyP7s3oc$eWPBQ$x27}g*22BDACZ30QE/glL3{KE$I#}5jy3={gO1<p>w:nsq%e<4O[(UxpGFk$SQy}VYdqfOdclQSV@7peJl<}6&Wd)VF!f2..8@S)di?6s)JS.ov:q8d?u.fxaH=$r6G(V+g3qiNgq5M7R&y+maJzrL=H}s4vHYse87>-3h/1l0+]6WcE%j!<3?g[@C7NjIQHIRV2fJ4zWTqtabp!kX]ot=Ncs6o1PU@y6ON2[+zo+<Oor!?6q@y7&c>Pl/*ru+(m3]0R&U9d0?8W{HmM0Lw!*E=jS.!VIKcJ]HM.XQz{&ibVG{mPArU0xC:z0eF}rMtpqZMMkUVF$cDc1fdcpg7g%d4j4LabMj7Q4Ce+^y>BCr%8Xz3#@D60G2lhutx[5S{Q[A2FGQ}J9pM)dX-(%N/JL3uvONd{z4%=x*8j=D-}n}F>Ua)<qt81-%a?Q5+$Zw2G.d&gC$XI:h<:4OJdEz!K]C<YexG#*If&ADHTo%UxOLq3J:vy&]7*oew[#3[VU@8pVs&$*}nTz3ylpY}{1?#Vu.BvyLQ3orI&d@9Bg0s-3lotLJ&5BKQ-!=:>$q5r6LR5*=cU^a/aE9s9p:mwq0)miVm*zlw8{plbGnxu4tDJq*=iDOX1Im:1u{@[$OfGC^k#:3zE.q?ndwYlx!4Bi^Nab(C!A*2=N6ekJ@%MCLwll3{g5WVDQ3?vVXA4sIrr<]1pt0!PpH:r!D&psukH[T?(XR#4Uk?P^5b#0+pg+CQL*<y]$*&9kbca.?4C#6<2[[4j2]T$s2PIHrw@1cem)raWo?QL!J0d5Y#p=1SW?ik.E78D9X[eAbQZTiAEpfGCX1rd%D#0j=L^^yv^OWI6}9y&xP-G#nQaJmW2RdqjxpqK^kjS5Y8ox*S}aA.]dxr-?cdOZzD5?A8aow&tGS2EuB1$Pu>vOlF41Q!o^.Dr:oda8!3]GwiuysNV3vkwduE*g0y9oF$J1s%7WIk.@mb#t&f.VKFjGh33/Un4cd=xO8@VV0*wF?M3Gz/J4Bz]?.4^acZNomAfl4V3EMc!M&)ti$eR!(]66}UA]A)A6TJPZybK4{e&7M%8SQebf*^UsI4wScr!{2]-#e#.BKui.4Jvw(=X#6(lf*/Wn.[kVmq#4co$$@/ubi+q4OdKY?!GBxL%8Kc&ef>{S%kj#0XU@wia2C1^oZ#h^O+Y6pEN{{*g^FplDDrvgmE?}qx]1N00SuD>(}ynlieGRZq+&JUtwpw+2v)xM8QS:$0nvl?L3OaSwdXX?j}cdi$+WYh8o$r*v}d%.M]$t2eJb+c?[xCEiqLQ4NrpHy-f{=8^KZ>i:-D!^%^$WCZb(i>UUJ$<hG)uX<Q(E^B%rZ#-=[g{F3^{T}=c2R?RU-r[^+s%XIi>AX%faS?yzX:Q<1#fB.z+r4mrjyGZ4P/tp]Vf73}aidkRABA&qJFcD?ld9)fuU:qjTD16<t5hwO4U*.Nq@RyeDh^kY!q4jZv2S<qhm241+hixmrtDNa)9Q0Xl{6kxiY{UKlq.?-NWM0>mE3eVMA)PJlgx&G:Z5GdC.?LM=WJnI.[2x{[$f$ozE+knGMwR(e:L!qo1qd)S^:sy+K8a{YyYnvC5&xFDFoN!FhY)fL}WK#A2>xEnOf2iOSiGM}HI8v(pKAMe(omT3[p({{(4cLv(voL]D<cJ6^ILWX8KnioV1ni4Pe5w@D@hn+:>Pbd9xOZ5oEl6hJ7QHjn{#C[-EA>jm(6q6do!0q+MXh?n*mk7Z2&*Ba%6bK=]WA85U6ln{l!iHve?viTD}jP-QlIZ%=+*ZE4+hX2h7N7xH*TM}ZAtuL[YDIC^A:f)x%4RS<Rkvf:o#Pygyc77$lM8Z!]M^6qkcfSjkL&V+Ny2g:io44DeI$f!xC)>.m=.rf%UIgr*4n0@)+61E^ED6Ot>u)!h7A}.moRVuC?y(AkFUm9+OX[e5meK6BNkgIeog$+pf}e+>o0*us!?sl4rPzlkm!+[+]o8AhV0YMZ+k>:%r9.^TINe1pmRN<&XK{&y8bu9hG59?]xFY:CMh(rUEJ{n:<?t4Sl^FG4sMs{D$ZN1mkx6HpHAd)e2p4[V/}xlA5]pOO5#wdeIBH5AU]wQNqO4[(mWLnL$&E6EJl4WNxu1ANXjY%p1QsJ*sw(fJ{^c8U$Y1ejN2MxUzNqh^.{[h&9.=Yn+}^L#CvRXj6QDc*tWH6Evw=*8v5oEdLYF}Yg*nN/<vP&S>Cj*7H!.w$n*roHrrVDvojz0{N2DLf6@u(PaD[<1+uu8Pj9Cy4[2A7EI6rYNYRS:^%QAA3U)twopT4%O>Bm2Q0**PgM@G0B>wAnZ#^*}pLRN]T9T0KKI(o)lL@4>MHJlb<zG54g44.QUv<&y5).k>wU%9[OD^KQ2m0fs2/P.C!t#VZw5<d=Kna>bMz}U4suM(z8rvm7Kk8$XFV@7c-86#:8J!=pex62VQH!W+&yZN.yf4]SOF}SlU1CW#ae2#wX5Dgp(^UAQ@?-ViT.2vsFbA{<g+MoaUOlEkEqxk=[iSta$1Sph8yh3{O?-Evb/Vsqn}&[z]P7BtkcJD$fh63b=eujqbp9fAUSpOWBM5SXIi=C)ROLR#Aeh:?Y}4ZHx@DTdo}+%*!P7lkE1F0A3AXi.Sy3kMU/>g(}J=.^KBPiWG&GWBU*oM=RDi>/vt8<X)Q>*BnloIOCwc-SfvPdBNnz*m.crYaPG.Fv&FMIzCeOVML5Znz*5T&*:}SG?w/RyPl&po.(GaNK3l4v}qCDg1%pVhx^C^}o%ytpgqidqcZ[JJNd$Dt}oxzM1KPSZ15$:]/K3mi:Y+%QbY+[F5{S$iI)RA2A%k@TwK&0K:)z:Gz)Ca^+3=qt11Zp+wPdYo7nLQJ9tmgfqBZ>vjfE8/+NT0+&?.HuM@.](dl@[=yj/xM&01?$)0#k%s$<s.jrwlZwF7*L@W?e4l->h:$vUl0#Lrm.D-{*0^8MicBvBLLB6P/:XWObT%bh>Rg&MCV$X$O-x%<BRh)mPa[y}bmY!S{SyL/+==pMKL7L[Enz/3RxSCV]eAEI#1+dGbIRXbQ5yVl#c.GCjMB[&vy?C4Rt#nW@[^e^<@uab<wc&<9sEG$ArMTaKr3m:UZ^AZhZ3<:O=9/aXeMa]:yuy.&F]<6D:z:v+XtYf/NL)LPPIYOE6JVoH#.hpvd!3lR-OrqN6HMg%FaUTKii)c7WhU%WfwiXu4I2T[CWU&ez#<pAA6Ba9&f-]/yvVC<(VcHz}5:r7071!wrWJ{z*-IocE1^i+wQJ)*VbW$ylfRwxe?g@sO[J7WBcrxU1t5bCf:FkD=TD=0YNBWU4wVuXG)fUFO<Qus{J?6.k27h-1tN:hy/@3HKA3M2+StHSH7G6To]aC=Yd]F[xSs5cI%0X{4k!sQfrqhjfnB13#%x32&@hi#QDk$mOkCHFU&^+D^fbux#TQdZW&G3J0tk<$Yc4XZi98ZM?*@!3#<Ss4KkmT&#ZEckxt4vU^)8O.?K/R$EH^HPn(UIqjsR/$=v&GN&(%9xCV>#2@q}f8[:O3IBu5ci9q8MM-igT[0VWf5fKV.<eS@-1/B<#IpS?VX!J?]P?^I%@^gxd].-Un4tN4M&l^aLuO7?@4$iN&id<yf^fQ-4=0v%d+CJM8lSyGx#xPoLH/6XO2PZIJ4eHLSr.CaC8jbpLg&DiNNeURJt)m0-G{Hut8p0*a:PzUS!LV<BQI?+?TOK/^qdc^t(?%2YHnikD]9-fd*(Nh-g}%l(GO8IZ%/U}!m}XntLR6(?Y<q4cSQ0&4m5y<K[!F{R8mlqvTQM3f#uZw5DOYun?jzCmg)lggFIp3e@@+3WW?Q#R@bmSX+j{A8^sFu[0yr3jZVjYv[iPCc&9?}]ge@YbVjp]l!&V6AgPp6Z+=iUU.7(R8o[k*q.0aBM0Jev[UO=}oN$4F^EY.0i&A^<piweU+y!?0a8CDr(AMWE[A8G=3/o@t{lE*OZlf%jP1>3p7!Kz$b<7a+Jo]F{7?D2SHWEEx<fDc<ha!S3[hb5D+*IVUAYV4gOfV[.$eid&X3i?p6^g9X/F!3Bdc{k&G<ETD1vJtl[=TC3:b}YZ5&df$PVn@XedI9!.vD*CNNm[DQM{QruqrkV:>ec)bdu/jT$8d^{J+#IG#wrDU<1Hr}O%TZ/?o.ci6$kSg]LYsy5/BAn=6w:aNDM%Q1*CZo)F^pbA=jeTp8>KeF^KIHH2^QJ1rg^0aG]WmMQUOn&M7P{1tA-AsmctT]J$WYKLa6r&*W^Uz{Nb3i6=>i%AS$Fn[Lt+c!2)a}q2AYc%bD>4zeTG^G>h1bX<NA@N)wJms.j6FEVs((BOk6RA2+RZPC+6%NuF(f>a12Vm2A.T+=T{M)i<g+mNEW$NscN0-SYA&d*bH8SwjdT7qG!4z7EFfFQ0C^wp2ei}[s.<#xoC2b<6fiTp$B8-ysb?/ZlM^iTxU=dhgh>F7m-r/ick)}um.nco[I=VQ%6afdWXSlxm3ju4tuc[Hnq5=6S2oO(Q=*F=n.*dNaO$?jh}PT[QNZ9-gu6RnSUGmiBJs}}OV>sg^lsm)<xNj/I2>T:qKir0#aSmV.Mcd:W{WdgFCqY$M)g=cI?kyV0IkDVEm%I=KH]7eaqWO^)<MG.6-5*-W:oM1kTo.<t?E{(/4ohurp{bSMMo{sv*4(pj(S5a^3G=/8d:pd&65Pq/IQ1VrA:FUL]sQ?L/ZU3@}2XP8?-p<[}{KypDLqNL]N@ZPnsWi4}3K<1crIB1<*MRPxnP?.u362I(&x&gB$W?O:^wk4e7}h4J7)-p1HuFS?@/wce>?$3l+eU/sN9->1+9)}z4?@]+r^/w$wPQliz9G{exIRgBujD+OS4L6(:1@if?(%jgC&af^)@@Wn?0q%#q2eeL>LjX)!=zUBo/4oZh+.@BJg<#qSH/sN{:srcK6gWq#w({.uP=h+00TZYI1*?k@QEZ:mAJdpfCDJepB]uGyKA#7oKmY!qlp.hW=Ub$-=$o+:l}3Mv.*BHX4+ptVZe!V^!(oIaurh:.z@E%r?NdT[nf(ZMrktP/#t0ZS]SZwQD2E&hefB(V[c3qHF2o6vXF6La*)=w&F-F)8*!XHOVnQE$Uv{V%yS(:fXU+)BYpesTfE{xH5w%c46=UZz/)6TAO+^t#O*Zs>(lJ/t1K%DX@V.l1u!Vp79&3O[57.HbbZmW7625Ru>aeARjvhis[<@wN-yX{L7Yb*v+HyG?^otE/^x>9VE$#erhc$z:GiTe3Upk.BI(t>IJyP05DBxyTH#i[w=uTD-9(0nQ!lZ=aQ8JPjEBD%L%O/Y]OUazQ$E>N]dTc7t/SXQelQ.D=:{w8:}LkWS%{}L%tQUmRG9}wypwce.1e.NchLROr$eD2]GaSSg9{h1MCxHXLWey]f->K%k0!<Qu5nUT@[cs<}Kv^w+rFmTkg9CFprAu0oO9nEH<b39(Xr*L8OF(.}g90X[zK3#NS]=L}@u3+$0({oO4W!7<E2@cY0Ch:MR6/HJm{ucATO6M3ibE6w1w&yTj:#KvH?e+o=dTWzbk}f+8p&s<e)i#]42(dQl5g^IYsC[4mW>Q{m+[%c][y/#(qOHm[XFv=snMcdILo{[)jC8U6mjzel6SU:@1XfhwdTa*Ux4<h1ai^E/s(w89yWA!X?V)Fgv#Ro4Iu/rq$}C/nfv+dqva#B#sZm1{UoA51B>9e1m%0sZ0)-vPkfyL3%2@:1Z4C3H</uI{d&Q#Ql[JMbTx[$8@e^Q4{}5sJVq<GF!OX9kKFAwB2Eol9]-T:)va+68*LFWZ+sn0ZKCi$ovcFJMrY?-3p-}dBjv-GbP}//38DSVvdEAa3y{Qb9HF7xeI)4.Huf%%uB?k[[8+>m%75yTtxqIL:AoV>]V20?qnskV^8y<Q@e+uh8Wa+k2#>Q@riXGh2G.>0qXn^ACvvmqRS#H^*HL-I3JY9(TuID*[OU6RiIcx>qeQm/YUQ5joBs5{1.j0g7/k{-pksrkQAqQWlv/i^dLV]R+oubjoh>v%T4d<5TMOeUohM7F#F/3A%I5xG7-#T>fNm8WX(LK57t2fV815B)=(o}U8ikF>ZA6EbjpKoLQuhB^q6athjd:bMwg{Ocw@EM-dJ?){8I[tVw9WON[)VVF?Nu5la(a=RQ$sOAiT07uHWkDayw%*9@1wgWt%}QU-PL%)&N]@Jn#swtpJc9v5rOEejV{0C%z^CTnEJmq)WdQD=:.aph(gL+ZwrOJrfx0WzX5h:#g<Lv3#?BLf2QS<x6gOlrAb!Zns)y?gMcfV#Q-.XrT$zcW)G9&E}aA3Tz(SS@1&@i[{E5iXEbO8CZ2A#8Z)>]AaIqi}CoJYm>1AU^@u$5L03Y^@4Zk5($P^nV?j^1RREg)=qFXF)DS}TPiAzEg]Y)T$wi88^l@!Ju?].+F^gO3@kj%[xO-P*LZ-4MZMf:H#&m51o@*!W=#SzrT3px>Ld)l<bh]QXe=Vg@NZW2nrbd4=oD#Pehq}9dfJIUOBcx.*bC4I$@QfXXfGw*u-j.F%JlNWa?SfP.>$CB]LTa&9$yhO4yfPzAioj&OPy&2(dF@?H@*P#]q7bTK}0f<Bpc5J-NQlkt.d^cR5}Yj>3j)6A!kJd3:5o+/401K96HvR{^m1<7nAS)6F4-<TLk.LgV?mZU)HFjIZh<2NST[ZOQ+NI=izA2-K8UXXWG%zW5/DY:b4aknA9ilvmL4o-*)x22-YnmngWBG(D+C!=:BKHqZ)gl%zE$GKiYRhH#b$C5Axwb*u${w^$lPYd)qi1fLOMb#N)&51+&u2/R(YK5sJFk0/txjaL=}B31YhbMz#7wM-K4:XGh>7.5&2(!*6>CBX*fKRm9WV1gTC=suQBW9)pEQ:P.#fAw]56iufuP%2rTmnz.d(h}2WH][wxr+4-):(+C[.P^oN=f5=ExHh{TY89S)znad7K8allBg*Gl{ZQO-HeHib<kqWWJcr<^%[H>d^Jtw&kuMg3p9HIQxuJhgoe=nAey+3E*q/r1YKw8L7y6a4Na61/CEhlZS?!yBzighrP(IsJ^!Q}^}b<$tOW5lOLi*csTNC?49zIhU2Yokb*4j.2{:iirQ5:^4@2VjCH+?QB&zbte0]Wbt?jS*Kosgt)d3<*615c95c^T^O:0#R0u*m6sxKoxwJGpGv1T5uuV[.[N@0#}PNx<we50G}{*n2yfy*rHFpLkNEuk%g*n1MbuYDk!g&EvpiXB031D@]=U&:xmXWv{AI8k3:nXO5{?bDB@<gL{BT3r%FF?GmAqpEv.d$41/{W<A]f4$@$A*%*mWZ)dk$xm8s(mGemAcw)o:9z#)hjuqh>$Q%^^wCl6rB!2-iQK3kZ)EWjhk^5MPMC2uCsdjw4H@AwldE9yWjwEQB<5tFD}yhQ5Nfdy:xF07R68].K&Lft1f3B>J^k>msC#4i{I4X>O&%5:g=Rc8ugm[Ngv<Lc]P4nZWMx{bauG9ARGWTgAATuggM}X%eI{5}hC=?qh{I]>0&XONaNXQokIwa6-aJ(/7$U^p2FQr*d0%b=(&0AR8s-P[:[Yt<jBsxnEYTRSr/@3EhgtEfd{Q#O0shG0/]ZeQ4(9+7[N*1uh^=gz1O{}!/s(DNJG@ys6C4ruEAK6mn2u&de!rt#MEZS6LD30K*9N*60zq&arwbH@kq#0yDak/f5n)K>yQs}mk2O8chWO$?AQpkaXadFY<NU2iw}6U(?Z<i$igwLU?f[<}QuNUYLxXf{d5MHF}f9XPhOEp0%>89Zw3LxpwtxFy#M+jcI(cdRBm9i.YHXM5ZWVIgQZtYw+O!4diGci(sm-1]2*dX%nFa{ITf<.{3ERIg0gV1/^-B{#F}qPnJ75hdZ{G}/J<Ct[Pe[<%NBkUEpNnKfTMQr&tHp5)-PITkb[xr$iyjft6Y6Y*JETq3W=jYraP@Igfr75A!3)G!!(2p[?$b[B.7waSw=Mb+j.G$EJIw[B8$1N9Vg?}*YT=ej:rKxR-k:t+xxOK&^vfZ.fS(.)]]gp@W/*$jW@)k9%:3H<8gZ/}5.d(1iX9G#{IU#)k(w+}(I<JzGgUB&Z0)qCYh<bH.l!#[3iKohm?vj#LZ6]AsY[uAofGPf.ZPU)Y5L?*g%Q#R(:6Reerz%&&4gi=}aMj8x6}@kZl]>/C-ncjyKB<AnnZd0o5CK..Bm!=YW<e0o-9wua$B#BL]CE9=(R(g++)a*7u.hY5LVHeX(Ftx-hEf3%=Uk$7$$U4aYmxrRc0Mu)p4)Wj*ha1cyIh6IAvU$oWlJf^SZDHKp-+J5KZT%KA8:w:TrIr(}3SOm1^^z{0zC=dO?S>hc2IlPfuIs^GN?hO?ZUn:i$3lx@ME0c+9vh+3Jd%b9SbR3*+b<v7qfU0eXD)F@p$h)--OL6!i=oMtvQ-oxv1VoGKT]Eh.KK3u}A#)S/0*v2waRN+j!A698T0ySVCT.dzBjeOdIrx2/26@2x)MLOBX))[o$QY>&G=B10dBGRqdw*-MW0j<L:2k3yT3u25dY.!EeSRU7wSbMJH+uARPx-0RHP01Fvq{U2G-j>x%83VK3gw)U!PYk6$=nDg<4tSw<}T>tQXK3%(?K*uh8+-b}e@V/Ovxg>N}u.Xa*^f[2xFbc?glhYvJI@9NBx#mC6D94jWqu:RFQ8X}PG&+1/k({9/#QSYU(7dKMhb/>lN#bxWsHhs7iW=P0*7ZEkFG)4Lv+-5QJS1c*jUyJl6i%ib4z<hpi)<COui6G]*-O[u4B7%}kc.A@%J(tH8E+M73EK3f^n/#&T37Fc.7O4:)@GZl[fQvj-laa#$CKlXnEu8z7?#v?lI][WC4l/YRNwRlWHp<5qNl5W>uF{p#uYG%[58n$kxuP-0EGx}/m(E<pv5H=7$4:XJNl!&D?[<1=R)ZSDmkmQqk{I^:HHSR+.[WR*hPt(S.r-Yc-(knaL@twtPP3mB@1UZlsv*u2mP{R(%Wjl<yCK9wJX<ce<F6&KIA(2.i$U{NU=S204D5emEqh8ECQg^Df:L}g4UDBWOzb})IGqWdeaiVv2rrG5-yiYT)+)ZE%y-y#-qHqLL9IeLu#+5&22xYuIdT0KsaQF0W/h#gSoOor-?B/TeV=cnX3bCvlcwRU?2TKgq=T15?3bIETvO[}lSP707PN!&bSR1?zm)ih3DL@=9k6Ud.@E}#P3?Y?]qsPw#g:{.LDGpvB3CY[Np5i@yJS)^^+&fbYJ+fXY*WZui}):vlpEkG7.S(ldM2u]tcxZf9p<q]YR?asTkRmR^g#+?kI!P-5hc/Ft[^S]+:P!oq2%e]2^?O1Y9*-<jRnW30gp<B!0z=RAyThZ^mF]#ka}U]X&/G%2t3fp16UB-$lc%eDDkvECxs7s(ujgW-CzPXjZHlsU[bu(g%=$op#sbg@ye0JQd93Y9QM}o:BU2]UU/I+$z:!WsILaQFq7SWfC1}p!Vg[*IoEiCyG#X/*Je3xQ{>-JFoNBg8fZgZcA{mcb-UtBIC(CDO##Ac8ll=FKfWX/^U>PSeD+yJekev7}/pwgZ/l[s^gy)KgiA!Yt6y5NkU2aKD8ujxcn8Mfi.S5F$rc-rHv=Zs{ppP=l>(>W3!pt>ug.O[uz=ps1JMh*tlChNlLXCQAsL3]I]i[)-$pFmrXMEVnfReu*22v%iRiABKbJaZ(64Dy41p.^7=E048M-73s>@K#5ur{@O++I!UApD!EC54gkY12!yAa6e$^=g!eB)V.<LoTfhm81wP9%6^w#e$r+Jd(i4-ljU*]k<EU+x5vGxNTLDJ2wS#fMn#=U=1&URa$g21Oz*Etf^qHjCHEe4XDL#xN$NK[{&-)HLFn![C{!6wSDrn/4(1z5a&-lK9^7!uEdG1E5]K&36#xWV59rG9Wld#d^ijrShmaw8g%BCA+^))i#^>mGRQ40x64I3r:F6rTxZPe#cj#ILpuD++CpN+j<*cj>VB%T&+C=BqPdN)O@vB2HinpJ-S-EmoL5Nx9@exC<TqqL8Tcn([o.1B}Z$M8t:hFoQnx7i3!XGoT*(}I[h(4tXzLZO44Fp!qRc6/j$W3M{1:&C295MJTV<)=OGttak:840e3FG-F4n(hhy%/1om57{D/n@n:l1{^2aS/IRVg@-5{q7u>XcKw[:4@BlifCNpawhPI%O.h@!}o!rwt#!QK4&B5Y#mWX(z)]z93q#Lu(W3wPAkl2gNbo4e[1{3z/t.^ONj%c8u!U@$si4h{d[mX4KrSZ}jD^Nd/O&vlFk6zpS$=fcyndz^&$O4kYZ(}eBY-!2*#/AlxyV}i2%b2YM%Yo)yDBXMf(f:rb13h)*1*JO9QLJ9lfJxIM<+*E/=]FjTN3BtX>s[>jk+qE&P2{yPLhLA.dqaQrV8o=223EKLUcQd6NbSekJ?N&j%(u%EpCKgPX=1m?]pBQY5xtAb?Yll?g<^Rjll^7U$yI&(EeOJ6eB[hHC%iqxuIQrB/]DSc!<{@L%$%F>22DxE#uBhw)H?9D.U]S#xb4R]d%q%04gIj0iaETlV7-h=?&I3r2p<VWcQ*)/gYr(hNZRp^UTr43n3}6dbhX<CEpF2!i=.rF23*R!%E8&HE7y(scEoIxXs-6?}tO%(G}}-33d3K/d:aaBBt=rqpZrmMq!L-LTZCt&jDvAK2r#%eJyL=2d2*M^g&JLtEQ4mFL2NE0aqs[&]AZIr!ZhE2Q74x-ibwarZInFp/W=7a:fO412r:S!ZzVP68=awS}au/i:%&R/%zQyYM<1sX)U+8l{#0Wpm-yoU4%VcS^djo=h%RgQyUt.4}M&dTJZ)upP.a0u>Xy6HAEVJ9jBwcdJ{hB0e%{MVThUMMFqT.O45Q$wI{-kQOH#Ak:n6}ST8MtWLgG>tw*>xar?#R-yaP]Fh17W>ev-IZM/p$bCLS%pR0ZAC+rZkJ2{p<omy(>KfHP+&WT@<w7VYy9Mu}Os+@(s{)Lt]7S.Inx-Tzjk46cntN82>[g(UkIg0)>eqC<VON>}d[5PXMi7m7Zy8K=?p>8zvO#E99jty&J]VH8/r?W+/SxKxMMu<xgvOpx}}[Z-2$7x:DHmaefux}iSdPsA@+AU+4q{%)GN0==Nd](=8>Hrg*pncbdR5]!H*)/eJW[gsZ%Sc&/FUgWOuOpXN6@./b<{1uHu$*wgto6]4pUih{HW@qb72JAiltO8E9DKg?8/itHvWwghM0$kYV[]Lu:MD:fGxTua4?3M/.17[uNgo}=K<e#Om)>{Qf<0Ct1=?&<Ku?8ySo$jI+:Z)feFv/lxmmiNx[d:{g6AJxWu#sEyDd[X45ed!Kqz$2/FiIG.)z1T7[vWzdGSSQo)gZV^0I+6m-4[9%@hZ&j4K:CQoak7h#]$r<7<$vq.LQ{]MQKGYGQ+6z<n2aK^v)Eb4S+p]4+=P$sLr)RQ3my}F1Y1fd%lP1]fe3SF[TX/AtW7-=Tz4-%VWi!u/79Wrfvx@VC4v6Tu[ub!ej?-No[PKAW&iObrxDxRPz/PIwXPP/KYM&$EttC[Kf2u]WRy-Q@p>.1IbBC+%KTVPO3PRuiqdCMUTh<arJn2*GFF1]0am6Wp%^qRrQO8e}Pdo7#yTPo%?r]B)-0Xg*Wt9ve>/+#6/!qR{m(I37YYu>:WTzCN:}<GYE?RGkF8zj>QFA:[))dxSr<7]%*mg5SYt6ls1<k@!y}9fW]Sk.0=opTSwHbe!-0WPqDqz1mj[7HP%7S$[-JCxiO/7/LV8/%GPH}WHXWCY{GS+IcKl*dAEoKkJMV0Bk!o3&}!mIWMLS-^=*01=LieGhRc(XTZ9JAfCJx4=(g4@rVO(wf%:krSoPFPv#mM.Y)<agLr!%P^JM5=Nu-]n69h(i$KC@@xs7qx:10+Y4=942M-on1oPU]DQh=daaKy4e=#@LqRira3qVrwbOnVPSo=::*M$&o#UH7Jio=DCZWbOkUm*>#{2e3[ntMN{C/nhr#f2^2vZ3YLutCOT[(MeX+>7E-9=+l73&72Ia^<X[%qlq2aTc-*aQWG9eHqPoAbJVD[n[s^.-Jp#q$9$J9Uw?EEKW2Ug(8=ylM+LevG&b#8[qxng%)HJqD9l*J[q{xy2lH8pv^pu:13*(Jm97B^^D@0[Gzt=E2g7.Gwy}/TY=BKdv-hT#c09btAPvbIjRm-asttZwEVuN<W8Qdt{<3M/JO<Jg]1Ln3)DUOs(zi]TYN+tu-/+Q8k.u0w/C5-gA)[wu1xFPIdZ1Q26z+0c7x@4Pm}g@UOeDM37jS0BmnuF&(=kWyoWgu!L+2]Mc[TnYvo=hU<!1x9sd:khx>ji5]{@NW::GCzA$t5a%oK]#4?#M7o[UYT7vq=-[b%:iTMOb8v>NAr(Ri.aFYtZ5]##kLdLRO4AC.0d[R.zx(edJS#sCFu&IGGU^GaL3@=rBvWcrai=c1O!dmtDAn9hm0:97+BF+h!n0/q<dC[JOBI)(&4-{^b9J-CQt!B[Ns8g+Sbv:Z8@uc$PxPmBKPpjhEa*Vd!)i+YL1*uE2dYrxnG03npI}l]tZnKVA&h=mr4$=feg@!A<YFzs-{%jP9w/c(r]kI[fck-k/lX2=utL7$Kt*2r6A2eYAu60mK4IJXxGubx+WL@04^UevDXsl}f[l-{$J&wt:kmDu%qQhm50=]mvANJ{DvXYNRXICv<8xJxmQ(-pEFlQspUFC?XQ#vR7^s^YREI^A]Zk5C:f8eFv[%Augzby.plkBq6Rx4cdEdJBpJPXMHB-x&yaS{p<*E7@Rc$y0obh?nwLr{bFe4$o&N)]m(fuea2jp#m&z/>Q9i]T2$(t>.Rk)p2JZ0QUJW1:UVb2}iGd2AQUJSEg9^<TXWXCB^rWZJ3wX/}j0?{Ftmnx#L%K2u!]MY($9vBAzw0?Wx[aq9wyy%SyWMi%h}?*L$O%1!lWX}2Pws!z$ow2He7p=@wU?f8R8GT#x9WUNN1Uo9ofIJ9lW8aThZ-P5W4V).O>o76K?x{e(<j=m.{NF=4890C5.ltlr@nAtpuqr!-t-vvruR..}nB0!N9uJFL%>5ht(Tozf/GcEej2&K6Cpi6e&X=]d?knR552s4(@0T:/$u)yhan6v>hS.Y8-q)Oir<CsJq7=L6W6Bx&QaL1#ARiI=K=/!}-d$i>bcbeFFfVq}2)#clCOo>^JcGcqqbkpd:4e&pqsLy:(xEhT/pVIfQc>:(emdCmga80=:S>gbE6X0-sj<*9V7sA+d+.e{]]w{ZW%@EszA&(WtfSC+QS>qrr*pM(v<ZIExW8xEtEAN6-!?Xm]u&q):<rgeyJoZmVC+BrcNVRy3E2kP=i1]HYU8#$$>q(qMhgN9PAC<#m<wu)5?!{(8Q:k0v93YRiVZpqC!^U#=U:4huAWH@n+d!Y50Yy1bWL/3%=1EN5vxmkY77vn.=0fwO+gPOVUXTFp/Y]HoZ^/Ket!}a/b-0HKY^*0n/vm%T&V0h76w9wfC4}Tt-!#o9.2RpvpyV2br%E*yxOB8B/ClRsYn!nM[j&iB&G^>yxLBdBmwF%{9[:A>#yvnQe8yi21kMJ@2RgUG^xa=ZfKtAc5{$jWIrObSLGC/>}IA-JSJ6voG3Wqxfc<Zn%CAiRyaUh*5+9oWkm1+lpS<KyQudn42a-7>GfRf<2%HV5#IXVix5}SQ]8=b.{{xfZYi@XBfc<@gsqVuD1@&>iN0!dMJn]Td6mSO#ttmvGWGt}S5^?KvBm*Mhh>-iN.6<(H!U14A^M3Y%Vha%{7SDHtCN1R.i!KKM.(9K-@OS<cI4is:(+T-E=HD!)?:p9vr.w^Q=qLDOn-13>8s[veaTiaF8^>t2I&%kXIPR%KkRY@K]3I[Nwh6iNiuB1ho]T7wFBFNI^}mz4c7JVB]$cU:?vUFpReE[FvWjr:=c94h=c2Lf>&&Qg2m}b31#1/6+FKTs^gm<9T=-ocy(*(ui?a}3Q3o#}Z&+2RpaeKFAv&TS&laqVUaO=7UWrZbXVVb1*@dVTE+5LBfU5]aa?y!3jvA!.5>o9>iZ1nNJA4ey*?KhSmWD&4}S27kp40%joC3L=p$wA!71)Xq(yQit)8u62E+>fCp$NWAcE>YwH4m[4m7re{yGCH&Nyn}Hj!B4&eug!{1baH/08%eE1<J(?sQO[gd=xqRfC?$%6+:Zh{ZZ{Fsp)QS95ytA4x:#uy^/f%W!ACt%o4RuNw>U<kV0@oud#GRQla$en8f%.l@6gL6<$?af{+sU+2ON/&Et2I*tvj=Ao+!B6</A%.X>k6r].S4hLfU{aT^&a@*g3l[+QW47Pn57Da=tonuyw6vbJchhgnBehy]h($:R7#!5>CmZUtCo#nVUxKYX0#c)b#t5>s@eYNkU{gPLnDb:D6Ky2Y$.j*ITz9AMgl*D]QEuww.o#>>6ENG]$r$[ZpJuy{Qj<8gLk@(^fPZNK%uMqRQ%An3Fr)h51DE?3c:Mj)o+QIK-X/<u+33U#W]HnBL$xqZ{q$Dea^y/ox9sm^CcKt-su}3IB(sYq:(AM8cTMhY#&XDE2A=.1nE^qcYeIo:}8SZsBt!t#}E+lv^ne>ZXnS<vO6<DV5?1k=aK2>MmN87{!l{$zKH)A6VRMdXYQ#c5x8qp1rgO?>ChV<kUeOGD]oj2Fc(xGtvkf4<0jpdS9tC*(^Lqfhx*MrsYtA.TH)DDbFiUb3o9E#jE2qNIqsLv>YRHLVacfGbkp?dp0Q8nm8ie[k*rdrz7{IN+EjsL)BMSX3hKGw*q5]BmhC2g4AN(hOx6g]0FYRLR&$0@j-bQeppl2AY}atFii72.e)oap]3s9b30:%uT{0$A7ecTkhd0/+6$)ZIZ]U/-sWG}xE.y)J++M2<kd?Rn9YJ[/>j%lds)fpf=A?K1G31)]j#[A}-lzaQ&R.(X}}%@HtA/efn{YtdkYq%L?a(=X&gO4x2xWhc#VN4MQW.a#vJJDyJ5xMe81dIv%YT@NDX!M2:uGR-9kXM>?ojP$zw9V2IW]t^LVVP1BRFU&kM#ZNPzLmjHehI0L67}<:1m<GWpOj]FK[9PQ2Q&CSeYBp&Rg7EkFKirtIkid>P2HeQ:M35gnaPjJLgXL?H(G{!bzDmnD(qN)4zclU{}So5-cO]u[$-m17phI[O[!BcAloM42H<)UemzyY1x?fFv5FYJb+4*Xpj>RLgtx!nWHMDVHJ-LG9eps39:<4x-3%8V[dF(t)]KqmT}WA0yF.+1[Ufx3gKxZfk)i5T!t/sYXUPL7aXW2+#9:x2oJu2EsBXM0.(]JEa-kyTh/5(]mCu=EXtSvcg/[2Z+62Rb!/)6x@M[6>ax&ZvV?5C]xeb*ga=$3Q3H4XG#duaO+&/ZBlHlDk#U9X$@3)YBZW24+kyyoQ!!b/PU+0X+)iWWI=<Z1:qJzf^XknHGH7Zt59@SO$>(/Lskg%v3Xrr^G[{s3B]ii@r{gtST}jR{jm(wMvu>F&c4]vwAs%XubcRLxn-62A}6^r1%X@#x?Na.ftW^?P.P$PybSfQk%G$rH2CU/e!YJkyU&qZV?eFDc6rE#PsmN7:0L-DDx+q42Km4x{=}HQ&8JzD^M^cE:gOw!!f^=YvhfqVcK)<SDQOeV}Gxz5Dv4iYVohXjC51}aik7LvXg<ZIEp]Fco?Jn-%p^F}d2p:G>p-a5bG){W$bQywAQZ*[1nkCKL^}5DG0t^G:OTbt@X2c-<g*ubNPuTj}#Bu*Rb%@iJoIxpl4R]cVsP0e6Y1#T>Ipw$xWm2MGwi1%]S:PfHrhG.PCHL3lR2vLdqZg]$kuR&8yleJ/QX>UO<^HZL351(%(3<=:okR^xP84g>2)jn&DCTn5tP/E^U?cyN.Y01W(%hDnFAzVycIK]14%8Z8$&:&w}*J6QEL(n(NzQM::cP%:4EV2dEe-1AME25X#2c1!&X+(T+mbl#=t<7o0X<S?T<TCECHo!/d7pUb$?UG1TuzR<A9UPL)<btD=5a0tO/-BKIj8#rnwR1=JK07h-qlJ1OaGgfK9yc#=gkT(ZEY.rYMH#@^Rf^J3J+g%K(</W!oS47z1&BUq5}K$]o@MSv{m<aqcG!Zq3rQ#ze*/%{P@&QTld:PpVlDDM^]6(JUf[LhEg}5^AUVmNv#zw-^6ZIu?kQQ#xnB!oLv%S3xgxnQpqU(3})zskY-a(hDa!5$YYUdEo$1mzsev:i*2}uYZ&Qp/gN1EWLD55iR21M$Ig9}}f1JKIy2It[!J*g!!{z$p7Rv3]^a(o6[?jq6xudsW#d#%lx[DRC*5f$u9PGe!!sRq?R[#.wh2p!8%AcB+{RU^5LTP)?yFp8uW[uN)4GGloI$2EtS8o]NHUiFP]+@Z3:yCuB6gnw=u<V%>[<evLDT85$@IzbV=k/0r}Esy<W7fJ0TNM&bOpp}DNZJHj@&&8HZ@B!Uwf4YHp=2loM^96gpY}sffHb3%ujIj9ul&)Sn-DbtkLj8YU4MI]%05[$JiR-peFCWcKfjc5nX0j/0EIs29]hZ@fJWIlw:HMmcT5OFz&B4@7/BYB8S-S])YbSol4ClGZLPZ1M]$py>$C5V}raI0.4c>/M$Wi#.jwaZm3Gt24pejH4>JD%<!>xo59t/@NLx?WXfQDuvN}[G#:bVr$K}(r#W:OP=jQeU8S#:JzEAf/vVXQ$z+9/n:J>N3SG1]C&=hpt]/c]4c=iYljws^7V>u>m>@7NNf(clDJtlp0u-9WI}lo5y+W+-4ay1CLngbC93@w>J+%9&>$1)*qVi!a}gWpb).)yLzv%wVbS7Jfp@]1#[M>%dtFHu69oQ2XABmdb%HJ(sV^jZ=KV^b64(ZD?}CoJphO%Y{2LTfdQI&Q*oCm^WDo}y{yjZIpoEDTsN0i22UJO4X1BBO:l0fWdv5+Mtr2rc]$p6FOhDHTxF(mXP44kQsT1*uNhzyQhe{t>1klr8R[8{Eu(<Pp=Gt9iW7f&p2w3s]@6Gas@5H5!*^%o9]Gs<<jz{9xu6Zw03kx2pwycg+dE8L)<7k{l[6h$sWIaDua>GpB%z#BZQIkCF>KCD92rnIs)qgTt[>dR:AG>!{<K/9[qSYoyCI*QE&qp89TDHj!A=<nAY)Zopx7F.:.5}M1L6}^1RxgU%Pi+VzO3A@alnTGN<yBo!7^{cs:H3wFEzJc[4!bMqmnASjP@3d(*btCv%g}%omGu^C(m9*nLENEk^K0R%jz1J%sMN9goB}KMYPnm@xwa2Yrhl#HsT}bG(#ag*/8m0n{@?R>r>Z0-SJ*s1WKb!hW8^]KhRQsREI]cC&CLc^>qmzN4vnmGFG6RN+eqy*}-=vH2R6Urfq]GK-V*sF(D{1DQg-8sBBsOxA9$YduU)U]1bhJNVYu#0-3%lV+nZ4CNG4DrvW}RP]aNE[AsZnk^zl+w)t>t:ruMVk2TCGaufTiCNmDo9Tlmje/jR0l(s<pv*4Q3^=4AfJNhTq3Vvg$^W/5xKXN(^/Lm0&Ot6gZ[nAHB+DH}$fbZCRZ7G2$>r^MDdtTP(dg+#2$:nvz^fatD3^{G&%IT]LCKgFRy6w%[DWk=JRaki[eRE[T/04Jq*$v<99GOEy?ON}?XU^.HqktbN[0S@N)WI7}7W!-iiEdVq[O1k{?Pz.mWWlMVAJCQ?4dCQs8sDA8qKap>-&X8Y:JILni*fSYXA6P:{>rTWTW[SzMkk{U@CPZ0B-w^I[?fs%s]FmMQaWjuUj}1O&U#s7y}r.u%PenhrvMV1j.K(MtGQWx&p]P2JP]s$sOPxseG3[c#t&NLaF5kw9Yb(-/@woF!!<(OYvHhX:.HAgK-XeVb:O#+Y4+6@N7alX}5R*7z2s:>)Z8pd{J^.u%Q3Ybd<Kb@8)SoWQxQzs6?&ZPJbCem=8$:Q)n<lR1PqOBM!16p&Rsh>p3tMUae4v3vyCXH?dyd[hK)Nwn%OW+S[6aDGtC1U>u6NCy^C6tUS=V?Tk84)+3RvJo}hRS&ka}[u=a9^OkJoUm1rvc2Jjfc/#47AY2O%3/pOHxMCEaYjOtZ<7-8yXZYKy571}}4%WWFw]%^VRysc7e=W@-gfo!0=OCq&kRwiZAhl4T+myKElqNw0lcp2=jpV5sLZ3D:v6.yrZanAbHF!uHmMQ0g-OK)Du/Z]sQHVUX5TNjjEh=cH2K}H276ONInMZbX@DoF^&b^QCr)r=i/fS#iH7kNS=u?<e2.t/#wb^M{P<t27Ov!zyab&=DuIxsszg]>xt*XfZ<#1*s+aWN?b2-+JH7O#<6CBsf=4fZ@Ejmm3c6QdxRK$Aa&j@0rgW)IbS?G}U/o!Gb){C=jH9Z$>J>H>M/r<VOtK*Unm1&LNTlIa6{G+a<h27Km>cQ!gp.{AF7e6er]Ov(UyH%l&6&cT%o/Iy.{{Fs7=C>Ad+4R3h}lLI4LMj4^fD0)dR1XTv:TS?ftxk?Ef:tB6!Ufqpr/2mRAfCIQKnFVqSTb$0[Gac>**HD.^/mQP@}@6k8f1YLcb>]s=$Ykm4dgdLb56.{IKDpiPo.ZDw<7gt%+Mh2EMd?K5m7++5NM=Hi7L7au.Lp=NdJAQzP6dGmz.*>]nw#-/.m}h5vqf4uYSH#6hGus85K7>V&=Q@?qYIUD(xW=QSIGNM{-:}j#QFk<K]{M{{krPLJSgJ59iy8*w/H8knDM+3DXBt$gN$^d04sz&AELn+x0MW=ZQ%4Rn#2Ei)aQ5([+X/@lKQl[3DY^{Br(=Foryr4UO:hIu)M6j=J.bRl(eoa-yrGl&m6^OEGvYya0zZoXeQrCfI9cWat<F}.h^HRm2O=!$i)qFZbUz%wRc?ygad.E5eA7rPYlaa^qbAu*86cBNih#8C&pU6E/31xq5Yk*=)2$HzgTMAx5SiY(aE6F/E4vK^F(80up9P!)R-+hbYi+RzuGU-(ZZ9$%=J[?oeg(f]++MJ4>LK6=/(mBVcr75l@M}Fq8XLpTbkW-lr@[I]<O]pMU1pXVV{*JC0a:B%)HxU5Nt>%{5odbuVnRu{(@O+)(@n8#fLAzHVOCFRp*iw2.!BGx6PE]omnxj{LvqU9G=WY(d-?u+TYEEXhsaQjWH>c9X.wo#dw9RqZPobU$oV{bBNkJ9ul(w}MK.3m$XgNQ}zCL{h*o}KZ012y2mo}+b$U%e?W+M=k&i*Lb5IV+q)]uv.6=(O24X:Xfjp+crARC6T{jPfk:?WCdE$3r79g^nIY?r{05np]0MpPtPvJI+R}z-*RD8T!gQOYg.ca-&!BW%}PSQ!*(AoBj(-2D(4P$OfK9!$t>gYH!-R9J%M(}^)Q$lDyHwa2Q.}vz10duS{!hrCvD-i3GF8A-ns90Rm1VU<>5@zr0{5(IxK&AVJ28ypLP*6d4Ok>oPKp0N#G:IEX1M6NX-kJ*1!C^@%B}s<5AR/5utPw6Lgh>O1=UKd<56qJS-c&iO41j^Tiq:g0J+9hykm^Cx}eXkGXB6#R+%bt@i3v@zK?oiEE{DCr}!rfp2?vTaS#5nAh(eM-/l^L74shTuIVebrRPg]DJ6qxOo5mwFfhE0{2.<KSesG!W2gwT#oRmlkbJr1smj-1Q[&r%<7(?59nm3R%MXmIw*B)=q}wM1(E*O>[+fVEK=lAYg2BQQGIC<8hgKD7/S0izK3LHV4JrEumB%IEii$1=BxVrHu.:*9Lei1Z$<#qHni@RWouGGTBCG2d0DGa)0m0#R0IBloD!XdljnTj+0$ekBq#b7%Art%KZE}@+mB^j{)T[^8FRRQt0}:-tp3ae}wc4R5(M=gm]N=v=OLt-)F!lQB613x9LKKT!zvV</R^cpWyO<Jt>0WzY-V[3(x$HLSpq1laqBJmU5d0qh*3ew*[=hhp//V$/S!9=2Od?FZ}XBCH{$jD*S?Yn2L4!+<5yS+3*>geE-NvRIt!l4M<qkqjJPic<g&oxm7>SVo{wVUN[Wq1QQg-yzijZZ9wC2Cn8}/aX/auGPJ<oY^(2G[.8Q$BsPRBOQSDw@n-jTAIn%[5cI=]{@cedss^{P}ZzF7!CDJ-/^cCE}o)mz@i(.itfN8?gEhOCvo%Pi)ky47Asd#[@T7MFg&U4G+YYK[WBIEV+W?UB2%?Lm}5=kRiOg{7U/!3l{pGI5DGaiFKKnN{E/mv+-p{Gt[pqLp-sa^AWQT[aQgMXbIwV0(Pi:R6I/s3[#a:>@D96mQ7.ZqqtL{e9gF3iy$Rw)UTGiYX4W+hdS1-}KljV0.w7uOh(Lo$5jeQYqz97Y9w{cCO-:G{/{CkvcysGdYX)ROI1Ubtp&PNqE.TLTu$?1+x6}ub<&jHP#*sE.n-I{<c]PTC>=lFdF?b[dYjvKrZRT1uFr[G4RSrINF?Zdxh4xhqGoUA[s^MPdJ+t>pJ]8-EVFmoO<B5H]^ew5OCV+YwzIrHpj#)P.$t3+c{tnCL42b8bqBafni}ZTiy]H)BxW*J0a07{E-XwRdEs:0.-x0j(>ezG/{)02MJTGL5j@.smn92M%x1mg1!My%t.JB*X@}owjXa^pyB}2g{EIqL}+)jIr}ZepDSMC8!0HoQ<PC-<7m}O-MZBk>2>N2LsL7PmX=)]OA$&0vr9x[:>t4X0qY<}fLwQ+LGUA(P5Gpe-B?X+kR+-p>xfHcLktGF%Ts/e3s<NNLW>h&p]laUN+6(zI!mTMz:m/sY02{L[G0Ro=-lZ<N}&4!VB*CN[lW0bRr^SH&Wo=ZZKBlyGl<W]@p^y@ph>ZOlg&hHCW%l[z<i3LTgx4fD+S$6yW*6sVBoNRx)@dcCD-z1G}rzxOhQ#)pDFhCmY&R/UmB>j[/^xdH!FX*{wxi6N%M.Y4Z-NZYn2l9k!v<i?>:kR*j?@Q.-/QI#l=Mg9(Ez[1p?4yjhRZf4Eb@bw?4FWSZYF]w:v2>HVli!!<p%p:T<C-}ww8wlM$7W#JT2<Ed5#.X/Zmh/:X/UH@K+/v*ER49@UafgJ<T945/kw#D8#]sZz[c4xSMJYT/OM&Z+woWWo[Il^-V0*sWe[WcE}je%=XhTJo*JqsTDs2/VahXU/kO.q6=lO:Dzgl&g9g{p1U%yBgXo!u!It<6@:iEo8G^nRhtciu3j*jQsL0c4{v8z)xljnl:*vBF/NtvhrS06/5)mGvE<<iVs[.)fJj@mOFH!z6H}c)j7lmOCX:ht*eO17d]JwG*RgKx]2NF$$[F*CY5l-]I^zt#}*s!*tc!RDlT6gak9J*');
    B85_PBUF = nil; B85_LUT = nil; Base85Decode = nil;
    local OB = {};
    local MODS = {[3]=62819,[1]=POW2_[29],[2]=4294360229,[0]=POW2_[8]};
    local ip = 1;
    local clen = #_oc;
    local cs0,cs1,cs2,cs3 = 1856586011,2074625551,3290623375,3727941475;
    do
      local _in = {_k0,_k1,_k2,_k3,_w3,_w1,_w2,_w4,_ph,_ph2,_ran,_o1,_o2,_o3,_o4,(BitXOR(_k0,_k2)+BitXOR(_k1,_k3))%4293967669};
      for _r = 1, 22 do
        local _v = _in[((_r - 1) % 16) + 1];
        cs0 = (BitXOR(cs0,(cs3%65536)*65536+Floor(cs1/65536))*51275+cs1+_v+_r*26746)%4293967669;
        cs1 = (BitXOR(cs1,(cs0%65536)*65536+Floor(cs2/65536))*13219+cs2+BitXOR(_v,_k1)+_r*39292)%4294920251;
        cs2 = (BitXOR(cs2,(cs1%65536)*65536+Floor(cs3/65536))*41273+cs3+((_v+_k2)%4294604191)+_r*59309)%4294604191;
        cs3 = (BitXOR(cs3,(cs2%65536)*65536+Floor(cs0/65536))*60629+cs0+BitXOR(_v,_k3)+_r*12584)%4294412443;
      end;
    end;
    local function nb()
      local cb = Byte(_oc, ip);
      local k = BitXOR((cs0 + cs1 + cs2 + cs3) % 256, (((ip - 1) * 87 + 101) % 256));
      cs0 = (cs0 * 15433 + cb + (cs3 % 256) + 19911) % 4293967669;
      cs1 = (cs1 * 29813 + cb + (cs0 % 256) + 665) % 4294920251;
      cs2 = (cs2 * 56251 + cb + (cs1 % 256) + 26502) % 4294604191;
      cs3 = (cs3 * 21687 + cb + (cs2 % 256) + 40854) % 4294412443;
      ip = ip + 1;
      return BitXOR(cb, k);
    end
    local function nu16() local a=nb(); return a + nb()*256 end
    local function nu32() local a=nb(); local b=nb(); local c=nb(); return a + b*256 + c*65536 + nb()*POW2_[24] end
    while ip <= clen do
      local op = nb();
      if op == 2 then
        local r = nb(); OR[r] = nu32();
      elseif op == 1 then
        local d,a,b,m = nb(),nb(),nb(),nb(); OR[d] = (OR[a] + OR[b]) % MODS[m];
      elseif op == 5 then
        local r = nb();
        local mv = OR[r];
        cs0 = (cs0 + mv * 33 + 298) % 4293967669;
        cs1 = (cs1 + mv * 91 + (cs0 % 62819) + 932) % 4294920251;
        cs2 = (cs2 + mv * 53 + (cs1 % 62819) + 134) % 4294604191;
        cs3 = (cs3 + mv * 127 + (cs2 % 62819) + 655) % 4294412443;
      elseif op == 4 then
        local tid = nb(); local off,cnt = nu16(),nu16(); local dst = OT[tid];
        local i = 1; while i <= cnt do dst[i] = OB[off + i]; i = i + 1; end;
      elseif op == 11 then
        local p,s = nb(),nb(); OR[OR[p]] = OR[s];
      elseif op == 0 then
        local d,a,b,m = nb(),nb(),nb(),nb(); OR[d] = (OR[a] - OR[b]) % MODS[m];
      elseif op == 3 then
        local d,p = nb(),nb(); OR[d] = OR[OR[p]];
      elseif op == 13 then
        local tid,sl,dr,mm = nb(),nb(),nb(),nb();
        OT[tid][sl] = (OT[tid][sl] + OR[dr]) % MODS[mm];
      elseif op == 10 then
        local tid = nb(); local off,cnt = nu16(),nu16(); local dst = OT[tid];
        local i = 0; while i < cnt do dst[i + 1] = OB[off + i*2 + 1] + OB[off + i*2 + 2]*256; i = i + 1; end;
      elseif op == 12 then
        local tid = nb(); local off,cnt = nu16(),nu16(); local dst = OT[tid];
        local i = 0; while i < cnt do local p = off + i*4; dst[i + 1] = OB[p + 1] + OB[p + 2]*256 + OB[p + 3]*65536 + OB[p + 4]*POW2_[24]; i = i + 1; end;
      elseif op == 6 then
        local d,c,cv,s = nb(),nb(),nb(),nb(); if OR[c] == cv then OR[d] = OR[s] end;
      elseif op == 7 then
        local d,a,b,m = nb(),nb(),nb(),nb(); OR[d] = (OR[a] * OR[b]) % MODS[m];
      elseif op == 8 then
        local d,a = nb(),nb(); local dv = nu16(); OR[d] = Floor(OR[a] / dv);
      elseif op == 14 then
        local d,a,m = nb(),nb(),nb(); OR[d] = OR[a] % MODS[m];
      elseif op == 9 then
        local _soM = {48,12,81,34,38,30,80,35,64,71,55,45,69,76,49,59};
        local mLen,bMul,bAdd,ba,ms,as = OR[36],OR[77],OR[4],(OR[68]+(BitXOR(OR[39],OR[66])%62819))%62819,OR[62],(OR[17]+(OR[72]%62819))%62819;
        local x1,s1,x2,s2,bs1,bs2,dm = (OR[24]+BitXOR(OR[66]%256,OR[56]%256))%256,OR[57],(OR[41]+BitXOR(Floor(OR[56]/65536)%256,OR[72]%256))%256,OR[75],OR[52],OR[5],OR[78];
        local i = 0;
        while i < mLen do
          local sl = (i * bMul + bAdd) % mLen + 1;
          local e = Byte(_od, sl);
          local v;
          if i < 256 then
            local bs = BitXOR(OR[_soM[(i % 16) + 1]], (i * bs1) % 256);
            v = BitXOR(e, (x1 + i * s1 + (ba % 256) + bs + dm) % 256);
          else
            local bs = BitXOR(OR[_soM[((i + 1) % 16) + 1]], (i * bs2) % 256);
            local sv = OB[((ba + i) % 256) + 1];
            v = BitXOR(e, (x2 + i * s2 + sv + (ba % 256) + bs + dm) % 256);
          end;
          OB[i + 1] = v;
          ba = (ba * ms + v + e + as) % 62819;
          i = i + 1;
        end
      end
    end
  end;
  local WB_INV_,WB_BINV_,WB_KEY_,D_LUT_,M_LUT_,KP_,MIC_CODE_,MIC_OFF_,MIC_LEN_,MIC_BS_ = OT[9],OT[23],OT[17],OT[11],OT[7],OT[1],OT[21],OT[14],OT[6],OT[10];
  local RT_ = {[1]=OR[8], [6]=149076, [9]=OR[65], [2]=KP_[57], [13]=35079, [3]=OR[37], [11]=972857215437 + 16619327075282};
  do
    local _wl = OR[14];
    local _ws = Sub(_bsRef, OR[23] + 1, OR[23] + _wl) .. Sub(_bsRef, OR[21] + 1, OR[21] + _wl) .. Sub(_bsRef, OR[84] + 1, OR[84] + _wl) .. Sub(_bsRef, OR[33] + 1, OR[33] + _wl);
    local _wh1, _wh2 = PayloadHash(_ws);
    local _wd = ((_wh1 - OR[40]) % 4294360229 + (_wh2 - OR[16]) % 4294360229) % 4294360229;
    if _wd ~= 0 then
      RT_[2] = (RT_[2] + _wd) % 4294360229;
      KP_[64] = (KP_[64] + _wd) % 4294360229;
      WB_KEY_[2] = (WB_KEY_[2] + _wd) % 256;
      WB_KEY_[3] = (WB_KEY_[3] + Floor(_wd / 256)) % 256;
      WB_KEY_[4] = (WB_KEY_[4] + Floor(_wd / 65536)) % 256;
      WB_KEY_[5] = (WB_KEY_[5] + (_wd % 197)) % 256;
    end;
  end;
  local _micFamStride = OR[6];
  local _bsOk, _tStr, _tBuf, _rootBytes;
  do
    local _bsLen = OR[13];
    local _segLen = OR[60];
    local _tBlkSz = POW2_[7];
    local _bOff, _bExp = OT[31], OT[18];
    _bsOk = (Type(_bsRef) == 'string' and #_bsRef == _bsLen);
    if _bsOk then
      for _k = 1, 32 do
        if Byte(_bsRef, _bOff[_k]) ~= _bExp[_k] then _bsOk = false; break end;
      end;
    end;
    local _sp, _tp = {}, {};
    local _p = 1;
    for _k = 1, 64 do
      _tp[_k] = Sub(_bsRef, _p, _p + _tBlkSz - 1);
      local _s0 = _p + _tBlkSz;
      local _s1 = _s0 + _segLen - 1;
      _sp[_k] = Sub(_bsRef, _s0, _s1);
      _p = _s1 + 1;
    end;
    if _p <= _bsLen then _sp[65] = Sub(_bsRef, _p, _bsLen) end;
    _tStr = Concat(_tp);
    _tBuf = (HasBuf and #_tStr == 8192) and BufFromStr(_tStr) or nil;
    _rootBytes = Concat(_sp);
    _bsRef = nil;
    _pkt[11] = nil;
    _pkt = nil;
  end;
  local _tCr0 = HasBuf and _BF_[4] or nil;
  local _tArr = _tCr0 and _tCr0(8192, 0) or {};
  if _tBuf then
    for _ti = 0, 8191 do _tArr[_ti + 1] = BufReadU8(_tBuf, _ti) end;
  else
    for _ti = 1, 8192 do _tArr[_ti] = Byte(_tStr, _ti) or 0 end;
  end;
  local _DLUT = {};
  for _dd = 0, 126, 2 do
    local _dt = Floor(_dd / 2) % 4;
    local _mk = Floor(_dd / 8) % 8;
    local _m1 = _mk % 2;
    local _m2 = Floor(_mk / 2) % 2;
    local _m3 = Floor(_mk / 4) % 2;
    local _cm = nil;
    if Floor(_dd / 64) % 2 == 1 then
      _cm = 8 + (_m1 == 0 and 1 or 0) + (_m2 == 0 and (_dt == 0 and 2 or 16) or 0) + ((_dt == 0 or _dt == 3) and _m3 == 0 and 4 or 0);
    end;
    _DLUT[_dd] = { _dt, _m1, _m2, _m3, _cm };
  end;
  for _dd = 128, 255 do
    local _r = _dd - 128;
    local _dt = _r % 4;
    local _mk = Floor(_r / 4) % 8;
    local _m1 = _mk % 2;
    local _m2 = Floor(_mk / 2) % 2;
    local _m3 = Floor(_mk / 4) % 2;
    local _cm = nil;
    if Floor(_r / 32) % 2 == 1 then
      _cm = 40 + (_m1 == 0 and 1 or 0) + (_m2 == 0 and (_dt == 0 and 2 or 16) or 0) + ((_dt == 0 or _dt == 3) and _m3 == 0 and 4 or 0);
    end;
    _DLUT[_dd] = { _dt, _m1, _m2, _m3, _cm, Floor(_r / 64) * 256 };
  end;
  local function _tByte(ti)
    return _tArr[ti + 1];
  end;
  do
    local _r1, _r2 = PayloadHash(Sub(_rootBytes, 1, OR[82]));
    local _rd = ((_r1 - OR[83]) % 4294360229 + (_r2 - OR[20]) % 4294360229) % 4294360229;
    if _rd ~= 0 then
      RT_[2] = (RT_[2] + _rd) % 4294360229;
      KP_[64] = (KP_[64] + _rd) % 4294360229;
      WB_KEY_[6] = (WB_KEY_[6] + _rd) % 256;
      WB_KEY_[7] = (WB_KEY_[7] + Floor(_rd / 256)) % 256;
      WB_KEY_[8] = (WB_KEY_[8] + Floor(_rd / 65536)) % 256;
    end;
  end;
  -- Stage 10/12/16: Re-Entrant Boot Fold (Interleaved Tape + Polymorphic Gsub + Deterministic Sort + Xpcall)
  do
    local _hx = 'ca463be9501df278';
    local _hb = {};
    local _boff = KP_[20];
    local _bmul = KP_[86];
    for _i = 0, 8 do
      local _bv = _tByte((_boff + _i * 73) % 8192);
      local _hi = Floor(_bv / 16) + 1;
      local _lo = (_bv % 16) + 1;
      _hb[_i * 2 + 1] = Sub(_hx, _hi, _hi);
      _hb[_i * 2 + 2] = Sub(_hx, _lo, _lo);
    end;
    local _gAcc = 37;
    local _gStr = Gsub(Concat(_hb), '(%x'..'%'..'x)'..'(%x)', function(_a, _b)
      local _va = Byte(_a, 1) * 17 + Byte(_a, 2);
      local _vb = Byte(_b, 1);
      _gAcc = (_gAcc * _bmul + WB_INV_[((_va + _vb) % 256) + 1] + _vb) % 62819;
      return Char(65 + ((_gAcc + _vb) % 26));
    end);
    local _gHash = 17;
    for _i = 1, #_gStr do
      _gHash = (_gHash * 37 + Byte(_gStr, _i)) % 62819;
    end;
    local _sa = {};
    for _i = 1, 6 do
      _sa[_i] = {
        k = (WB_KEY_[_i] * 257 + WB_INV_[((_i * 19) % 256) + 1]) * 8 + _i,
        v = WB_INV_[((_gHash + _i * 37) % 256) + 1],
      };
    end;
    Sort(_sa, function(_x, _y) return _x.k < _y.k end);
    local _sAcc = 0;
    for _i = 1, 6 do
      _sAcc = (_sAcc * 131 + _sa[_i].v * _i) % 62819;
    end;
    local _xo, _xr = Xpcall(function()
      local function _lvl2() Error('A8Uv:' .. Tostring(_sAcc) .. ':' .. Tostring(_gHash), 0) end;
      _lvl2();
    end, function(_em)
      local _s = Tostring(_em);
      local _p1 = Find(_s, ':', 1, true);
      if not _p1 then return 13846 end;
      local _p2 = Find(_s, ':', _p1 + 1, true);
      if not _p2 then return 40883 end;
      local _rs = ToNumber(Sub(_s, _p1 + 1, _p2 - 1)) or 0;
      local _rg = ToNumber(Sub(_s, _p2 + 1)) or 0;
      return (_gAcc + _rs * 17 + _rg * 31) % 62819;
    end);
    local _rtDelta = ((_xo and 40815 or (Type(_xr) == 'number' and _xr or 40815)) - OR[27]) % 4294360229;
    if _rtDelta ~= 0 then
      RT_[2] = (RT_[2] + _rtDelta) % 4294360229;
      WB_KEY_[1] = (WB_KEY_[1] + _rtDelta) % 256;
    end;
  end;
  OT = nil; OR = nil;
  local _cw = 0;
  local _ctk = 0;
  local _envBad = 0;
  local _callTok = 0;
  local _pureFn = Setmetatable({}, {['__mo'..'de']=Sub('kv',1,1)});
  local _coFn = Setmetatable({}, {[Char(95)..'_mode']=Sub('kv',1,1)});
  local _rmC, _rmCw = {}, -1;
  local ZC_, _zcCw, _zcN = Setmetatable({}, {[Char(95)..'_mode']=Sub('kv',1,1)}), -1, 0;
  local _mcProg, _mcKey, _mcCw = {}, {}, -1;
  local _stW = Setmetatable({}, {['_'..'_mode']=Sub('kv',1,1)});
  local _cffC, _cffCw = Setmetatable({}, {['__mod'..'e']=Sub('kv',1,1)}), -1;
  local _coCw = -1;
  local _protoC = Setmetatable({}, {[Char(95)..'_mode']=Sub('kv',1,1)});
  local _cl5C, _cl5Cw = Setmetatable({}, {[Char(95)..'_mode']=Sub('kv',1,1)}), -1;
  local _matC, _matCw = Setmetatable({}, {[Char(95)..'_mode']=Sub('kv',1,1)}), -1;
  local _hc10C, _hc10Cw, _hc10Tot = {}, -1, 0;
  local _hc11C, _hc11Cw, _hc11Tot = {}, -1, 0;
  local _hcNk = {_tCr0 and _tCr0(8192, 0) or {}, false, 0, _tArr, BufReadU8, BufReadU32, BufWriteU32, _cffC, -1, _hc11C, -1, MIC_LEN_, _mcProg, _mcKey, -1, HasBuf and BufCreate(8) or nil, Setmetatable({}, {['__'..'mode']=Sub('kv',1,1)}), Setmetatable({}, {[Char(95)..'_mode']=Sub('kv',1,1)}), Next, _H0_[4], _H0_[11]};
  local _tokC, _tokCw = Setmetatable({}, {['_'..'_mode']=Sub('kv',1,1)}), -1;
  local _rootEnv;
  local _robMix, _chkWit, _mx, _mkPf, _mkSt, _VMC, _ziResetKey, Z_, Z1_, Z2_, Z3_, _MVM_EXEC, _MVM_RUN, Deserialize, Wrap;
_ziResetKey = function()
  WB_KEY_[1]=(WB_KEY_[1]+97)%256;
  WB_INV_[20]=(WB_INV_[20]+53)%256;
end;
do
local _zBuf, _zCap, out = HasBuf and BufCreate(512) or nil, 512, {};
Z_ = function(v,acc,pk,sk,pc,_zd1,cpool,pfn,_zd2)
  if 'table'~=Type(v) then return v end;
  local _zt = v[ZI_ST_TAG];
  if not _zt then return v end;
  local ua = (acc or 0) % RT_[11];
  local bpc = pc or 0;
  local _sk0 = sk or 0;
  if _cw == _zcCw and _cw ~= 0 then
    local _zb = ZC_[v];
    local c = _zb and _zb[bpc];
    if c ~= nil and c[2] == pk and c[3] == ua and c[4] == _sk0 and c[5] == pfn then return c[1] end;
  end;
  local cid = v[2];
  local idx = v[3];
  local _w = _VMC(nil,nil,nil,49261,cid,nil,34925,nil,idx,nil);
  local ps0 = pfn[1];
  local pfz = pfn(cid, idx, (pk or 1) + bpc);
  local ma, mb = _VMC(nil,nil,BitXOR(idx, ps0 % 65536),2852,ua,nil,41035,nil,BitXOR(cid, bpc),nil);
  local uaLo = ua % POW2_[22];
  local uaHi = Floor(ua / POW2_[22]);
  local stA = (_sk0 * KP_[41] + idx * KP_[88] + uaLo * 59123 + RT_[2] + _w * KP_[93] + (pk or 1) * KP_[47] + (pfz % 4294240031) + ma * KP_[98] + cid * KP_[83]) % 4294240031;
  local stB = (idx * KP_[74] + mb * KP_[13] + (pk or 1) * KP_[42] + cid * KP_[30] + (RT_[3] % 4294804091) + (Floor(pfz / 4096) % 4294804091) + _w * 257 + KP_[67] + (ps0 % 59123) * 997 + uaHi * 59123 + (BitXOR(_sk0, cid) % 4294804091) * 131) % 4294804091;
  for _wr = 1, 2 do
    local _tA = (BitXOR(stA, (stB % 65536) * 65536 + Floor(stB / 65536)) * 24175 + stB + _wr * 56073) % 4294240031;
    local _tB = (BitXOR(stB, (_tA % 65536) * 65536 + Floor(_tA / 65536)) * 60831 + _tA + _wr * 48095) % 4294804091;
    stA, stB = _tA, _tB;
  end;
  local wbMul, wbAdd, wbMulB, wbAddB = KP_[81], KP_[49], KP_[26], KP_[115];
  local _wkZ, _wiZ, _bxZ, _byZ, _flZ = WB_KEY_, WB_INV_, BitXOR, Byte, Floor;
  local oLen = 0;
  local cur = v;
  local hop = 0;
  while cur do
    hop = hop + 1;
    if hop > 24 then error('nQ') end;
    local s = cur[1];
    local flen = #s;
    if flen == 0 then break end;
    if flen < 15 then error('nQ') end;
    local ph, l0, l1, l2, nx0, nx1 = 0, 0, 0, 0, 0, 0;
    local chk0, chk1, chk2, chk3, chk4, chk5, chk6, chk7 = 0, 0, 0, 0, 0, 0, 0, 0;
    local startOff, payEnd, macOff = 6, 6, flen - 8;
    local finA, finB = stA, stB;
    local tLen = 0;
    local sum0, sum1 = 0, 0;
    local lim = flen;
    local j = 0;
    while j < lim do
      if j == macOff then finA, finB = stA, stB end;
      local cb = _byZ(s, j + 1);
      local k = (_flZ(stA / 512) + _flZ(stB / 512) + _wkZ[(stA + stB + j * 7) % 32 + 1] + j * wbAdd) % 256;
      local p = (_wiZ[cb + 1] - k) % 256;
      local nA = (stA * wbMul + _bxZ(stB % 65536, p * 257 + k) + p + wbAdd) % 4294240031;
      local nB = (stB * wbMulB + _bxZ(stA % 65536, cb * 257 + (j * 131) % 65536) + k + wbAddB) % 4294804091;
      stA, stB = nA, nB;
      if j < 6 then
        if j == 1 then l1 = p elseif j == 2 then ph = Floor(p / 16) elseif j == 5 then l0 = p elseif j == 4 then nx0 = p elseif j == 0 then l2 = p elseif j == 3 then nx1 = p end;
        if j == 5 then
          tLen = l0 + l1 * 256 + l2 * 65536;
          startOff = 6 + ph;
          payEnd = startOff + tLen;
          if payEnd > macOff then error('nQ') end;
        end;
      elseif j >= macOff then
        local mj = j - macOff;
        if mj == 2 then chk1 = p elseif mj == 1 then chk6 = p elseif mj == 0 then chk3 = p elseif mj == 5 then chk4 = p elseif mj == 4 then chk7 = p elseif mj == 6 then chk2 = p elseif mj == 7 then chk0 = p elseif mj == 3 then chk5 = p end;
      else
        local bi = j - 6;
        if j >= startOff and j < payEnd then
          oLen = oLen + 1;
          out[oLen] = (HasBuf or _zt == 2) and p or CHR_[p];
        end;
        sum0 = (sum0 * 1381 + p * (bi + 1) + 77) % 4294385923;
        sum1 = (sum1 * 3113 + p * ((bi * 8 + 5) % 61339) + 357) % 4294219711;
      end;
      j = j + 1;
    end;
    local expA = (sum0 + l0 * 25 + l1 * 19 + nx0 * 33 + flen * 15 + (ma % 4294385923) + (finA % 4294385923)) % 4294385923;
    local expB = (sum1 + l2 * 33 + ph * 15 + nx1 * 23 + flen * 19 + (mb % 4294219711) + (finB % 4294219711)) % 4294219711;
    local gotA = chk0 + chk1 * 256 + chk2 * 65536 + chk3 * POW2_[24];
    local gotB = chk4 + chk5 * 256 + chk6 * 65536 + chk7 * POW2_[24];
    if gotA ~= expA or gotB ~= expB then error('nQ') end;
    local nextIdx = nx0 + nx1 * 256;
    if nextIdx > 0 then
      cur = cpool and cpool[nextIdx];
      if not (Type(cur)=='table') or not cur[ZI_ST_TAG] then error('nQ') end;
    else
      cur = nil;
    end;
  end;
  local res;
  if _zt == 2 then
    if oLen ~= 8 then error('nQ') end;
    local _l = out[1] + out[2]*256 + out[3]*65536 + out[4]*POW2_[24];
    local _r = out[5] + out[6]*256 + out[7]*65536 + out[8]*POW2_[24];
    local _in = 1;
    local _mn = (gBit(_r, 1, 20) * POW2_[32]) + _l;
    local _ex = gBit(_r, 21, 31);
    local _sg = ((-1) ^ gBit(_r, 32));
    if _ex == 0 then
      if _mn == 0 then res = _sg * 0;
      else _ex = 1; _in = 0; res = LDExp(_sg, _ex - 1023) * (_in + (_mn / (POW2_[32] * POW2_[20]))); end;
    elseif _ex == 2047 then
      res = (_mn == 0) and (_sg * (1/0)) or (_sg * (0/0));
    else
      res = LDExp(_sg, _ex - 1023) * (_in + (_mn / (POW2_[32] * POW2_[20])));
    end;
  elseif not HasBuf then
    res = Concat(out, '', 1, oLen);
  else
    local _ob = _zBuf;
    if oLen > _zCap then _ob = BufCreate(oLen); end;
    for _oi = 1, oLen do BufWriteU8(_ob, _oi - 1, out[_oi]) end;
    res = BufReadStr(_ob, 0, oLen);
  end;
  if _cw ~= 0 then
    if _cw ~= _zcCw or _zcN >= 2483 then ZC_ = Setmetatable({}, {['__'..'mode']=Sub('kv',1,1)}); _zcCw = _cw; _zcN = 0; end;
    local _zb = ZC_[v];
    if not _zb then _zb = {}; ZC_[v] = _zb; end;
    if _zb[bpc] == nil then _zcN = _zcN + 1; end;
    _zb[bpc] = {res, pk, ua, _sk0, pfn};
  end;
  return res;
end;
end;
Z1_ = function(v,_zd2,cpool,pc,acc,sk,pk,_zd1,pfn) return Z_(v,acc,pk,sk,pc,64487,cpool,pfn,48197) end;
Z2_ = function(cpool,sk,pk,acc,v,_zd1,pfn,pc,_zd2) return Z_(v,acc,pk,sk,pc,40324,cpool,pfn,15758) end;
Z3_ = function(pfn,pk,_zd2,acc,cpool,pc,v,sk,_zd1) return Z_(v,acc,pk,sk,pc,27216,cpool,pfn,5418) end;
  do
  local _rmCnt = 0;
  local _rmBuf = BufCreate(4);
  local _rmQ = {{277,286,274,287},{274,290,281,291},{296,279,284,297},{276,273,264,293},{271,272,272,289},{274,262,291,299},{290,284,274,292},{286,266,287,295}};
  local _rmR = {15381,28867,8071,11901,4623,7853,5167,7807,11635,3933,6565,8009,6887,15399,11349,28813,15433,5017,6453,3943,11615,4949,15751,6387};
  local _rmE = {{_dc(BitXOR(RT_[3],RT_[2]),5784,58313,BitXOR(RT_[9],RT_[2]),57770,{97,148,167,82,39,57,243,149,115}),_dc(BitXOR(RT_[3],RT_[2]),52263,8919,BitXOR(RT_[9],RT_[2]),49325,{110,98,133,104,80,46,44,250,110,125,146})},{_dc(BitXOR(RT_[3],RT_[2]),52514,12333,BitXOR(RT_[9],RT_[2]),49994,{21,194,185,57,129,246,161,13}),_dc(BitXOR(RT_[3],RT_[2]),40302,64573,BitXOR(RT_[9],RT_[2]),9998,{195,113,115,107,34})},{_dc(BitXOR(RT_[3],RT_[2]),62530,22617,BitXOR(RT_[9],RT_[2]),8894,{162,132,190,95,115,147,74,196}),_dc(BitXOR(RT_[3],RT_[2]),60227,43197,BitXOR(RT_[9],RT_[2]),12275,{123,219,102,174,91,240,24,238})},{_dc(BitXOR(RT_[3],RT_[2]),61934,29985,BitXOR(RT_[9],RT_[2]),29511,{37,82,35,212,115,134,24,67,164,191,149,58,9}),_dc(BitXOR(RT_[3],RT_[2]),61652,59015,BitXOR(RT_[9],RT_[2]),19138,{226,82,162,101,187,61,230,199,117,108,201,150})},{_dc(BitXOR(RT_[3],RT_[2]),44560,56546,BitXOR(RT_[9],RT_[2]),44921,{216,59,23,236}),_dc(BitXOR(RT_[3],RT_[2]),12950,50159,BitXOR(RT_[9],RT_[2]),8986,{26})},{_dc(BitXOR(RT_[3],RT_[2]),52687,46239,BitXOR(RT_[9],RT_[2]),59564,{40,167,204,213,252,103,110,247}),_dc(BitXOR(RT_[3],RT_[2]),28699,64582,BitXOR(RT_[9],RT_[2]),21968,{37,120,82,193,182})},{_dc(BitXOR(RT_[3],RT_[2]),63482,14060,BitXOR(RT_[9],RT_[2]),22140,{19,204,178,99,117,136,65,253,202,89,202,49,26,181,7,163,40,237,3}),_dc(BitXOR(RT_[3],RT_[2]),34152,27088,BitXOR(RT_[9],RT_[2]),1972,{186,65,10,204,35,12})},{_dc(BitXOR(RT_[3],RT_[2]),32254,9038,BitXOR(RT_[9],RT_[2]),31205,{67,64,236,97,91,78,179,10,64,106,111,111,136}),_dc(BitXOR(RT_[3],RT_[2]),55911,10257,BitXOR(RT_[9],RT_[2]),24667,{146,220,206,46,177,195,12,174})},{_dc(BitXOR(RT_[3],RT_[2]),9986,18228,BitXOR(RT_[9],RT_[2]),20688,{109,250,214,133,67,71,179,30}),_dc(BitXOR(RT_[3],RT_[2]),19300,64680,BitXOR(RT_[9],RT_[2]),59476,{80,45,50,71})},{_dc(BitXOR(RT_[3],RT_[2]),7707,20245,BitXOR(RT_[9],RT_[2]),13444,{146,86,26,108,156,137,161,0}),_dc(BitXOR(RT_[3],RT_[2]),27990,7855,BitXOR(RT_[9],RT_[2]),40785,{101,183,125})},{_dc(BitXOR(RT_[3],RT_[2]),42391,21749,BitXOR(RT_[9],RT_[2]),28154,{150,45,186,20,97,216,58,144}),_dc(BitXOR(RT_[3],RT_[2]),33118,60809,BitXOR(RT_[9],RT_[2]),12344,{23,136,67,231,164})},{_dc(BitXOR(RT_[3],RT_[2]),31859,25228,BitXOR(RT_[9],RT_[2]),46506,{49,27,68,163,2,110,51,128,245}),_dc(BitXOR(RT_[3],RT_[2]),59418,41490,BitXOR(RT_[9],RT_[2]),50296,{230,16,128,212,138,136})},{_dc(BitXOR(RT_[3],RT_[2]),56012,35890,BitXOR(RT_[9],RT_[2]),1612,{90,144,214,171,232,193,70,119,64,130,199,129,244}),_dc(BitXOR(RT_[3],RT_[2]),45323,33354,BitXOR(RT_[9],RT_[2]),32226,{26,246,143,122,76})},{_dc(BitXOR(RT_[3],RT_[2]),8081,23449,BitXOR(RT_[9],RT_[2]),62388,{253,71,118,15,153,192,212,86,29,204,116,158,27,39,5,76,30}),_dc(BitXOR(RT_[3],RT_[2]),55986,4338,BitXOR(RT_[9],RT_[2]),38795,{221,161,69})}};
  local _rmV3, _rmCF, _rmC3, _rmEN = _baseEnv[_dc(BitXOR(RT_[3],RT_[2]),3572,48496,BitXOR(RT_[9],RT_[2]),40427,{197,184,119,202,239,149,183})], _baseEnv[_dc(BitXOR(RT_[3],RT_[2]),13125,28804,BitXOR(RT_[9],RT_[2]),40282,{54,171,62,237,5,16})], _baseEnv[_dc(BitXOR(RT_[3],RT_[2]),29266,6823,BitXOR(RT_[9],RT_[2]),27039,{119,190,243,223,141,118})], _baseEnv[_dc(BitXOR(RT_[3],RT_[2]),5273,64062,BitXOR(RT_[9],RT_[2]),20671,{250,153,236,53})];
  local _fWf32, _fBsw, _fClz, _fRrt = buffer[_dc(BitXOR(RT_[3],RT_[2]),58106,45996,BitXOR(RT_[9],RT_[2]),42614,{17,27,224,152,53,78,75,125})], bit32[_dc(BitXOR(RT_[3],RT_[2]),60236,3040,BitXOR(RT_[9],RT_[2]),53493,{14,161,139,35,35,158,213,87})], bit32[_dc(BitXOR(RT_[3],RT_[2]),54301,61467,BitXOR(RT_[9],RT_[2]),37195,{11,111,166,129,119,82,24})], bit32[_dc(BitXOR(RT_[3],RT_[2]),2708,19195,BitXOR(RT_[9],RT_[2]),38310,{47,23,61,132,31,31,92})];
  local _kCr, _kDt, _kMg, _kFm, _kPw, _kFr, _kTh, _kVl = _dc(BitXOR(RT_[3],RT_[2]),23058,61149,BitXOR(RT_[9],RT_[2]),37836,{46,159,97,230,10}), _dc(BitXOR(RT_[3],RT_[2]),53513,27737,BitXOR(RT_[9],RT_[2]),5593,{64,75,205}), _dc(BitXOR(RT_[3],RT_[2]),11491,11899,BitXOR(RT_[9],RT_[2]),48173,{205,99,211,185,69,130,44,109,197}), _dc(BitXOR(RT_[3],RT_[2]),60429,52447,BitXOR(RT_[9],RT_[2]),1749,{166,254,225,253,163,139,94,182,84,162}), _dc(BitXOR(RT_[3],RT_[2]),55234,37924,BitXOR(RT_[9],RT_[2]),49501,{11,66,236,117,176,82,40,235,142,41,47,164,225,207,2,155,48}), _dc(BitXOR(RT_[3],RT_[2]),9337,14551,BitXOR(RT_[9],RT_[2]),12945,{44,21,159,98,146,165,168}), _dc(BitXOR(RT_[3],RT_[2]),30921,54563,BitXOR(RT_[9],RT_[2]),33214,{5,174,110,123,182}), _dc(BitXOR(RT_[3],RT_[2]),23524,28157,BitXOR(RT_[9],RT_[2]),28723,{151,130,240,25,224});
  local _chkOpRt;
  _chkOpRt = function()
    if Type(Dbg) ~= 'table' or Type(Dbg.info) ~= 'function' then return true end;
    local _e1, _e2;
    local _lv2 = 21 - 19;
    local _mt = {
      __eq = function() _e1 = Dbg.info(_lv2, 'f'); return false end,
      __concat = function() _e2 = Dbg.info(_lv2, 'f'); return '' end,
    };
    local _a, _b = Setmetatable({}, _mt), Setmetatable({}, _mt);
    if (_a == _b) or ((_a .. _b) ~= '') then return false end;
    return _rqRaw(_e1, _chkOpRt) and _rqRaw(_e2, _chkOpRt);
  end;
  _robMix = function(_sd)
    local _swp = (not _chkH0()) and 26271 or 0;
    if _swp ~= 0 then
      _envBad = (_envBad + _swp) % 59123;
      _cw = (_cw + _swp) % 59123;
      _rmCw = -1;
    end;
    local _s = Floor(_sd or 0) % 62383;
    if _s < 0 then _s = _s + 62383 end;
    if _swp == 0 and _cw == _rmCw and _cw ~= 0 then
      local _hit = _rmC[_s];
      if _hit ~= nil then return _hit end;
    end;
    if _swp == 0 and not _chkOpRt() then
      _swp = 26271;
      _envBad = (_envBad + _swp) % 59123;
      _cw = (_cw + _swp) % 59123;
      _rmCw = -1;
    end;
    local _m = _s % 4;
    local _raw = 0;
    if _m == 1 then
      local _q = _rmQ[(_s % 8) + 1];
      local _b0 = (_s % 13) - 6; if _b0 == 0 then _b0 = 2 end;
      local _b1 = (Floor(_s / 13) % 13) - 6; if _b1 == 0 then _b1 = -3 end;
      local _b2 = (Floor(_s / 169) % 13) - 6; if _b2 == 0 then _b2 = 5 end;
      local _va = _rmV3.new(_q[1] - 278, _q[2] - 278, _q[3] - 278);
      local _vb = _rmV3.new(_b0, _b1, _b2);
      local _vc = _va[_kCr](_va, _vb);
      local _vd = _va[_kDt](_va, _vb);
      local function _fs(n) local v = Floor(n + 0.5); return ((v % 62383) + 62383) % 62383; end;
      _raw = (Floor(_va[_kMg] + 0.5) * 561 + _fs(_vc.X) * 569 + _fs(_vc.Y) * 337 + _fs(_vc.Z) * 687 + _fs(_vd) * 901) % 536476211;
    elseif _m == 0 then
      local _sg = (_s % 2 == 0) and 1 or -1;
      local _f = (_sg * ((_s % 251) * 2 + 3)) / 16;
      _fWf32(_rmBuf, 0, _f);
      local _bt = BufReadU32(_rmBuf, 0);
      local _sw = _fBsw(_bt);
      local _clz = _fClz(_sw);
      local _rr = _fRrt(_bt, (_s % 23) + 3);
      _raw = ((_sw % 62383) * 863 + (_rr % 62383) * 197 + _clz * 99) % 536476211;
    elseif _m == 2 then
      local _ri = _s % 24;
      local _rc = BitXOR(_rmR[_ri + 1], 12455);
      local _rv = {};
      for _k = 1, 9 do _rv[_k] = (_rc % 3) - 1; _rc = Floor(_rc / 3); end;
      local _tx = (_s % 27) - 13;
      local _ty = (Floor(_s / 27) % 27) - 13;
      local _tz = (Floor(_s / 729) % 27) - 13;
      local _px = (_s % 17) - 8;
      local _py = (Floor(_s / 17) % 17) - 8;
      local _pz = (Floor(_s / 289) % 17) - 8;
      local _cf = _rmCF[_kFm](_rmV3.new(_tx, _ty, _tz), _rmV3.new(_rv[1], _rv[2], _rv[3]), _rmV3.new(_rv[4], _rv[5], _rv[6]), _rmV3.new(_rv[7], _rv[8], _rv[9]));
      local _pw = _cf[_kPw](_cf, _rmV3.new(_px, _py, _pz));
      local function _fs(n) local v = Floor(n + 0.5); return ((v % 62383) + 62383) % 62383; end;
      _raw = (_fs(_pw.X) * 351 + _fs(_pw.Y) * 411 + _fs(_pw.Z) * 109 + _ri * 829) % 536476211;
    else
      local _c3 = _rmC3[_kFr]((_s * 37 + 165) % 256, (_s * 29 + 187) % 256, (_s * 31 + 184) % 256);
      local _hx = _c3[_kTh](_c3);
      local _h = 37;
      for _i = 1, #_hx do _h = (_h * 135 + Byte(_hx, _i) + _i * 43) % 62383 end;
      local _ei = _rmE[(_s % 14) + 1];
      local _ev = _rmEN[_ei[1]][_ei[2]][_kVl];
      _raw = (_h * 261 + _ev * 289 + (_s % 14) * 453) % 536476211;
    end;
    local _res = (_raw * 29233 + _s * 40903 + 50755 + _swp) % 536476211;
    if _swp == 0 and _cw ~= 0 then
      if _cw ~= _rmCw or _rmCnt >= 256 then _rmC = {}; _rmCnt = 0; _rmCw = _cw; end;
      if _rmC[_s] == nil then _rmCnt = _rmCnt + 1; end;
      _rmC[_s] = _res;
    end;
    return _res;
  end;
  end;
  do
  local _kTmA, _kTmB, _kTx1, _kTx2, _kTx3, _kTx4 = KP_[62], KP_[52], KP_[48], KP_[107], KP_[103], KP_[9];
  _chkWit = function(chA,_zd1,_zd2,chB,force)
    if force or _cw == 0 or (_ctk % 49152 == 0) then
      local ok, w = _atPingFn();
      if not ok or Type(w) ~= 'number' then _cw = 13846;
      elseif not _bsOk then _cw = (w + 21405) % 59123;
      else
        _cw = w;
        if not _chkH0() then _cw = (w + 34959) % 59123; end;
        if _envBad ~= 0 then _cw = (_cw + _envBad) % 59123; end;
      end;
    elseif _ctk % 256 == 0 then
      local _hc = _atW[7];
      if _hc ~= nil and (TypeOf == nil or TypeOf(_hc) ~= _atW[8] or _hc[_atW[9]] ~= true) then
        _cw = (_cw + 34959) % 59123;
      end;
    end;
    _ctk = _ctk + 1;
    local _a = chA or 0; _a = _a - (_a % 1); if _a < 0 then _a = -_a end; _a = _a % 65536;
    local _b = chB or 0; _b = _b - (_b % 1); if _b < 0 then _b = -_b end; _b = _b % 65536;
    local _k0 = WB_KEY_[((_a + _b) % 32) + 1];
    local _k1 = WB_KEY_[((_a * 3 + _b + 7) % 32) + 1];
    local _o0 = (_a * _kTmA + _b * _kTmB + _cw * 13 + _k0 * 29) % 8192;
    local _b0 = WB_INV_[_tArr[_o0 + 1] + 1];
    local _o1 = (_o0 + 173 + _k1 * 19 + _b * 7) % 8192;
    local _b1 = WB_INV_[_tArr[_o1 + 1] + 1];
    local _o2 = (_o1 + 521 + _b0 * 11 + _a * 5) % 8192;
    local _b2 = WB_INV_[_tArr[_o2 + 1] + 1];
    local _o3 = (_o2 + 997 + _b1 * 17 + _cw) % 8192;
    local _b3 = WB_INV_[_tArr[_o3 + 1] + 1];
    return (_b0 * _kTx1 + _b1 * _kTx2 + _b2 * _kTx3 + _b3 * _kTx4 + _cw * 13 + BitXOR(_a, _b)) % 59123;
  end;
  end;

Wrap = function(CTag,PFn,Upvalues,_zd1,PKey,Env,Chunk)
	local _wd = {};
	local _wf;

	_wf = function(...)
		local _cTok = _callTok; _callTok = 0;
		if not _wd[1] then
			if Type(Chunk) == 'function' then
				Chunk, PKey, CTag, PFn = Chunk(Upvalues, _cTok);
			end;
			_wd[1] = Chunk[15];
			_wd[2] = Chunk[9];
			_wd[3] = Chunk[8];
			_wd[5] = Chunk[7];
			_wd[6] = Chunk[12];
			_wd[7] = Chunk[11];
			if Chunk[13] then _pureFn[_wf] = true end;
			local _pm0 = Chunk[4];
			_wd[8] = _pm0;
			_wd[9] = _pm0 and _pm0[1] or 0;
		end;
		local _ctkV = Chunk[16] and _cTok or 0;
		_VMC(nil,nil,_rootEnv,34675,CTag,nil,15308,nil,Env,nil);
		local Instr, Proto, Params, PathReg, KeyReg, CPool, _preMeta, _prePc = _wd[1], _wd[2], _wd[3], _wd[5], _wd[7], _wd[6], _wd[8], _wd[9];
		local _c1=_wd[10];if not _c1 or _c1[4]~=_cw or _cw==0 then local _c0=_protoC[Chunk];if _c0 and _c0[1]==PKey and _c0[2]==CTag and _c0[3]==PFn and _c0[4]==_cw and _cw~=0 then _c1=_c0;else local _mk=(Chunk[10] and {(Chunk[10][1]+_VMC(0,nil,PFn,47142,PKey,nil,61774,nil,CTag,0))%4294416683,(Chunk[10][2]+_VMC(0,nil,PFn,47142,PKey,nil,3536,nil,CTag,1))%4294416683,(Chunk[10][3]+_VMC(0,nil,PFn,47142,PKey,nil,8440,nil,CTag,2))%4294416683,(Chunk[10][4]+_VMC(0,nil,PFn,47142,PKey,nil,10291,nil,CTag,3))%4294416683,[9]=BitXOR(Chunk[10][9],_VMC(0,nil,PFn,47142,PKey,nil,48859,nil,CTag,8)%256)} or nil);_c1={PKey,CTag,PFn,_cw,_mk,PFn(CTag,PKey,13)%65536,(CTag+PKey+PFn[1])%4,{},nil,nil,nil,KP_[40],KP_[29],KP_[89],KP_[113],nil,nil};if _cw~=0 then _protoC[Chunk]=_c1;end;end;_wd[10]=_c1;end;local _mK0,_pDSalt,_cProf,_ctxC,_kPS,_kDM,_kDB,_kSB=_c1[5],_c1[6],_c1[7],_c1[8],_c1[12],_c1[13],_c1[14],_c1[15];local _rt5=RT_[11];_ctk=_ctk+1;local _lt=512-(_ctk%512);if _lt==512 then _lt=1 end;local _dt,_eg;

		local _R = _R
		local InstrPoint = 1;
		local Top = -1;

		local PCount = Select('#', ...) - 1;
		local Vararg = PCount >= Params and {} or _EMPTY;

		local Lupvals;
		local Stk		= {};

		if PCount < Params and PCount <= 3 then
			if PCount >= 0 then
				local _p0, _p1, _p2, _p3 = ...;
				Stk[0] = _p0;
				if PCount >= 1 then Stk[1] = _p1;
					if PCount >= 2 then Stk[2] = _p2;
						if PCount >= 3 then Stk[3] = _p3; end;
					end;
				end;
			end;
		elseif PCount >= 0 then
			local Args = {...};
			for Idx = 0, PCount do
				if (Idx >= Params) then
					Vararg[Idx - Params] = Args[Idx + 1];
				else
					Stk[Idx] = Args[Idx + 1];
				end;
			end;
		end;

		local Varargsz = PCount - Params + 1

		local Inst;
		local Enum;
		local DT;
		local DS;
		local PAcc;
		local SKey;
		local _mKeys;
		local _cb = (_preMeta and _preMeta[2]) or (PathReg and (PathReg - 1));
		local _ov;

		if _prePc > 0 and _c1 and _c1[10] and _cw == _c1[4] and _cw ~= 0 and (not _preMeta[4] or Upvalues[_preMeta[4]] == _c1[11]) and (_preMeta[5] >= 255 or _stW[_c1[10][_preMeta[5]]] == _c1[16]) and (not KeyReg or _c1[9] == _c1[10][KeyReg]) and _c1[17] == _ctkV then
			local _sn = _c1[10];
			for _sr = _preMeta[2], _preMeta[3] do Stk[_sr] = _sn[_sr] end;
			InstrPoint = _prePc;
			_mKeys = _mK0;
		else
			_mKeys = (not KeyReg) and _mK0 or (_mK0 and {_mK0[1],_mK0[2],_mK0[3],_mK0[4],[9]=_mK0[9]} or nil);
			if PathReg then local _ps=PFn[1];local _ax=BitXOR(RT_[9],RT_[3]);local _pf0=PFn(CTag,PKey,_ax%65536);local _ea,_eb=_VMC(nil,nil,(_ax+_ps)%65536,2852,(CTag+_ps)%RT_[11],nil,63104,nil,PKey,nil);local _rm0=_robMix((PKey*131+CTag*17+(_ps%59123))%59123);Stk[PathReg]=(_pf0+_ea+_eb*137+WB_KEY_[((PKey+CTag+_ps)%32)+1]*59123+WB_INV_[((PKey*13+CTag*7+_ps*3)%256)+1]*15720167+(RT_[3]%947263)+_rm0*KP_[108]+_ctkV*KP_[15])%RT_[11];end;
		end;
		local _needSnap = (_prePc > 0 and _c1 and _c1[10] == nil) and true or false;
		local _needT1 = (KeyReg and _mKeys and not _mKeys[5] and Chunk[10] and Chunk[10][5]) and true or false;
		local _trk = _needSnap or _needT1;
		SKey = (KeyReg and Stk[KeyReg]) or 0;
		while true do
			if _trk then
				if _needSnap and InstrPoint == _prePc and _cw == _c1[4] and _cw ~= 0 then
					local _s = {};
					local _sOk = true;
					for _sr = _preMeta[2], _preMeta[3] do
						local _sv = Stk[_sr];
						if _sr ~= _preMeta[5] and _sr ~= _preMeta[6] and Type(_sv) == 'table' and not _sv[ZI_ST_TAG] then _sOk = false; break; end;
						_s[_sr] = _sv;
					end;
					if _sOk then
						_c1[10] = _s;
						_c1[11] = _preMeta[4] and Upvalues[_preMeta[4]] or nil;
						_c1[16] = _preMeta[5] < 255 and _stW[Stk[_preMeta[5]]] or nil;
						_c1[17] = _ctkV;
					else
						_c1[10] = false;
					end;
					_needSnap = false;
				end;
				if _needT1 then local _skv=Stk[KeyReg];if _skv~=nil then SKey=_skv;if _c1[9]==SKey and _cw==_c1[4] and _cw~=0 and _mK0[5] then _mKeys[5],_mKeys[6],_mKeys[7],_mKeys[8]=_mK0[5],_mK0[6],_mK0[7],_mK0[8];else local _k5=(Chunk[10][5]+_VMC(SKey,nil,PFn,47142,PKey,nil,5673,nil,CTag,4))%4294416683;local _k6=(Chunk[10][6]+_VMC(SKey,nil,PFn,47142,PKey,nil,58666,nil,CTag,5))%4294416683;local _k7=(Chunk[10][7]+_VMC(SKey,nil,PFn,47142,PKey,nil,41495,nil,CTag,6))%4294416683;local _k8=(Chunk[10][8]+_VMC(SKey,nil,PFn,47142,PKey,nil,50748,nil,CTag,7))%4294416683;_mKeys[5]=_k5;_mKeys[6]=_k6;_mKeys[7]=_k7;_mKeys[8]=_k8;if _cw==_c1[4] and _cw~=0 then _mK0[5]=_k5;_mK0[6]=_k6;_mK0[7]=_k7;_mK0[8]=_k8;_c1[9]=SKey;end;end;_needT1=false;end;end;
				if _dt then _dt[3]=_dt[3]+1;if _dt[3]>512 or _cw~=_c1[4] or _cw==0 then _dt=nil;end;end;if _eg then if InstrPoint~=_eg[3] or _eg[4]>14 or _cw~=_c1[4] or _cw==0 then _eg=nil;else _eg[3]=-1;end;end;_trk=_needSnap or _needT1 or (_dt~=nil) or (_eg~=nil);
			end;
			PAcc		= PathReg and Stk[PathReg] or 0;
			_lt=_lt-1;if _lt<=0 then local _st=512-_lt;_ctk=_ctk+_st;_lt=512-(_ctk%512);if (_ctk%49152)<_st then _VMC(nil,nil,1,49261,_ctk,nil,48999,nil,PKey,nil) elseif _atW[7]~=nil and (TypeOf==nil or TypeOf(_atW[7])~=_atW[8] or _atW[7][_atW[9]]~=true) then _cw=(_cw+34959)%59123;end;end;
			local _hit;local _ce=_ctxC[InstrPoint];if _ce and _cw==_c1[4] and _cw~=0 and (_ce[1]==false or _ce[1]==PAcc) then local _fn=_ce[6];if _fn==4 then if _cw==_hcNk[9] and (not _ce[10] or _cw==_coCw) then Stk[PathReg]=_ce[7];InstrPoint=_ce[8]-_cw;_lt=_lt-_ce[9];_hit=true;else _ce[6]=nil;_ce[12]=nil;_ce[14]=nil;_ce[15]=nil;Enum,DT,DS,Inst=_ce[2],_ce[3],_ce[4],_ce[5];end;elseif _fn==1 then InstrPoint=_ce[7];_hit=true;elseif _fn==2 then local _fa=_ce[7];local _fs=Stk[_fa+2];local _fi=Stk[_fa]+_fs;Stk[_fa]=_fi;if (_fs>0 and _fi<=Stk[_fa+1]) or (_fs<=0 and _fi>=Stk[_fa+1]) then InstrPoint=_ce[8];Stk[_fa+3]=_fi;end;_hit=true;elseif _fn==3 then local _fa,_fb,_fc=_ce[7],_ce[8],_ce[9];local _fcb=_fa+2;local _fit=Stk[_fa];if Type(_fit)~='function' then local _fmt=_hcNk[20](_fit);if Type(_fmt)=='table' and _fmt['__it'..'er']~=nil then local _nf,_ns,_ni=_fmt[Char(95)..'_iter'](_fit);Stk[_fa],Stk[_fa+1],Stk[_fcb]=_nf,_ns,_ni;_fit=_nf;elseif Type(_fit)=='table' and (Type(_fmt)~='table' or _fmt['__c'..'all']==nil) then Stk[_fa+1]=_fit;Stk[_fcb]=nil;_fit=_hcNk[19];Stk[_fa]=_fit;end;end;if _fc==2 then local _r1,_r2=_fit(Stk[_fa+1],Stk[_fcb]);Stk[_fcb+1]=_r1;Stk[_fcb+2]=_r2;if _r1~=nil then Stk[_fcb]=_r1;InstrPoint=_fb;else InstrPoint=InstrPoint+1;end;else local _r1=_fit(Stk[_fa+1],Stk[_fcb]);Stk[_fcb+1]=_r1;if _r1~=nil then Stk[_fcb]=_r1;InstrPoint=_fb;else InstrPoint=InstrPoint+1;end;end;_hit=true;elseif _fn==6 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ce[7]] end;elseif _fn==5 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return end;elseif _fn and _mKeys and _mKeys[_ce[10]]==_ce[11] then local _ma0,_mb0,_mc0=_ce[7],_ce[8],_ce[9];local _mop=_fn[1];if 100>=_mop then if _mop<=94 then if not (_mop~=93) then local _mtk;if _fn[2]==1 then _mtk=_mc0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,13351,CPool,PFn,25092);if _ce[1]~=false and Type(_mtk)~='table' then _ce[9]=_mtk;_ce[14]=true end else _ce[14]=true end end;Stk[_ma0]=Stk[_mb0][_mtk];if _eg and PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg and _mb0>=PathReg-1 then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;end; else _mtk=Stk[_mc0];Stk[_ma0]=Stk[_mb0][_mtk];if _eg and PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg and _mb0>=PathReg-1 then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;end; end; elseif _mop==94 then local _mp1,_mp2=_fn[2],_fn[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_mb0],Stk[_mc0] elseif _mp2==1 then _mlv=_mb0;if not _ce[14] then if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,11408,CPool,PFn,51710);if _ce[1]~=false and Type(_mlv)~='table' then _ce[8]=_mlv;_ce[14]=true end else _ce[14]=true end end;_mrv=Stk[_mc0] elseif _mp2==2 then _mlv=Stk[_mb0];_mrv=_mc0;if not _ce[14] then if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,45079,CPool,PFn,55954);if _ce[1]~=false and Type(_mrv)~='table' then _ce[9]=_mrv;_ce[14]=true end else _ce[14]=true end end else _mlv=_mb0;_mrv=_mc0;if not _ce[14] then local _ok2=true;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,5346,CPool,PFn,63749);if _ce[1]~=false and Type(_mlv)~='table' then _ce[8]=_mlv else _ok2=false end end;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,53319,CPool,PFn,16589);if _ce[1]~=false and Type(_mrv)~='table' then _ce[9]=_mrv else _ok2=false end end;if _ok2 then _ce[14]=true end end end;if _mp1==5 then Stk[_ma0]=_mlv+_mrv;if _eg and _mp2==0 and PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;end; elseif _mp1==4 then Stk[_ma0]=_mlv-_mrv elseif _mp1==0 then Stk[_ma0]=_mlv*_mrv elseif _mp1==3 then Stk[_ma0]=_mlv/_mrv elseif _mp1==2 then Stk[_ma0]=_mlv%_mrv else Stk[_ma0]=_mlv^_mrv end; end; else if 96>=_mop then if _mop==95 then local _sv0=Stk[_mb0];if _fn[2]==1 and _cw==_hcNk[11] and _cw~=0 and _sv0~=nil and _sv0==_sv0 then local _hm=_hcNk[10][_mc0];local _he=_hm and _hm[_sv0];if _he and _he[1]==PKey and _he[2]==PAcc and _he[3]==SKey and _he[4]==(PFn and PFn[1] or 0)%63737 then Stk[_ma0]=_he[5] else Stk[_ma0]=_VMC(SKey,PFn,PKey,56878,_sv0,nil,51348,nil,_mc0,PAcc) end else Stk[_ma0]=_VMC(SKey,PFn,PKey,(_fn[2]==1 and 56878 or 32384),_sv0,nil,30401,nil,_mc0,PAcc) end; elseif not (_mop~=96) then local _mp1=_fn[2];if _mp1==0 then Stk[_ma0]=Stk[_mb0];if _eg and PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;end; elseif _mp1==1 then local _mv=_mb0;if not _ce[14] then if Type(_mv)=='table' then _mv=Z_(_mv,PAcc,PKey,SKey,InstrPoint,57939,CPool,PFn,12059);if _ce[1]~=false and Type(_mv)~='table' then _ce[8]=_mv;_ce[14]=true end else _ce[14]=true end end;Stk[_ma0]=_mv;if PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg then if _eg then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;elseif not _dt and not _needSnap and not _needT1 and _ce[14] and _ce[1]~=false then local _ec=_ce[18] or 0;if _ec<9 then _ec=_ec+1;_ce[18]=_ec;if _ec==5 or _ec==8 then _eg={InstrPoint,_ce,InstrPoint+1,1,false};_trk=true;end;end;end;end; elseif _mp1==2 then Stk[_ma0]=Upvalues[_mb0] elseif _mp1==3 then Upvalues[_mb0]=Stk[_ma0] else Stk[_ma0]=(_mb0~=0);if _fn[3]==1 then InstrPoint=InstrPoint+1 end end; end; else if _mop>98 then if _mop==100 then Stk[_ma0]={}; elseif not (_mop~=99) then local _mp1,_mp2=_fn[2],_fn[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_ma0],Stk[_mc0] elseif _mp2==1 then _mlv=_ma0;if not _ce[14] then if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,8632,CPool,PFn,46670);if _ce[1]~=false and Type(_mlv)~='table' then _ce[7]=_mlv;_ce[14]=true end else _ce[14]=true end end;_mrv=Stk[_mc0] elseif _mp2==2 then _mlv=Stk[_ma0];_mrv=_mc0;if not _ce[14] then if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,51731,CPool,PFn,30046);if _ce[1]~=false and Type(_mrv)~='table' then _ce[9]=_mrv;_ce[14]=true end else _ce[14]=true end end else _mlv=_ma0;_mrv=_mc0;if not _ce[14] then local _ok2=true;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,36306,CPool,PFn,8392);if _ce[1]~=false and Type(_mlv)~='table' then _ce[7]=_mlv else _ok2=false end end;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,33359,CPool,PFn,51528);if _ce[1]~=false and Type(_mrv)~='table' then _ce[9]=_mrv else _ok2=false end end;if _ok2 then _ce[14]=true end end end;local _mok;if _mp1==4 then _mok=(_mlv==_mrv) elseif _mp1==5 then _mok=(_mlv~=_mrv) elseif _mp1==3 then _mok=(_mlv<_mrv) elseif _mp1==2 then _mok=(_mlv<=_mrv) elseif _mp1==0 then _mok=not (_mlv<=_mrv) else _mok=not (_mlv<_mrv) end;if _mok then InstrPoint=InstrPoint+1 else if _dt then if (_mp2==0 or _mp2==2) and _ma0==_dt[2]+4 and _dt[4]==nil then _dt[4]=_ma0;_dt[5]=_mlv;elseif (_mp2==0 or _mp2==2) and (_ma0==_dt[2]+2 or _ma0==_dt[2]) then local _dc=_dt[6];_dc[12]=_mb0+_cw;_dc[13]=_dt[3];_dc[16]=_dt[4];_dc[17]=_dt[5];_dt=nil;else _dt=nil;end;end;InstrPoint=_mb0 end; end; else if not (_mop~=98) then if _mc0==1 then Stk[_ma0]=_VMC(nil,nil,CTag,53676,Stk[_mb0],nil,30797,nil,PKey,PFn) elseif _mc0==2 then _VMC(InstrPoint,PFn,PAcc,37399,_ma0,nil,26903,nil,_mb0,PKey) elseif _mc0==3 then _callTok=0 else Stk[_ma0]=_VMC(nil,nil,PFn,35751,PKey,nil,17771,nil,CTag,nil) end; end; end; end; end; else if _mop<=105 then if _mop<=101 then if _mop==101 then local _mcfn=Stk[_mb0];local _mcco=CoCreate(_mcfn);_coFn[_mcco]=_mcfn;Stk[_ma0]=_mcco; end; else if _mop>103 then if 104==_mop then local _mkv=Stk[_mb0];for _mci=_mb0+1,_mc0 do _mkv=_mkv..Stk[_mci] end;Stk[_ma0]=_mkv; elseif _mop==105 then local _co=Stk[_ma0];local _a1=Stk[_ma0+1];local _a2=Stk[_ma0+2];local _n0=_hcNk[17][_co] or 0;local _isPure=_pureFn[_coFn[_co]];local _hitCo=false;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw==_coCw and _cw~=0 then local _cc1=_hcNk[18][_co];local _sub=_cc1 and _cc1[_a2+1];local _cv=_sub and _sub[_a1];if _cv~=nil then Stk[_ma0+1]=_cv;_hitCo=true;end;end;if not _hitCo then local _ok,_v=CoResume(_co,_a1,_a2);if not _ok then Error('qk') end;_hcNk[17][_co]=_n0+1;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw~=0 then if _cw~=_coCw then _hcNk[18]=Setmetatable({},{['__mo'..'de']=Sub('kv',1,1)});_coCw=_cw;end;local _cc1=_hcNk[18][_co];if not _cc1 then _cc1={{},{},0};_hcNk[18][_co]=_cc1;elseif _cc1[3]>=64 then _cc1[1]={};_cc1[2]={};_cc1[3]=0;end;local _sub=_cc1[_a2+1];if _sub[_a1]==nil then _cc1[3]=_cc1[3]+1;end;_sub[_a1]=_v;end;Stk[_ma0+1]=_v;end;if _hitCo and _eg and _a2==0 and PathReg and _ma0>=PathReg-1 then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;_eg[5]=true;end; end; else if not (_mop~=102) then local _mp1=_fn[2];if _mp1==0 then if not Stk[_ma0] then InstrPoint=_mb0 else InstrPoint=InstrPoint+1 end elseif _mp1==1 then if Stk[_ma0] then InstrPoint=_mb0 else InstrPoint=InstrPoint+1 end elseif _mp1==2 then local _mtv=Stk[_mc0];if _mtv then InstrPoint=InstrPoint+1 else Stk[_ma0]=_mtv;InstrPoint=_mb0 end else local _mtv=Stk[_mc0];if not _mtv then InstrPoint=InstrPoint+1 else Stk[_ma0]=_mtv;InstrPoint=_mb0 end end; elseif _mop==103 then local _mp1=_fn[2];local _mtk,_mtv;if _mp1==0 then _mtk,_mtv=Stk[_mb0],Stk[_mc0] elseif _mp1==1 then _mtk=_mb0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,763,CPool,PFn,26478);if _ce[1]~=false and Type(_mtk)~='table' then _ce[8]=_mtk;_ce[14]=true end else _ce[14]=true end end;_mtv=Stk[_mc0] elseif _mp1==2 then _mtk=Stk[_mb0];_mtv=_mc0;if not _ce[14] then if Type(_mtv)=='table' then _mtv=Z_(_mtv,PAcc,PKey,SKey,InstrPoint,53804,CPool,PFn,51324);if _ce[1]~=false and Type(_mtv)~='table' then _ce[9]=_mtv;_ce[14]=true end else _ce[14]=true end end else _mtk=_mb0;_mtv=_mc0;if not _ce[14] then local _ok2=true;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,11178,CPool,PFn,26181);if _ce[1]~=false and Type(_mtk)~='table' then _ce[8]=_mtk else _ok2=false end end;if Type(_mtv)=='table' then _mtv=Z_(_mtv,PAcc,PKey,SKey,InstrPoint,64197,CPool,PFn,37397);if _ce[1]~=false and Type(_mtv)~='table' then _ce[9]=_mtv else _ok2=false end end;if _ok2 then _ce[14]=true end end end;Stk[_ma0][_mtk]=_mtv; end; end; end; else if _mop<=106 then if not (_mop~=106) then local _mtv=Stk[_mb0];local _mtk;if _fn[2]==1 then _mtk=_mc0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,18172,CPool,PFn,62656);if _ce[1]~=false and Type(_mtk)~='table' then _ce[9]=_mtk;_ce[14]=true end else _ce[14]=true end end else _mtk=Stk[_mc0] end;Stk[_ma0+1]=_mtv;Stk[_ma0]=_mtv[_mtk]; end; else if _mop<=108 then if not (_mop~=107) then Stk[_ma0]=_VMC(PFn,nil,PKey,1566,Stk[_mb0],nil,1564,nil,Stk[_mc0],CTag); elseif not (_mop~=108) then local _mp1=_fn[2];if _mp1==0 then local _mtk=_mb0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,14775,CPool,PFn,18448);if _ce[1]~=false and Type(_mtk)~='table' then _ce[8]=_mtk;_ce[14]=true end else _ce[14]=true end end;Stk[_ma0]=Env[_mtk] elseif _mp1==1 then local _mtk=_mb0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,26307,CPool,PFn,23492);if _ce[1]~=false and Type(_mtk)~='table' then _ce[8]=_mtk;_ce[14]=true end else _ce[14]=true end end;Env[_mtk]=Stk[_ma0] else for _mni=_ma0,_mb0 do Stk[_mni]=nil end end; end; else if 110==_mop then local _ca1=Stk[_ma0+1]%_rt5;local _cf1=_ce[15];if _cf1 and _cw==_hcNk[9] and _cf1[1]==_ca1 and (_cf1[10] or (_cf1[8]==Stk[_ma0+2] and _cf1[9]==Stk[_ma0+3])) then Stk[_ma0+1],Stk[_ma0]=_cf1[6],_cf1[7];local _dj=_ce[12];if _dj and (_ce[16]==nil or Stk[_ce[16]]==_ce[17]) then if _eg and _cf1[10] then local _sc=_eg[2];_sc[6]=4;_sc[7]=_cf1[6];_sc[8]=_dj;_sc[9]=_eg[4]+_ce[13];_sc[10]=_eg[5];_eg=nil;end;InstrPoint=_dj-_cw;_lt=_lt-_ce[13];elseif not _dt and not _needSnap and not _needT1 then _dt={InstrPoint,_ma0,0,nil,nil,_ce};_trk=true;end;else local _cfe=_hcNk[8][_mc0];if _cfe and _cw==_hcNk[9] and _cw~=0 and _cfe[1]==_ca1 and _cfe[2]==_mb0 and _cfe[3]==PKey and _cfe[4]==InstrPoint and _cfe[5]==PFn and (_cfe[10] or (_cfe[8]==(Type(Stk[_ma0+2])=='number' and Stk[_ma0+2] or 0) and _cfe[9]==(Type(Stk[_ma0+3])=='number' and Stk[_ma0+3] or 0))) then _ce[15]=_cfe;Stk[_ma0+1],Stk[_ma0]=_cfe[6],_cfe[7];if not _dt and not _needSnap and not _needT1 then _dt={InstrPoint,_ma0,0,nil,nil,_ce};_trk=true;end;else _dt=nil;_eg=nil;Stk[_ma0+1],Stk[_ma0]=_VMC(InstrPoint,PFn,_mc0,47900,_ca1,Stk[_ma0+3],39870,Stk[_ma0+2],_mb0,PKey);end;end; elseif _mop==109 then local _mp1,_mtv=_fn[2],Stk[_mb0];if _mp1==2 then Stk[_ma0]=(not _mtv) elseif _mp1==1 then Stk[_ma0]=#_mtv else Stk[_ma0]=-_mtv end; end; end; end; end; end;_hit=true;else _dt=nil;_eg=nil;Enum,DT,DS,Inst=_ce[2],_ce[3],_ce[4],_ce[5];end;else _dt=nil;_eg=nil;Inst=Instr[InstrPoint];if _cw~=_c1[4] then _ctxC={};_c1[8]=_ctxC;_c1[10]=nil;_c1[9]=nil;_c1[16]=nil;_c1[17]=nil;_c1[4]=-1;_ce=nil;end;if Inst[5] then local _di0=(_ce and _ce[1]~=false and _ce[5]) or {};local _om,_di=_VMC(InstrPoint,_pDSalt,PAcc,19780,Inst,nil,55585,_cProf,_di0,PKey);Enum=BitXOR(BitXOR(BitXOR(Inst[3],PKey),_om),(InstrPoint*_kPS)%65536)%512;DT=D_LUT_[Enum+1];if not DT then error('t8q') end;DS=(DT+WB_KEY_[(DT%32)+1]*_kDM+WB_INV_[(DT%256)+1]*17+_kDB)%59123;Inst=_di;if _cw==_c1[4] and _cw~=0 then if _ce then _ce[1]=PAcc;_ce[2]=Enum;_ce[3]=DT;_ce[4]=DS;_ce[5]=_di;_ce[6]=nil;_ce[12]=nil;_ce[13]=nil;_ce[14]=nil;_ce[15]=nil;_ce[16]=nil;_ce[17]=nil;_ce[18]=nil;else _ce={PAcc,Enum,DT,DS,_di};_ctxC[InstrPoint]=_ce;end;else _ce=nil;end;else Enum=BitXOR(BitXOR(Inst[3],PKey),(InstrPoint*_kPS)%65536)%512;DT=D_LUT_[Enum+1];if not DT then error('t8q') end;DS=(DT+WB_KEY_[(DT%32)+1]*_kDM+WB_INV_[(DT%256)+1]*17+_kDB)%59123;if _cw==_c1[4] and _cw~=0 then _ce={false,Enum,DT,DS,Inst};_ctxC[InstrPoint]=_ce;else _ce=nil;end;end;end;if not _hit then local _mHit=false;local _ma0,_mb0,_mc0;
			local _dsh=(DS+_kSB)%6;if _dsh==3 then if not (DS>17346) then if 6324>=DS then if not (DS>1818) then if 72>=DS then _ma0,_mb0,_mc0=((Inst[4]-144)%256),(BitXOR((Inst[2]-137)%256,104)),((Inst[1]-56)%256);_mHit=true; else if (DS+313)~=2131 then local A = Inst[4]
Stk[A] = Stk[A]() else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-34)%256,89)),(BitXOR((Inst[4]-56)%256,191)),(BitXOR(Inst[2],73));_mHit=true; end;  end;  else if not (DS>2640) then if not (2070>=DS) then _ma0,_mb0,_mc0=(BitXOR(Inst[1],193)),Inst[2],(BitXOR((Inst[4]-83)%256,121));_mHit=true; else local A = (BitXOR(Inst[4],156));local B = Inst[2];if _ce then _ce[6]=2;_ce[7]=A;_ce[8]=B;end;local Step = Stk[A + 2];local Index = Stk[A] + Step;Stk[A] = Index;if (Step > 0) then 	if (Index <= Stk[A+1]) then
		InstrPoint = B;
		Stk[A+3] = Index;
	end
elseif (Index >= Stk[A+1]) then
	InstrPoint = B;
	Stk[A+3] = Index;
end
 end;  else if (DS+339)<=5127 then if (DS+169)~=4957 then local _uc=(BitXOR(Inst[4],26));local _np=_VMC(CTag,Proto,PKey,26325,Inst[2],_uc,51105,Deserialize,PAcc,InstrPoint);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[40])%65536)%512)==63 then local _r=Mvm[2];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[2]] or {Upvalues,Mvm[2]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[(BitXOR(Inst[1],186))]=Wrap(0,nil,NewUvals,27925,0,Env,_np); else local A=BitXOR(Inst[4],96);Stk[A]=Stk[A](Unpack(Stk,A+1,Top)); end;  else if BitXOR(DT,23798)==33153 then local _np=_VMC(CTag,Proto,PKey,26325,BitXOR(Inst[2],122),0,7652,Deserialize,PAcc,InstrPoint);Stk[BitXOR(Inst[4],191)]=Wrap(0,nil,nil,27395,0,Env,_np); else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-61)%256,58)),((Inst[2]-129)%256),(BitXOR(Inst[1],129));_mHit=true; end;  end;  end;  end;  else if 12114>=DS then if 9750>=DS then if (DS+280)~=10030 then _ma0,_mb0,_mc0=((Inst[2]-101)%256),(BitXOR((Inst[4]-66)%256,58)),Inst[1];_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-20)%256),(BitXOR(Inst[2],121)),(BitXOR(Inst[4],18));_mHit=true; end;  else if 10146<DS then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-160)%256,148)),((Inst[2]-175)%256),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=((Inst[4]-234)%256),Inst[2],Inst[1];_mHit=true; end;  end;  else if not (DS>12708) then if not (DS>12450) then local A=BitXOR(Inst[4],151);Stk[A]=Stk[A](Unpack(Stk,A+1,Top)); else if BitXOR(DT,60993)==55302 then local A = (BitXOR((Inst[4]-49043)%65536,22142))
Stk[A](Stk[A + 1]) else local A = (BitXOR(Inst[2],16592))
Stk[A](Stk[A + 1]) end;  end;  else if 13404>=DS then if not (13338>=DS) then Stk[BitXOR(Inst[4],12)]=Stk[BitXOR(Inst[2],234)]; else if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A = Inst[4];
if _ov then local _aN=Top-A+1;local _ab={};for _ai=1,_aN do local _si=A+_ai-1;if _si>=_cb then _ab[_ai]=_ov[_si] else _ab[_ai]=Stk[_si] end end;_ov=nil;do return Unpack(_ab, 1, _aN) end;end;
do return Unpack(Stk, A, Top) end; end;  else if (DT+DS)==51633 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],64)),Inst[2],(BitXOR((Inst[4]-237)%256,221));_mHit=true; else local A = ((Inst[4]-22826)%65536)
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[2],23220)))))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; end;  end;  end;  end;  end;  else if (DS+294)<=30894 then if 24870>=DS then if DS<=23994 then if DS>18582 then local A = Inst[4];local Index = Stk[A];local Limit = Stk[A + 1];local Step = Stk[A + 2];
if Type(Index) ~= 'number' then Index = _hcNk[21](Index);Stk[A] = Index;end;
if Type(Limit) ~= 'number' then Limit = _hcNk[21](Limit);Stk[A + 1] = Limit;end;
if Type(Step) ~= 'number' then Step = _hcNk[21](Step);Stk[A + 2] = Step;end;
if (Step > 0) then 	if (Index > Limit) then
		InstrPoint = Inst[2];
	else
		Stk[A+3] = Index;
	end
elseif (Index < Limit) then
	InstrPoint = Inst[2];
else
	Stk[A+3] = Index;
end
 else _ma0,_mb0,_mc0=(BitXOR(Inst[2],74)),(BitXOR(Inst[4],9)),((Inst[1]-63)%256);_mHit=true; end;  else if BitXOR(DT,35336)==52413 then local A = Inst[4]
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, Inst[2])))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; else local A = ((Inst[2]-48078)%65536)
Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[4],28395)))) end;  end;  else if not (DS>25530) then local A = (BitXOR(Inst[1],78))
Stk[A] = Stk[A]() else if 27276>=DS then if (DT+DS)==81957 then local A = (BitXOR(Inst[2],134))
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; else _ma0,_mb0,_mc0=(BitXOR((Inst[2]-22)%256,46)),(BitXOR(Inst[4],140)),Inst[1];_mHit=true; end;  else if DS<=28740 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],10)),Inst[4],Inst[2];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],31922)),(BitXOR((Inst[2]-1307)%65536,43944)),((Inst[1]-2950)%65536);_mHit=true; end;  end;  end;  end;  else if 38028>=DS then if not (DS>35004) then local A = (BitXOR(Inst[1],248))
Stk[A] = Stk[A](Stk[A + 1])  else if DS<=37314 then if (DS+72)~=37386 then _ma0,_mb0,_mc0=((Inst[1]-71)%256),(BitXOR(Inst[2],226)),(BitXOR((Inst[4]-42)%256,89));_mHit=true; else local A = (BitXOR(Inst[4],231));local Index = Stk[A];local Limit = Stk[A + 1];local Step = Stk[A + 2];
if Type(Index) ~= 'number' then Index = _hcNk[21](Index);Stk[A] = Index;end;
if Type(Limit) ~= 'number' then Limit = _hcNk[21](Limit);Stk[A + 1] = Limit;end;
if Type(Step) ~= 'number' then Step = _hcNk[21](Step);Stk[A + 2] = Step;end;
if (Step > 0) then 	if (Index > Limit) then
		InstrPoint = Inst[2];
	else
		Stk[A+3] = Index;
	end
elseif (Index < Limit) then
	InstrPoint = Inst[2];
else
	Stk[A+3] = Index;
end
 end;  else if BitXOR(DT,6229)==1092 then _ma0,_mb0,_mc0=((Inst[4]-222)%256),((Inst[2]-90)%256),Inst[1];_mHit=true; else Stk[(Inst[4]-219)%65536]=Env[Z3_(PFn,PKey,9577,PAcc,CPool,InstrPoint,Inst[2],SKey,7387)]; end;  end;  end;  else if 42528>=DS then if DS>40332 then local _A=BitXOR(Inst[4],5);Stk[_A+1],Stk[_A]=_VMC(InstrPoint,PFn,Inst[1],47900,(Stk[_A+1]+130)%RT_[11],nil,62897,nil,Inst[2],PKey); else if Lupvals then _CloseUV(Lupvals,Stk,((Inst[4]-229)%256)) end; end;  else if DS<=48468 then if (DT+DS)==78938 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-37965)%65536,61440)),(BitXOR((Inst[2]-25471)%65536,39382)),(BitXOR((Inst[1]-65051)%65536,12168));_mHit=true; else InstrPoint=InstrPoint+1;local _si=Instr[InstrPoint];Stk[BitXOR(_si[4],130)]=Stk[_si[2]]-Z2_(CPool,SKey,PKey,PAcc,_si[1],20478,PFn,InstrPoint,34881); end;  else if (DS+226)~=52132 then local A = ((Inst[2]-150)%256)
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; else _ma0,_mb0,_mc0=(BitXOR(Inst[2],173)),(BitXOR((Inst[1]-29)%256,5)),(BitXOR(Inst[4],238));_mHit=true; end;  end;  end;  end;  end;  end;  else if _dsh==2 or _dsh==0 then if (_dsh+33)~=33 then if DS<=25925 then if (DS+331)>11412 then if 17081>=DS then if not (DS>15017) then if (DS+354)<=13703 then local _ra = (BitXOR((Inst[1]-2434)%65536,7321));if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 else if not (14609>=DS) then _ma0,_mb0,_mc0=((Inst[1]-153)%256),(BitXOR(Inst[4],141)),Inst[2];_mHit=true; else Stk[Inst[4]][Stk[Inst[2]]]=Stk[BitXOR(Inst[1],213)]; end;  end;  else if not (DS>15209) then _ma0,_mb0,_mc0=((Inst[4]-101)%256),(BitXOR(Inst[2],49)),Inst[1];_mHit=true; else if not (16271>=DS) then _ma0,_mb0,_mc0=((Inst[2]-145)%256),(BitXOR(Inst[1],220)),((Inst[4]-89)%256);_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-84)%256),(BitXOR((Inst[4]-223)%256,103)),((Inst[2]-76)%256);_mHit=true; end;  end;  end;  else if (DS+389)>18754 then if not (DS>19967) then if _ce then _ce[6]=5;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return end; else if DS>23369 then local A = (BitXOR(Inst[1],42348))
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, (BitXOR((Inst[4]-25757)%65536,29483)))))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; else _ma0,_mb0,_mc0=(BitXOR(Inst[1],150)),((Inst[4]-62)%256),Inst[2];_mHit=true; end;  end;  else if DS>17315 then if DS>18281 then _ma0,_mb0,_mc0=((Inst[4]-237)%256),Inst[2],Inst[1];_mHit=true; else if Lupvals then _CloseUV(Lupvals,Stk,Inst[4]) end; end;  else _ma0,_mb0,_mc0=((Inst[2]-37)%256),((Inst[1]-172)%256),Inst[4];_mHit=true; end;  end;  end;  else if 3995>=DS then if DS<=485 then if DS>437 then local A = (BitXOR((Inst[2]-55506)%65536,44140))
Stk[A](Unpack(Stk, A + 1, (BitXOR((Inst[4]-16335)%65536,4580)))) else _ma0,_mb0,_mc0=(BitXOR(Inst[1],153)),((Inst[2]-76)%256),(BitXOR(Inst[4],48));_mHit=true; end;  else if (DT+DS)==22533 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-54)%256,62)),Inst[2],Inst[1];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[2]-118)%256,169)),(BitXOR(Inst[4],246)),(BitXOR((Inst[1]-64)%256,209));_mHit=true; end;  end;  else if DS>8081 then if DS<=9791 then if not (8093>=DS) then local _np=_VMC(CTag,Proto,PKey,26325,BitXOR(Inst[2],169),0,44645,Deserialize,PAcc,InstrPoint);Stk[BitXOR(Inst[4],153)]=Wrap(0,nil,nil,44553,0,Env,_np); else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-85)%256,69)),Inst[2],Inst[1];_mHit=true; end;  else if BitXOR(DT,41001)==26384 then _ma0,_mb0,_mc0=((Inst[2]-245)%256),((Inst[1]-124)%256),Inst[4];_mHit=true; else local _A=BitXOR(Inst[4],5);Stk[_A+1],Stk[_A]=_VMC(InstrPoint,PFn,Inst[1],47900,(Stk[_A+1]+29)%RT_[11],nil,57225,nil,Inst[2],PKey); end;  end;  else if (DS+357)>5918 then if 5729<DS then _ma0,_mb0,_mc0=((Inst[4]-58256)%65536),(BitXOR(Inst[1],57435)),(BitXOR(Inst[2],54447));_mHit=true; else local A=BitXOR(Inst[4],159);Stk[A]=Stk[A](Unpack(Stk,A+1,Top)); end;  else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-59)%256,80)),(BitXOR(Inst[4],110)),(BitXOR((Inst[2]-80)%256,211));_mHit=true; end;  end;  end;  end;  else if (DS+302)<=41251 then if 32141>=DS then if (DS+175)<=26484 then Stk[Inst[4]][Stk[Inst[2]]]=Stk[BitXOR(Inst[1],160)]; else if DS<=28091 then if 26327<DS then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-41)%256,80)),Inst[2],(BitXOR((Inst[4]-197)%256,56));_mHit=true; else _ma0,_mb0,_mc0=((Inst[2]-164)%256),((Inst[1]-121)%256),(BitXOR(Inst[4],106));_mHit=true; end;  else if (DS+106)~=32247 then _ma0,_mb0,_mc0=(BitXOR((Inst[2]-198)%256,160)),Inst[1],Inst[4];_mHit=true; else _ma0,_mb0,_mc0=((Inst[4]-119)%256),(BitXOR((Inst[1]-13)%256,58)),((Inst[2]-63)%256);_mHit=true; end;  end;  end;  else if not (DS>35747) then if BitXOR(DT,17083)==6404 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],239)),(BitXOR((Inst[2]-170)%256,205)),(BitXOR((Inst[4]-58)%256,107));_mHit=true; else local A = (BitXOR((Inst[4]-66)%256,210))
Stk[A] = Stk[A](Unpack(Stk, A + 1, ((Inst[2]-32)%256)))  end;  else if (DS+385)>39618 then if DS<=40217 then if DS>40007 then _ma0,_mb0,_mc0=(BitXOR(Inst[2],214)),(BitXOR(Inst[4],211)),Inst[1];_mHit=true; else local A=Inst[4];local B=Stk[Inst[2]];Stk[A+1]=B;Stk[A]=B[Z_(Inst[1],PAcc,PKey,SKey,InstrPoint,42511,CPool,PFn,50597)]; end;  else if (DT+DS)==74486 then Stk[(Inst[4]-216)%65536]=Env[Z_(Inst[2],PAcc,PKey,SKey,InstrPoint,19031,CPool,PFn,2916)]; else _ma0,_mb0,_mc0=((Inst[4]-133)%256),((Inst[2]-131)%256),(BitXOR(Inst[1],31));_mHit=true; end;  end;  else local A = (BitXOR((Inst[2]-45)%256,138))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[4],76))))  end;  end;  end;  else if not (DS>53159) then if 44777>=DS then if (DS+397)<=41412 then local A = Inst[4];
local T = Stk[A];
local Off = (Inst[1] - 1) * 50 - A;
if _ov then
	for Idx = A + 1, Top do
		if Idx >= _cb then T[Off + Idx] = _ov[Idx] else T[Off + Idx] = Stk[Idx] end;
	end;
	_ov = nil;
else
	for Idx = A + 1, Top do
		T[Off + Idx] = Stk[Idx];
	end;
end; else if BitXOR(DS,59346)==18299 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-223)%256,3)),Inst[2],Inst[1];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[2],55)),(BitXOR((Inst[4]-79)%256,229)),(BitXOR(Inst[1],35));_mHit=true; end;  end;  else if not (DS>49595) then if DS>47033 then local A = Inst[4]
Stk[A](Unpack(Stk, A + 1, Inst[2])) else Stk[BitXOR(Inst[4],68)]=Stk[BitXOR(Inst[2],142)]; end;  else if BitXOR(DT,62850)==32962 then _ma0,_mb0,_mc0=(BitXOR(Inst[4],226)),Inst[2],Inst[1];_mHit=true; else local _ra = (BitXOR(Inst[2],46228));if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 end;  end;  end;  else if DS<=54893 then if (DS+378)<=54083 then local A = ((Inst[2]-47405)%65536)
Stk[A](Stk[A + 1]) else if not (53927>=DS) then if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A = (BitXOR(Inst[4],54498));
if _ov then local _aN=Top-A+1;local _ab={};for _ai=1,_aN do local _si=A+_ai-1;if _si>=_cb then _ab[_ai]=_ov[_si] else _ab[_ai]=Stk[_si] end end;_ov=nil;do return Unpack(_ab, 1, _aN) end;end;
do return Unpack(Stk, A, Top) end; else local A = Inst[4]
Stk[A] = Stk[A](Stk[A + 1])  end;  end;  else if DS<=55871 then if DS>55049 then local A = (BitXOR(Inst[4],202))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR((Inst[1]-117)%256,69))))  else _ma0,_mb0,_mc0=(BitXOR(Inst[1],138)),(BitXOR(Inst[2],13)),((Inst[4]-243)%256);_mHit=true; end;  else if DS>57551 then Stk[Inst[4]]=BitXOR((Inst[2]-53)%65536,142); else _ma0,_mb0,_mc0=(BitXOR(Inst[4],85)),Inst[2],Inst[1];_mHit=true; end;  end;  end;  end;  end;  end;  else if DS>25815 then if 38679>=DS then if DS>32187 then if DS>37587 then if 37701>=DS then _ma0,_mb0,_mc0=((Inst[1]-87)%256),((Inst[2]-49)%256),(BitXOR((Inst[4]-44)%256,55));_mHit=true; else if (DS+55)~=38734 then local _np=_VMC(CTag,Proto,PKey,26325,BitXOR(Inst[2],223),0,49096,Deserialize,PAcc,InstrPoint);Stk[BitXOR(Inst[4],62)]=Wrap(0,nil,nil,40376,0,Env,_np); else if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A = (BitXOR((Inst[1]-36313)%65536,33847));
if _ov then local _aN=Top-A+1;local _ab={};for _ai=1,_aN do local _si=A+_ai-1;if _si>=_cb then _ab[_ai]=_ov[_si] else _ab[_ai]=Stk[_si] end end;_ov=nil;do return Unpack(_ab, 1, _aN) end;end;
do return Unpack(Stk, A, Top) end; end;  end;  else if DS>37443 then local A = ((Inst[2]-156)%256)
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; else _ma0,_mb0,_mc0=(BitXOR(Inst[2],154)),(BitXOR(Inst[4],76)),Inst[1];_mHit=true; end;  end;  else if DS>27999 then if not (DS>30117) then if not (29085>=DS) then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-249)%256,208)),Inst[2],Inst[1];_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-15)%256),((Inst[2]-4)%256),Inst[4];_mHit=true; end;  else if not (31161>=DS) then local A = (BitXOR((Inst[4]-19482)%65536,35080))
local Results, Limit;
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Results, Limit = _R(Stk[A](Unpack(_ab, 1, _aN)));
else
	Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, Top)));
end;
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; else _ma0,_mb0,_mc0=(BitXOR(Inst[1],229)),(BitXOR((Inst[4]-46)%256,223)),(BitXOR((Inst[2]-43)%256,79));_mHit=true; end;  end;  else _ma0,_mb0,_mc0=((Inst[4]-112)%256),(BitXOR(Inst[1],122)),(BitXOR(Inst[2],204));_mHit=true; end;  end;  else if (DS+381)<=45876 then if not (DS>41913) then if DS<=40437 then local A = (BitXOR(Inst[2],119))
Stk[A] = Stk[A](Stk[A + 1])  else if not (41889>=DS) then _ma0,_mb0,_mc0=((Inst[4]-193)%256),(BitXOR(Inst[1],124)),Inst[2];_mHit=true; else local A = Inst[4]
Stk[A] = Stk[A](Unpack(Stk, A + 1, Inst[2]))  end;  end;  else if (DS+190)<=42355 then local _uc=(BitXOR(Inst[4],164));local _np=_VMC(CTag,Proto,PKey,26325,Inst[2],_uc,3426,Deserialize,PAcc,InstrPoint);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[40])%65536)%512)==63 then local _r=Mvm[2];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[2]] or {Upvalues,Mvm[2]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[(BitXOR(Inst[1],140))]=Wrap(0,nil,NewUvals,55506,0,Env,_np); else if not (42903>=DS) then _ma0,_mb0,_mc0=(BitXOR(Inst[4],20)),Inst[2],(BitXOR((Inst[1]-21)%256,58));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-183)%256,216)),(BitXOR((Inst[4]-91)%256,107)),((Inst[2]-116)%256);_mHit=true; end;  end;  end;  else if DS>54729 then if DS<=57399 then _ma0,_mb0,_mc0=(BitXOR(Inst[2],151)),((Inst[1]-250)%256),(BitXOR((Inst[4]-227)%256,141));_mHit=true; else if not (58023>=DS) then local A=Inst[4];local B=Stk[Inst[2]];Stk[A+1]=B;Stk[A]=B[Z2_(CPool,SKey,PKey,PAcc,Inst[1],58582,PFn,InstrPoint,8878)]; else local A = Inst[4];
local T = Stk[A];
local Off = (Inst[1] - 1) * 50 - A;
for Idx = A + 1, Inst[2] do
	T[Off + Idx] = Stk[Idx];
end; end;  end;  else if (DS+26)>46295 then if BitXOR(DT,15757)==17840 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A=(BitXOR((Inst[2]-52066)%65536,12042));do return Stk[A](Unpack(Stk,A+1,(BitXOR((Inst[4]-35800)%65536,16038)))) end; else _ma0,_mb0,_mc0=(BitXOR((Inst[2]-189)%256,130)),(BitXOR((Inst[1]-41)%256,190)),((Inst[4]-144)%256);_mHit=true; end;  else _ma0,_mb0,_mc0=((Inst[1]-157)%256),Inst[4],Inst[2];_mHit=true; end;  end;  end;  end;  else if not (DS>10599) then if 3009>=DS then if not (DS>411) then _ma0,_mb0,_mc0=(BitXOR(Inst[2],148)),((Inst[4]-98)%256),(BitXOR((Inst[1]-9)%256,134));_mHit=true; else if not (DS>1401) then if (DT+DS)==55161 then _ma0,_mb0,_mc0=(BitXOR(Inst[2],205)),Inst[1],Inst[4];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],150)),(BitXOR((Inst[2]-140)%256,190)),(BitXOR(Inst[1],18));_mHit=true; end;  else if not (2229>=DS) then _ma0,_mb0,_mc0=((Inst[2]-29)%256),((Inst[1]-91)%256),(BitXOR((Inst[4]-183)%256,121));_mHit=true; else Stk[BitXOR(Inst[4],27)]=Stk[BitXOR(Inst[2],99)]; end;  end;  end;  else if DS>6921 then if not (DS>7323) then Stk[Inst[4]][Stk[Inst[2]]]=Stk[BitXOR(Inst[1],95)]; else if 10395<DS then local A=Inst[4];local B=Stk[Inst[2]];Stk[A+1]=B;Stk[A]=B[Z1_(Inst[1],63882,CPool,InstrPoint,PAcc,SKey,PKey,26513,PFn)]; else local A=Inst[4];local B=Stk[Inst[2]];Stk[A+1]=B;Stk[A]=B[Z1_(Inst[1],41838,CPool,InstrPoint,PAcc,SKey,PKey,57399,PFn)]; end;  end;  else if DS<=6069 then _ma0,_mb0,_mc0=(BitXOR(Inst[2],61731)),(BitXOR((Inst[4]-53293)%65536,64608)),((Inst[1]-32764)%65536);_mHit=true; else _ma0,_mb0,_mc0=((Inst[4]-100)%256),(BitXOR((Inst[2]-123)%256,212)),Inst[1];_mHit=true; end;  end;  end;  else if (DS+292)>17341 then if DS>18831 then if 19593>=DS then _ma0,_mb0,_mc0=(BitXOR(Inst[4],93)),Inst[2],Inst[1];_mHit=true; else if (DS+74)>22127 then if BitXOR(DS,39689)==63488 then local _uc=((Inst[4]-215)%256);local _np=_VMC(CTag,Proto,PKey,26325,Inst[2],_uc,28144,Deserialize,PAcc,InstrPoint);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[40])%65536)%512)==63 then local _r=Mvm[2];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[2]] or {Upvalues,Mvm[2]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[((Inst[1]-24)%256)]=Wrap(0,nil,NewUvals,19809,0,Env,_np); else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-252)%256,10)),((Inst[4]-232)%256),Inst[2];_mHit=true; end;  else if not (21459>=DS) then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-196)%256,18)),((Inst[2]-200)%256),(BitXOR(Inst[4],172));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[2],78)),(BitXOR(Inst[1],181)),((Inst[4]-207)%256);_mHit=true; end;  end;  end;  else if not (17295>=DS) then local A = (BitXOR(Inst[4],31312))
Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[2],60413)))) else local A = Inst[4]
local Limit = Inst[1]
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; end;  end;  else if (DS+187)<=14416 then if DS<=10701 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-79)%256,64)),(BitXOR((Inst[1]-150)%256,204)),Inst[2];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],38)),(BitXOR((Inst[1]-109)%256,176)),((Inst[2]-40)%256);_mHit=true; end;  else if (DS+155)~=17204 then local A = (BitXOR(Inst[1],20197))
local Limit = ((Inst[4]-62450)%65536)
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else InstrPoint=InstrPoint+1;local _si=Instr[InstrPoint];Stk[BitXOR(_si[4],175)]=Stk[_si[2]]-Z1_(_si[1],25681,CPool,InstrPoint,PAcc,SKey,PKey,56585,PFn); end;  end;  end;  end;  end;  end  else if _dsh==5 then if not (DS>31880) then if (DS+374)>18016 then if DS>23162 then if (DS+301)>25983 then if DS<=29690 then if DS<=28184 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],46)),Inst[2],(BitXOR(Inst[4],216));_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-2560)%65536),(BitXOR((Inst[2]-5101)%65536,3676)),((Inst[4]-746)%65536);_mHit=true; end;  else if (DS+162)>29900 then if not (29876>=DS) then local A = ((Inst[4]-33780)%65536)
local Results, Limit;
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Results, Limit = _R(Stk[A](Unpack(_ab, 1, _aN)));
else
	Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, Top)));
end;
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; else _ma0,_mb0,_mc0=((Inst[4]-34)%256),Inst[2],Inst[1];_mHit=true; end;  else _ma0,_mb0,_mc0=(BitXOR(Inst[4],223)),(BitXOR((Inst[2]-83)%256,242)),(BitXOR((Inst[1]-225)%256,96));_mHit=true; end;  end;  else if 25058<DS then Stk[BitXOR(Inst[4],243)]=Stk[BitXOR(Inst[2],10)]; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-86)%256,183)),Inst[2],Inst[1];_mHit=true; end;  end;  else if 21062>=DS then if DS>18038 then if 20468<DS then _ma0,_mb0,_mc0=(BitXOR(Inst[4],23)),(BitXOR(Inst[2],227)),(BitXOR(Inst[1],240));_mHit=true; else local _uc=Inst[1];local _np=_VMC(CTag,Proto,PKey,26325,Inst[2],_uc,3273,Deserialize,PAcc,InstrPoint);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[40])%65536)%512)==63 then local _r=Mvm[2];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[2]] or {Upvalues,Mvm[2]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[Inst[4]]=Wrap(0,nil,NewUvals,20057,0,Env,_np); end;  else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-120)%256,23)),(BitXOR(Inst[2],240)),(BitXOR((Inst[4]-22)%256,185));_mHit=true; end;  else if 21302>=DS then local A = Inst[4]
local Limit = Inst[1]
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Unpack(Stk, A + 1, Inst[2]));
else
	local Results = { Stk[A](Unpack(Stk, A + 1, Inst[2])) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else if 22682<DS then _ma0,_mb0,_mc0=(BitXOR(Inst[4],175)),Inst[2],(BitXOR(Inst[1],246));_mHit=true; else _ma0,_mb0,_mc0=((Inst[2]-113)%256),((Inst[4]-132)%256),Inst[1];_mHit=true; end;  end;  end;  end;  else if DS>8672 then if not (DS>10802) then if BitXOR(DT,13146)==12781 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-153)%256,86)),Inst[2],Inst[1];_mHit=true; else local _ra = (BitXOR(Inst[4],49604));if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 end;  else if 12278>=DS then local _A=BitXOR(Inst[4],153);Stk[_A+1],Stk[_A]=_VMC(InstrPoint,PFn,Inst[1],47900,(Stk[_A+1]+70)%RT_[11],nil,26736,nil,Inst[2],PKey); else if DS>15602 then if BitXOR(DT,30073)==55655 then _ma0,_mb0,_mc0=((Inst[4]-152)%256),Inst[2],((Inst[1]-202)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[2]-246)%256,159)),((Inst[1]-232)%256),(BitXOR((Inst[4]-41)%256,135));_mHit=true; end;  else if (DS+50)~=15652 then _ma0,_mb0,_mc0=((Inst[1]-130)%256),((Inst[4]-44)%256),(BitXOR(Inst[2],241));_mHit=true; else Stk[(Inst[4]-111)%65536]=Env[Z_(Inst[2],PAcc,PKey,SKey,InstrPoint,43602,CPool,PFn,7471)]; end;  end;  end;  end;  else if DS<=4646 then if not (4004>=DS) then local _uc=(BitXOR(Inst[4],58));local _np=_VMC(CTag,Proto,PKey,26325,Inst[2],_uc,1009,Deserialize,PAcc,InstrPoint);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[40])%65536)%512)==63 then local _r=Mvm[2];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[2]] or {Upvalues,Mvm[2]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[(BitXOR((Inst[1]-238)%256,124))]=Wrap(0,nil,NewUvals,5011,0,Env,_np); else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-153)%256,216)),Inst[2],(BitXOR((Inst[1]-160)%256,193));_mHit=true; end;  else if DS>7106 then _ma0,_mb0,_mc0=(BitXOR(Inst[2],183)),(BitXOR((Inst[4]-246)%256,220)),Inst[1];_mHit=true; else _ma0,_mb0,_mc0=((Inst[2]-117)%256),(BitXOR((Inst[4]-67)%256,125)),(BitXOR(Inst[1],90));_mHit=true; end;  end;  end;  end;  else if not (DS>46880) then if 36392>=DS then if (DS+20)<=33724 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-24)%256,104)),Inst[2],(BitXOR(Inst[1],183));_mHit=true; else if 35300>=DS then if DS>33956 then InstrPoint=InstrPoint+1;local _si=Instr[InstrPoint];Stk[BitXOR(_si[4],40)]=Stk[_si[2]]-Z_(_si[1],PAcc,PKey,SKey,InstrPoint,55539,CPool,PFn,39027); else _ma0,_mb0,_mc0=((Inst[4]-201)%256),Inst[2],Inst[1];_mHit=true; end;  else if 36008<DS then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-115)%256,46)),(BitXOR((Inst[2]-52)%256,156)),(BitXOR(Inst[1],84));_mHit=true; else local A = Inst[4];local B = Inst[2];if _ce then _ce[6]=2;_ce[7]=A;_ce[8]=B;end;local Step = Stk[A + 2];local Index = Stk[A] + Step;Stk[A] = Index;if (Step > 0) then 	if (Index <= Stk[A+1]) then
		InstrPoint = B;
		Stk[A+3] = Index;
	end
elseif (Index >= Stk[A+1]) then
	InstrPoint = B;
	Stk[A+3] = Index;
end
 end;  end;  end;  else if 42314>=DS then if not (DS>36494) then _ma0,_mb0,_mc0=((Inst[4]-245)%256),Inst[2],Inst[1];_mHit=true; else if not (39968>=DS) then _ma0,_mb0,_mc0=(BitXOR(Inst[1],91)),((Inst[2]-100)%256),((Inst[4]-27)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-164)%256,241)),(BitXOR(Inst[4],90)),(BitXOR((Inst[2]-200)%256,218));_mHit=true; end;  end;  else if 43700>=DS then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-204)%256,198)),(BitXOR(Inst[4],133)),(BitXOR((Inst[2]-153)%256,201));_mHit=true; else if (DT+DS)==86951 then Stk[BitXOR(Inst[4],222)]=Stk[BitXOR(Inst[2],18)]; else local A = ((Inst[4]-63)%256)
Stk[A] = Stk[A](Stk[A + 1])  end;  end;  end;  end;  else if 53306>=DS then if DS<=49682 then if DS>47666 then local A = (BitXOR(Inst[1],109))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR((Inst[2]-66)%256,164))))  else local A = ((Inst[2]-38627)%65536)
local Limit = ((Inst[4]-23556)%65536)
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; end;  else if DS>52304 then if DS<=52364 then if Lupvals then _CloseUV(Lupvals,Stk,(BitXOR((Inst[4]-147)%256,143))) end; else _ma0,_mb0,_mc0=(BitXOR(Inst[2],240)),((Inst[1]-165)%256),Inst[4];_mHit=true; end;  else if not (50168>=DS) then local _a=Inst[4];local _r1,_r2=CoYield(Stk[_a]);Stk[_a]=_r1;Stk[_a+1]=_r2; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],28729)),((Inst[2]-32154)%65536),((Inst[1]-29964)%65536);_mHit=true; end;  end;  end;  else if not (DS>55796) then if not (DS>54194) then _ma0,_mb0,_mc0=(BitXOR(Inst[1],95)),((Inst[2]-222)%256),Inst[4];_mHit=true; else if (DT+DS)==82276 then local A = (BitXOR((Inst[2]-15511)%65536,52259))
local Limit = ((Inst[4]-30595)%65536)
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[1],7026))));
else
	local Results = { Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[1],7026)))) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else _ma0,_mb0,_mc0=(BitXOR(Inst[2],121)),((Inst[4]-161)%256),(BitXOR(Inst[1],165));_mHit=true; end;  end;  else if DS>56972 then if not (57290>=DS) then _ma0,_mb0,_mc0=((Inst[4]-159)%256),(BitXOR(Inst[2],223)),(BitXOR((Inst[1]-119)%256,178));_mHit=true; else local _np=_VMC(CTag,Proto,PKey,26325,BitXOR(Inst[2],92),0,27005,Deserialize,PAcc,InstrPoint);Stk[BitXOR(Inst[4],65)]=Wrap(0,nil,nil,24527,0,Env,_np); end;  else if 56096<DS then local A = (BitXOR((Inst[2]-9663)%65536,54556))
Stk[A](Stk[A + 1]) else Stk[Inst[4]]=BitXOR((Inst[2]-147)%65536,215); end;  end;  end;  end;  end;  end;  else if _dsh==4 then if 28825>=DS then if 12049>=DS then if (DS+98)<=4263 then if 445>=DS then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-95)%256,178)),Inst[2],Inst[1];_mHit=true; else if 721>=DS then if not (511>=DS) then local A = ((Inst[4]-160)%256)
Stk[A] = Stk[A](Unpack(Stk, A + 1, ((Inst[1]-174)%256)))  else local A = Inst[4];
local B = Inst[2];
local C = Inst[1];
if _ce and (C == 2 or C == 1) then _ce[6]=3;_ce[7]=A;_ce[8]=B;_ce[9]=C;end;
local CB = A + 2;
local _it = Stk[A];
if Type(_it) ~= 'function' then
	local _mt = _hcNk[20](_it);
	if Type(_mt) == 'table' and _mt['__ite'..'r'] ~= nil then
		local _nf, _ns, _ni = _mt['__ite'..'r'](_it);
		Stk[A], Stk[A + 1], Stk[CB] = _nf, _ns, _ni;
		_it = _nf;
	elseif Type(_it) == 'table' and (Type(_mt) ~= 'table' or _mt[Char(95)..'_call'] == nil) then
		Stk[A + 1] = _it;
		Stk[CB] = nil;
		_it = _hcNk[19];
		Stk[A] = _it;
	end;
end;
if C == 2 then
	local R, R2 = _it(Stk[A + 1], Stk[CB]);
	Stk[CB + 1] = R;
	Stk[CB + 2] = R2;
	if R ~= nil then
		Stk[CB] = R;
		InstrPoint = B;
	else
		InstrPoint = InstrPoint + 1;
	end;
elseif C == 1 then
	local R = _it(Stk[A + 1], Stk[CB]);
	Stk[CB + 1] = R;
	if R ~= nil then
		Stk[CB] = R;
		InstrPoint = B;
	else
		InstrPoint = InstrPoint + 1;
	end;
else
	local Result = {_it(Stk[A + 1], Stk[CB])};
	for Idx = 1, C do 
		Stk[CB + Idx] = Result[Idx];
	end;
	local R = Result[1];
	if R ~= nil then 
		Stk[CB] = R;
		InstrPoint = B;
	else
		InstrPoint = InstrPoint + 1;
	end;
end; end;  else if BitXOR(DT,47961)==3393 then Stk[Inst[4]][Stk[Inst[2]]]=Stk[BitXOR(Inst[1],80)]; else _ma0,_mb0,_mc0=(BitXOR((Inst[2]-246)%256,145)),((Inst[4]-183)%256),((Inst[1]-103)%256);_mHit=true; end;  end;  end;  else if DS<=6409 then if BitXOR(DS,41098)==46125 then local _A=BitXOR(Inst[4],103);Stk[_A+1],Stk[_A]=_VMC(InstrPoint,PFn,Inst[1],47900,(Stk[_A+1]+9)%RT_[11],nil,43592,nil,Inst[2],PKey); else _ma0,_mb0,_mc0=((Inst[2]-56320)%65536),((Inst[1]-46580)%65536),(BitXOR(Inst[4],15799));_mHit=true; end;  else if not (DS>8215) then if (DS+328)~=8543 then Stk[(Inst[4]-230)%65536]=Env[Z2_(CPool,SKey,PKey,PAcc,Inst[2],25906,PFn,InstrPoint,37773)]; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-103)%256,128)),Inst[2],Inst[1];_mHit=true; end;  else if not (DS>9745) then _ma0,_mb0,_mc0=((Inst[1]-33)%256),Inst[2],Inst[4];_mHit=true; else if (DT+DS)==13434 then local A = Inst[4]
local Results, Limit;
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Results, Limit = _R(Stk[A](Unpack(_ab, 1, _aN)));
else
	Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, Top)));
end;
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-108)%256,237)),Inst[2],(BitXOR((Inst[4]-33)%256,237));_mHit=true; end;  end;  end;  end;  end;  else if not (DS>19999) then if 14983>=DS then if DS<=14017 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A=Inst[4];do return Stk[A](Unpack(Stk,A+1,Inst[2])) end; else _ma0,_mb0,_mc0=((Inst[4]-31)%256),Inst[2],Inst[1];_mHit=true; end;  else if (DS+69)<=18658 then if BitXOR(DT,34692)==47531 then local _uc=(BitXOR((Inst[4]-179)%256,51));local _np=_VMC(CTag,Proto,PKey,26325,Inst[2],_uc,26408,Deserialize,PAcc,InstrPoint);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[40])%65536)%512)==63 then local _r=Mvm[2];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[2]] or {Upvalues,Mvm[2]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[((Inst[1]-150)%256)]=Wrap(0,nil,NewUvals,31697,0,Env,_np); else _ma0,_mb0,_mc0=((Inst[1]-73)%256),Inst[2],(BitXOR((Inst[4]-103)%256,239));_mHit=true; end;  else if DS<=18937 then local A = (BitXOR(Inst[4],184))
Stk[A] = Stk[A](Stk[A + 1])  else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-5951)%65536,34113)),(BitXOR((Inst[1]-65278)%65536,45022)),(BitXOR(Inst[2],14918));_mHit=true; end;  end;  end;  else if 23281>=DS then if not (DS>21541) then if DS<=20965 then InstrPoint=InstrPoint+1;local _si=Instr[InstrPoint];Stk[BitXOR(_si[4],22)]=Stk[_si[2]]-Z3_(PFn,PKey,25486,PAcc,CPool,InstrPoint,_si[1],SKey,31482); else _ma0,_mb0,_mc0=((Inst[4]-15745)%65536),(BitXOR(Inst[1],37158)),((Inst[2]-5333)%65536);_mHit=true; end;  else if (DT+DS)==72867 then local A = ((Inst[4]-20402)%65536)
Stk[A](Stk[A + 1]) else _ma0,_mb0,_mc0=((Inst[1]-116)%256),Inst[2],(BitXOR((Inst[4]-68)%256,199));_mHit=true; end;  end;  else if not (DS>26857) then if (DT+DS)==83077 then local A = ((Inst[4]-204)%256)
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; else local _ra = (BitXOR((Inst[1]-23418)%65536,55869));if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 end;  else if (DS+498)~=29323 then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-39)%256,211)),((Inst[4]-188)%256),Inst[2];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-173)%256,209)),Inst[2],(BitXOR(Inst[1],28));_mHit=true; end;  end;  end;  end;  end;  else if DS>44101 then if 48235>=DS then if DS<=45865 then if DS>45271 then if BitXOR(DT,59140)==44012 then local A = ((Inst[4]-595)%65536)
local Results, Limit;
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Results, Limit = _R(Stk[A](Unpack(_ab, 1, _aN)));
else
	Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, Top)));
end;
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; else local A = (BitXOR((Inst[4]-16116)%65536,17096))
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, ((Inst[2]-30277)%65536))))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; end;  else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-156)%256,63)),Inst[2],Inst[1];_mHit=true; end;  else if not (DS>46189) then _ma0,_mb0,_mc0=(BitXOR(Inst[4],58)),Inst[2],Inst[1];_mHit=true; else if BitXOR(DS,17448)==62347 then _ma0,_mb0,_mc0=((Inst[4]-217)%256),(BitXOR(Inst[2],41)),(BitXOR(Inst[1],250));_mHit=true; else _ma0,_mb0,_mc0=((Inst[4]-41650)%65536),(BitXOR(Inst[1],53623)),((Inst[2]-16862)%65536);_mHit=true; end;  end;  end;  else if not (DS>50647) then if 48841>=DS then local A = ((Inst[1]-2739)%65536)
Stk[A](Stk[A + 1]) else if DS<=49909 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],154)),(BitXOR((Inst[4]-226)%256,238)),(BitXOR(Inst[2],191));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-229)%256,120)),((Inst[2]-71)%256),(BitXOR(Inst[4],79));_mHit=true; end;  end;  else if DS>52327 then if 52429>=DS then _ma0,_mb0,_mc0=((Inst[4]-29)%256),Inst[2],Inst[1];_mHit=true; else if not (52609>=DS) then local A = ((Inst[1]-58)%256);
local B = Inst[2];
local C = (BitXOR((Inst[4]-15)%256,179));
if _ce and (C == 2 or C == 1) then _ce[6]=3;_ce[7]=A;_ce[8]=B;_ce[9]=C;end;
local CB = A + 2;
local _it = Stk[A];
if Type(_it) ~= 'function' then
	local _mt = _hcNk[20](_it);
	if Type(_mt) == 'table' and _mt[Char(95)..'_iter'] ~= nil then
		local _nf, _ns, _ni = _mt[Char(95)..'_iter'](_it);
		Stk[A], Stk[A + 1], Stk[CB] = _nf, _ns, _ni;
		_it = _nf;
	elseif Type(_it) == 'table' and (Type(_mt) ~= 'table' or _mt[Char(95)..'_call'] == nil) then
		Stk[A + 1] = _it;
		Stk[CB] = nil;
		_it = _hcNk[19];
		Stk[A] = _it;
	end;
end;
if C == 2 then
	local R, R2 = _it(Stk[A + 1], Stk[CB]);
	Stk[CB + 1] = R;
	Stk[CB + 2] = R2;
	if R ~= nil then
		Stk[CB] = R;
		InstrPoint = B;
	else
		InstrPoint = InstrPoint + 1;
	end;
elseif C == 1 then
	local R = _it(Stk[A + 1], Stk[CB]);
	Stk[CB + 1] = R;
	if R ~= nil then
		Stk[CB] = R;
		InstrPoint = B;
	else
		InstrPoint = InstrPoint + 1;
	end;
else
	local Result = {_it(Stk[A + 1], Stk[CB])};
	for Idx = 1, C do 
		Stk[CB + Idx] = Result[Idx];
	end;
	local R = Result[1];
	if R ~= nil then 
		Stk[CB] = R;
		InstrPoint = B;
	else
		InstrPoint = InstrPoint + 1;
	end;
end; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],170)),Inst[1],Inst[2];_mHit=true; end;  end;  else if (DS+262)>51071 then if DS<=50953 then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-36)%256,43)),(BitXOR((Inst[4]-92)%256,186)),(BitXOR(Inst[2],111));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[2],189)),((Inst[1]-28)%256),(BitXOR(Inst[4],52));_mHit=true; end;  else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-136)%256,53)),Inst[2],((Inst[4]-71)%256);_mHit=true; end;  end;  end;  end;  else if (DS+399)>36172 then if DS>40201 then if (DS+56)<=42633 then if (DT+DS)==64971 then local A = (BitXOR((Inst[1]-46310)%65536,9625))
local Limit = (BitXOR(Inst[2],15972))
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else _ma0,_mb0,_mc0=(BitXOR(Inst[1],40305)),((Inst[2]-4834)%65536),(BitXOR((Inst[4]-36261)%65536,5225));_mHit=true; end;  else if (DT+DS)==78688 then local A=BitXOR(Inst[4],160);Stk[A]=Stk[A](Unpack(Stk,A+1,Top)); else local _ra = Inst[4];if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 end;  end;  else if 36385>=DS then _ma0,_mb0,_mc0=(BitXOR(Inst[1],64)),(BitXOR(Inst[2],67)),((Inst[4]-57)%256);_mHit=true; else if BitXOR(DT,52596)==32940 then _ma0,_mb0,_mc0=(BitXOR((Inst[2]-142)%256,116)),(BitXOR(Inst[4],69)),(BitXOR((Inst[1]-192)%256,10));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],155)),((Inst[2]-154)%256),Inst[1];_mHit=true; end;  end;  end;  else if DS<=29671 then _ma0,_mb0,_mc0=((Inst[4]-116)%256),(BitXOR(Inst[1],6)),((Inst[2]-100)%256);_mHit=true; else if DS<=32101 then if 30109<DS then Stk[Inst[4]]=BitXOR((Inst[2]-250)%65536,227); else _ma0,_mb0,_mc0=(BitXOR((Inst[2]-19)%256,237)),(BitXOR(Inst[1],157)),Inst[4];_mHit=true; end;  else if BitXOR(DS,6015)==40510 then local A = (BitXOR((Inst[1]-101)%256,51))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[2],39))))  else local _a=((Inst[2]-198)%256);local _r1,_r2=CoYield(Stk[_a]);Stk[_a]=_r1;Stk[_a+1]=_r2; end;  end;  end;  end;  end;  end;  else if DS>26704 then if DS>40120 then if DS>46090 then if not (DS>50050) then if (DS+9)<=49285 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-210)%256,100)),((Inst[2]-48)%256),(BitXOR((Inst[1]-179)%256,66));_mHit=true; else if not (49396>=DS) then _ma0,_mb0,_mc0=(BitXOR((Inst[2]-214)%256,66)),(BitXOR(Inst[1],64)),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[1],7695)),(BitXOR(Inst[4],46416)),(BitXOR(Inst[2],34991));_mHit=true; end;  end;  else if 55984>=DS then if (DS+176)~=56160 then _ma0,_mb0,_mc0=((Inst[4]-207)%256),Inst[2],((Inst[1]-180)%256);_mHit=true; else local _ra = ((Inst[1]-58809)%65536);if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 end;  else if BitXOR(DS,62731)==10557 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-62)%256,54)),(BitXOR((Inst[1]-9)%256,195)),(BitXOR((Inst[2]-162)%256,75));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-96)%256,38)),(BitXOR((Inst[2]-244)%256,15)),(BitXOR(Inst[1],113));_mHit=true; end;  end;  end;  else if 41542>=DS then if (DS+114)~=41656 then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-15)%256,91)),(BitXOR((Inst[2]-219)%256,179)),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-103)%256,45)),(BitXOR((Inst[2]-76)%256,72)),((Inst[4]-114)%256);_mHit=true; end;  else if BitXOR(DS,62641)==22845 then local A = (BitXOR(Inst[2],17602))
Stk[A](Stk[A + 1]) else _ma0,_mb0,_mc0=((Inst[2]-212)%256),((Inst[4]-180)%256),Inst[1];_mHit=true; end;  end;  end;  else if not (DS>33730) then if DS>31966 then if DS<=33064 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],1)),((Inst[2]-180)%256),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-29)%256,149)),((Inst[2]-228)%256),Inst[1];_mHit=true; end;  else if 28594<DS then local A = Inst[4]
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; else local _jb=Inst[2];if _ce then _ce[6]=1;_ce[7]=_jb;end;InstrPoint=_jb; end;  end;  else if not (DS>34498) then if DS>34336 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-157)%256,141)),((Inst[1]-122)%256),((Inst[2]-86)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-7165)%65536,34288)),(BitXOR(Inst[2],58489)),((Inst[1]-12896)%65536);_mHit=true; end;  else if 36790>=DS then if 35806<DS then _ma0,_mb0,_mc0=(BitXOR(Inst[4],249)),Inst[2],Inst[1];_mHit=true; else local A = ((Inst[2]-27462)%65536);
local T = Stk[A];
local Off = ((BitXOR((Inst[4]-5844)%65536,3982)) - 1) * 50 - A;
for Idx = A + 1, (BitXOR((Inst[1]-41802)%65536,48395)) do
	T[Off + Idx] = Stk[Idx];
end; end;  else if 38992<DS then _ma0,_mb0,_mc0=((Inst[4]-14)%256),(BitXOR((Inst[1]-99)%256,227)),(BitXOR(Inst[2],193));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],92)),(BitXOR((Inst[2]-75)%256,110)),Inst[1];_mHit=true; end;  end;  end;  end;  end;  else if not (DS>13252) then if DS<=9922 then if 5860>=DS then if not (5686>=DS) then local A = (BitXOR(Inst[2],98))
Stk[A] = Stk[A](Stk[A + 1])  else Stk[Inst[4]][Stk[Inst[2]]]=Stk[BitXOR(Inst[1],87)]; end;  else if (DS+497)~=10419 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],178)),((Inst[4]-148)%256),(BitXOR(Inst[2],217));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-91)%256,102)),Inst[2],(BitXOR(Inst[4],202));_mHit=true; end;  end;  else if not (DS>10540) then if (DT+DS)==52126 then local A = ((Inst[2]-34853)%65536)
Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[4],35542)))) else _ma0,_mb0,_mc0=((Inst[2]-89)%256),((Inst[1]-226)%256),Inst[4];_mHit=true; end;  else if 10570>=DS then local A = ((Inst[4]-209)%256)
Stk[A] = Stk[A]() else if DS>11950 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-103)%256,36)),(BitXOR((Inst[1]-248)%256,128)),((Inst[2]-157)%256);_mHit=true; else local A = (BitXOR(Inst[2],120))
Stk[A] = Stk[A](Stk[A + 1])  end;  end;  end;  end;  else if not (DS>17620) then if 13282>=DS then local A=Inst[4];local B=Stk[Inst[2]];Stk[A+1]=B;Stk[A]=B[Z3_(PFn,PKey,46926,PAcc,CPool,InstrPoint,Inst[1],SKey,16794)]; else if DS>15922 then if DS<=17218 then local A = ((Inst[4]-25934)%65536)
local Limit = (BitXOR(Inst[2],39153))
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-124)%256,105)),((Inst[2]-114)%256),(BitXOR(Inst[4],136));_mHit=true; end;  else if not (15292>=DS) then _ma0,_mb0,_mc0=((Inst[2]-199)%256),((Inst[1]-168)%256),Inst[4];_mHit=true; else Stk[(Inst[4]-228)%65536]=Env[Z1_(Inst[2],1123,CPool,InstrPoint,PAcc,SKey,PKey,8002,PFn)]; end;  end;  end;  else if 21466>=DS then if 20062>=DS then Stk[Inst[4]]=BitXOR((Inst[2]-206)%65536,33); else if (DT+DS)==36782 then _ma0,_mb0,_mc0=((Inst[4]-195)%256),Inst[2],((Inst[1]-68)%256);_mHit=true; else local A = Inst[4]
Stk[A](Stk[A + 1]) end;  end;  else if (DS+380)<=25326 then if DS<=23890 then _ma0,_mb0,_mc0=Inst[4],Inst[2],Inst[1];_mHit=true; else _ma0,_mb0,_mc0=((Inst[4]-180)%256),(BitXOR((Inst[1]-109)%256,19)),Inst[2];_mHit=true; end;  else if (DT+DS)==39585 then local A = (BitXOR((Inst[2]-56528)%65536,29077));
local T = Stk[A];
local Off = (((Inst[1]-8911)%65536) - 1) * 50 - A;
for Idx = A + 1, ((Inst[4]-46495)%65536) do
	T[Off + Idx] = Stk[Idx];
end; else _ma0,_mb0,_mc0=((Inst[4]-167)%256),(BitXOR(Inst[1],86)),(BitXOR(Inst[2],25));_mHit=true; end;  end;  end;  end;  end;  end;  end  end  end  end  
			if _mHit then local _ck=Enum+1;local _rl=_hcNk[12][_ck];if _ce and _rl and _rl>0 and _mKeys and _cw==_hcNk[15] and _cw~=0 then local _psl=(_rl>=128 and 4 or 0)+((Enum+DT)%4)+1;local _mpk=_mKeys[_psl];local _mf=_mKeys[9];local _fck=(_mpk and _mf) and (_mf*2048+_ck) or nil;local _fn=_fck and _hcNk[13][_fck] or nil;if _fn and _hcNk[14][_fck]==_mpk then _ce[6]=_fn;_ce[7]=_ma0;_ce[8]=_mb0;_ce[9]=_mc0;_ce[10]=_psl;_ce[11]=_mpk;_ce[12]=nil;_ce[13]=nil;_ce[14]=nil;_ce[15]=nil;_ce[16]=nil;_ce[17]=nil;_ce[18]=nil;InstrPoint=_MVM_EXEC(CPool,PFn,_fn,_mc0,Upvalues,61958,_mb0,Env,InstrPoint,_ma0,PKey,Stk,SKey,PAcc,CTag); else InstrPoint=_MVM_RUN(_ma0,Stk,PKey,_mKeys,PFn,_ce,InstrPoint,CTag,Env,28448,SKey,DT,Upvalues,PAcc,_mc0,Enum,42569,CPool,_mb0); end;else InstrPoint=_MVM_RUN(_ma0,Stk,PKey,_mKeys,PFn,_ce,InstrPoint,CTag,Env,28448,SKey,DT,Upvalues,PAcc,_mc0,Enum,42569,CPool,_mb0); end;end;end;if PathReg and not _trk and _cw==_c1[4] and _cw==_hcNk[9] and _cw~=0 then local _nx=_ctxC[InstrPoint+1];local _hp=0;while _nx and _nx[6]==4 and _nx[1]==Stk[PathReg] and (not _nx[10] or _cw==_coCw) and _hp<4 do Stk[PathReg]=_nx[7];InstrPoint=_nx[8]-_cw;_lt=_lt-_nx[9]-1;_nx=_ctxC[InstrPoint+1];_hp=_hp+1;end;end;
			InstrPoint	= InstrPoint + 1;
		end;
    end;
	return _wf;
end;	


  _mkSt = function(pk,_zd2,_zd1,pfn,ct)
    local sl = {};
    local fl = (pk * KP_[8] + ct * KP_[91] + (pfn[1] % 58229) + _chkWit(pk,58119,4640,ct,false) * KP_[93]) % 58229;
    local _obj = Setmetatable({}, {
      [Char(95)..'_newindex'] = function(self, k, v)
        sl[k] = v;
        fl = (fl * KP_[76] + k * 131 + (v % 58229)) % 58229;
        _stW[self] = (_stW[self] or 0) + 1;
      end,
      ['__'..'index'] = function(_, k)
        if k == 5 then return fl end;
        return ((sl[k] or 0) + BitXOR(fl, (k * KP_[21]) % 58229)) % 58229;
      end,
      [Char(95)..'_metatable'] = false
    });
    _stW[_obj] = 0;
    return _obj;
  end;
  do
  local _kMx1, _kMx2 = KP_[94], KP_[92];
  local _kA0, _kA1, _kA2, _kA3, _kA4, _kA5, _kA6 = KP_[109], KP_[6], KP_[97], KP_[25], KP_[102], KP_[28], KP_[101];
  local _kB0, _kB1, _kB2, _kB3, _kB4, _kB5, _kB6 = KP_[45], KP_[116], KP_[24], KP_[114], KP_[22], KP_[4], KP_[2];
  local _loM, _hiM = POW2_[21], POW2_[23];
  local _rlM, _htM, _hs1, _hs2, _hs3 = POW2_[5], POW2_[3], POW2_[3], POW2_[11], POW2_[19];
  local _iLoM, _i256, _i65536, _iHs1, _iHs2, _iHs3 = 1 / _loM, 0.00390625, 1 / 65536, 1 / _hs1, 1 / _hs2, 1 / _hs3;
  _mx = function(acc,k2,k1,_zd1)
    local a = acc or 0;
    local lo = a % _loM;
    local hi = (a - lo) * _iLoM;
    local x0 = BitXOR(lo, ((k1 or 0) * _kMx1) % _loM);
    local x1 = BitXOR(hi, ((k2 or 0) * _kMx2) % _hiM);
    local x0b = x0 % 256;
    local s0 = WB_INV_[x0b + 1];
    local s1 = WB_INV_[(((x0 - x0b) * _i256) % 256) + 1];
    local s2 = WB_INV_[((((x0 - (x0 % 65536)) * _i65536) % _rlM) + (x1 % _htM) * _rlM) + 1];
    local s3 = WB_INV_[(((x1 - (x1 % _hs1)) * _iHs1) % 256) + 1];
    local s4 = WB_INV_[((((x1 - (x1 % _hs2)) * _iHs2) + ((x1 - (x1 % _hs3)) * _iHs3) * 17) % 256) + 1];
    local ma = (s0*_kA0+s1*_kA1+s2*_kA2+s3*_kA3+s4*_kA4+(x0%59123)*_kA5+(x1%59123)*_kA6) % POW2_[29];
    local mb = (s0*_kB0+s1*_kB1+s2*_kB2+s3*_kB3+s4*_kB4+(x0%59123)*_kB5+(x1%59123)*_kB6) % POW2_[29];
    return ma, mb;
  end;
  end;
  _mkPf = function(ct,pk,_zd1,sig,_zd2)
    local s0 = sig or 0;
    local p0 = pk or 1;
    local c0 = ct or 1;
    return Setmetatable({}, {
      __call = function(_, a, b, c)
        local a0 = a or 0;
        local x = (a0 + s0 + p0 * KP_[43]) % RT_[11];
        local ma, mb = _mx(x,((c or 0) % 65536) + (s0 % 65536),((b or 0) % 65536) + (c0 % 65536),18045);
        return (BitXOR(ma, mb) + ((s0 * KP_[79]) % 4294416683) + WB_KEY_[((a0 + s0 + p0) % 32) + 1] * 59123) % RT_[11];
      end,
      [Char(95)..'_index'] = function(_, k)
        if k == 1 then return s0 end;
        return BitXOR(s0, (k * KP_[51]) % POW2_[29]);
      end,
      [Char(95)..'_metatable'] = false
    });
  end;

Deserialize = function(MyCid,_zd1,BlobSeed,Subtree,BlobSeedB)
    if not Byte(Subtree, 4) then error('Lm') end
    local bLen = Byte(Subtree, 1) + Byte(Subtree, 2) * 256 + Byte(Subtree, 3) * 65536 + Byte(Subtree, 4) * POW2_[24];
    if bLen < 0 or (4 + bLen) > #Subtree then error('Lm') end
    local EncBody = Sub(Subtree, 5, 4 + bLen);
    local ChildPos = 5 + bLen;
    local BodyStr = EncBody;
    if true then
        local stA = BlobSeed % 4294416683;
        local stB = (BlobSeedB or 0) % 4294058281;
        for _wr = 1, 4 do
            local _swB = (stB % 65536) * 65536 + Floor(stB / 65536);
            local _tA = (BitXOR(stA, _swB) * 58723 + stB + _wr * 59563) % 4294416683;
            local _swA = (_tA % 65536) * 65536 + Floor(_tA / 65536);
            local _tB = (BitXOR(stB, _swA) * 62431 + _tA + _wr * 42211) % 4294058281;
            stA = _tA;
            stB = _tB;
        end;
        local _mMask = (129 + (stA % 251) + (stB % 251)) % 256;
        local bMul, bAdd, bMulB, bAddB = KP_[61], KP_[65], KP_[55], KP_[77];
        if HasBuf and HasB32 then
            local bFrom, bCreate, bRu32, bWu32, bRu8, bWu8, bRstr = _BF_[3], _BF_[1], _BF_[15], _BF_[14], _BF_[11], _BF_[9], _BF_[12];
            local bxor, _wk, _bi = B32Xor, WB_KEY_, WB_BINV_;
            local _ib = bFrom(EncBody);
            local _ob = bCreate(bLen);
            local _full4 = bLen - (bLen % 4);
            local _p24, _p32 = POW2_[24], POW2_[32];
            local j = 0;
            while j < _full4 do
                local cw = bRu32(_ib, j);
                local s0 = _bi[(stA + j) % 256 + 1];
                local s1 = _bi[(stB + s0) % 256 + 1];
                local k32 = (bxor(stA, stB) + _wk[(stA + stB + j * 5) % 32 + 1] * 65793 + s0 * _p24 + s1 * 256) % _p32;
                local pw = bxor(cw, k32);
                bWu32(_ob, j, pw);
                local nA = (stA * bMul + pw + (stB % 65536) * 257 + s0 + bAdd) % 4294416683;
                local nB = (stB * bMulB + cw + (stA % 65536) * 257 + s1 + bAddB) % 4294058281;
                stA = nA;
                stB = nB;
                j = j + 4;
            end;
            while j < bLen do
                local cb = bRu8(_ib, j);
                local s0 = _bi[(stA + j) % 256 + 1];
                local s1 = _bi[(stB + s0) % 256 + 1];
                local k = (s0 + s1 + _wk[(stA + stB + j * 5) % 32 + 1] + j * bAdd) % 256;
                local p = bxor(_bi[cb + 1], k);
                bWu8(_ob, j, p);
                local nA = (stA * bMul + p + (stB % 65536) * 257 + s0 + bAdd) % 4294416683;
                local nB = (stB * bMulB + cb + (stA % 65536) * 257 + s1 + bAddB) % 4294058281;
                stA = nA;
                stB = nB;
                j = j + 1;
            end
            BodyStr = bRstr(_ob, 0, bLen);
        else
            local out = {};
            local chr = CHR_;
            local _full4 = bLen - (bLen % 4);
            local _p24, _p32 = POW2_[24], POW2_[32];
            local _wk, _bi = WB_KEY_, WB_BINV_;
            local _inv8 = 0.00390625;
            local j = 0;
            while j < _full4 do
                local c0, c1, c2, c3 = Byte(EncBody, j + 1, j + 4);
                local cw = c0 + c1 * 256 + c2 * 65536 + c3 * _p24;
                local s0 = _bi[(stA + j) % 256 + 1];
                local s1 = _bi[(stB + s0) % 256 + 1];
                local k32 = (BitXOR(stA, stB) + _wk[(stA + stB + j * 5) % 32 + 1] * 65793 + s0 * _p24 + s1 * 256) % _p32;
                local pw = BitXOR(cw, k32);
                local b0 = pw % 256; local r1 = (pw - b0) * _inv8;
                local b1 = r1 % 256; local r2 = (r1 - b1) * _inv8;
                local b2 = r2 % 256; local b3 = (r2 - b2) * _inv8;
                out[j + 1] = chr[b0]; out[j + 2] = chr[b1]; out[j + 3] = chr[b2]; out[j + 4] = chr[b3];
                local nA = (stA * bMul + pw + (stB % 65536) * 257 + s0 + bAdd) % 4294416683;
                local nB = (stB * bMulB + cw + (stA % 65536) * 257 + s1 + bAddB) % 4294058281;
                stA = nA;
                stB = nB;
                j = j + 4;
            end;
            while j < bLen do
                local cb = Byte(EncBody, j + 1);
                local s0 = _bi[(stA + j) % 256 + 1];
                local s1 = _bi[(stB + s0) % 256 + 1];
                local k = (s0 + s1 + _wk[(stA + stB + j * 5) % 32 + 1] + j * bAdd) % 256;
                local p = BitXOR(_bi[cb + 1], k);
                out[j + 1] = chr[p];
                local nA = (stA * bMul + p + (stB % 65536) * 257 + s0 + bAdd) % 4294416683;
                local nB = (stB * bMulB + cb + (stA % 65536) * 257 + s1 + bAddB) % 4294058281;
                stA = nA;
                stB = nB;
                j = j + 1;
            end
            BodyStr = Concat(out);
        end
        local cMode = BitXOR(Byte(BodyStr, 1), _mMask);
        if cMode == 1 then
            BodyStr = LZSSDecompress(Sub(BodyStr, 2));
        elseif cMode == 0 then
            BodyStr = Sub(BodyStr, 2);
        else
            error('Lm')
        end
    end
    local Pos = 1;
    local BodyLen = #BodyStr;
    local BodyBuf = HasBuf and _BF_[3](BodyStr) or nil;
    local _bRu8, _bRu16, _bRu32, _bWu32, _bRstr, _bRf64, _fBuf;
    if BodyBuf then _bRu8, _bRu16, _bRu32, _bWu32, _bRstr, _bRf64 = _BF_[11], _BF_[6], _BF_[15], _BF_[14], _BF_[12], _BF_[19]; _fBuf = _bRf64 and (true and _hcNk[16] or _BF_[1](8)) or nil; end;
    local _nb = {};
    local gBits32, gBits8, gBits16, gVar, gInt, gFloat, gString, gSizet;
    gBits16 = function()
        if BodyBuf then
            if Pos + 1 > BodyLen then error('Lm') end
            local v = _bRu16(BodyBuf, Pos - 1);
            Pos = Pos + 2;
            return v;
        end;
        local W, X = Byte(BodyStr, Pos, Pos + 1);
        if not X then error('Lm') end
        Pos = Pos + 2;
        return (X*256) + W;
    end;
    gBits32 = function()
        if BodyBuf then
            if Pos + 3 > BodyLen then error('Lm') end
            local v = _bRu32(BodyBuf, Pos - 1);
            Pos = Pos + 4;
            return v;
        end;
        local W, X, Y, Z = Byte(BodyStr, Pos, Pos + 3);
        if not Z then error('Lm') end
        Pos = Pos + 4;
        return (Z*POW2_[24]) + (Y*65536) + (X*256) + W;
    end;
    gBits8 = function()
        if BodyBuf then
            if Pos > BodyLen then error('Lm') end
            local F = _bRu8(BodyBuf, Pos - 1);
            Pos = Pos + 1;
            return F;
        end;
        local F = Byte(BodyStr, Pos);
        if not F then error('Lm') end
        Pos = Pos + 1;
        return F;
    end;
    gVar = function()
        local b = gBits8();
        if b < 254 then return b;
        elseif b == 254 then return gBits16();
        else return gBits32(); end;
    end;
    gInt = function(cIdx, nB)
        local v;
        if true then
            local prof = MyCid % 4;
            local sMul = (prof == 0) and 17 or ((prof == 1) and 29 or ((prof == 2) and 43 or 59));
            local sAdd = (prof == 0) and 37 or ((prof == 1) and 71 or ((prof == 2) and 113 or 157));
            local nst = ((BlobSeed or 0) + (BlobSeedB or 0) * KP_[95] + MyCid * KP_[71] + cIdx * KP_[37] + prof * 9973) % 4294416683;
            local _invNd = 1 / 1024;
            if nB == 2 then
                local r0, r1;
                if BodyBuf then
                    if Pos + 1 > BodyLen then error('Lm') end;
                    r0, r1 = _bRu8(BodyBuf, Pos - 1), _bRu8(BodyBuf, Pos);
                    Pos = Pos + 2;
                else
                    r0, r1 = Byte(BodyStr, Pos, Pos + 1);
                    if not r1 then error('Lm') end;
                    Pos = Pos + 2;
                end;
                local _q0 = (nst - (nst % 1024)) * _invNd;
                local m0 = (WB_INV_[(_q0 % 256) + 1] + WB_KEY_[(nst % 32) + 1]) % 256;
                r0 = BitXOR(r0, m0);
                nst = (nst * KP_[34] + m0 + sAdd) % 4294416683;
                local _q1 = (nst - (nst % 1024)) * _invNd;
                local m1 = (WB_INV_[((_q1 + sMul) % 256) + 1] + WB_KEY_[((nst + 1) % 32) + 1]) % 256;
                r1 = BitXOR(r1, m1);
                return r0 + r1 * 256;
            else
                local r0, r1, r2, r3;
                if BodyBuf then
                    if Pos + 3 > BodyLen then error('Lm') end;
                    local p0 = Pos - 1;
                    r0, r1, r2, r3 = _bRu8(BodyBuf, p0), _bRu8(BodyBuf, p0 + 1), _bRu8(BodyBuf, p0 + 2), _bRu8(BodyBuf, p0 + 3);
                    Pos = Pos + 4;
                else
                    r0, r1, r2, r3 = Byte(BodyStr, Pos, Pos + 3);
                    if not r3 then error('Lm') end;
                    Pos = Pos + 4;
                end;
                _nb[1], _nb[2], _nb[3], _nb[4] = r0, r1, r2, r3;
                for b = 0, 3 do
                    local _q = (nst - (nst % 1024)) * _invNd;
                    local mk = (WB_INV_[((_q + b * sMul) % 256) + 1] + WB_KEY_[((nst + b) % 32) + 1]) % 256;
                    _nb[b + 1] = BitXOR(_nb[b + 1], mk);
                    nst = (nst * KP_[34] + mk + b + sAdd) % 4294416683;
                end;
                v = _nb[1] + _nb[2] * 256 + _nb[3] * 65536 + _nb[4] * POW2_[24];
                if v >= POW2_[31] then v = v - POW2_[32] end;
                return v;
            end;
        else
            if nB == 2 then return gBits16() end;
            v = gBits32();
            if v >= POW2_[31] then v = v - POW2_[32] end;
            return v;
        end;
    end;
    gFloat = function(cIdx)
        local Left, Right;
        if true then
            local prof = MyCid % 4;
            local sMul = (prof == 0) and 17 or ((prof == 1) and 29 or ((prof == 2) and 43 or 59));
            local sAdd = (prof == 0) and 37 or ((prof == 1) and 71 or ((prof == 2) and 113 or 157));
            local nst = ((BlobSeed or 0) + (BlobSeedB or 0) * KP_[95] + MyCid * KP_[71] + cIdx * KP_[37] + prof * 9973) % 4294416683;
            if BodyBuf then
                if Pos + 7 > BodyLen then error('Lm') end
                local p0 = Pos - 1;
                _nb[1], _nb[2], _nb[3], _nb[4], _nb[5], _nb[6], _nb[7], _nb[8] = _bRu8(BodyBuf, p0), _bRu8(BodyBuf, p0 + 1), _bRu8(BodyBuf, p0 + 2), _bRu8(BodyBuf, p0 + 3), _bRu8(BodyBuf, p0 + 4), _bRu8(BodyBuf, p0 + 5), _bRu8(BodyBuf, p0 + 6), _bRu8(BodyBuf, p0 + 7);
                Pos = Pos + 8;
            else
                local r0, r1, r2, r3, r4, r5, r6, r7 = Byte(BodyStr, Pos, Pos + 7);
                if not r7 then error('Lm') end
                Pos = Pos + 8;
                _nb[1], _nb[2], _nb[3], _nb[4], _nb[5], _nb[6], _nb[7], _nb[8] = r0, r1, r2, r3, r4, r5, r6, r7;
            end;
            local _invNd = 1 / 1024;
            for b = 0, 7 do
                local _q = (nst - (nst % 1024)) * _invNd;
                local mk = (WB_INV_[((_q + b * sMul) % 256) + 1] + WB_KEY_[((nst + b) % 32) + 1]) % 256;
                _nb[b + 1] = BitXOR(_nb[b + 1], mk);
                nst = (nst * KP_[34] + mk + b + sAdd) % 4294416683;
            end;
            Left = _nb[1] + _nb[2]*256 + _nb[3]*65536 + _nb[4]*POW2_[24];
            Right = _nb[5] + _nb[6]*256 + _nb[7]*65536 + _nb[8]*POW2_[24];
        else
            Left = gBits32();
            Right = gBits32();
        end;
        if _bRf64 and _fBuf then
            _bWu32(_fBuf, 0, Left);
            _bWu32(_fBuf, 4, Right);
            return _bRf64(_fBuf, 0);
        end;
        local IsNormal = 1;
        local Mantissa = (gBit(Right, 1, 20) * POW2_[32]) + Left;
        local Exponent = gBit(Right, 21, 31);
        local Sign = ((-1) ^ gBit(Right, 32));
        if (Exponent == 0) then
            if (Mantissa == 0) then
                return Sign * 0;
            else
                Exponent = 1;
                IsNormal = 0;
            end;
        elseif (Exponent == 2047) then
            return (Mantissa == 0) and (Sign * (1 / 0)) or (Sign * (0 / 0));
        end;
        return LDExp(Sign, Exponent - 1023) * (IsNormal + (Mantissa / (POW2_[32] * POW2_[20])));
    end;
    gString = function(Len)
        if (not Len) then
            Len = gSizet();
            if (Len == 0) then
                return '';
            end;
        end;
        if (Pos + Len - 1) > BodyLen then error('Lm') end
        local Res = BodyBuf and _bRstr(BodyBuf, Pos - 1, Len) or Sub(BodyStr, Pos, Pos + Len - 1);
        Pos = Pos + Len;
        return Res;
    end;
    gSizet = gVar;

    local Instrs = {};
    local Functions = {};
	local Lines = {};
    local Chunk = 
	{
		[15] = Instrs,
		[19] = Lines,
		[9] = Functions
	};
	local ConstCount = gVar()
    local Consts = {}

	if BodyBuf then
		local p0 = Pos - 1;
		local _bb, _bl = BodyBuf, BodyLen;
		for Idx = 1, ConstCount do
			if p0 >= _bl then error('Lm') end;
			local _ct = _bRu8(_bb, p0); p0 = p0 + 1;
			local Cons;
			if _ct == 5 then
				Pos = p0 + 1;
				Cons = gInt(Idx, 2);
				p0 = Pos - 1;
			elseif _ct == 8 then
				Pos = p0 + 1;
				Cons = gInt(Idx, 4);
				p0 = Pos - 1;
			elseif _ct == 3 then
				if p0 + 6 > _bl then error('Lm') end;
				local RawS = _bRstr(_bb, p0, 6); p0 = p0 + 6;
				Cons = { [1]=RawS, [2]=MyCid, [3]=Idx, [ZI_ST_TAG]=true };
			elseif _ct == 1 then
				if p0 + 7 > _bl then error('Lm') end;
				local RawS = _bRstr(_bb, p0, 7); p0 = p0 + 7;
				Cons = { [1]=RawS, [2]=MyCid, [3]=Idx, [ZI_ST_TAG]=true };
			elseif _ct == 2 then
				if p0 >= _bl then error('Lm') end;
				local _sl = _bRu8(_bb, p0); p0 = p0 + 1;
				if _sl == 254 then
					if p0 + 2 > _bl then error('Lm') end;
					_sl = _bRu16(_bb, p0); p0 = p0 + 2;
				elseif _sl == 255 then
					if p0 + 4 > _bl then error('Lm') end;
					_sl = _bRu32(_bb, p0); p0 = p0 + 4;
				end;
				if _sl == 0 then Cons = '';
				else
					if p0 + _sl > _bl then error('Lm') end;
					local RawS = _bRstr(_bb, p0, _sl); p0 = p0 + _sl;
					Cons = true and { [1]=RawS, [2]=MyCid, [3]=Idx, [ZI_ST_TAG]=true } or RawS;
				end;
			elseif _ct == 6 then
				if p0 >= _bl then error('Lm') end;
				local _sl = _bRu8(_bb, p0); p0 = p0 + 1;
				if _sl == 254 then
					if p0 + 2 > _bl then error('Lm') end;
					_sl = _bRu16(_bb, p0); p0 = p0 + 2;
				elseif _sl == 255 then
					if p0 + 4 > _bl then error('Lm') end;
					_sl = _bRu32(_bb, p0); p0 = p0 + 4;
				end;
				if p0 + _sl > _bl then error('Lm') end;
				local RawS = _sl == 0 and '' or _bRstr(_bb, p0, _sl); p0 = p0 + _sl;
				Cons = { [1]=RawS, [2]=MyCid, [3]=Idx, [ZI_ST_TAG]=2 };
			elseif _ct == 7 then
				Pos = p0 + 1;
				Cons = gFloat(Idx);
				p0 = Pos - 1;
			elseif _ct == 4 then
				if p0 >= _bl then error('Lm') end;
				Cons = (_bRu8(_bb, p0) ~= 0); p0 = p0 + 1;
			end;
			Consts[Idx] = Cons;
		end;
		Pos = p0 + 1;
	else
		for Idx=1, ConstCount do 
			local Type =gBits8();
			local Cons;
		
		if(Type==3) then
			local RawS = gString(6);
			Cons = { [1]=RawS, [2]=MyCid, [3]=Idx, [ZI_ST_TAG]=true };
		elseif(Type==4) then Cons = (gBits8() ~= 0);
		elseif(Type==2) then
			local RawS = gString();
			if true and #RawS > 0 then
				Cons = { [1]=RawS, [2]=MyCid, [3]=Idx, [ZI_ST_TAG]=true };
			else
				Cons = RawS;
			end;
		elseif(Type==6) then
			local RawS = gString();
			Cons = { [1]=RawS, [2]=MyCid, [3]=Idx, [ZI_ST_TAG]=2 };
		elseif(Type==5) then Cons = gInt(Idx, 2);
		elseif(Type==7) then Cons = gFloat(Idx);
		elseif(Type==1) then
			local RawS = gString(7);
			Cons = { [1]=RawS, [2]=MyCid, [3]=Idx, [ZI_ST_TAG]=true };
		elseif(Type==8) then Cons = gInt(Idx, 4);
		end;
			
			Consts[Idx] = Cons;
		end;
	end;
    Chunk[12] = Consts;
for Idx=1,gVar() do local cLen=gVar();if (ChildPos+cLen-1)>#Subtree then error('Lm') end;Functions[Idx-1]=Sub(Subtree,ChildPos,ChildPos+cLen-1);ChildPos=ChildPos+cLen;end;do local pr=gBits8();local kr=gBits8();local cf=gBits8();if pr>0 then Chunk[7]=pr-1 end;if kr>0 then Chunk[11]=kr-1 end;if cf%2==1 then Chunk[13]=true end;if Floor(cf/2)%2==1 then Chunk[16]=true end;Chunk[10]={gBits32(),gBits32(),gBits32(),gBits32(),[9]=gBits8()};if kr>0 then Chunk[10][5]=gBits32();Chunk[10][6]=gBits32();Chunk[10][7]=gBits32();Chunk[10][8]=gBits32();end;local _pp=gBits16();if _pp>0 then local _pb,_pe,_pu,_ps,_pc2=gBits8(),gBits8(),gBits16(),gBits8(),gBits8();Chunk[4]={_pp,_pb,_pe,_pu~=65535 and _pu or nil,_ps,_pc2};end;end;do
								local _icnt = gVar();
								local _opS = (KP_[38]) % 512;
								local _opSt = KP_[5];
								local _dl = _DLUT;
								if HasBuf and HasB32 then
									local bRu8, bRu16, bRu32 = _BF_[11], _BF_[6], _BF_[15];
									local bxor = B32Xor;
									local _inv16 = 1 / 65536;
									local p0 = Pos - 1;
									local _bb = BodyBuf;
									local _bl = BodyLen;
									for Idx=1,_icnt do
										if p0 >= _bl then error('Lm') end;
										local _di = _dl[bRu8(_bb, p0)]; p0 = p0 + 1;
										if _di then
											local Type, m1, m2, m3, _cm, _oh = _di[1], _di[2], _di[3], _di[4], _di[5], _di[6];
											local _en, _a, _b, _c;
											if _oh then
												if p0 >= _bl then error('Lm') end;
												local _op = _oh + bRu8(_bb, p0); p0 = p0 + 1;
												_en = bxor(bxor(_op, _opS), (Idx * _opSt) % 512);
												if m1 == 1 then
													if p0 + 2 > _bl then error('Lm') end;
													_a = Consts[bRu16(_bb, p0)]; p0 = p0 + 2;
												else
													if p0 >= _bl then error('Lm') end;
													_a = bRu8(_bb, p0); p0 = p0 + 1;
												end;
												if Type == 0 then
													if m2 == 1 then
														if p0 + 2 > _bl then error('Lm') end;
														_b = Consts[bRu16(_bb, p0)]; p0 = p0 + 2;
													else
														if p0 >= _bl then error('Lm') end;
														_b = bRu8(_bb, p0); p0 = p0 + 1;
													end;
													if m3 == 1 then
														if p0 + 2 > _bl then error('Lm') end;
														_c = Consts[bRu16(_bb, p0)]; p0 = p0 + 2;
													else
														if p0 >= _bl then error('Lm') end;
														_c = bRu8(_bb, p0); p0 = p0 + 1;
													end;
												else
													if p0 + 2 > _bl then error('Lm') end;
													_b = bRu16(_bb, p0); p0 = p0 + 2;
													if m2 == 1 then _b = Consts[_b] end;
													if Type == 3 then
														if m3 == 1 then
															if p0 + 2 > _bl then error('Lm') end;
															_c = Consts[bRu16(_bb, p0)]; p0 = p0 + 2;
														else
															if p0 >= _bl then error('Lm') end;
															_c = bRu8(_bb, p0); p0 = p0 + 1;
														end;
													end;
												end;
											else
												if p0 + 4 > _bl then error('Lm') end;
												local _oa = bRu32(_bb, p0); p0 = p0 + 4;
												local _op = _oa % 65536;
												_a = (_oa - _op) * _inv16;
												_en = bxor(bxor(_op, _opS), (Idx * _opSt) % 512);
												if (Type == 0) then
													if p0 + 4 > _bl then error('Lm') end;
													local _bc = bRu32(_bb, p0); p0 = p0 + 4;
													_b = _bc % 65536;
													_c = (_bc - _b) * _inv16;
												elseif(Type==1) then
													if p0 + 4 > _bl then error('Lm') end;
													_b = bRu32(_bb, p0); p0 = p0 + 4;
												elseif(Type==2) then
													if p0 + 4 > _bl then error('Lm') end;
													_b = bRu32(_bb, p0) - 65536; p0 = p0 + 4;
												elseif(Type==3) then
													if p0 + 6 > _bl then error('Lm') end;
													_b = bRu32(_bb, p0) - 65536;
													_c = bRu16(_bb, p0 + 4);
													p0 = p0 + 6;
												end;
												if (m1 == 1) then _a = Consts[_a] end;
												if (m2 == 1) then _b = Consts[_b] end;
												if (m3 == 1) then _c = Consts[_c] end;
											end;
											Instrs[Idx] = { [3]=_en, [4]=_a, [2]=_b, [1]=_c, [5]=_cm };
										end;
									end;
									Pos = p0 + 1;
								else
									for Idx=1,_icnt do
										local Descriptor = Byte(BodyStr, Pos); if not Descriptor then error('Lm') end; Pos = Pos + 1;
										local _di = _dl[Descriptor];
										if _di then
											local Type, m1, m2, m3, _cm, _oh = _di[1], _di[2], _di[3], _di[4], _di[5], _di[6];
											local _en, _a, _b, _c;
											if _oh then
												local _ol = Byte(BodyStr, Pos); if not _ol then error('Lm') end; Pos = Pos + 1;
												_en = BitXOR(BitXOR(_oh + _ol, _opS), (Idx * _opSt) % 512);
												if m1 == 1 then
													local x0, x1 = Byte(BodyStr, Pos, Pos + 1); if not x1 then error('Lm') end; Pos = Pos + 2;
													_a = Consts[x0 + x1 * 256];
												else
													_a = Byte(BodyStr, Pos); if not _a then error('Lm') end; Pos = Pos + 1;
												end;
												if Type == 0 then
													if m2 == 1 then
														local x0, x1 = Byte(BodyStr, Pos, Pos + 1); if not x1 then error('Lm') end; Pos = Pos + 2;
														_b = Consts[x0 + x1 * 256];
													else
														_b = Byte(BodyStr, Pos); if not _b then error('Lm') end; Pos = Pos + 1;
													end;
													if m3 == 1 then
														local x0, x1 = Byte(BodyStr, Pos, Pos + 1); if not x1 then error('Lm') end; Pos = Pos + 2;
														_c = Consts[x0 + x1 * 256];
													else
														_c = Byte(BodyStr, Pos); if not _c then error('Lm') end; Pos = Pos + 1;
													end;
												else
													local x0, x1 = Byte(BodyStr, Pos, Pos + 1); if not x1 then error('Lm') end; Pos = Pos + 2;
													_b = x0 + x1 * 256;
													if m2 == 1 then _b = Consts[_b] end;
													if Type == 3 then
														if m3 == 1 then
															local c0, c1 = Byte(BodyStr, Pos, Pos + 1); if not c1 then error('Lm') end; Pos = Pos + 2;
															_c = Consts[c0 + c1 * 256];
														else
															_c = Byte(BodyStr, Pos); if not _c then error('Lm') end; Pos = Pos + 1;
														end;
													end;
												end;
											else
												local e0, e1, a0, a1 = Byte(BodyStr, Pos, Pos + 3);
												if not a1 then error('Lm') end;
												Pos = Pos + 4;
												_en = BitXOR(BitXOR(e0 + e1 * 256, _opS), (Idx * _opSt) % 512);
												_a = a0 + a1 * 256;
												if (Type == 0) then
													local b0, b1, c0, c1 = Byte(BodyStr, Pos, Pos + 3); if not c1 then error('Lm') end; Pos = Pos + 4;
													_b = b0 + b1 * 256;
													_c = c0 + c1 * 256;
												elseif(Type==1) then
													local b0, b1, b2, b3 = Byte(BodyStr, Pos, Pos + 3); if not b3 then error('Lm') end; Pos = Pos + 4;
													_b = b0 + b1 * 256 + b2 * 65536 + b3 * POW2_[24];
												elseif(Type==2) then
													local b0, b1, b2, b3 = Byte(BodyStr, Pos, Pos + 3); if not b3 then error('Lm') end; Pos = Pos + 4;
													_b = (b0 + b1 * 256 + b2 * 65536 + b3 * POW2_[24]) - 65536;
												elseif(Type==3) then
													local b0, b1, b2, b3, c0, c1 = Byte(BodyStr, Pos, Pos + 5); if not c1 then error('Lm') end; Pos = Pos + 6;
													_b = (b0 + b1 * 256 + b2 * 65536 + b3 * POW2_[24]) - 65536;
													_c = c0 + c1 * 256;
												end;
												if (m1 == 1) then _a = Consts[_a] end;
												if (m2 == 1) then _b = Consts[_b] end;
												if (m3 == 1) then _c = Consts[_c] end;
											end;
											Instrs[Idx] = { [3]=_en, [4]=_a, [2]=_b, [1]=_c, [5]=_cm };
										end;
									end;
								end;
							end;Chunk[8] = gBits8();BodyBuf=nil;BodyStr=nil;if MyCid==1 then _rootBytes=nil end;return Chunk;end;
  do local _k = 'c444dq'; local _f = function(_x) return BitXOR(_x, 35521) % 60161 end; if _f(Byte(_k, 1)) < 0 then _envBad = 1 end; end;
  do local _ch = function(_u, _v) return ((_u or 0) * 287 + (_v or 50416)) % 60161 end; local _r = _ch(RT_[9] % 256, #('qb7edf')); if _r < 0 then _cw = _r end; end;
  _VMC = function(a5,a6,a3,mode,a1,a8,_zd1,a7,a2,a4)
      if mode <= 34675 then
      if mode <= 9849 then
      if mode <= 1566 then
      if mode == 1566 then
        local _w = _chkWit(a2,56741,47305,a3,false);
        local _pf = a5(a4, a2, a3);
        local _xo, _st = Xpcall(function()
          local function _u2()
            Error('hDKU:' .. Tostring((a2 + a3 * KP_[87] + a4 * KP_[112]) % 4294416683) .. ':' .. Tostring(_w), 0);
          end;
          _u2();
        end, function(_em)
          local _s = Tostring(_em);
          local _p1 = Find(_s, ':', 1, true);
          local _p2 = _p1 and Find(_s, ':', _p1 + 1, true);
          if not _p2 then return 0 end;
          local _v1 = ToNumber(Sub(_s, _p1 + 1, _p2 - 1)) or 0;
          local _v2 = ToNumber(Sub(_s, _p2 + 1)) or 0;
          return (_v1 + (_pf % 4294416683) + _v2 * KP_[93]) % 4294416683;
        end);
        if _xo or Type(_st) ~= 'number' then _st = 0 end;
        local _n4 = #a1;
        if HasBuf then
          local _b4 = BufCreate(_n4);
          for _i = 1, _n4 do
            local _b = Byte(a1, _i);
            local _m = (Floor(_st / 128) + WB_KEY_[(_st + _i) % 32 + 1] + _i * 13) % 256;
            local _p = BitXOR(WB_INV_[_b + 1], _m);
            BufWriteU8(_b4, _i - 1, _p);
            _st = (_st * KP_[60] + _p + _b + KP_[82]) % 4294416683;
          end;
          return BufReadStr(_b4, 0, _n4);
        end;
        local _o = {};
        local _chr = CHR_;
        for _i = 1, _n4 do
          local _b = Byte(a1, _i);
          local _m = (Floor(_st / 128) + WB_KEY_[(_st + _i) % 32 + 1] + _i * 13) % 256;
          local _p = BitXOR(WB_INV_[_b + 1], _m);
          _o[_i] = _chr[_p];
          _st = (_st * KP_[60] + _p + _b + KP_[82]) % 4294416683;
        end;
        return Concat(_o);
      end;
      else
      if mode == 2852 then
        return _mx(a1,a3,a2,23196);
      elseif mode == 9849 then
        return _mkPf(a3,a2,44798,a1,11211);
      end;
      end;
      else
      if mode <= 26325 then
      if mode == 19780 then
        local _w = _chkWit(a4,48454,38366,a5,false);
        local _cm = a1[5];
        local _oa, _ob = _mx(a3 % RT_[11],a5,a4,12973);
        local _om = (BitXOR(_oa, _ob) + WB_KEY_[((a4 + a5) % 32) + 1] * 257 + a6 + _w * 31) % 65536;
        local _fCmp = (_cm >= 32);
        local _fA = (_cm % 2) == 1;
        local _fBa = (_cm % 4) >= 2;
        local _fBs = (not _fBa) and ((_cm % 32) >= 16);
        local _fC = (_cm % 8) >= 4;
        local _mA, _mBa, _mBs, _mC;
        if a7 == 3 then
          if _fA then _mA = BitXOR(((_oa - _oa % 16) * 0.0625) % 65536, _ob % 65536) end;
          if _fBa then _mBa = BitXOR(BitXOR(_ob % 65536, ((_oa - _oa % 1024) * 0.0009765625) % 65536), a6);
          elseif _fBs then _mBs = ((BitXOR(_oa, _ob) + a6 * 19 + (_ob - _ob % 64) * 0.015625) % (POW2_[18] - 1)) + 1; end;
          if _fC then _mC = BitXOR(((_ob - _ob % 32) * 0.03125) % 65536, _oa % 65536) end;
        elseif a7 == 1 then
          if _fA then _mA = BitXOR(_oa % 65536, a6) end;
          if _fBa then _mBa = BitXOR(BitXOR(((_ob - _ob % 256) * 0.00390625) % 65536, ((_oa - _oa % 8) * 0.125) % 65536), a6);
          elseif _fBs then _mBs = ((BitXOR(_ob, (_oa * 5) % POW2_[29]) + a6 * 7) % (POW2_[18] - 1)) + 1; end;
          if _fC then _mC = BitXOR(_ob % 65536, (a6 * 5) % 65536) end;
        elseif a7 == 2 then
          if _fA then _mA = BitXOR(_ob % 65536, (a6 * 3) % 65536) end;
          if _fBa then _mBa = BitXOR(_oa % 65536, ((_ob - _ob % 256) * 0.00390625) % 65536);
          elseif _fBs then _mBs = (BitXOR((_oa + _ob + a6 * 13) % POW2_[29], (_oa - _oa % 32) * 0.03125) % (POW2_[18] - 1)) + 1; end;
          if _fC then _mC = BitXOR(_oa % 65536, a6) end;
        else
          if _fA then _mA = _oa % 65536 end;
          if _fBa then _mBa = BitXOR(((_oa - _oa % 256) * 0.00390625) % 65536, ((_ob - _ob % 16) * 0.0625) % 65536);
          elseif _fBs then _mBs = ((BitXOR(_oa, (_ob * 3) % POW2_[29]) + a6) % (POW2_[18] - 1)) + 1; end;
          if _fC then _mC = _ob % 65536 end;
        end;
        if _fCmp then
          if _fA then a2[4] = BitXOR(a1[4], _mA % 256) else a2[4] = a1[4] end;
          if _fBa then a2[2] = BitXOR(a1[2], _mBa % 256);
          elseif _fBs then a2[2] = (a1[2] - (_mBs % 65536)) % 65536;
          else a2[2] = a1[2]; end;
          if _fC then a2[1] = BitXOR(a1[1], _mC % 256) else a2[1] = a1[1] end;
        else
          if _fA then a2[4] = BitXOR(a1[4], _mA) else a2[4] = a1[4] end;
          if _fBa then a2[2] = BitXOR(a1[2], _mBa);
          elseif _fBs then a2[2] = a1[2] - _mBs;
          else a2[2] = a1[2]; end;
          if _fC then a2[1] = BitXOR(a1[1], _mC) else a2[1] = a1[1] end;
        end;
        return _om, a2;
      elseif mode == 26325 then
        local _p5 = _cl5C[a6];
        local _e5 = _p5 and _p5[a4];
        if _e5 and _e5[1] == a1 and _e5[2] == a2 and _e5[3] == a3 and _e5[4] == a5 and _e5[5] == a8 and _cw == _cl5Cw and _cw ~= 0 then
          return _e5[6];
        end;
        local _w = _chkWit(a3,54397,42327,a4,false);
        if _cw ~= _cl5Cw then _cl5C = Setmetatable({}, {[Char(95)..'_mode']=Sub('kv',1,1)}); _cl5Cw = _cw; end;
        local _ma, _mb = _mx(a2,a4,a3,38688);
        local _bp = (BitXOR(a1, (a3 * KP_[3] + a4 * KP_[7] + _ma * KP_[35] + KP_[100] + _w * 29) % POW2_[29]) - _mb) % POW2_[29];
        local CIdx = _bp % 65536;
        local CSalt = Floor(_bp / 65536);
        local _isB = (CSalt % 2 == 1);
        local _isT = (Floor(CSalt / 2) % 2 == 1);
        local _uSlot = (a8 or 0) - 1;
        local _mbx = BitXOR(_ma, _mb);
        local _lazy = function(_uvs, _ctok)
          local _bind = (_isB and _uvs and _uSlot >= 0) and (_uvs[_uSlot] or 0) or 0;
          local _tok = _isT and (_ctok or 0) or 0;
          if _cw == _matCw and _cw ~= 0 then
            local _mp = _matC[a6];
            local _me = _mp and _mp[CIdx];
            if _me and _me[1] == _bind and _me[2] == a3 and _me[3] == a5 and _me[4] == CSalt and _me[5] == _ma and _me[6] == _mb and _me[11] == _tok then
              return _me[7], _me[8], _me[9], _me[10];
            end;
          end;
          local _ct = ((a5 * KP_[1] + (CIdx + 1) * KP_[19] + CSalt * KP_[117] + _ma * KP_[75] + _bind * KP_[31] + _tok * KP_[53]) % 15070577) + 2;
          local _c = a6[CIdx];
          if Type(_c) == 'string' then
            local _cs = (RT_[2] + a3 * KP_[72] + (CIdx + 1) * KP_[54] + CSalt * KP_[14] + _ct * KP_[59] + _mb * KP_[17] + _bind * KP_[33] + _tok * KP_[39]) % 4294416683;
            local _csB = (KP_[67] + a3 * KP_[27] + (CIdx + 1) * KP_[99] + CSalt * KP_[110] + _ct * KP_[56] + _ma * KP_[96] + _bind * KP_[85] + _tok * KP_[84] + (RT_[3] % 4294058281)) % 4294058281;
            _c = a7(_ct,12673,_cs,_c,_csB);
          end;
          local _ck = ((a3 * KP_[46] + (CIdx + 1) * KP_[23] + CSalt * KP_[68] + _c[8] * KP_[10] + _mbx * KP_[11] + _bind * KP_[106] + _tok * KP_[50]) % 61253) + 1;
          local _pfn = _mkPf(a5,a3,23969,BitXOR(BitXOR(_mbx, _bind % POW2_[29]), _tok % POW2_[29]),63590);
          if _cw ~= 0 then
            if _cw ~= _matCw then _matC = Setmetatable({}, {['__'..'mode']=Sub('kv',1,1)}); _matCw = _cw; end;
            local _mp = _matC[a6]; if not _mp then _mp = {}; _matC[a6] = _mp; end;
            _mp[CIdx] = {_bind, a3, a5, CSalt, _ma, _mb, _c, _ck, _ct, _pfn, _tok};
          end;
          return _c, _ck, _ct, _pfn;
        end;
        if _cw == _cl5Cw and _cw ~= 0 then
          local _m5 = _cl5C[a6]; if not _m5 then _m5 = {}; _cl5C[a6] = _m5; end;
          _m5[a4] = {a1, a2, a3, a5, a8, _lazy};
        end;
        return _lazy;
      end;
      else
      if mode == 32384 then
        local _v, _sl, _pk, _pa, _sk = a1, a2 or 0, a3 or 0, a4 or 0, a5 or 0;
        local _ps = (a6 and a6[1] or 0) % 59123;
        local _tv = Type(_v);
        local _cok = (_tv == 'string' or _tv == 'number' or _tv == 'boolean') and _v == _v;
        if _cok and _cw == _hc10Cw and _cw ~= 0 then
          local _m0 = _hc10C[_sl]; local _e0 = _m0 and _m0[_v];
          if _e0 and _e0[1] == _pk and _e0[2] == _pa and _e0[3] == _sk and _e0[4] == _ps then return _e0[5] end;
        end;
        if not _cok then return -1 end;
        local _h;
        if _tv == 'string' then
          local _ln = #_v;
          _h = (_sl * 357 + _ln * 1333 + 653) % 536800861;
          local _lim = _ln < 64 and _ln or 64;
          for _i = 1, _lim do
            _h = (_h * 357 + Byte(_v, _i) + _i * 59) % 536800861;
          end;
          if _ln > 64 then
            _h = (_h * 357 + Byte(_v, _ln) + 9483) % 536800861;
          end;
        elseif _tv == 'number' then
          if _v ~= _v or _v == 1/0 or _v == -1/0 then
            _h = (_sl * 895 + 95) % 536800861;
          elseif _v == 0 then
            _h = (_sl * 527 + 561) % 536800861;
          else
            local _ng = (_v < 0) and 1 or 0;
            local _av = (_ng == 1) and -_v or _v;
            if _av < 1e-300 or _av >= 1e308 then
              _h = (_sl * 895 + 95) % 536800861;
            else
              local _m, _e = Frexp(_av);
              local _p32 = POW2_[32];
              local _sc = _m * (_p32 * POW2_[21]);
              local _lo = _sc % _p32;
              local _hi = Floor(_sc / _p32);
              local _ex = _e + 2048;
              _h = (_sl * 527 + (_lo % 59123) * 363 + (Floor(_lo / 59123) % 59123) * 549 + (_hi % 59123) * 1145 + _ex * 2351 + _ng * 213181 + 561) % 536800861;
            end;
          end;
        elseif _tv == 'boolean' then
          _h = (_sl * 475 + (_v and 88095 or 14209)) % 536800861;
        else
          _h = (_sl * 895 + 95) % 536800861;
        end;
        local _sma, _smb = _mx((_pa + _sk * 13 + _ps) % RT_[11],_pk,_sl,64971);
        local _res10 = (_h + _chkWit((_sl + (_sk % 65536)) % 65536,38177,11712,(_pk + _ps) % 65536,false) * 19 + BitXOR(_sma, _smb)) % 536800861;
        if _cok and _cw ~= 0 then
          if _cw ~= _hc10Cw or _hc10Tot >= 16220 then _hc10C = {}; _hc10Tot = 0; _hc10Cw = _cw; end;
          local _m0 = _hc10C[_sl];
          if not _m0 then _m0 = {[_hcNk]=0}; _hc10C[_sl] = _m0;
          elseif not _m0[_v] and _m0[_hcNk] >= 1024 then _hc10Tot = _hc10Tot - _m0[_hcNk]; _m0 = {[_hcNk]=0}; _hc10C[_sl] = _m0; end;
          local _ex0 = _m0[_v];
          if _ex0 then _ex0[1]=_pk; _ex0[2]=_pa; _ex0[3]=_sk; _ex0[4]=_ps; _ex0[5]=_res10;
          else _m0[_hcNk] = _m0[_hcNk] + 1; _hc10Tot = _hc10Tot + 1; _m0[_v] = {_pk, _pa, _sk, _ps, _res10}; end;
        end;
        return _res10;
      elseif mode == 34675 then
        if (a1 == 1 and (not Rawequal(a2, a3) or not _rqRaw(a2, a3))) or not _chkH0() then
          _envBad = 23333;
          RT_[2] = (RT_[2] + 23333) % 4294416683;
          _cw = (_cw + 23333) % 59123;
        end;
      end;
      end;
      end;
      else
      if mode <= 47142 then
      if mode <= 35751 then
      if mode == 35751 then
        return _mkSt(a1,6763,37180,a3,a2);
      end;
      else
      if mode == 37399 then
        local _eLo, _eHi, _pa, _pk, _pc, _pfn = a1 or 0, a2 or 0, a3 or 0, a4 or 1, a5 or 1, a6;
        if _cw == _tokCw and _cw ~= 0 and _pfn then
          local _tb = _tokC[_pfn];
          local _te = _tb and _tb[_pc];
          if _te and _te[1] == _eLo and _te[2] == _eHi and _te[3] == _pa and _te[4] == _pk then
            _callTok = _te[5];
            return;
          end;
        end;
        local _ma, _mb = _mx(_pa % RT_[11],_pc,_pk,43171);
        local _pf = _pfn(_pc, _pk, BitXOR(_ma, _mb) % 65536);
        local _w = _chkWit(_pk,24700,18974,_pc,false);
        local _wk = WB_KEY_[((_pk + _pc) % 32) + 1];
        local _msk = (BitXOR(_ma, _mb) + (_pf % POW2_[29]) + _pk * KP_[15] + _pc * KP_[90] + _wk * 59123 + _w * 131) % POW2_[29];
        local _tkv = BitXOR(_eLo + _eHi * 65536, _msk);
        if _cw ~= 0 and _pfn then
          if _cw ~= _tokCw then _tokC = Setmetatable({}, {['_'..'_mode']=Sub('kv',1,1)}); _tokCw = _cw; end;
          local _tb = _tokC[_pfn]; if not _tb then _tb = {}; _tokC[_pfn] = _tb; end;
          _tb[_pc] = {_eLo, _eHi, _pa, _pk, _tkv};
        end;
        _callTok = _tkv;
      elseif mode == 47142 then
        local _pk, _ct, _pfn, _pi = a1 or 1, a2 or 1, a3, a4 or 0;
        local _sk = (_pi >= 4 and _pi < 8) and (a5 or 0) or 0;
        local _w = _chkWit(_pk + _pi * 17,55679,37783,_ct,false);
        local _rm = _robMix((_pk * 19 + _ct * 7 + _pi * 131) % 59123);
        local _pf = _pfn(_ct, _pk, (_pi * 131 + 7 + _sk) % 65536);
        local _ma, _mb = _mx((_ct + _pi * 9973 + _sk) % RT_[11],(_pfn[1] + _sk) % 65536,_pk,26109);
        local _wk = WB_KEY_[((_pk + _ct + _pi * 7) % 32) + 1];
        return ((_pf % 4294416683) + BitXOR(_ma, _mb) + _pk * KP_[16] + _ct * KP_[104] + _sk * KP_[105] + _rm * KP_[44] + _wk * 59123 + _w * KP_[93] + _pi * 147249) % 4294416683;
      end;
      end;
      else
      if mode <= 49261 then
      if mode == 47900 then
        local _bs = a3[1];
        local _is88 = (#_bs == 7);
        local _k1, _k2 = 0, 0;
        if _is88 then
          if Type(a7) == 'number' then _k1 = a7 end;
          if Type(a8) == 'number' then _k2 = a8 end;
        end;
        local _ce = _cffC[a3];
        if _ce and _ce[1] == a1 and _ce[2] == a2 and _ce[3] == a4 and _ce[4] == a5 and _ce[5] == a6 and (not _is88 or (_ce[8] == _k1 and _ce[9] == _k2)) and _cw == _cffCw and _cw ~= 0 then
          return _ce[6], _ce[7];
        end;
        local _w = _chkWit(a4,10857,32073,a5,false);
        if _cw ~= _cffCw or _hcNk[3] >= 2048 then _cffC = Setmetatable({}, {[Char(95)..'_mode']=Sub('kv',1,1)}); _hcNk[3] = 0; _cffCw = _cw; _hcNk[8] = _cffC; _hcNk[9] = _cw; _ce = nil; end;
        local _ma, _mb;
        if _is88 then
          local _acc88 = (a1 + _k1) % RT_[11];
          local _ma0, _mb0 = _mx(_acc88,a5,a4,19834);
          local _ka0, _kb0 = _mx(_k2 % RT_[11],a4,a5,24829);
          local _xa0, _xb0 = _mx((_acc88 + _k2) % RT_[11],BitXOR(_mb0, _kb0) % 65536,BitXOR(_ma0, _ka0) % 65536,49237);
          _ma, _mb = BitXOR(_ma0, _xa0), BitXOR(_mb0, _xb0);
        else
          _ma, _mb = _mx(a1,a5,a4,29851);
        end;
        local _pf = a6(a5, _ma, _mb);
        local _wk = WB_KEY_[((a4 + a5) % 32) + 1];
        local _wi = WB_INV_[((_ma + a5) % 256) + 1];
        local _st = (BitXOR(_ma, _mb) + _wk * KP_[12] + _wi * 37 + _w * 13) % 4294416683;
        local _off = 0; local _pow = 1;
        for _j = 0, 5 do
          local _cb = Byte(_bs, _j + 1);
          local _m = (Floor(_st / 128) + WB_KEY_[(_st + _j) % 32 + 1] + _j * 63) % 256;
          local _p = BitXOR(WB_INV_[_cb + 1], _m);
          _off = _off + _p * _pow;
          _pow = _pow * 256;
          _st = (_st * 131 + _p + _cb + 17) % 4294416683;
        end;
        local _mk = (_ma * KP_[78] + _mb * KP_[111] + _wk * KP_[58] + _wi * KP_[36] + (_pf % 4294416683) + RT_[3] + RT_[9] + _w * KP_[93]) % RT_[11];
        local _sm = (BitXOR(_ma, _mb) + (_pf % POW2_[29]) + _wk * 257 + _wi * 131 + (RT_[3] % POW2_[29]) + _w * 53) % POW2_[29];
        local _rA, _rS = (_mk + _off) % RT_[11], BitXOR(a2, _sm);
        if _cw == _cffCw and _cw ~= 0 then
          if _ce then _ce[1]=a1; _ce[2]=a2; _ce[3]=a4; _ce[4]=a5; _ce[5]=a6; _ce[6]=_rA; _ce[7]=_rS; _ce[8]=_k1; _ce[9]=_k2; _ce[10]=not _is88;
          else _hcNk[3] = _hcNk[3] + 1; _cffC[a3] = {a1, a2, a4, a5, a6, _rA, _rS, _k1, _k2, not _is88}; end;
        end;
        return _rA, _rS;
      elseif mode == 49261 then
        return _chkWit(a1,24686,52640,a2,a3 == 1);
      end;
      else
      if mode == 53676 then
        local _fn = a1;
        local _bs0 = (a2 * KP_[73] + a3 * KP_[69] + (a4[1] % 58229) + _chkWit(a2,53479,31995,a3,false) * 13) % 58229;
        local _hx = '46e5bf39cd01782a';
        local _hb = {};
        for _i = 0, 2 do
          local _bv = _tByte((_bs0 + _i * 197) % 8192);
          local _hi = Floor(_bv / 16) + 1;
          local _lo = (_bv % 16) + 1;
          _hb[_i * 2 + 1] = Sub(_hx, _hi, _hi);
          _hb[_i * 2 + 2] = Sub(_hx, _lo, _lo);
        end;
        local _sd = _bs0;
        Gsub(Concat(_hb), '(%x'..'%'..'x)', function(_p)
          local _v = Byte(_p, 1) * 19 + Byte(_p, 2);
          _sd = (_sd * 131 + WB_INV_[((_v + _sd) % 256) + 1] + _v) % 58229;
          return '';
        end);
        return Setmetatable({}, {
          [Char(95)..'_metatable'] = false,
          __add = function(_, _rhs) return _fn(_sd, _rhs) end,
          __mul = function(_, _rhs) return _fn(((_rhs or 0) + 17) % 58229, _sd) end,
          __concat = function(_, _rhs) return _fn(_sd, ToNumber(Tostring(_rhs)) or #Tostring(_rhs)) end,
        });
      elseif mode == 56878 then
        local _v, _slRaw, _pk, _pa, _sk = a1, a2 or 0, a3 or 0, a4 or 0, a5 or 0;
        local _ps = (a6 and a6[1] or 0) % 63737;
        local _tv = Type(_v);
        local _cok = (_tv == 'string' or _tv == 'number' or _tv == 'boolean') and _v == _v;
        if _cok and _cw == _hc11Cw and _cw ~= 0 then
          local _m1 = _hc11C[_slRaw]; local _e1 = _m1 and _m1[_v];
          if _e1 and _e1[1] == _pk and _e1[2] == _pa and _e1[3] == _sk and _e1[4] == _ps then return _e1[5] end;
        end;
        if not _cok then return -1 end;
        if _tv == 'number' then
          if _v == 1/0 or _v == -1/0 then return -1 end;
          if _v ~= 0 then
            local _av0 = (_v < 0) and -_v or _v;
            if _av0 < 1e-300 or _av0 >= 1e308 then return -1 end;
          end;
        end;
        local _sl = _slRaw % 65536;
        local _subSl = Floor(_slRaw / 65536);
        local _fp = (_pk + _ps) % 65536;
        local _skM, _pkM = _sk % 63737, _pk % 63737;
        local _w = _chkWit((_fp + (_sk % 65536)) % 65536,36055,58386,_fp,false);
        local _rm11 = _robMix((_fp * 13 + _pk * 7 + _ps) % 63737);
        local _rmA, _rmB = _rm11 % 63737, _rm11 % 61091;
        local _pma, _pmb = _mx((_pa + _sk * 17 + _ps) % RT_[11],_pk,(_sl + _subSl * 7) % 65536,36864);
        local _pmx = BitXOR(_pma, _pmb) % 63737;
        local _sp = _hcNk[1];
        local _hl = _hcNk[2];
        local _sA, _sB;
        if _hl and _hl[1] == _v and _hl[2] == _pk and _hl[3] == _sk and _hl[4] == _ps and _hl[5] == _cw and _cw ~= 0 then
          _sA, _sB = _hl[6], _hl[7];
        else
          local _hA, _hB;
          if _tv == 'string' then
            local _ln = #_v;
            _hA = (_fp * 131 + _w * 257 + _ln * 977 + _pkM * 19 + _skM * 13 + _rmA * 7 + 1931) % 4185583;
            _hB = (_fp * 263 + _w * 137 + _ln * 521 + _ps * 23 + _ps * 17 + _rmB * 11 + 4099) % 4190573;
            for _i = 1, _ln do
              local _b = Byte(_v, _i);
              local _wk = WB_KEY_[((_hA + _i) % 32) + 1];
              local _sb = WB_INV_[((_b + _wk + _i * 13) % 256) + 1];
              local _sb2 = WB_INV_[((BitXOR(_b, _sb) + (_hB % 256)) % 256) + 1];
              _hA = (_hA * 131 + _sb * 257 + _b + _i * 17) % 4185583;
              _hB = (_hB * 197 + _sb2 * 193 + _sb + _i * 29) % 4190573;
            end;
          elseif _tv == 'number' then
            local _ng, _ex, _lo, _hi = 0, 0, 0, 0;
            if _v ~= 0 then
              _ng = (_v < 0) and 1 or 0;
              local _m, _e = Frexp((_ng == 1) and -_v or _v);
              local _p32 = POW2_[32];
              local _sc = _m * (_p32 * POW2_[21]);
              _lo = _sc % _p32;
              _hi = Floor(_sc / _p32);
              _ex = _e + 2048;
            end;
            local _nb = {
              _lo % 256, Floor(_lo / 256) % 256, Floor(_lo / 65536) % 256, Floor(_lo / POW2_[24]) % 256,
              _hi % 256, Floor(_hi / 256) % 256, Floor(_hi / 65536) % 256,
              _ex % 256, (Floor(_ex / 256) % 16) * 16 + _ng,
            };
            _hA = (_fp * 257 + _w * 193 + _ng * 7919 + _pkM * 29 + _skM * 19 + _rmA * 7 + 5381) % 4185583;
            _hB = (_fp * 173 + _w * 311 + _ex * 37 + _ps * 31 + _ps * 23 + _rmB * 11 + 8191) % 4190573;
            for _i = 1, 9 do
              local _b = _nb[_i];
              local _wk = WB_KEY_[((_hA + _i) % 32) + 1];
              local _sb = WB_INV_[((_b + _wk + _i * 23) % 256) + 1];
              local _sb2 = WB_INV_[((BitXOR(_b, _sb) + (_hB % 256)) % 256) + 1];
              _hA = (_hA * 137 + _sb * 257 + _b + _i * 31) % 4185583;
              _hB = (_hB * 199 + _sb2 * 193 + _sb + _i * 41) % 4190573;
            end;
          else
            local _bv = _v and 198 or 101;
            local _s0 = WB_INV_[((_bv + WB_KEY_[((_fp + 5) % 32) + 1]) % 256) + 1];
            local _s1 = WB_INV_[((BitXOR(_bv, _s0) + (_w % 256)) % 256) + 1];
            _hA = (_fp * 389 + _w * 131 + _s0 * 977 + _s1 * 257 + _bv * 19 + _pkM * 37 + _skM * 29 + _rmA * 7 + 1237) % 4185583;
            _hB = (_fp * 419 + _w * 173 + _s1 * 887 + _s0 * 193 + _bv * 29 + _ps * 41 + _ps * 31 + _rmB * 11 + 2341) % 4190573;
          end;
          local _spSt = (_hA + _hB * 7 + _w * 13 + _skM * 19 + _rmA * 3 + _fp * 11 + _pk * 5) % 4185583;
          do
            local _tA, _wi, _wkT, _bx = _hcNk[4], WB_INV_, WB_KEY_, BitXOR;
            local _i = 0;
            while _i < 1024 do
              local _o = _i * 8;
              local _tb0 = _tA[((_spSt + _i * 455 + _fp) % 8192) + 1];
              local _sb0 = _wi[((_tb0 + _wkT[((_i + _fp) % 32) + 1] + (_spSt % 256)) % 256) + 1];
              local _pv0 = 0;
              if _i ~= 0 then _pv0 = _sp[((_spSt + _i * 87 + 367) % _o) + 1] end;
              _spSt = (_spSt * 75 + _sb0 * 257 + _tb0 * 17 + (_pv0 % 61091) * 13 + _i * 735 + _rmB) % 4185583;
              local _w1 = (_bx(_spSt, _pv0 % 65536) * 37 + _sb0 * 131 + _i * 19 + _rmA) % 4185583;
              local _w2 = (_w1 * 73 + _spSt + _tb0 * 257 + (_pv0 % 256) * 17 + _rmB) % 4190573;
              local _w3 = (_w2 * 19 + _w1 + _sb0 * 7 + _i * 31 + _rmA) % 4185583;
              local _w4 = (_bx(_w3, _w1 % 65536) * 41 + _w2 + _tb0 * 131 + _rmB) % 4185583;
              local _w5 = (_w4 * 53 + _w3 + _sb0 * 193 + _i * 29 + _rmA) % 4190573;
              local _w6 = (_w5 * 67 + _w4 + (_pv0 % 65536) * 23 + _rmB) % 4185583;
              local _w7 = (_w6 * 29 + _w5 + _sb0 * 17 + _tb0 * 31 + _rmA) % 4185583;
              _sp[_o + 1], _sp[_o + 2], _sp[_o + 3], _sp[_o + 4] = _spSt, _w1, _w2, _w3;
              _sp[_o + 5], _sp[_o + 6], _sp[_o + 7], _sp[_o + 8] = _w4, _w5, _w6, _w7;
              _spSt = _w7;
              _i = _i + 1;
            end;
            local _r = 1;
            while _r <= 296 do
              local _idxA = ((_hA + _hB + _r * 29) % 8192) + 1;
              local _idxB = (((_idxA - 1) + 1481 + (_hB % 1723)) % 8192) + 1;
              local _svA, _svB = _sp[_idxA], _sp[_idxB];
              local _tb = _tA[((_hA + _hB + _svA + _fp * 17 + _r * 455) % 8192) + 1];
              local _f0 = _wi[((_hA + _w + _tb + (_svA % 256) + _r * 29) % 256) + 1];
              local _f1 = _wi[((_hB + _wkT[((_fp + _pk + _r * 7) % 32) + 1] + _f0 + (_svB % 256)) % 256) + 1];
              _hA = (_bx(_hA, (_f1 * 131 + (_svA % 63737) + _r * 17) % 4185583) * 31 + _f0 * 63737 + _f1 * 257 + _tb * 131 + (_svB % 63737) * 117 + _w * 17 + _skM * 13 + _rmA + _r * 149) % 4185583;
              _hB = (_bx(_hB, (_f0 * 197 + (_svB % 63737) + _r * 29) % 4190573) * 37 + _f1 * 63737 + _f0 * 193 + _tb * 257 + (_svA % 63737) * 99 + _w * 23 + _skM * 17 + _rmB + _r * 179) % 4190573;
              _sp[_idxA] = (_svA + _hA + _f0 * 131 + _r * 735) % 4185583;
              _sp[_idxB] = (_bx(_svB, _hB % 65536) + _f1 * 257 + _tb) % 4190573;
              _r = _r + 1;
            end;
          end;
          _sA, _sB = _hA, _hB;
          if _cw ~= 0 then
            if _hl then _hl[1]=_v; _hl[2]=_pk; _hl[3]=_sk; _hl[4]=_ps; _hl[5]=_cw; _hl[6]=_sA; _hl[7]=_sB;
            else _hcNk[2] = {_v, _pk, _sk, _ps, _cw, _sA, _sB}; end;
          end;
        end;
        local _slM = (_sl + _subSl * 73) % 65536;
        local _slB = (_sl + _subSl * 19) % 65536;
        local _qA = (_sA + (_pma % 4185583) + _sl * 193 + _subSl * 131 + _pmx * 17) % 4185583;
        local _qB = (_sB + (_pmb % 4190573) + _sl * 317 + _subSl * 257 + _pmx * 29) % 4190573;
        do
          local _tA, _wi, _bx = _hcNk[4], WB_INV_, BitXOR;
          for _sq = 1, 32 do
            local _qiA = (_qA + _qB + _sq * 29 + _slM * 17) % 8192;
            local _qiB = (_qiA + 1481 + (_qB % 1723) + _slB * 29) % 8192;
            local _qvA, _qvB = _sp[_qiA + 1], _sp[_qiB + 1];
            local _qt = _tA[((_qA + _qB + _qvA + _slM * 13 + _sq * 455) % 8192) + 1];
            local _qf0 = _wi[((_qA + _qt + (_qvA % 256) + _sq * 31 + (_slM % 256)) % 256) + 1];
            local _qf1 = _wi[((_qB + _qf0 + (_qvB % 256) + _sq * 37 + ((_pmx + _sl) % 256)) % 256) + 1];
            _qA = (_bx(_qA, (_qf1 * 131 + (_qvA % 63737) + _sq * 17) % 4185583) * 31 + _qf0 * 63737 + _qf1 * 257 + (_qvB % 63737) * 117 + (_pma % 63737) * 19 + _slM * 23 + _sq * 149) % 4185583;
            _qB = (_bx(_qB, (_qf0 * 197 + (_qvB % 63737) + _sq * 29) % 4190573) * 37 + _qf1 * 63737 + _qf0 * 193 + (_qvA % 63737) * 99 + (_pmb % 63737) * 23 + _slB * 31 + _sq * 179) % 4190573;
          end;
        end;
        local _res11 = _qA * POW2_[22] + _qB;
        if _cok and _cw ~= 0 then
          if _cw ~= _hc11Cw or _hc11Tot >= 16220 then _hc11C = {}; _hc11Tot = 0; _hc11Cw = _cw; _hcNk[10] = _hc11C; _hcNk[11] = _cw; end;
          local _m1 = _hc11C[_slRaw];
          if not _m1 then _m1 = {[_hcNk]=0}; _hc11C[_slRaw] = _m1;
          elseif not _m1[_v] and _m1[_hcNk] >= 1024 then _hc11Tot = _hc11Tot - _m1[_hcNk]; _m1 = {[_hcNk]=0}; _hc11C[_slRaw] = _m1; end;
          local _ex1 = _m1[_v];
          if _ex1 then _ex1[1]=_pk; _ex1[2]=_pa; _ex1[3]=_sk; _ex1[4]=_ps; _ex1[5]=_res11;
          else _m1[_hcNk] = _m1[_hcNk] + 1; _hc11Tot = _hc11Tot + 1; _m1[_v] = {_pk, _pa, _sk, _ps, _res11}; end;
        end;
        return _res11;
      end;
      end;
      end;
      end;
  end;
_MVM_EXEC = function(CPool,PFn,_pr,_c,Upvalues,_zd1,_b,Env,InstrPoint,_a,PKey,Stk,SKey,PAcc,CTag)
  local _mop=_pr[1];if 100>=_mop then if _mop<=94 then if not (_mop~=94) then local _mp1,_mp2=_pr[2],_pr[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_b],Stk[_c] elseif _mp2==1 then _mlv=_b;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,17600,CPool,PFn,64133) end;_mrv=Stk[_c] elseif _mp2==2 then _mlv=Stk[_b];_mrv=_c;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,46785,CPool,PFn,24228) end else _mlv=_b;_mrv=_c;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,4540,CPool,PFn,20522) end;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,28300,CPool,PFn,52586) end end;if _mp1==5 then Stk[_a]=_mlv+_mrv; elseif _mp1==4 then Stk[_a]=_mlv-_mrv elseif _mp1==0 then Stk[_a]=_mlv*_mrv elseif _mp1==3 then Stk[_a]=_mlv/_mrv elseif _mp1==2 then Stk[_a]=_mlv%_mrv else Stk[_a]=_mlv^_mrv end; elseif _mop==93 then local _mtk;if _pr[2]==1 then _mtk=_c;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,20956,CPool,PFn,1579) end;Stk[_a]=Stk[_b][_mtk]; else _mtk=Stk[_c];Stk[_a]=Stk[_b][_mtk]; end; end; else if _mop>95 then if _mop<=98 then if 98==_mop then if _c==1 then Stk[_a]=_VMC(nil,nil,CTag,53676,Stk[_b],nil,53989,nil,PKey,PFn) elseif _c==2 then _VMC(InstrPoint,PFn,PAcc,37399,_a,nil,12926,nil,_b,PKey) elseif _c==3 then _callTok=0 else Stk[_a]=_VMC(nil,nil,PFn,35751,PKey,nil,57044,nil,CTag,nil) end; elseif 96==_mop then local _mp1=_pr[2];if _mp1==0 then Stk[_a]=Stk[_b]; elseif _mp1==1 then local _mv=_b;if Type(_mv)=='table' then _mv=Z_(_mv,PAcc,PKey,SKey,InstrPoint,9829,CPool,PFn,29315) end;Stk[_a]=_mv; elseif _mp1==2 then Stk[_a]=Upvalues[_b] elseif _mp1==3 then Upvalues[_b]=Stk[_a] else Stk[_a]=(_b~=0);if _pr[3]==1 then InstrPoint=InstrPoint+1 end end; end; else if not (_mop~=100) then Stk[_a]={}; elseif not (_mop~=99) then local _mp1,_mp2=_pr[2],_pr[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_a],Stk[_c] elseif _mp2==1 then _mlv=_a;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,11144,CPool,PFn,60867) end;_mrv=Stk[_c] elseif _mp2==2 then _mlv=Stk[_a];_mrv=_c;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,36703,CPool,PFn,39082) end else _mlv=_a;_mrv=_c;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,2727,CPool,PFn,41844) end;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,42499,CPool,PFn,62293) end end;local _mok;if _mp1==4 then _mok=(_mlv==_mrv) elseif _mp1==5 then _mok=(_mlv~=_mrv) elseif _mp1==3 then _mok=(_mlv<_mrv) elseif _mp1==2 then _mok=(_mlv<=_mrv) elseif _mp1==0 then _mok=not (_mlv<=_mrv) else _mok=not (_mlv<_mrv) end;if _mok then InstrPoint=InstrPoint+1 else InstrPoint=_b end; end; end; else if _mop==95 then Stk[_a]=_VMC(SKey,PFn,PKey,(_pr[2]==1 and 56878 or 32384),Stk[_b],nil,9597,nil,_c,PAcc); end; end; end; else if _mop>105 then if 106>=_mop then if 106==_mop then local _mtv=Stk[_b];local _mtk;if _pr[2]==1 then _mtk=_c;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,46767,CPool,PFn,27823) end else _mtk=Stk[_c] end;Stk[_a+1]=_mtv;Stk[_a]=_mtv[_mtk]; end; else if 108>=_mop then if 108==_mop then local _mp1=_pr[2];if _mp1==0 then local _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,11657,CPool,PFn,54514) end;Stk[_a]=Env[_mtk] elseif _mp1==1 then local _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,28258,CPool,PFn,26718) end;Env[_mtk]=Stk[_a] else for _mni=_a,_b do Stk[_mni]=nil end end; elseif not (_mop~=107) then Stk[_a]=_VMC(PFn,nil,PKey,1566,Stk[_b],nil,50042,nil,Stk[_c],CTag); end; else if not (_mop~=109) then local _mp1,_mtv=_pr[2],Stk[_b];if _mp1==2 then Stk[_a]=(not _mtv) elseif _mp1==1 then Stk[_a]=#_mtv else Stk[_a]=-_mtv end; elseif not (_mop~=110) then Stk[_a+1],Stk[_a]=_VMC(InstrPoint,PFn,_c,47900,Stk[_a+1]%RT_[11],Stk[_a+3],22408,Stk[_a+2],_b,PKey); end; end; end; else if 102>=_mop then if _mop==102 then local _mp1=_pr[2];if _mp1==0 then if not Stk[_a] then InstrPoint=_b else InstrPoint=InstrPoint+1 end elseif _mp1==1 then if Stk[_a] then InstrPoint=_b else InstrPoint=InstrPoint+1 end elseif _mp1==2 then local _mtv=Stk[_c];if _mtv then InstrPoint=InstrPoint+1 else Stk[_a]=_mtv;InstrPoint=_b end else local _mtv=Stk[_c];if not _mtv then InstrPoint=InstrPoint+1 else Stk[_a]=_mtv;InstrPoint=_b end end; elseif _mop==101 then local _mcfn=Stk[_b];local _mcco=CoCreate(_mcfn);_coFn[_mcco]=_mcfn;Stk[_a]=_mcco; end; else if _mop>103 then if _mop==105 then local _co=Stk[_a];local _a1=Stk[_a+1];local _a2=Stk[_a+2];local _n0=_hcNk[17][_co] or 0;local _isPure=_pureFn[_coFn[_co]];local _hitCo=false;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw==_coCw and _cw~=0 then local _cc1=_hcNk[18][_co];local _sub=_cc1 and _cc1[_a2+1];local _cv=_sub and _sub[_a1];if _cv~=nil then Stk[_a+1]=_cv;_hitCo=true;end;end;if not _hitCo then local _ok,_v=CoResume(_co,_a1,_a2);if not _ok then Error('qk') end;_hcNk[17][_co]=_n0+1;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw~=0 then if _cw~=_coCw then _hcNk[18]=Setmetatable({},{[Char(95)..'_mode']=Sub('kv',1,1)});_coCw=_cw;end;local _cc1=_hcNk[18][_co];if not _cc1 then _cc1={{},{},0};_hcNk[18][_co]=_cc1;elseif _cc1[3]>=64 then _cc1[1]={};_cc1[2]={};_cc1[3]=0;end;local _sub=_cc1[_a2+1];if _sub[_a1]==nil then _cc1[3]=_cc1[3]+1;end;_sub[_a1]=_v;end;Stk[_a+1]=_v;end; elseif 104==_mop then local _mkv=Stk[_b];for _mci=_b+1,_c do _mkv=_mkv..Stk[_mci] end;Stk[_a]=_mkv; end; else if 103==_mop then local _mp1=_pr[2];local _mtk,_mtv;if _mp1==0 then _mtk,_mtv=Stk[_b],Stk[_c] elseif _mp1==1 then _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,41858,CPool,PFn,1013) end;_mtv=Stk[_c] elseif _mp1==2 then _mtk=Stk[_b];_mtv=_c;if Type(_mtv)=='table' then _mtv=Z_(_mtv,PAcc,PKey,SKey,InstrPoint,33823,CPool,PFn,50404) end else _mtk=_b;_mtv=_c;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,12437,CPool,PFn,37485) end;if Type(_mtv)=='table' then _mtv=Z_(_mtv,PAcc,PKey,SKey,InstrPoint,22326,CPool,PFn,31004) end end;Stk[_a][_mtk]=_mtv; end; end; end; end; end;
  return InstrPoint;
end;
_MVM_RUN = function(_a,Stk,PKey,_mKeys,PFn,_ce,InstrPoint,CTag,Env,_zd2,SKey,_dt,Upvalues,PAcc,_c,_en,_zd1,CPool,_b)
  local _ck = _en + 1;
  local _rlen = MIC_LEN_[_ck];
  if not _rlen or _rlen == 0 or not _mKeys then Error('t8q') end;
  local _psl = (_rlen >= 128 and 4 or 0) + ((_en + _dt) % 4) + 1;
  local _pk = _mKeys[_psl];
  local _fam = _mKeys[9];
  if not _pk or not _fam then Error('t8q') end;
  local _fck = _fam * 2048 + _ck;
  local _pr = _mcProg[_fck];
  if _pr and _mcKey[_fck] == _pk and _cw == _mcCw and _cw ~= 0 then
    if _ce then _ce[6]=_pr;_ce[7]=_a;_ce[8]=_b;_ce[9]=_c;_ce[10]=_psl;_ce[11]=_pk;_ce[12]=nil;_ce[13]=nil;_ce[14]=nil;_ce[15]=nil;_ce[16]=nil;_ce[17]=nil;_ce[18]=nil; end;
    local _mop=_pr[1];if 100>=_mop then if _mop<=94 then if not (_mop~=94) then local _mp1,_mp2=_pr[2],_pr[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_b],Stk[_c] elseif _mp2==1 then _mlv=_b;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,17600,CPool,PFn,64133) end;_mrv=Stk[_c] elseif _mp2==2 then _mlv=Stk[_b];_mrv=_c;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,46785,CPool,PFn,24228) end else _mlv=_b;_mrv=_c;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,4540,CPool,PFn,20522) end;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,28300,CPool,PFn,52586) end end;if _mp1==5 then Stk[_a]=_mlv+_mrv; elseif _mp1==4 then Stk[_a]=_mlv-_mrv elseif _mp1==0 then Stk[_a]=_mlv*_mrv elseif _mp1==3 then Stk[_a]=_mlv/_mrv elseif _mp1==2 then Stk[_a]=_mlv%_mrv else Stk[_a]=_mlv^_mrv end; elseif _mop==93 then local _mtk;if _pr[2]==1 then _mtk=_c;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,20956,CPool,PFn,1579) end;Stk[_a]=Stk[_b][_mtk]; else _mtk=Stk[_c];Stk[_a]=Stk[_b][_mtk]; end; end; else if _mop>95 then if _mop<=98 then if 98==_mop then if _c==1 then Stk[_a]=_VMC(nil,nil,CTag,53676,Stk[_b],nil,53989,nil,PKey,PFn) elseif _c==2 then _VMC(InstrPoint,PFn,PAcc,37399,_a,nil,12926,nil,_b,PKey) elseif _c==3 then _callTok=0 else Stk[_a]=_VMC(nil,nil,PFn,35751,PKey,nil,57044,nil,CTag,nil) end; elseif 96==_mop then local _mp1=_pr[2];if _mp1==0 then Stk[_a]=Stk[_b]; elseif _mp1==1 then local _mv=_b;if Type(_mv)=='table' then _mv=Z_(_mv,PAcc,PKey,SKey,InstrPoint,9829,CPool,PFn,29315) end;Stk[_a]=_mv; elseif _mp1==2 then Stk[_a]=Upvalues[_b] elseif _mp1==3 then Upvalues[_b]=Stk[_a] else Stk[_a]=(_b~=0);if _pr[3]==1 then InstrPoint=InstrPoint+1 end end; end; else if not (_mop~=100) then Stk[_a]={}; elseif not (_mop~=99) then local _mp1,_mp2=_pr[2],_pr[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_a],Stk[_c] elseif _mp2==1 then _mlv=_a;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,11144,CPool,PFn,60867) end;_mrv=Stk[_c] elseif _mp2==2 then _mlv=Stk[_a];_mrv=_c;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,36703,CPool,PFn,39082) end else _mlv=_a;_mrv=_c;if Type(_mlv)=='table' then _mlv=Z_(_mlv,PAcc,PKey,SKey,InstrPoint,2727,CPool,PFn,41844) end;if Type(_mrv)=='table' then _mrv=Z_(_mrv,PAcc,PKey,SKey,InstrPoint,42499,CPool,PFn,62293) end end;local _mok;if _mp1==4 then _mok=(_mlv==_mrv) elseif _mp1==5 then _mok=(_mlv~=_mrv) elseif _mp1==3 then _mok=(_mlv<_mrv) elseif _mp1==2 then _mok=(_mlv<=_mrv) elseif _mp1==0 then _mok=not (_mlv<=_mrv) else _mok=not (_mlv<_mrv) end;if _mok then InstrPoint=InstrPoint+1 else InstrPoint=_b end; end; end; else if _mop==95 then Stk[_a]=_VMC(SKey,PFn,PKey,(_pr[2]==1 and 56878 or 32384),Stk[_b],nil,9597,nil,_c,PAcc); end; end; end; else if _mop>105 then if 106>=_mop then if 106==_mop then local _mtv=Stk[_b];local _mtk;if _pr[2]==1 then _mtk=_c;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,46767,CPool,PFn,27823) end else _mtk=Stk[_c] end;Stk[_a+1]=_mtv;Stk[_a]=_mtv[_mtk]; end; else if 108>=_mop then if 108==_mop then local _mp1=_pr[2];if _mp1==0 then local _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,11657,CPool,PFn,54514) end;Stk[_a]=Env[_mtk] elseif _mp1==1 then local _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,28258,CPool,PFn,26718) end;Env[_mtk]=Stk[_a] else for _mni=_a,_b do Stk[_mni]=nil end end; elseif not (_mop~=107) then Stk[_a]=_VMC(PFn,nil,PKey,1566,Stk[_b],nil,50042,nil,Stk[_c],CTag); end; else if not (_mop~=109) then local _mp1,_mtv=_pr[2],Stk[_b];if _mp1==2 then Stk[_a]=(not _mtv) elseif _mp1==1 then Stk[_a]=#_mtv else Stk[_a]=-_mtv end; elseif not (_mop~=110) then Stk[_a+1],Stk[_a]=_VMC(InstrPoint,PFn,_c,47900,Stk[_a+1]%RT_[11],Stk[_a+3],22408,Stk[_a+2],_b,PKey); end; end; end; else if 102>=_mop then if _mop==102 then local _mp1=_pr[2];if _mp1==0 then if not Stk[_a] then InstrPoint=_b else InstrPoint=InstrPoint+1 end elseif _mp1==1 then if Stk[_a] then InstrPoint=_b else InstrPoint=InstrPoint+1 end elseif _mp1==2 then local _mtv=Stk[_c];if _mtv then InstrPoint=InstrPoint+1 else Stk[_a]=_mtv;InstrPoint=_b end else local _mtv=Stk[_c];if not _mtv then InstrPoint=InstrPoint+1 else Stk[_a]=_mtv;InstrPoint=_b end end; elseif _mop==101 then local _mcfn=Stk[_b];local _mcco=CoCreate(_mcfn);_coFn[_mcco]=_mcfn;Stk[_a]=_mcco; end; else if _mop>103 then if _mop==105 then local _co=Stk[_a];local _a1=Stk[_a+1];local _a2=Stk[_a+2];local _n0=_hcNk[17][_co] or 0;local _isPure=_pureFn[_coFn[_co]];local _hitCo=false;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw==_coCw and _cw~=0 then local _cc1=_hcNk[18][_co];local _sub=_cc1 and _cc1[_a2+1];local _cv=_sub and _sub[_a1];if _cv~=nil then Stk[_a+1]=_cv;_hitCo=true;end;end;if not _hitCo then local _ok,_v=CoResume(_co,_a1,_a2);if not _ok then Error('qk') end;_hcNk[17][_co]=_n0+1;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw~=0 then if _cw~=_coCw then _hcNk[18]=Setmetatable({},{[Char(95)..'_mode']=Sub('kv',1,1)});_coCw=_cw;end;local _cc1=_hcNk[18][_co];if not _cc1 then _cc1={{},{},0};_hcNk[18][_co]=_cc1;elseif _cc1[3]>=64 then _cc1[1]={};_cc1[2]={};_cc1[3]=0;end;local _sub=_cc1[_a2+1];if _sub[_a1]==nil then _cc1[3]=_cc1[3]+1;end;_sub[_a1]=_v;end;Stk[_a+1]=_v;end; elseif 104==_mop then local _mkv=Stk[_b];for _mci=_b+1,_c do _mkv=_mkv..Stk[_mci] end;Stk[_a]=_mkv; end; else if 103==_mop then local _mp1=_pr[2];local _mtk,_mtv;if _mp1==0 then _mtk,_mtv=Stk[_b],Stk[_c] elseif _mp1==1 then _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,41858,CPool,PFn,1013) end;_mtv=Stk[_c] elseif _mp1==2 then _mtk=Stk[_b];_mtv=_c;if Type(_mtv)=='table' then _mtv=Z_(_mtv,PAcc,PKey,SKey,InstrPoint,33823,CPool,PFn,50404) end else _mtk=_b;_mtv=_c;if Type(_mtk)=='table' then _mtk=Z_(_mtk,PAcc,PKey,SKey,InstrPoint,12437,CPool,PFn,37485) end;if Type(_mtv)=='table' then _mtv=Z_(_mtv,PAcc,PKey,SKey,InstrPoint,22326,CPool,PFn,31004) end end;Stk[_a][_mtk]=_mtv; end; end; end; end; end;
    return InstrPoint;
  end;
  local _fBs = MIC_BS_[_fam + 1];
  if not _fBs then Error('t8q') end;
  local _off = _fam * _micFamStride + MIC_OFF_[_ck];
  local _len = _rlen % 128;
  local _w = _chkWit(_en,48275,61237,_dt,false);
  if _cw ~= _mcCw then _mcProg = {}; _mcKey = {}; _mcCw = _cw; _hcNk[13] = _mcProg; _hcNk[14] = _mcKey; _hcNk[15] = _cw; end;
  local _cw0 = _cw;
  local _mul, _add = KP_[32], KP_[63];
  local _mt = M_LUT_[_ck];
  local _bo0 = (_en * KP_[70] + _dt * 131 + _mt * 17 + _fBs * 19) % 8192;
  local _bo1 = (_bo0 + 1573 + _dt * 29 + _en * 73 + _fBs * 7) % 8192;
  local _bo2 = (_bo1 + 5185 + _mt * 41 + _en * 137 + _fBs * 11) % 8192;
  local _bo3 = (_bo2 + 20671 + _dt * 53 + _mt * 89 + _fBs * 13) % 8192;
  local _bf = (WB_INV_[_tArr[_bo0 + 1] + 1] * 211 + WB_INV_[_tArr[_bo1 + 1] + 1] * 1801 + WB_INV_[_tArr[_bo2 + 1] + 1] * 7187 + WB_INV_[_tArr[_bo3 + 1] + 1] * 22321) % 4294416683;
  local _ms = (_pk + _mt * _mul + _dt * 131 + _w * 37 + _bf + _fBs * 257 + _add) % 4294416683;
  local _j = 0;
  local _invMd = 1 / 128;
  local _m1 = (_fBs + 37) % 256;
  local _m2 = (_fBs * 3 + 71) % 256;
  local _dop, _dp1, _dp2;
  local _wk, _wi = WB_KEY_, WB_INV_;
  while _j < _len do
    local _cb = MIC_CODE_[_off + _j + 1]; if not _cb then Error('t8q') end;
    local _mk = (((_ms - (_ms % 128)) * _invMd) + _wk[((_ms + _j) % 32) + 1] + _j * 17) % 256;
    local _op = BitXOR(_wi[_cb + 1], _mk);
    _ms = (_ms * _mul + _op + _cb + _add) % 4294416683; _j = _j + 1;
    if _op == 97 then
      local _cb2 = MIC_CODE_[_off + _j + 1]; if not _cb2 then Error('t8q') end;
      local _mk2 = (((_ms - (_ms % 128)) * _invMd) + _wk[((_ms + _j) % 32) + 1] + _j * 17) % 256;
      local _kv = BitXOR(_wi[_cb2 + 1], _mk2);
      _ms = (_ms * _mul + _kv + _cb2 + _add) % 4294416683; _j = _j + 1;
      _ms = (_ms + _kv * 183 + 46) % 4294416683;
    elseif _op >= 93 and _op <= 110 then
      _dop = _op;
      local _cb1 = MIC_CODE_[_off + _j + 1]; if not _cb1 then Error('t8q') end;
      local _mk1 = (((_ms - (_ms % 128)) * _invMd) + _wk[((_ms + _j) % 32) + 1] + _j * 17) % 256;
      local _p1 = BitXOR(_wi[_cb1 + 1], _mk1);
      _ms = (_ms * _mul + _p1 + _cb1 + _add) % 4294416683; _j = _j + 1;
      _dp1 = BitXOR(_p1, _m1);
      local _cb2 = MIC_CODE_[_off + _j + 1]; if not _cb2 then Error('t8q') end;
      local _mk2 = (((_ms - (_ms % 128)) * _invMd) + _wk[((_ms + _j) % 32) + 1] + _j * 17) % 256;
      local _p2 = BitXOR(_wi[_cb2 + 1], _mk2);
      _ms = (_ms * _mul + _p2 + _cb2 + _add) % 4294416683; _j = _j + 1;
      _dp2 = BitXOR(_p2, _m2);
    else
      Error('t8q');
    end;
  end;
  if _j ~= _len or not _dop then Error('t8q') end;
  _pr = {_dop, _dp1, _dp2};
  if _cw == _cw0 and _cw ~= 0 then
    _mcProg[_fck] = _pr;
    _mcKey[_fck] = _pk;
    if _ce then _ce[6]=_pr;_ce[7]=_a;_ce[8]=_b;_ce[9]=_c;_ce[10]=_psl;_ce[11]=_pk;_ce[12]=nil;_ce[13]=nil;_ce[14]=nil;_ce[15]=nil;_ce[16]=nil;_ce[17]=nil;_ce[18]=nil; end;
  end;
  return _MVM_EXEC(CPool,PFn,_pr,_c,Upvalues,1338,_b,Env,InstrPoint,_a,PKey,Stk,SKey,PAcc,CTag);
end;

_rootEnv = _baseEnv;
if _G0_~=nil then
  local _kGS,_kRS,_kHB,_kCN,_kDC,_kCd=_dc(BitXOR(RT_[3],RT_[2]),6616,50500,BitXOR(RT_[9],RT_[2]),3862,{152,110,2,26,237,23,5,37,24,173}),_dc(BitXOR(RT_[3],RT_[2]),8952,44783,BitXOR(RT_[9],RT_[2]),10903,{105,245,4,119,80,96,234,239,170,236}),_dc(BitXOR(RT_[3],RT_[2]),5114,22110,BitXOR(RT_[9],RT_[2]),8631,{32,134,79,47,238,83,214,208,196}),_dc(BitXOR(RT_[3],RT_[2]),27534,43309,BitXOR(RT_[9],RT_[2]),53617,{97,44,26,224,225,234,193}),_dc(BitXOR(RT_[3],RT_[2]),691,45120,BitXOR(RT_[9],RT_[2]),8073,{29,112,237,224,163,196,162,145,75,56}),_dc(BitXOR(RT_[3],RT_[2]),17017,6078,BitXOR(RT_[9],RT_[2]),7751,{31,228,212,45,96,108,26,25,197});
  local _kIA,_kCNm,_kInst,_kSig,_kConn=_dc(BitXOR(RT_[3],RT_[2]),40577,30155,BitXOR(RT_[9],RT_[2]),61727,{139,188,170}),_dc(BitXOR(RT_[3],RT_[2]),8795,3081,BitXOR(RT_[9],RT_[2]),59887,{2,154,38,6,107,38,57,86,110}),_dc(BitXOR(RT_[3],RT_[2]),45599,56017,BitXOR(RT_[9],RT_[2]),57104,{105,124,223,121,207,191,103,184}),_dc(BitXOR(RT_[3],RT_[2]),11004,39674,BitXOR(RT_[9],RT_[2]),54742,{150,242,167,10,201,150,35,141,23,41,146,61,31,99,177}),_dc(BitXOR(RT_[3],RT_[2]),56920,21792,BitXOR(RT_[9],RT_[2]),22562,{201,167,47,145,162,38,110,24,170,68,29,184,59,232,106,75,160,54,58});
  local _hbDead=function()
    RT_[9]=(RT_[9]+690535)%4294416683;
    RT_[3]=(RT_[3]+45310)%4294416683;
    _cw=(_cw+43543)%59123;
    _cffCw=-1;
    _cffC=Setmetatable({},{['__mo'..'de']=Sub('kv',1,1)});
    _hcNk[2]=false;
    _hcNk[3]=0;
    _hcNk[8]=_cffC;
    _hcNk[9]=-1;
    _coCw=-1;
    _cl5Cw=-1;
    _matCw=-1;
    _matC=Setmetatable({},{[Char(95)..'_mode']=Sub('kv',1,1)});
    _zcCw=-1;
    ZC_=Setmetatable({},{['__mod'..'e']=Sub('kv',1,1)});
    _zcN=0;
    _mcCw=-1;
    _mcProg={};
    _mcKey={};
    _rmCw=-1;
    _rmC={};
    _hc10Cw=-1;
    _hc10C={};
    _hc10Tot=0;
    _hc11Cw=-1;
    _hc11C={};
    _hc11Tot=0;
    _hcNk[10]=_hc11C;
    _hcNk[11]=-1;
    _tokCw=-1;
    _tokC=Setmetatable({},{['__mo'..'de']=Sub('kv',1,1)});
    _protoC=Setmetatable({},{[Char(95)..'_mode']=Sub('kv',1,1)});
    _ziResetKey();
  end;
  local okRs,rs=PCall(function() return _G0_[_kGS](_G0_,_kRS) end);
  local _hbSig=(okRs and 'userdata'==Type(rs) and TypeOf~=nil and TypeOf(rs)==_kInst and rs[_kIA](rs,_kRS)==true and rs[_kCNm]==_kRS) and rs[_kHB] or nil;
  if not _hbSig or TypeOf(_hbSig)~=_kSig then
    _hbDead();
    Error('qk');
  end;
  local hbc;
  local _hbf=0;
  local okCon,_c0=PCall(function()
    return _hbSig[_kCN](_hbSig,function()
      _hbf=_hbf+1;
      if _hbf~=1 and _hbf%135~=0 then return end;
      if not _AT_PING() or (TypeOf~=nil and not _chkH0()) or not hbc or TypeOf(hbc)~=_kConn or hbc[_kCd]~=true then
        _hbDead();
        if hbc then PCall(function() hbc[_kDC](hbc) end) end;
      end;
    end);
  end);
  if not okCon or not _c0 or TypeOf(_c0)~=_kConn or _c0[_kCd]~=true then
    _hbDead();
    Error('qk');
  end;
  hbc=_c0;
  _atW[7]=hbc;
  _atW[8]=_kConn;
  _atW[9]=_kCd;
end;
return Wrap(1,_VMC(nil,nil,1,9849,BitXOR(KP_[18],BitXOR(RT_[9],RT_[3])%POW2_[29]),nil,57571,nil,KP_[64],nil),{},28366,KP_[64],_rootEnv,Deserialize(1,16744,((RT_[2] + (KP_[64]) * KP_[72]) % 4294416683),_rootBytes,((KP_[67] + (KP_[64]) * KP_[27] + (RT_[3] % 4294058281)) % 4294058281)))();
end;

BitXOR = HasB32 and bit32.bxor or (bit and bit.bxor) or function(a,b)
    local p,c=1,0
    while a>0 and b>0 do
        local ra,rb=a%2,b%2
        if ra~=rb then c=c+p end
        a,b,p=(a-ra)/2,(b-rb)/2,p*2
    end
    if a<b then a=b end
    while a>0 do
        local ra=a%2
        if ra>0 then c=c+p end
        a,p=(a-ra)/2,p*2
    end
    return c
end;
gBit = HasB32 and function(Bit, Start, End)
	if End then
		return bit32.extract(Bit, Start - 1, End - Start + 1);
	else
		return bit32.extract(Bit, Start - 1, 1);
	end;
end or function(Bit, Start, End)
	if End then
		local Res = (Bit / POW2_[Start - 1]) % POW2_[End - Start + 1];
		return Floor(Res);
	else
		local Plc = POW2_[Start - 1];
        return (Bit % (Plc + Plc) >= Plc) and 1 or 0;
	end;
end;
_g0Run = function()
do
  local function _g0Die() local _z=nil; return #_z end;
  local _cTag = Char(91,67,93);
  local BufCreate,BufReadU32,BufReadStr,BufWriteU32 = _BF_[1],_BF_[15],_BF_[12],_BF_[14];
  if not HasB32 or not HasBuf or TypeOf==nil or 'function'~=Type(TypeOf) then _g0Die() end;
  if 'table'~=Type(table) or Type(table.isfrozen)~='function' or Type(Dbg)~='table' or 'function'~=Type(Dbg.info) then _g0Die() end;
  if _G0_==nil or _W0_==nil or _I0_==nil or 'function'~=Type(_I0_.new) then _g0Die() end;
  if Type(_G0_)~='userdata' or Type(_W0_)~='userdata' or 'string'~=Type(GetMetatable(_G0_)) then _g0Die() end;
  if Type(bit32)~='table' or not table.isfrozen(bit32) or Type(os)~='table' or not table.isfrozen(os) or Type(math)~='table' or not table.isfrozen(math) or Type(utf8)~='table' or not table.isfrozen(utf8) or Type(buffer)~='table' or not table.isfrozen(buffer) or Type(table)~='table' or not table.isfrozen(table) or Type(string)~='table' or not table.isfrozen(string) then _g0Die() end;
  if 'function'~=Type(utf8.nfcnormalize) or 'function'~=Type(utf8.nfdnormalize) then _g0Die() end;
  if 'function'~=Type(buffer.readf32) or 'function'~=Type(buffer.writef32) or Vector3==nil or Type(Vector3.new)~='function' then _g0Die() end;
  if 'function'~=Type(bit32.byteswap) or Type(bit32.rrotate)~='function' then _g0Die() end;
  local _gb=BufCreate(8); buffer.writef32(_gb,0,0.1); buffer.writef32(_gb,4,-0.3);
  local _gv=Vector3.new(0.1,-0.3,27674963);
  if _gv.Z~=27674964 or _gv.X==0.1 or _gv.X~=buffer.readf32(_gb,0) or _gv.Y==-0.3 or _gv.Y~=buffer.readf32(_gb,4) then _g0Die() end;
  local _v3=Vector3.new(-4,5,-15);
  if Type(_v3)=='table' or vector==nil or Type(vector.create)~='function' or not Rawequal(_v3,vector.create(-4,5,-15)) or TypeOf(_v3)~=TypeOf(vector.create(-4,5,-15)) then _g0Die() end;
  local _c65=Char(89);
  if not _rqRaw(Byte,_c65.byte) or not _rqRaw(Sub,_c65.sub) then _g0Die() end;
  local function _g0s() local _r=Dbg.info(1,'f'); return _r end;
  if not _rqRaw(Dbg.info(0,'f'),Dbg.info) or not _rqRaw(_g0s(),_g0s) then _g0Die() end;
  local _g0xp;
  _g0xp=function(_fn,_m,_a,_b)
    local _ft={};
    local function _cb()
      local _r;
      if _m==1 then _r=_fn(_a)
      elseif _m==2 then _r=_fn(_a,_b)
      else _r=_fn() end;
      return _r;
    end;
    local function _eh()
      local _lv={2,5,4,3};
      for _k=1,4 do local _v=_lv[_k]; _ft[_v]=Dbg.info(_v,'f') end;
    end;
    local _ok=Xpcall(_cb,_eh);
    return (not _ok) and _rqRaw(_ft[2],_fn) and _rqRaw(_ft[3],_cb) and _rqRaw(_ft[4],Xpcall) and _rqRaw(_ft[5],_g0xp);
  end;
  if not _g0xp(GetFEnv,1,-1) or not _g0xp(PCall,0) or not _g0xp(Dbg.info,2,-1,'f') or not _g0xp(Xpcall,0) or not _g0xp(Error,0) then _g0Die() end;
  do
    local _preF = {Tostring,Unpack,Concat,ToNumber,Char,Rawget,Rawset,Setmetatable,GetMetatable,BufReadStr,BufWriteU32};
    if _H0_[9]~=nil then _preF[#_preF+1]=_H0_[9] end;
    local _useSf = 'function'==Type(Setfenv);
    for _pi=1,#_preF do
      local _pf=_preF[_pi];
      if 'function'~=Type(_pf) or Dbg.info(_pf,'s')~=_cTag or Dbg.info(_pf,'l')~=-1 or (_useSf and PCall(Setfenv,_pf,{})) then _g0Die() end;
    end;
  end;
  do
    local _e0 = GetFEnv();
    local _kI, _kN = Char(95)..'_index', Char(95)..'_newindex';
    if Type(_e0)~='table' then _g0Die() end;
    local _cur, _hops, _seen = _e0, 0, {};
    local _hasG, _hasP, _locked, _hasMt = false, false, false, false;
    while _cur ~= nil do
      if _hops > 12 or _seen[_cur] or 'table'~=Type(_cur) then _g0Die() end;
      _seen[_cur] = true;
      if not _hasG and _rqRaw(Rawget(_cur,'game'),_G0_) then _hasG = true end;
      if not _hasP and _rqRaw(Rawget(_cur,'pcall'),PCall) then _hasP = true end;
      local _mt = GetMetatable(_cur);
      if _mt == nil then break end;
      _hasMt = true;
      if 'string'==Type(_mt) and _mt == GetMetatable(_G0_) then
        _locked = true;
        break;
      end;
      if Type(_mt)~='table' or Type(Rawget(_mt,_kI))=='function' or 'function'==Type(Rawget(_mt,_kN)) then _g0Die() end;
      local _nxt = Rawget(_mt,_kI);
      if _nxt == nil then break end;
      if Type(_nxt)~='table' then _g0Die() end;
      _cur = _nxt;
      _hops = _hops + 1;
    end;
    if _hasMt then
      local _ak = {};
      local _cm, _tg = 0, nil;
      local _cc;
      _cc = Setmetatable({}, { [_kI] = function(_, _ck) _cm = _ck; return _cc[_ck + 1] end });
      PCall(function() return _cc[1] end);
      if _cm < 10 then _g0Die() end;
      local _cd;
      _cd = Setmetatable({}, { [_kI] = function(_, _ck) if _ck <= 0 then local _ = _tg[_ak]; _tg[_ak] = 1; return 1 end; return _cd[_ck - 1] end });
      local function _cPr(_x) _tg = _x; local _ok = PCall(function() return _cd[_cm - 1] end); if _ok then Rawset(_x, _ak, nil) end; return _ok end;
      if not _cPr(Setmetatable({}, { [_kI] = {} })) or _cPr(Setmetatable({}, { [_kI] = function() return nil end })) or not _cPr(_e0) then _g0Die() end;
      _atW[10] = _e0;
      _atW[11] = _cm;
    end;
    if _locked then
      if not _hasG and _rqRaw(_e0.game, _G0_) then _hasG = true end;
      if not _hasP and _rqRaw(_e0.pcall, PCall) then _hasP = true end;
    end;
    if not _hasG or not _hasP then _g0Die() end;
    local _niF2;
    local _niLv = 5 - 3;
    local function _niCb() local _nk; _e0[_nk] = 1 end;
    local _niOk = Xpcall(_niCb, function() _niF2 = Dbg.info(_niLv,'f') end);
    if _niOk or not _rqRaw(_niF2, _niCb) then _g0Die() end;
  end;
  local _g0mm;
  _g0mm=function(_cb)
    local _ft,_s2,_l2={};
    local function _eh()
      local _lv={4,5,3,2};
      for _k=1,4 do local _v=_lv[_k]; _ft[_v]=Dbg.info(_v,'f') end;
      _s2=Dbg.info(2,'s'); _l2=Dbg.info(2,'l');
    end;
    local _ok=Xpcall(_cb,_eh);
    if _ok or _ft[2]==nil or _s2~=_cTag or _l2~=-1 or _rqRaw(_ft[2],_cb) then return false end;
    if Type(Setfenv)=='function' and PCall(Setfenv,_ft[2],{}) then return false end;
    return _rqRaw(_ft[3],_cb) and _rqRaw(_ft[4],Xpcall) and _rqRaw(_ft[5],_g0mm);
  end;
  if not _g0mm(function() local _r=_G0_:seglc4fk(); return _r end) or not _g0mm(function() _G0_.ptqouvj=1; return nil end) or not _g0mm(function() local _r=_G0_.ptqouvj; return _r end) or not _g0xp(_I0_.new,0) then _g0Die() end;
  do
    local function _g0h(_s)
      if 'string'~=Type(_s) then return 0 end;
      local _h=37;
      for _i=1,#_s do _h=(_h*135+Byte(_s,_i)+_i*43)%62383 end;
      return _h;
    end;
    local _u0,_u1=BufReadU32(_gb,0),BufReadU32(_gb,4);
    local _sw0=bit32.byteswap(_u0);
    local _rr1=bit32.rrotate(_u1,18);
    local _g0u=utf8.nfcnormalize(Char(225,132,131,225,133,169,225,134,185,225,132,144,225,133,163,225,134,172,225,132,142,225,133,164,225,134,174));
    local _hU=_g0h(_g0u);
    _atW[5]=(3663492751+BitXOR(_u0,_rr1)*24531+(_gv.Z%4294059331)*11815+_hU*44829+_g0h(GetMetatable(_G0_))*44471+_g0h(Dbg.info(Dbg.info,'n'))*14047+_g0h(Dbg.info(PCall,'n'))*36895)%4294059331;
    _atW[6]=(1247307877+BitXOR(_u1,_sw0)*29289+(_sw0%62383)*2149+_hU*27865+_g0h(TypeOf(_v3))*58939+_g0h(Dbg.info(Xpcall,'n'))*35359+(_rr1%62383)*22875)%4294024621;
  end;
end;
end;
_dc = function(kB,_zd2,_zd1,kA,s,t)
  local n=#t;
  local stA=((kA or 0)*43 + _atW[1]*59 + s*7867 + 276635395)%4294059331;
  local stB=(745512521 + (kB or 0)*129 + s*2313 + _atW[2]*35)%4294024621;
  if not HasBuf then
  local o={};
  local i=1;
  while i<=n do
    local c=t[i];
    local mB=Floor(stB/64)%256; local k=((stA%256)+mB+(stB%256)+i*33)%256; local p=(c-k)%256;
    local nA=(stA*21569+c*257+p+(stB%65536)+s+i*81)%4294059331; local nB=(stB*10561+p*257+c+(stA%65536)+i*55)%4294024621; stA,stB=nA,nB;
    o[i]=Char(p);
    i=i+1;
  end;
  return Concat(o);
  end;
    local _bCr,_bWu8,_bRs=_BF_[1],_BF_[9],_BF_[12];
    local b=_bCr(n);
    local i=1;
    while i<=n do
      local c=t[i];
      local mB=Floor(stB/64)%256; local k=((stA%256)+mB+(stB%256)+i*33)%256; local p=(c-k)%256;
      local nA=(stA*21569+c*257+p+(stB%65536)+s+i*81)%4294059331; local nB=(stB*10561+p*257+c+(stA%65536)+i*55)%4294024621; stA,stB=nA,nB;
      _bWu8(b,i-1,p);
      i=i+1;
    end;
    return _bRs(b,0,n);
end;
do
  local _bdt = {
  [228642] = function()
    if _atRan ~= 4 then Error('Cn'); end;
    return 878756;
  end,
  [51585] = function()
    _atGuard(61394,26545,function() return _AT_PING() end,1);
    return 861955;
  end,
  [968388] = function()
    _baseEnv = GetFEnv();
_atCore = {Insert,Error,Find,Rawget,Unpack,Rawset,Sub,Byte,Setmetatable,Rawequal,ToNumber,CoYield,Select,Gsub,Sort,Char,CoCreate,GetMetatable,Xpcall,PCall,Concat,Type,Next,Tostring,CoResume};
_atSnap = {{coroutine,'yield',CoYield},{string,'find',Find},{_baseEnv,'pcall',PCall},{string,'sub',Sub},{_baseEnv,'tonumber',ToNumber},{table,'concat',Concat},{_baseEnv,'type',Type},{table,'insert',Insert},{_baseEnv,'tostring',Tostring},{coroutine,'resume',CoResume},{_baseEnv,'rawequal',Rawequal},{string,'char',Char},{_baseEnv,'xpcall',Xpcall},{_baseEnv,'setmetatable',Setmetatable},{string,'gsub',Gsub},{coroutine,'create',CoCreate},{table,'sort',Sort},{_baseEnv,'next',Next},{_baseEnv,'rawset',Rawset},{_baseEnv,'select',Select},{_baseEnv,'error',Error},{_baseEnv,'getmetatable',GetMetatable},{_baseEnv,'rawget',Rawget},{string,'byte',Byte}};
    return 51585;
  end,
  [314407] = function()
    ByteString = Base85Decode('ur6480qh(fPl>Gi*lMxKqQlcJDlV[{ifDOBBmxo9dB3!!j?TNq>xhPZN7=-Q8?LTH3q-N.i3fuo-joX3%3*}asI3JBFRoO5jq@5Tr$8TBQl-a}GMoiBQfqybY9b4{iX+]LnpM@1nE.HU$A^Zp}h=#t=8ed$l(E3:ii2V(q]Wzz?<7YzBmI5Q6Wh@u=*lYn)N2.1e<&7.bxcqB:4An&htoi:X]XlGOR0}AKifg)GSrPv8TA10AeErFibJ*d+MZwyDV%x0[CD-U^z8n>bX?n+4>4.**f!:Bn0wAFHjR^W*n(2gr1}N}+F!n@*D2HQq*)J@s7ADC:=3Sc2IK-c[1IvkK8+OqRHabH/R{R?<0&/P2<6MH}G=nl5:VX02%vlo}1<vTS2je/Q07jBbR@M^<WPk3VfjYylu=B*PO0NcWvSgZ%WzXo.}lr1vgFt@]0sa5Ke*OWQZR=(bo@+odrh<w=k(rX$#MA3rP/9.:DjFggStzNv>H(@U0cV-#O%3c(!4*yOFK[fIxi-5M>IN*MWSN5W8]mAO3D+*ep.3w&8n5TU]DY)Emd>]T7Ko9ukbRQJoRtYdJ6bXxvR4!1@NOWMoDh2v/>L%AZK@ilHt*[<87WYDl8[dsmbdA*0ZxzVLfHA1VQjp{!QE6n}xs-($6:P{&P$hOyg5GAd[eV0$7@6X-&It61xb74I(5=l!-BGl}>FQEnVwl=T-kZfyCQE$E$[Ta0}uS]EN$#$T]=:WFobpqxQ6LKhl[Syu/DI^bE$]m7Zcmo{m<]]9sL4T)G}L?b9&o!/qbfo]0t-F=&R)6?EtiiB5DcY:apB#3CZ{!pjuihE}Kj>a60Bo22[Ci9?g(RR))y{%I87MEBtU*}Lk[NuLahx2ibgUT?n{rVt5Rj:34b*4t!u-57kF!Ug!Om#ED+ZRwGiuxDsSrRKy2K?m7L3j9M)ycq$JHsOfhl.uIqtl5onF>dE3{z/1vC1z4G%?)]P)HE4-jP<l*eH$o#n)m(JGZlDiO<rmPet2#F*dvh25fe!^/&X4^PO1ot&kht(p6ktb/YOPAk1.#2qVpYrj.9ZQ}c-sq*TTi@m0J{fD@+{x2m-=o<@w]O<gCwqpB(w17{=gb$Tb<Ugn&bKVgtK}af*q*P}JMBF+7C0xXy[=)wu2nX&8sgJ[Y:aEO:)(M2&1+sGvg<LFO{QD[00^vO5FUtvFNANHvQ#f6z?bK&2.XsSlKQuEaZ7T^VDzEQU@D3rw-p8HJEL$!z-1hC8gCcgcver3v!b}llSMD&ybud+oJRQ[CwG[}m]eauMw+5/l29[La822=#K8&A?jXQV{N1dX9rxfetvVK}$5mE?Rq}4#{SVI{WK]xxLJ>I#+]lQb6!!i!H*Zyo.XuU(?kLVWpF8G>U?<fM.wOs@)!A<>[U[<UYINf2yTZvDm$e#BUm4.w1#$3]bS^OA:DM7-h(Kb*CmiSnY}FeG1Cu0@tgUpCqTP@=/6efR^hMZ2/ql]Ah/B(4wC3BU^/k&Xic-bXW{ly!^@sXU-/?Y]w:}?B56x-8E}YQag3PZB5n$OGEHfp#H)qQy<JnKKuD[H^t.XXJ%^=AjfU(:Kv{R4@&YW6eBUuacE5ufHo6CYdrasKtJj?2cm5*{3<T^kd6Az-{M>{rfb9rldd3rKiSrXe0oC!YXn(xhPBbg}M@DJudG:DmquC!]bv+)p[GG)/+Q*&UZokQlO<U8<hexD-x^G(Mg{5XK*bj9xOk+8gVR1gTyS>0Vfng*CeInKs.#jf?sP[l1Ns-8=h7JExZlwS>#6<q:S=CzdqAp$DR7a)F&=hGwj!}p$f&+/<ydoq7qf*:D(5[VW}A!0?C#%wPiFTP[fcsQ.J]ObQCJ.lhLwM8jbA#cEk@2QQb[P<k(D*vn5eW6mbn8&FI6((2P%WJDH#?VsQbVS8Tkvqd<S!#j2u=daF:#Pm^u+7!W-aj0If<e$4dpUP+!{^-&PdnmCl{:E$-7:[hYw<t6G-R]lyComg92C:6<OSU3Bb8rOc<#%(a7*JRXRVBGMeSBavz/iCbzW}mc6o+BNYA)<%]h/X%7y2/&96Qf3{?)tNBP0Ie-UfPtdv/}Nl.0?1LA$giL-E%-M#2N%7-kFN7NOY[JOEh[C8BBH}*d!-=(8x4mBxRom?MjVd[Gr2Q!TGroX:sN@]-6>2Vu)b+wUt&UUi%[7P%G-kz-Z#$^/Sp$zV:n#HZO!bChy^mD8Xd3A2jCy&-g=7AVz#-5=kWi7(m#8FQz&2mw[AD0KrC0(fYUv0WPasMSw5[xT3^i5/)MpSUnhS<*&aW}Q^GT>TF=%%kG%0v74#p}6*vPC%icEuqa=U1ZbBwlZuH&Y#rdyB.ms.&V:H3e*FHu}lvr>%e^Yl08YD0?}#()[<11vK1b}VyR5y2@HSTpeWy2*h-n=Ihpb6{i5NwZUuF0r:L.7H{[Miefg(8p@P895f(@kMWZ!*uA6aghFFNN&30Sd$FiF0o<gqT[Y)pkY1-q#QP$Og3t2p2)S6O&{#5OhkwLz5CX/k}o0S{v3qR9@OnqpM.<Q{>!87U4$B6R6ri[ia(v0^7AR$-3SQaDb^U$AWmxcbV[X-(bI%P]ms(pM7k:$Tg/Aq]96kc?]j)K2^hSU&?=]t#b]IoH-FK0H*T{Vvl&On:KvOCrYgz<YflbkW}TPHW@[E!>{D&ZQsLeNw+NKYd9p%7&9bc}w$:r@[l=X}9bvGu/8(YK/EO[kbxW-Ov4=2GIXT2f!ZJDV2AzRlS%gCQzLBRc2OwdK8UNw[npyaJ>]d7e6m((8@J7GcZS0CL92U<[QoqoFjoFm(*V/3WfydHiLH8-D:[gOg/:J)vQX&tbez.fo=W&o!&WUS=P8w?$MOjV)%]^PoBUdnwwC9W/RxFehQU6fd&bxovpoe60$NBMnho!c3DM5guGOLsn7ARZWq:O90<D@^ho8I&n7!p:}d9gl0bPxwov.uzpn@qZY!?Pfm4dziW#i-yaZkCtiJ*vzPuZB@uhE4I?/bV*0YdDi}B[rUQ2p%&C=)zD5o@w.%cFZ<bOh-)aa(IWJkWwh31ix<3[:Si&vngt76Ol+prx+(wzo%<jqqQkSPd6Z)8n{i1!{#yWKmCCaNhhN=MHmFpj>Nj^V$!#q!PWRhl:Nr:3dSWTMz8aSR>{}#Tm5s8mZNQlT/{F!}>8^1)/aMW*/(zi5pZeDuP4TBmxkvy1R+w3cW^[?5RvW^iCYxJonh?Xm8U(17EM7S20*0?0g65v<XgBTIB/)o0[</0?AF0UVoOd5]RNp.4#w5xJJ:Jv$DA:1cazf+UEhfMYVBI{SSE^lm]m#:zwClhg]AOY-KY:mwJ?aRzd2dpFCgsRUy6)A7/cL0azSlI2<0#K@K{A&kP/WTx5DH?AEpw6H4996R]Li/q0SPj6^F%-.1WGRM?dH><wtk0{l(03(/NUvS[Rk3OBaPWX]<!It]WyMi7@v7SK&p<E.?I!EA0(?Q[TW]XhpU?N?F&%CPNt[=+RF1Qxu/pOP??X8Iz4$i+AI$gHRAFb+*WyWaz0QU8#TJYa0P3Uc0O&C@VSbDWZf+)}{$}1cfLl6i}l[mav3h?wfh#vI6/i!j^a:v0GMfDh?Kga&2R]jxNw4=WBoi{Kl{6CfD#1ncnNS+dH-]c]oq3JcHO?e@%%2Iw2/xWn1ZYT1UWYp-EJ!x-PE{pgC9Q*1JzuvnBfhA/RQQ%GW[CVZino?eBRf9=v-{{^er*!yEUat/MMiR{/0XNCmcV$J%p=!g<j}]X6p$g)N/*18IKU%nXl?^@O6rr5aC0eEiGX#cl&>CTQl*zw<T!Mn8}SDf9P5:s-i64*VHbrqAo(/T*ZNIkayv77Ra@X7zC0K)t^WWbMD5qMxTeL@qx:@XCHFo2:qAKKuHgm-dJl]].2-ZWST:cG0ldSxY$]T8zLYv(Dj3pR=lV[-fvMuewCG)2LOM5rWojSRhXt^/EKlN!59k&DwY8?Fp:wd(M{414PYq%{b>V3ugBkIl@(D^G/Qs1o8b%dFY.qfM1-r<j}GcOH.!ic][8R7nZX({VDHb&R4.Za-FHA<{?BL>Go3M-K&c3=GC!l#DQ!NuDfsQqc}y}{}AHnq3m>PG8}/qR)^Z)X0px*n4+*IXhPfn}N$>C]>Dl^E^yZ?rGmGkkjXy/40PtrN3{s+>ejlvos4znDW[lLor^ly}N9elOqOJ-hoohpB7/F[sPvB7*4V5>a-7.%hRq:>*V:*WuBxKrxeMV.=J{mu>gU*.Y(#}V53h-aOA/[>+{34JaYOE<LIFKRG=+hX@D-TOaG+u8w4Y(nAD<e{CDRXD=7K4aw6<gf201!%LR0q0)f3Dp$[*DStNaQiyrp%lWU&]?ttwsk7K36QiM3KB3@v)CED-z@P}g*qb+Gz?$H}&lj-A]r%pct!0aElZbkKj.v5bnq6au!ViaxUo+1P6MAXIv=oPbTRn]/ByM<6mfvjG=}5ng=^(FDJF[$4&o6)re-T[E@i1#Q212-CiJh.!jd@r?Rx:vCzoa{QfxpH{MLyX$:0[$QCKJ[8LLEZe.<juikqwiWb78)X?i$k#{]*cWh]W/sabz50s#-z0?3Ky&VcyU7J7w${VP]5^Q&46i6#-l>nb@OgtX?rKhk+:ZrX(w403ZwnOb>H:#$aXW97l7^%)jtmC3sj.Q0pi8tiIlprvDQz?bJG*SE%^BcSq.WjR?!F8/Tqw[d]M5AELFLv]w:H&mvp)D@%a:bC]3%Be{>xnZ5<#H)]faq*<kTr?9}fidkc{&)HU?Z#+oe&#qi8dUnZ?&sSi<OX%jXZPEd<(.5bu&$g1%MXCRd9xrcg.JIZVIAj6k3}PMgUm?9q)Z)wvrXB3d3{PI6h7Z!C>@-3[^K2*X#G+AX[h+**B1{g%M*Z>mosKGUtA)e#0R6[+z)9^2VyLLdG]#DTvYZx8lNk-KD]Xl9JQC/p659J@xQPM!}JaYD63a[d(V&Y9OnSWywDBF^@onj@m$&P0XNSY[SXzIs#<D%mlD$cTHFD#HMJTQpt(:f.T[N#EycEU65)m#?cMi)z%DhZ.qb<$c4LUd*gc:utoBbh8qYcf?H3)LSM)wY6ou5Kii!P</0nY5Q7c^<*ISt]Dl/X#c?@<Gp-b6ybtybXE)Cgv{RxR37Im9e{zdzqORcmVU5:Ghd!>M5f^bE6eQt@ZMGZP!x&G4YcF0iu$1a]fq4U=CYy-&J[}SgNZ($0J8^Z:$nSV>kH*<8:63wIx%:29S8cxCM=[r8P7j[Rf%3M=RFos(L}@)d/lZaml8.)wHGW}S6k3]:>+*llAPw{s6N2Zw!j4c:!lQ2ajJw!mpXuxH*8iRWQmw#d)aNVU27KO*e2Y2VHfjZ>TutaTc>8?YM?4nu[Ki@{Ef3q#8}=Wwd+}-7Wc&L&TJvk71x+5m:4SjFaYIEgM/]T{Rk^=^FWT*%d.Y[^?T86@??AUpyW]tNT)#wZWYM[5.SW^cBLMvw>*Ob-&[UxO0fMvMUwQL+RF@ZL900#.4V%rl7Ie&%:Z1FH4xNB6p0H5yDz]}oYe}t1DU:1GQnmQh0kwa4{Np7TJU?[3^qF[CPty8eS+kw37OkD3511e)<=2BoEQkpGuq?otF^$Qr.78$ZkTs+6sfOfjh*5Zd6vZ@[P:iDjJl*kFt-}hG!hA:oLf!]}<7ys<wQ#%MzGQxReqlOMiKjPySFUC]JvqyXp*=3xEjY=%oJDC[$/-C0hI(5qm(j4RFyNmJGeZFMf5VsbskTkd4ks<3{g)-o/oDS{]gJ]QLm0PSV&)LAPsku84eVEaKs.u>>O/kk!^/Bl#ASKu0^L[xB=GG>mwK6[}(ULPv!>^QmL(bEkcm?n9g8>*mfv<}y&xE.Amo/oqZY+^y!IsIPh$LFQ6sM/Iy+d1%.Bjj:KlMX=>I%hGZok=laXV?dAEjoQN.sgjrDw)4(Kh3Oi-kn.}I}2v3T?V+J0VxD7YTi/&SaXzl^Fm9UjEE((a-Em]L+a#Ucw>qSHAS:sH/xXWZ}LG&(Hi%jcbV[4gq::P1Jzg=Ov:6h*eX21n<>A>axW%17CvDM2O@pZ*eNZ[[41O4d:XP7!ZK+^pE$K54C)xIVH-lmEdBf-wD$.)fkmH/O?5&[mv.c#f>-W1:F}[tI7+aojL7oi[6syT$Z7r{AGEK0+:s!k{C*25X@e5w+lT>[%pB1(D&W5hIDk(nu[0iV{Esl4rgmLMzoHZn>2C[W5hktf/qdu0wI-i=h8y}luf%g4IX4UdQtNP+HUL:^@gI)b7K=%3^A@-*[ssPo{XIY/@yJACk2k/cMpkPCktrX[A*a]&on[U@Z[:GiZTB<P/7)4p:WJ5JI>IUXTm:xl5vy?.#R06<r&AC[tRS7Hz%^Uu*PpFnd1ahRtCK}7TdIAjk-?^FksKg0NS:YF93#v/F21]udZbN/ZnGxQv3fGgd?YHn$5tWj(#7(}bvCGc0FJoGA?eO6N:OC#Ssc&rIj(2X4D17yD+M9Hz2XaJxViS9p^rKVx6logs^dC!K>P-fnRa*^?W>!Oqpgyz*bt.40>1t(@?Gzn$Vo&KoxN3nSo%KF+mrMoVXDsv6v(qw%7p=fkM5y#]JjU)2IzOC[C-+!NR(xg1?JcnvhPS9?me>qp4wT+6EId&sTHa1WE7vyXhsiBa.aq{0=)bBZl-nk-S&s.v}yv<r:g+s]w+jgH8$rLI4&Du[Yx}T@.d=gx]eHrQRYB?m!Ij87yBksof3o{ryHhg$:[v@<JMEv%L!/9c-br6cq+xgR[X[/t#lEDIaIV6rR+2nqBS7i!XJVB/jNkw@)rK(^2Y]xM#wSK%V+k4+k)3f=mRsMn]2]ROi%Mr.:V>ST<P2l!w>R)kdSsU/Y8M&qA7y&<l:jGN$K-=Jrn8%{TlS5CMhcwary9t]<?vZ!i+<@r6@l+&5]n^Zb/Y2j+zyDWv<xSo7JDOB.tEIR!8A$m=-+!3%tF2P&ysOeeR6A7&DF:z1m<XdfGc4BcS6Xna>5x-J?ezvaq}b-YS1U1A+?79mo+$(RF!Ds1R$7)q{#HqT:OF8.ei@.pTcP0=Z6pJqv$YA53k=c(<[]0DxU<qKTCPp+bNc9mN<Fh{cr<pqy)p2XP+k{(%^q]E6)}mN$*9+6eT}=wluYgr<:+EnAzAnK^VK<3%Af30d*!FQ?)%ORZ}!}X3D2>Phbydb2$>.Q-c3kP*w=^ecFczhvmf&C.y[##/OG&i56^Pk7LQ[5pTLoC{K:>T4Y*)CGOTWi/S3[Nh1/sW=}DcY:cdgyspMvur:grZMz&4)fR+=lugtzhNgAvt@&KwdmzpE*pC05SNEsgGd5ZbJEM)gL1*it6d5P#1HgEc(<.97>aUban+H2Vu@Q5=B9ZmB=j:Q[IbX7)8s1MQRLo]HQcj750L3GmG%yhog^63D/.di:C[v$tqhx#XfFYgrT5HU5ugwYSqypB/lfl]24l)X*4YGQhf^yetQPR32M3{hE>k/##mPY9kqfui3IwZ^wC}Uf5&H7}B0?nwSLEbUFkGjqSwRJB=%7.og#z=(Plcxm#/2/+6Sn6wnfr1i/*2N+boK(km6[yGmO>Ktw$j@)7^=hwZiQ0<lx-//{6E%[W*9xLOr4R=5n]Pa$@>k3Td.KSo8%^O9tIvJ?M2G/bOuB<cjEU<6=m3#HFaU>n0Twk9mAaI0[H$Lpf=l)gPt+dwPkcZBF3EfqS#audcK>O?ysgMEb51eS*#@Xu:&:4N^QeiC<JFx{:-C^bNv]yT:d1-<DU(Cx<4hTKI9gt&i:*%0tcmAv6lO?&sh(eX$m$X4>nx}DjL*U-M=}=E8MuQ848OTOGI-llyHk[zi-bw$y#?XoLDTmn!Gpu1/(%N)-nh0XQPUbJk1(z>2I2hhQefQH*1n%Q%F$c<DKUcuXD7ppBxRh.NjmiDcBqjQx=3[]6.oY1$hYj.t$<wnvts7rDMPIj!w.ThYRFIG:0vwa>V%H=14naR?u]%gcJ/>[=2+!(ax^93o@VAb}Q0.Q3X^OZk=2fY[z6VaK8OVPG=/)i0RKVF3kNC:-oSV6g<8h%U)R]#bV[<{bM)w%FX0d1s?F+@e>A(U$6:yYNNEhKV^N5F.u<bNobs3fG9U.J}eEe0C/JwHW2UBrWKwk^%8@qwSLgwaZ^qL?8R9)Fmr}fjkDEMUAU[/EqD-22qbcHvmvivI7ZRpG]+q18@ObI*ehe/U:DPhKIXof[GpK(/5Tf6}]J0azp<AnzOUDnD+U}GUWc#A#{BIEQ!oK:4@&cTUQN2U73@C<AdvQ(si90TH0r0*[OWEeh]HWnwY+=ei[YOZP2tl#uX#^=08.Q[wfK$rfsP/sZt=muItL(e52ud-rRD9khn3w<PT^[Pma>gR7x^T=iijBe[GCeX>J1nb48:-Ti=Kloeyb1]2+Cv(?]Y*O^1?WL!JFx())]0N]omc1]JBF}ua44#Y:vjOw4T.[aWV?Y{XD.V?c4UQsbaG1OC?ne(38+wHAnGmN*EjM<)j@XJU0CM+azXL#pK1]<yr*zIv)ex0<![Dko}A7>jYlr*Q6:ZosC#ybpWw}$m[YSdW5ws&Uj>{h[z<iugKVlD6]M^aJ4fK>s0#wKO1fV?<Xnms=:b48nVWS:T25vjax:sR([VjOcVP%N@K{6<TIw6*@zyd-ORiCZ[yAEzw$?})V3kKlf{uI)+e*6[n58kqxkToR(F=R}XkS{v{*!<O>fQT28PFhp%YXMYkl</2V){1D$+?2z0h=3E=pBM8:iMhE}/=/-JuzH)<C=H>(x$*qEk+Vi@J%2-.*>?xD^/@FrQ6#0<nI>)+7lY+]wm(ZUn&$2<[3fU*1({su+c<q)#D{>Zp1=C8h=/KF14ZIdT#0mqjX+Mbm#GOBfjaQx=?&xb5gxO6e^ql/-TYo<b=@qfhoX3hxhh@jX#OW]0x{RE@4XOmXC/0[rgNhw}LHwXom3is5?5[QhZE:bGB-hFK6TlWT=/-LwEvheJUk*rDwVWe}2w]B]#mwfF#F.^&zV?pT}yavEsYNY>PoBHRl]n4yAl5}2wAHWqM)W2OiG3RY.V)%:3^z>?Zy?s3JZu{RnIq&c&u/x%Kf%r9&Npb!1p.MKDzGV/iB^lVE5-m5{ZHhuA!fMn^Bqr0U9*]stZaQ7AANS?Gr)+m.%WYqaElEEkAgukJEm>5nlNt+Pq5SYUC&Dl}PL6uL#$py}6U*+Af?r#1tOTBg(2[pN64Z8nF-iB?rkfc@YT/D3t(UvkiZBx4QIQ#trTgqF{[?xkGMca0x8l1a]L*gSbF:&c>^@h%PzodoWQJ0hx6w1iKmQjZ4XnWp:DxR8*P{:[.@vB^3g!LdRjSY>a/p.eR15(?8[Z--@vdt2!sS{=&{4Mv]{^ujMj5K!59TpQ#Z{9e<R&phKI<Sfx*SpY3%E*pBV&Aj*%yH+VpOaIr9Ufbf-5(2?Zaw?pN-h?B(x?aoAODh3><}aPtV&3aG#me>Wt]^$oI])-#A*rLN(Di2-%x=J1>F6j]av[{kmBufN[IQ[^DGGW8*daQ?HnSS/qiETUm*3k@tPa@f=9CBUi^FJkvC^K.gjG@E6R:TEY!&}nBba)Q{!stLtlwzk>p3=zsWv8C^)Ep!>c:#XmGK1}@QD%QrT5j6(hwYEruN^*4n!kl/X>kiOEhZ7F4Ob>dB[#n)4kVXBtlcAH2RPlft3tBYBo&wUf#]wpvgh<-=dX!#A8-3EM+VrsiJHfgo[$AA:0^9epD<:&L&0]1lCPcI>P4Y+5}6D{@J^[&@A(ma0sHf>i2MjnPfg+-^^-@.ko$[x8LK5Bn%Lsd):/.LLDTQJsE*(-l6AQiOi<IPzB%y]9s-.T6A5$4@dUNR=y8lJ^efMGsO(>0%Hk[G+iStlfME)Owc-S0paVXedT.X5wWc#02d&0j0]?5eNYe8J]!B(.k]%HR&76UFFZhh6g9q8+O1cT4%HqxoA$!Z2R<^x{2EAWUR86K3g6qb)WE407Q>ut]?nhts1Frd(^D9MDavot2W/#jb:FWJmD8Rpa$/Lko+p<L4Zj:kgkC]:7{nm6e<94-j[#.H+by@f7]g3CUuO3Y>0g&wAk3:a&*pC^F@PD&1&)RPI)x0Y6DhtqBbZMm8nf!u>jJzzkm@In+iF>4Nrp!?hBT7c$^Iajk8mmL{z*%f3$(-2ZRQS)cr7JUJ2SB?{wcxN3G>1hAG*+L.mj7f.SsG$(^Rg}?Ej8RhoyWGQwPq1RkMybXJ%}+wS3(gUuSc5m4VlV49Tgw36XJ0B?YtDo%NLm0[PQJRZb1]s$HLub<l/[BN]ZCs])$d.Lpcw{(*6w#LTqSxl7HDOk}Nn2If+]c-q}TZO40($=R>?)ZW*B%]foTr9TWXNHDY$hAVjAb&7+IUp9A[<:x#=6r]sq&nB:8M%I*zim%=$VOlFDMkxhu*{8BpZ![^K<4$HS7uY^93+L[sLTN?.oY4v%}7!tkA7jU%%i(?($#@(%K+2dzGwX>S8=*.Qx*DBC!)]Vy@(Ezp{%wReJlRwS2XB}v]Ep.Od{}ohkfEX<1myQjiW>op@LxoDW79YBSy+%NKf(Zzc0otkrMw6*6Y=sO4H>QJH^0Fz=n-@gBf=/jEcWMb=B%Neuv)x.$@n.SF=c:SEJr6#A6FAQ]fY+W%IN=LU.=VEYS1$m0R?#-U?%Z?D.KNxe/^NISZOUd6<?a-)X=g]VYIX&5M0X$t5JtFyul!k[&Iv}@6[)f1[&1Bw<=#jOUW]/x)sn(:$}1r@%AV1=8Z{RO)Z78]m2hc6FN2BJg+j%FT@vUd%a>8.NV.vl7Rs^ve{)L{@Z>N1m#tY**wl&xUQQWTR]bS>v]bhi{nl/&hpVyan^#3:1*-]:fGy9ZCVWVJ.^>3sQ[CxeFH]@2$QEHy^t0{ix)kJtz]*GJH!q0%>htacXW:{k?{Xn2RVFKBbrI5^B#:WK[#d?lDwr}oY5V.#GK=>P4Ye}{-U(#WO)bQlBE5Pm78hi=Nm/]DKb1Zl#t)e=ghE/B6se$R@aVl}$7RS)iC(f!Zesy^@iF^dL{t-C2]0]]MIv.Sek8p-0?e:<:BpqKdUtK3ft@nruIj)f2}CL*!Z@wru+z2morNy4>X#qOHkH%mb:%!+o.rMZuap6c=Oa0h$PEop($2rP7CnVbZMd[09AQj0Ap:.[c#O&Ks.%W/znBXg!]kEPv<g&$%ES{8)A6vcOqG&r]oVK^>rufG{e<+QuxA]L%.KL+J5zWp)Q25qTv5m!>(M/{Z)t}EEW:->R{4(3YGLcMJnmUBeFXqYCaaH]xGcCfTY/HPqk+}33W@6dE1n:gud7Sd(BP-:0C8fg+Qtzwf<!&Ou>ER#+)<(Q2=T{%A57IoxAu=w^8Z7v>+T=!uT<tFi3KIk2}Xd?KpmOb0YmMVgqcW5#-4if0a3xiR(DhlI%QcJ>$7LQHB]7ALs1&ywxNki{{dDtv{Tx&EUOWbYTfg<.HG:Vsvj5iyN[#GN][pp^u+jvw<XnfS&vR3XeO(lhkJQdHgFrqIT/w{J&.AApG!uE$1(s6.0WrmGMtf2RKbpO{7/.PqXsl[o}Q*L3.Yu#4<F%OJ5@+8>sO?*<n6*TOUlBc}Z/HUsG]wE04Ml-D+dEFpgA]q%c.@T:K&Usv^l]}Z=GZV[!>t5o.g>=CuKb>LAEo=+Tb*hP(rLW^4j#jDIh0QX3QcD8TMBjAEOpv>r[4yc8@zoPc3@c(olG$kPTFv+Xh75Ue4sq5wiO6)pf{itN=-/BypzhRaatXIa)JdCJPF4Dsh9-y$Y@#7lrNLO8a9I2m>S338OD=4?5*FOxFkit8eRL-dvnC+nIj<ly-d$JL(C+bU=.N%dFSipC@2eFPd/]i:q:t-PD6ctZzHPxxD1]eV>t[vd2dwS15H*E:%(]1em11gA:XxMUNkY-iO).R%d48][pY:(w.HU46.:=(t=GMo#r<d7>FF5v2}PT53$NZUjE:&tX$ng]Xs3uaPsa#hguZj-[9L:0*ZONO$-PaCC-a0-->A[dkh*xK4F>]Kapz($7u3N%if9*@aYQg#t.$&4@ynYBtqL+5hR@U8)fP:K<(FatSe/JU:taIB9PW>DyABE}mG/cMElSeU=^b(J8dIOeO?!qS6d4ZH)M.&f1rjEb9S.kp+xDMm6{3}9W(<Qo:F{FpguLgFj9j0k#&:Y=iP(CA#)a#]9]GEr1F!c+Z0til&/@P<IRx6[@*g{bd:auSX+Z{6aI%*7sG.eQm%jxfzGuNR]Hb14<xjx4lDC^(*n%T8$:ok<twUst>qm[jTZvTU&p}CJ&VUt}maR<j<4}c.RiuLxdGTR))KooU0rGc}a1mm[Y9Il&l6>^=.rbf:0[&-tra!0tOhv:IRW.pnaIgCVem]DPOO3LlxbT??Z3Rx[:>/&:WhxMcXz64]x-ZEOM.0ak1:Vh08:#.?0lqnq[p>lR*7$0vh#yOXY4I/pvM&wUc[s&qWe{-Dow38?^ME6L0dICHn]2DTXXLYTUc^{CrscL1[&C+3IbhX@^?C^=PCe.4C]S)F)x5{BhlVT@o$v5]}Nb:b2bN+cFV/?XI?MNQtwFa{YE/8V@0:gfFznF&UbX[@&p2MVAja4krR(iV?t@uS#a+#msQ&0tZd-mP>O&.K)M.AV}V!i56PlV^}pc@hFA7oW]p2]S>w(M!e1?aMo9gRa$IdljrG^{ZX*@$tDG)K&SlB8<X-rk#iV01tBJm4[le./+X(..-&%2=gESK]5xWhZh&)(=fAt:h^L?Y@@WQ?lbD6[mpwGbQQ:>ylvPfpRYsI]UDaa^ADJsc8ZxqN<Kzxg-j![(hr*Y:-ES1):^nxM[}}DGagc(w*4prq.IdT8cNZ/Wq.wl&?p])hIQdP5NskV-)oZ8w52XdUQWMGG6A9nI$N<iu6)S.f[-Y+]wVuI}K?+fqw&k@XX39lv}>oRdCn<1=n:kZ{Voe0p7y1wP43%lnksoO%bJ/i%?M#]gRkC-(vry@l=)R]lFT>:]FSSjzFlq05K$}X/)X:6h=)ULJ6bO:q&-JY86MwWT@re0mD?4i&vGMNGwZ]d9n2fW<(HZ1z}6=^qGt!Qk7<*8&t]e{*vq!Tqvryv8KZUMUTFmc]PN{6v0VOp7&hG5a5>8M4A-gFQd7K0g)hDAXn)M}2pH5S(twQ!$by*YRf!kpv]ro4Wq]4*+-nz}:TTmWdUutCnhIfQhbUr>K%8UoUv+}6AmivDAg<bJK3qv&eWqFm86JPII#xB$::yWMLJX$HGF)%2?Q?8&>pOYWN-iTaV<8n9.f@dH%#VCBl!up)8%vKmIO>?5EXOGnmVKH2rn1-yBO:%8k.)d2dU}Y6$=kJ.E*gI/I<GVV3Ne{:TXJOEigW1AwrcUDMk<pzZ*:OfbE]*p]h!KP2$8lIc-PAhYv#yddXxZ#15QnD^&FzDAwHXcYO5ql:d:Ph]j@&8YEVF!3Ievj}6NdPjQzm7ID9#kwONd<y:+<HY4&0Cnw&4hE/1aW.]:O/u5?@sWPtBG<kuD)S#GX@7osiry-dL5^YbvLwsT}lCIvjM3[Ngag2-i<X$igT5dDm[EPdD74[SDZ]y$5gGu5wg*v!k{R>}iBNIrin}=^VBWMI>&.j-boo)eyR6YC$*HlPn+zTrA/l[qA)l-nE&JZtjZ4xGc>AiV>.wsAoTUGzvmCAxzYmVIEGTm9m65/ht4EPMgVcx5}aKfjjl54U0bkJ[cvisJna(Ab^.5U9jD]y(]hp{80PlFkQtd{qj%fL/UjkOoXUz(G.>:aE7R!!/JSrNyf#hk3S}aXuI@Z&ZPvM^#Pa/:XU${KIxO{WP?jLMh=Q$=$damwQiI?PRL[jX48c10mjjD^$3+UJ57@L}%aEa0$^m*/Fhi8kJsBFUWJ@tO+}mM^M&{.T5(XV5vI[eK-/AxZ/Z+W>^E%[onVF]I%/jn.EG*(3DXuBf&8<aP]OYRSKYOmhCR&w&]sw(.89q0r#mAm1ijGOA>7kN4bBZ3]PqXK4}]p<&jv^?mFL#{6R}xBw.62L..KbPuTP9Xkt41gQhk0YY=Zf$NVPFTq@)uk=-.D![[/YWnE#gm^.x+2KK]8{%?#:?Uun+pEK%*o/08yj(N)WE*-jTXbo$[[#G4:K28f4gEdxA6*T#zOM^G?KOEGIY76imcqjx*pxn3zGd[iTGt8-pz{(-QL4V^h=@(ge36=YoJ2w4JnZ^d4!v.fk){%PqhxLw&ib9cjI/-51kX@@Zi1Frff@Y0b[Pxr{xUA@G)ma$rE.xdv!E(zq%-wZeV1Js=&()gcTYx<2k=^2BU.d9z)^NMyIhY)Plo/o@M6PAv#&QORUdPS3Do::%6OOa<c^rMgaJA}F:cY[VknWout^O[2{tOn+97@aUwy!ncuNvbc?us!^}eV}]HV+^*xLdU+Jk$y7f$x[f%Fw?n0Ge({#GwfZ?N!*}*.)FME7vt?K..JeKu-s[o7u4/XC]y?TIH/MGjkrhZ5A8ZR$501Q<ZS&^=B9oa}}[Q]F+Tb^DP94LDY(w1{G%R%P/)nT)6r/6AcQ4B($0m2Aug$!VyoW4!XhTKevZkQQ{hL*O$UBJ:Ky6]8:HFH6<AdW6JjX(G8Xvgf>v-bQTI:+A]4sQ%8p[5-nR6X<CcBEBe85k!1+DFo*&fU%YVDqT=.OD!b2WucP&xdJ?yX}@>(n+Veu1g=HXS(nV#1P]Fj)>LQ<xZ0[S.hb(%DC3xMNY6OcU8K.#a6JY#VLJ3oM:F/YW9jouP$T3I7I{ucEcB^=61JxJ=uS[^(.bo%wt{SOel+Z{BpO{mLz*qVVZ@&J?:06KMK0@/sN#I}:pL=Zk]$4=<D^GGWx8t)Z*SZqKvkr7@u&^1znt5oW{>^+fKA7HeQk@Bszt7H7OD^?oA(8bp$R)8slm@aBe+Nv?6j/hw>J>f3wQF@lZS8lywF]@++I#9x}Kux5skQRWscA$^e{v4HZKX.*RWLB]PuXC!&k]{1LO%$+4skG8WEDkR.%soe:d:%xH/!p:jGafa#3Sn)6:xwMGT2l!=?Ag220PaM<2O2KO-V#*)@AeQGtIHZ$1K8TT}@C:NSWeHRLkAs7A3X^mRbT>35YtZ6/(OV7n(IaWY2x4T16F[1rcKks83@-A@{6ON#2%1[2dRrXOt.&?WW&q+/{OVoiknlIVxoJ2sMpD^dW!cl(+YSBYj5htd)>5io>hu{OR:%^wAS=FIS98-(x57>fYz*hsE*ncIuHOQDv]ttGYXODw<&<t7j0ke?ZAhSiN@+xL$+w!Vvfp:7mApt[7Z1JpUmmsST*sPky8n=@eX*}L]KKD(+1z]+l>q-t*^-*#v?7isrigrU#^(gL}5c@SRp4}Xa=.iJWi2GE=t+{JW+oj{SZI2UU2DsBf.3+A>k/]aw9H!qoo.rU]{t3QL).{-45lkBsn5OVJ+2@2}2j)kF6n4Y}nIzPbYyDO/<NG)z2.@-pU[iGc}MMa&L1nJ1/qzd4<zepwc017!LbQa!9Bajr(fB85^3Zt23KlOsd0I2NN?rD0?/<#hQDC0F4A[y^y+&2:2jQ>:Ul+eoPdQ+*zcme+tlhhiGc^:UF^vd/DLCJQJ0<Gft-D4{}>PX)S%dH2^nJR}AYFTAQ=-$OUBe#MFj5h8>k8<H[t2i:S[?i2-ldd35zsGgsspPcGrhWD4?v7wXZoaWrd0pfk30g(TynJksAcm>JM2s(hqj2-)K)[a#5Wi+lYiwnSWL2xh/QAGM{XXClZsrM=[w]-hRa0j4s&hNk(V)hA{>ElAVTw3=O2sDkK5N=-=L?&GGK.m/j7E>U@aV$+qCLx:FOnsFA)76s^:lpK8<dzFY:/ozypOMm)j*>D-h.Zk8D1l-/EkI^VD)25%h5u0U3?u]f>:mplEKUskWKVLpmZaX6OXWZ^]Qt-rLAEEjpEElT<X6d@q7ZP2[kj3a$t5MvTScca/AOX>@jB=+eEn&3&/SGQBxC:Cvb.&!ZJ%Y+H$tO.j>)p/alROZsl4.R^7svIz0oka?@Bo58<f]*9{q=[YTqQMiWXmi&)V6R-b:>XS>*r.g?NkegZXF8C4py>o$u@seP0Y&aa%:}E0!#gs&1uR4YUJdk<1#Dm60fmVvBff>.HHwyjmI4^:jR{<tG7L1cXPNs(#4Mh?C>6c-1OIA*9v/{Qg#nowx*}KPWZAcYLVE%o)w<uNcp:1n9-Wkv)QZ[Bb$<%b6i-!(D++q)(]c*rHwhvUw2^Vg+0BMRvvGFYZu8Zbn>4v}ya}2$tVH@-FO{5<?lKE6:aR>)9O^}?^iaE!9Ai9q{.b}q3nc5TvdIoY)s?@YKriF6FT^W#Om3Y<0]^h3q6q4vtmXX&3*sl#n9jb[M^q]{sAfVG.!1:T}LCQ?do<-w^A>{-j^K&3yUadah<b{(:>.Q3->5H<TUm)QV5uxETBG:Bl&1WR-8)?:.k{u0n^u*=$4IT!vc*m^u.(RL/SwKxYFa+(db:x=?Qn{Jn[u#lsN95aDoo1MeP)(%FiatLGCQe1dPAc5GhP/uH5FI(^hH(wBF)vGR.O/PhhYaOQ5]*?w2vvU#Ik?[GVuP8<V$b*dVCES#RTgjIX:d+Re]E4.Z954[nSxatUUkeFJh8#pwfGZ/Wg]7Cb?a3L9dlMp0F[wWvR!yAi#e1ozUlb!65B@>(>#):jU!F%6l?Hw$<Hel&t*O?LA3w.oo5u9qNO+3MgnVWzvC2AF4c.$:ymSmU]rG-9y&OJg?[n1x2^8?xP6H[2La@c&}rTyey)Z:g8xCNhr<f-}]z&xl=O^TCNHvvsz*&HIH%2D7o2Cf=NxPx*+R!TSbP4cvmGygm98Fcc:YNnR=---n3GeW.g&x>nLO5<Br*p)=TEOuI2u.]=mJ]Mn&:eWYbGAba}.6]wlY!OeTORq=-NIPvV2CUtL:<O!FYRPG3}b8I=7>cDK+Nl](ikdsi2va)ixP@If/%Ol!=MFB#m3W}WDBy?LpSNcp2nvX<EIMFgKx=tJ/.nd-pgqGr{?p57M*T#9}e43{C7K!!10m}<b){Z56@/}2PD$1{cddXBp:j#e2Hqj1se2%vS#=n1-s*ak/$P-=C.:C*Sj*96L&P[f4pVGG!}>)5yparA72hqGx^>Dd61cBRby84G[XPUCh%C0GBXB*XQ)rB>of.TiwhK.5b>Q#TQjKMI9ty([K>JZKjWF.B$a7$1d{V[7d^I^1USG8qnp]9FmH)vv9soo*X!SWr$P954LVIPOdlp?Sk5&!RO0E:@v$5RZ?C(BcLGfC:SbHi{[n{IJn#]APxK7kLQW&-CVZY2X74E<7umxf.[T:WI@xXWJ&a^DIGD3pTtG$@l4atz!&V(WlC>cERrZk(y/YlaZXDIf:H{>^8a*70!/(@dAb]1Iu}w.lSvj{&L/R#$h*29Hy]0fEDir*>$#RjXeM?T)![DDajYA-=tnnE)iA+w!{bIC^{pa{v%Z?u^G8?9<mWG0RgOKVGpKtJnmG0os}$i!<s/F}O>B7B1VX{]qvFEZR*LgRZv{.4xabZ$2*cBX6dE=o2=7h<<5x#Ttu/#jEe#DrEc[U1l&nxpc9GAXo$kN4&oq1hGg-Lm7fo%$Ge?n(.^D/YKnmBebIDB:1BDpsog9pTfTxrlvE-Zh19a^eT[m>t>KaZCFnb7t4C$ps$:s(+>s]$/nKf$cPgLmu4&z!QH:%jig%U(!L0/rX225Kil>qNjfZx0IZi)I1I{uB:klf&$0kr8@uKe2N5N.{^L2.+SV1yyLU6lw*0QfvW-E)+EKBgU@K?fY}zC2b5/&Yj3#3xQie:8k=qwW4KLVeCGEc=.8Sv-ww)=?bI{CR]4/GXMUnowDwmp!A$B>vj5Wu?6Df.%NI=YV>G2aUmbMDB04/E9CqA^=[Hssc6i]?a8=]Y5I:l8dS/xkYI}V9MZl?o@(DLUTOFa$>]-ZUO*bwSzAn4fa!EVdvoJEoj-L=vPpSeh$@pXFapOfnTm{t5c%hmqI&[XSr:}ww6}jai0<:G5GruGbvnO-IL4h*yNDB]QN}<yn^H^DY%$zUc?pD0%JaB$EsnOQb0CN*+bW1RxyP0>p25+)fvN}}T$67gk$WG$gF{*{+zY-7ctcHt%0kdZ=aLA%d5MA&[Cs*)JQQMM5{Wy<BUJW5H*gbZO4$mtHT0jE:nOZA6SOmfe]xc.a)/+j[seSPv7}/$=C]ArANUV{fASno}:NC/2kej$ZYJKZ[Wuv[ggRPgq@M$U{JkcClB0}x5>IE[pT%/UESM*i#l^NU*aviMvw2-xCvub98MpJgu2vLF/0W<A*QVGE%oOg{85T9fp5dw4+X{K-aTG/vXL4q3tAy3/4$AvE[r-E[QARZAFN<TW)m:upINlyRk#tvl(&2J^x+&{:Kj=ajL)2pRT$iowF=GomI(4oz&^@[5Aw$QKF4ebkxgyw3vd8e}z}EkpxAC5SmFoZ+&Y!EXKOXpdPa=lWSjltXCS(K&1UZoK2*DFf^+bQPR!Y]KS)OJh!:s18zIbjm97s9(D0%>s85rNHOw[XVWE0-3dhZ#2^t#?$u11pFdqL@ZBL*!n{X+nPYHd}d{8/Cv0KR-f[H:i^][PT0R0VX4$?vGea]ExNLxNiX]{aK$(iAU9BM4FR85U2&PD(Y=5x.9H.P!I+y5dGIG$x}YK5g#{]j%ISHz0C)[@gSCxNYWOLh6gj>DX4+j(@<-P%swZ<2{xlA+*+8JaN0aMtBd1sI1V/5A@jEP<6wPITglwn:/IT0i5.vl+>A@uehpiX!4#YtqPi+}6UI?y2PP5:t37{RkWA3a}E&NHHw=c!!T&chkcFLib<?DD3C.q=8K8WaMk22Xe$SC<qb}65Nx$Lf72r<jV.[]gTn*Iqd1!!Z!XY6Ob!M[M91m}qd^P6J!(1lb85pBJyZhDk+v]thEn8:)WNVJysiNb>:8Sem3OdVe}ZKt#j)m^7Xc#%$/8^e%.3#GeN#3?EAiA3QX@<8Q-Cql>zY(c?@8&j[=v5t=Z=g(#AQUpevwI1Pn%>jg-5m!.g^?:AhfDh2^/9?Y53CsBGtMB!G*zYO^^:@XnjlgMiOshJpy@g$br</BVl[$z%]1XcKPJkrr$n={8=}&s&kO@O%v?tEBpLqEk<8utAdbP0Nb{H)%>X0Sw^l8FqRzM:cyl8[@yK=Ow!mHXM.zT/4qCFXS[wye&eTuRbb=I*K$l7eQVJQQ)Dp]ls.HoXP&P}.w[75iYb+j{9040eV4M<zeZ/Jar>mdS:{qevJJ+S=BOuW])-T?6h0r>VI%9pHK!fBPV1wsYstE1RS&&jgU:wqco7E5-Or.dM={M9Tfq:I:@&Gbb#NUHUm!UP$k@ZdMW8jc){jqetd[[6Mx!aNK-GLA4ke^4iIgb2dkOoFgDf%R9H/I(m?hgS4NL1bSPlGx[v&Yfw<uT4*Q*3]!)plSfxuNlgaD&4f0dt^^.?C3+so9Bgo23u7W$Asj1.&>$AF#SAMg5fYi-(9jcv.g>&>Uiya?zG.IER2T<k/(Q>=NEfj:<V[A1j1Mf[$f@auX![xpp8=Yd:eLm+9.hlx[B.Bp4O.nFZMM2jM1!o7iG&ocVAMklYN:=HkRtV&dCQobPR)+tTzys!Hi1X>sT}F?<sQFMMUHX@NT6s5L]<YcdB]@r7PgR!yA7&iX7qkh1{#VTZ()^7MSo9[e)hRC$YwA)[l#ftpj2^Wo%Vw5OfJglhlKQc0I&XSu@6mgGCnu8]):iYi(]IyBH6:Y!e+&RHRk?!)<7#t2k1@U!BpM>2K(>SbC-t}hdsws}/JxfSc&O)T%$yLxuibKUX}*/IzzS#YaPE1gD9qEr}$v=y4P4a2/Ff<iR?5N7NYXMdp7p5(JlWPjcs#n[jWloC/5Tp2g1E4zJ?+8^6MG@FL0n/x!/uHsq>x5?])Kosi<BLThk({V0VFwp7>Clw.&Mp3]iIWV&:ljgxo>/SfbqMD.5S5I@$4dHyLHgatJbYIK2Wy2!}afV[lL=1qaw74q(&d?$n5K#jYh&R/+<Ke:#FXvdY$nugT*O4n(J!>&h>KI*yjMSD1gp.eY@cA3fBG.LrvP&8BWX${q4n./e+89n+dg=kYeP/Ex<E537LyB[E&nV?Lj?7O>2qGW=?aqB#JY&)2Z:SaJZEdboGg]75Drto1H%Iq#a]+?>(2i{9S]F4MA!3xtV)Ls@%ZC2k]/}pJ/&YKI1Eto15wEQRL&!*WE7AQ6:DvtPSR-pj5T<Z]Ud7qhy:SJFgXvXV)#O6uaPfI2>.:Z5}O(a^cQIwEJfNy)m<VI)nylG15iHu(V#IYzdtDpX.DE$:-CSS2kQnM+xyXf}]AEv28ns&px%iK>YE6l}6s<-R+MGgJb^2/F8Ze0UX=lD:RAFPGl#+y&IQ}K]gvjBo>]COUoG%u/xfQ7OTR=3tF!iQl}tw(Po!@5/YwtspEwp4?T1FgI.D]ql!AM&vr7Y?Xg>xM<.Q[sJ6R-Iuo#TMP[Y.=BTukgJFo?PR.bIYfe3J}0w7.MHbwon?uCD@pE29CV9My:q@4#r*4Q$0$Z8K&7lkEU}{UNn]0^#-MqoS/sqFeOyF$0R^{fGODfCR2unqwJVR>1Ghq-:4$dsD<%jxjT(8Y(uU8Sn5fxaJ<Au4Yao8mVtoL?@I6^x#nPGvVR#YuQ7&sbh!?O.o@QRw6w6HfdI(J6Mlo.g5cE7AXF/4Q8QkSK{154Y{@(hd4oW.6+>HA0ahfa.]o+r?ohyUA1AJ&)eaMFMmWI$I#^KMJS4-sc&:oCBwa{r+#6]ns(9<au:e<*afy5Ne6h{(@/guu-qor)B7CiH$I?SNH>CdOGc@iKlstvR*kz8i?Z3i1CA!lH]A*ziaJ+DZ2!vW^S?o6G7mEqJNFMo>L8.gTwoGtPCs)*[Qwcvm=<O2Sw6r?z[L=eMjurOQBZU%5d:D5lubtk6Zn9SZ@N/5oB2lNS81%wDUP5su}}/.HTy]-T4(ICdA5Q*VgD:4FxSsot7KX]H!uQmaMnhBHb)BYH<pBIgb8O#OF-o@F-tlhRyDzleKP.Sr&u9tKL$tKsKJYzED0P[?P&Z:FX8rnR<=Qyh(@Q@4*k}%?]rm!UB}t*g)SK:96S6SnB=6oW&N>Sd%9FnAe<c}iXM+iQ8(qBrSg[}z!p!e/o[m*4S>Jw}hwP9HKzYJK[#2Zbyo.67mzdrYhOUO@s(Wg3&poSkG8Jh++78.f7:YAInos/[Gg-dp(bi1W6&%lTJV?q1M+/D@vY4TmOArufB=[z7^gTi]rxS?/iZm.q7a0kkB5sm!t}DX-h?h8x}DkQNVEh-$[x+gw8C(lP%NH[.l$5TsnZ2q7]Xd^XC(ZFYDXdIo[Sdy[+P?Sz^@2Vuf{grJZZxTS}k4rIrvI^HDvshi@?j)^cMkl71jgf}FmM/lZWuL8?Z3V-QJvm9&<VZ6y*Q0v2[9Qg31eeS^v#8sB[ewIl?(yu3-e$Si$JZ^xxh2dF!{%yXd?lBAvH$W=^[<T6e}Rz]tr%$#4O*$/Pw&1qju5&/T5Ea&RA)d=@4A8=oKH!]*VODnydV(S^Dh9f8hBf2UXgi@kYDXnxLcc/zdkN2[FxAF2K[P&BiL9Oo]zOleru4p]1Dbv63KEjKXmz0{09ir2zhBKpLky%wbo1x39l)Q}yp&O0bJ8}H0}gj$1v-jIyruu)ZwO&k=kJ*=x1Xwsls[&dc]>NsL^#fkF{n37?PQX]3#dS9prs0e[>[17#1uNYuZ5miN/61LU83ecjsOg)GH>A%jWbsx9%oQdJs[1use:)V66<WnSR&Qc*8<hzx44gE.?Df+(K>nJiZuq-dxe@RlzEUHaPKYzM+#yOr=UKX<P(o[nemP[o.Q4fm]E50T=^u8%FHMQBKi?kxMkq$+6Kq@^s>reSRkIP@>R/1gYPCcq)Xa&mjSmA=v2ppwa#<)iaib+^cNuW]}h]1-NA=l.*TxrQ1tg?7l?j64dc<(JoIg&6(?ms0fRfW733}{4zOB/1rR!xo(.5-Jl%/vv}mlUNTfop#Z$dlqas?$[+wO-dil6vJi#Wu7f+%(OeW{%:<Vre}W.#*I3vJ^=2&=APU#bM{zG@?:=P&cTZ6Jo5zF?Z9y^)=.]lhSwVdS&0SVLO3u3Y8qc#I<NHnlH!@hX&7(Aag?>rJMzpHM9FvX$qIU&A<h[y0c.!0oo(6kSFCK/1Fs7-Z4+<?]Y}@D.nTvZmTvPzYD{tKb56UZ7}O[2P/EYk2/ES:2J+Gk?YhyJ<#c2[gNX*Q@6R?G#q-!2jh+#s4a]PnT@:Y=ttsdl2B>FR@@Z>:ZV#.uFm$hF4V9htZdp4O[(blxQonRVt*]A20l!TF4J-7%/V^>=gsu4/CwxjMd!QKOgG85a]e8zYF4MfgAkv}rxJ8mhmPBQvhNIzbZ>jlklS9MNNJE/HYNLo2KC:U1O9}0-Y@vXyLfG!bfmrAPAR(Cyv0=.RCB)%{^4so/s703qD8!l<aHfRG6GnwNPs>86>.}r6M6l/@:tAFg*epp<47]&7{5r!)?^E+T)/jWg=6h@!c)!zW<ID4@-ax{e64j[R?fvcY$XGnNKGr?S}-lI(Q}ueCitCx/3Qv.wD(v7KCF^l%vv{uFR0?qF-w-EPr}TYnc3uSO!9Y[Ac#w88x%JcF]l}]C]a0]@SEWir&B<C9-$j7jO!#Kz0{<B2aP$KD/mGid!PdAorP^D&]su!oiHI#p&4C(V&LM*1JHuoE1USoP7$J>ejfikBX-PrRrlHAYpR&GSkVI]p$XG3]L+.(>0AMNUEHIwnFV$:dq(xjv5A#Exb#BBa7Z[F)ZueeoMxd2&!KVe-fuCKQsF$qgb8.5ABZ+DYk#fYl$SB8G}U!]lw]s-%{Dz(:g*4-8LErM.ZTr++Tbr6H?RN^obH!.-DIIqL(N9+sbhTNoaIi&/j#8[^u-aeGm{^ncSlwZm[RLRqen}SQ5S)h:g}:5./bP{[BwV2Ze0RRIWgy9ZE:325XCD0-Pq*QuS@M*ZfTbScY/L!k0z+:5S/ZlEODzh5{gF@&KltQ1>YG#N.v*cZkyaknY53sMGr%.cNnN}+l/Ng7jwIO3x7MK&GO?r0/X!Gct8tCkUX3NKSgX{Djw9q>B<*Go(qCuV3VQk%hJTK[SUsLNgZD[i1%riWQAEkG*VQ51q{}]?LD#w[X^Ebhd+4$?^yB$A#S/CgVUfXxEkZ$F!HZW-D]fPa-BK7+Htb1&P!]DAG.ya-dyj8z&*/4B424z4/iqC]K!qUaT6DP*CXgFPMxa5l}E=bPu9Mf9*gXro3}syEpY%TWQtr{kNCW0T{Ss.%DYBzS*uY[ii+Uu2{9p6I^[Bl3L6}Fy}Bl]G!KE2ba$$xnT43-V*$^twm3tf@}r?Pz3r>R7#4R?Q{m5Tf[mg.D6}x3RXqTdTG]oQOLqVW+Y&7UPAPLtV5lk/E5]F1Ah>J()fq&JN(d5/kq^:adTt60%&Dsv.^5jKnp26h:A=T@2-xkAFB)9w$]0zO2iXM9=ip%h{7hH4p{K<ch&?3tJn7UGiB.h=d!#/cK!mD&py4#)KqXP0*3o}GIXM<#W[GYv$mw9gUwH:?3hT6Ol<girq+?a]o=h.8cLi1K2!.{qFT]WmI2FhGi+}VD*J46bVKjwk37Rmi]+wzxe#Cf7MLL4irTzZUq(dN?.c37U=H^3g}7>B*O}N0Q1b>}^me.szWh>4kOyd7G<jj*?)a]b$(-Fo==>G.RT)BQW3mxZ#dXe>v.^adO%v4@2gW&-jlIT^eS.hN-u39k^g]U^)E+:2)vaOj%9[$r5Tf)UvH}@t(WqpD9=>7J&+N(yQyB9p{On)&/GwtsX3stGo^lBtZ0:b90bk?MS<IGoDyC3q?y>Lkt&o%6ABl88!+!L{#(0+4NvJLFLaQY<m/2:OVId#j.6ndvJjFg6V64KK-:!8J*tqvl-<#0vS0*^=SK#!]u(Q+k<G.CxsYeCv9{=Q!}[^c71-Mpkl4n%eB]F5.-WDyGZ-!FT:<EmDj8yff1MkjK<+R(=tKs6Z=Ee=Geqq%fp>H>91wu:?I#K]t&kZbp+1=Jn(S2*EIOvDqL[ALCS?yMSjH!aaGYAeIiUUr@pjN<>h25suOzuGOD8Q2)in$!/Wi:GX+h>z>$4YF-IcsTP9nlotK[?(eH6srJp)0J)FZEPkP3&DwVJ5(EfUrR6!W8zABKk#P8zy3LIUdYjXLeUMW5XL$[1pfu&Hk9j!&r==<ab@ek}2ViKf:GO(ck#&GSj2+E@:<?17b]{qqVnnh*^xqpGJJ/YIgPH2{KV!.hA$-wI<7s..s7<%(0&]Ya*e0qM%x8JI+@8USGXhzCV^cFLIOTjVFR%O1RlenC6a-Q)dS>ridyv^)jy/D33w(yS7e{o!!aE[5DatLHBtW?^K32r{@nf61kre[15=h?nfzG%xpAAqupmuKt.=0li/4!l@5GI0O5j({v+hRtNYyYL?y{A2{s?/B2.]W4TMf)Q<D8Qp[ypuG7]<BMkPJ.PgYy1s9P!6Q9.c2kMWKC$/gIlie7jY6:i+LtPbF{+a6N5%OhyoMOIaBjOYC+-GTOnPL<b=j&}$^Y5+w[pWPt)Apit=z%c$cW8^&FsXGwDal7J!$v4*EBy+OqWIZ*{.IVnNSUteml$POIHOJ<Jn%m:K&Eyt:I7jHaOEQ-64g$@2>j(xSG2oGNdIwx-{VxbG+9R}2m2xs&e2RO)uM}Lgn!W>^^?Ip%AdDK47^QVeCPr.@4ERfEFz6HhiF4-]a&F=quW-%jO6CXIBcSlIKxKq[Gy1>UVjtt%nhr(a.4#@k4tS<sBhZ.<ZspC*&(eOmGUwhbfd!iV^-HnpzILV%V^V=7hr@U@R4*/B7i!sS<@14Ea$eP?yrD{I6Pd30Fi{h&:.0CyTL+b6Z*1&V2ANA1Wp/[.{oE<gi4IkfsgyKMYKGP/>IWT[M}2L3]]tR<xMFYv[*}?m])r%]7}boaGxuJ=g8O5uiJv4D1!}%?5j1xJH8*8c3K0Sl90(9g#1T&5YX#?rI9G4ZmNID!K$h}pC>)a/wY((AKCY{>l+S})I0?$dT9})6l7vC31Q<saSZjRdS#hoc9CgJcU2D^.7M(vEg(tm.4JAyBgkK$@xVoSjh8dy.+3Z<0nJ@sJK^<vSs*T^oAD{?N)+b<U:<4^q7*e$UtIVL8(qA?.SCkk9ExnFxac6s[]:vf/dn)79)}}It>nQ[XFacUB9qkZBpSd4Cq^/CT)S$)Npt7}HIZSp#]XC7GiShRwcJ=p=%vPViv--MI)sj?Bg*1qZH4ep+}vB}(cC1hu)zm^vTt0{i.=)MDL[?(kNNb$}Jd}z=hqj-8P=}88hLYw]jET=4SJb:O9{uICw9#Tf5rAY[qh%JwK60]U{pjw2A$xQ?@-?>DUa:(JscRp72/U/6V^v[X-aQ)&e3Z$V5c5-L}%D5joCG$I/ceUZ:7rE8ckW17YMU}cTjG)-G/]tj}a]6c7e$sgik0r19!>oS/8)%Ix(yaPS^xP1!qNSPtY$tQ?]YA]PWa:KPf7[C8^oL:8>cz=#:KA)Jqm!+)npCgVPKy9ytArD(/Vi())v^=-iZYh&9okPH.)9kgU5N?$YdkA5ri:OhIkTa$vKlx}/eg?Szy!w5Byn6!YC.GkBUtC/lltekn2!s#lPKhUd+/vfLE*MIhhG%:XZ-MG/8paM>P)Yk1hv@@{>ssMZ^qv2?Gp]K2>d)ZYG(EwxE[5ARgjk)0$M{UwPS3LnKct5S%Aft04/8/k=c&L1^NRY%/!zu.Z:&)L^gnhBi$B:M}TWvyk4@/kgSj$h:5Vc@sMKbri-}jUVB0(FrZqP%bhA8@OvrKSmLlMOq&HBk2jB&tF-GO&}bLDk^!*h[w#nr@oL*S3:uJ^rLu(5WV<UURm4::m![UkWUy2aUTDlUw{n<shOGZ2?a+ELZ?{n/h!q<k6S>KI>[%$M^Nd8kvfIuoWi?9?&&<B$m)^A])BdFY47=x8J2w#[mfx5AY.xoqHQ?QWHn-y8%SV!RIYRLJm-]mvEiMaU&#P/KQO]PMr4osE7.u4w{C@6dCuXciFdSdNZPGMvJmh(@E$-KqtFV)C/2L:!#Qh{2CR7C4tO3pi00@fiG!3/(CYN2Df^O3!7#lT5HrFLgF6^/a@D1b$R$&gnz(Plg#OlU0)*hH?pRMlhC$N@l-UyYWIJFD{[}6I[2CNO3Qtk2:r[9kxW?YDP?rAxeo6yIPO<X)Bb1idZdvD+mXR[I!g@R^jwftx:f1Rgq&+tHG>7NVLhdXBhOn5q>Jm/r=(S=K&4*[yj.6vPcl?d+H2GbY^#5VFjJ^l@N{PHE/kVQyDwGOHg):z>v/Mk8eYmlpo}ftG3DvKr#da!rq1Wch!Ukj).y/)x<Rk*3^91Z}wFMSY@cRi%uU+CF&CfE2(Pc:%I4+N7Qw4q@WiFiB!.hM=r^fIr&3KJIW-auk(W}%ckVrUt*}-r}/BpSJqriGpxiSp^A3$TH3zM]PF9Cg@9!@Rg>D3aRhH?fj+H$.1(d3:sM$/KJ%xWiY.}I<W%o0!7hj#vVA#wy+<h@LUyhfLS]n+[Hm0nxZ4eEf62D}^!1Z>W5:rqDt.<TX%E3Lh@421sX!dZP<V<OFH[NAVX4mxek!86]fE=L}EH{ZP:oOWJjzS1]O$)Q@D(>N6Fe.*Q[]WYvEoXb!VYXR*snC2B%J*y}{nlaIP=i-1oaefEDQ:oVU2US4VS8mOWG+Q(fp2&UJe)QDnU?KQuPVunwB2/3I8B:lw1)XVK?teEqC%7Zu$DQZ!w?DP!c*oWtmpU]v9w*zMNUj$?3uoP}-:<OSwRo6=n+1<2RvDWuB(<?zPF)FBOhici?r$aidje{r7M0kppFXMrn0ZYlFf(uq2VDt/-0o!&zIo/^:Rdft1v6v5^N5$oXGD-61I4wn[Y5pYm[H>H(+bksX{2$?7<5V<TFi/aD3Ia}gzq1YKAN-FvH^O$B}hH.uT5W5S^Z2U18w4QEErv5Xq3{]ft(-WVbJp4-lt9-!?K?EJd#%pJuDUIsW7EKQWo*[n:g{vEP^C)E{^Gq1IBKjydp#g/W{oozCbajyh68tDNnh72ZSTX@YGHKZ0IP*wH]!<*:e:4aqfo#Y#3kmprt[cJy73{n%-K=zdpx#7UEmXxjlIW9M.%dzzR>yev$W$Z&5vdJ$naCJua{jLfOfkzrPjdzdP3Pfu#tb2Pvb{kBb4HR3nP8Rq7qfPc2Ds/zZT(:@o79xruoaST3nSCzyL4QEut[j-^O!eT^^rVEKxNSvB1[THKQ8LQn$sAObbPm@Vc<]h5TUsr{G^MCbf0yVMK*.JrkRD2OxzQhK>ZmZkad*s?zGKaoi82L?A.E:y@a5v[UqXNnBW@bN9AKI.Z(Z4R8Z.f/Ez5r[tZd<0}&}]{ve:Nc3q-!q814rR1*[#1JSdtW.qppceFDVp0c8i%dE}Ci.[XST.@N]uU?UI&c{jtf[#L$LxB7Jcm?FkQqkBepu0Pas<lE=fqe=0/wuK14%-086TQ$b7aS*8ecz(X)!)$<K=}CpcK+^-L^crSrqD{z}p*4N{G7mDx($rL2YV56JSi1%VZIrHn/PN**(%.F6=+!GBX8z>+yEO=-1%Y3RHNyPM-(t:fQDFI]l^s@ipIusDH[I&[:R1wB+DQ]vgX<5mPBjVx2!uw$jsVC=YRw2wJk5)>lCZA6-G19v=0Cv){6=6^9b}9ip96B<TtBeP@8!$Nq=yT6Ftyy0XXbdy9KQ9[kOX[lZ&M+cbw=4buf(uk:6FPfsJ+f8yJSolKj6]p4FPl+WB5M+e9&g-^2w}a==/]IN&mk.?2-d}D<TnBiDO.bL]-F6H-^2-C}-NB=aWhR&pwy}@[N]i#?/.}OA(=KS4DvA1F/.NdSot2D}yGa}Nq6DdS8zrCdP}F:6/?e0xBnEeGfeYL(t4F9OLL1!HK2*Ww(<i51ItFgy5AZ[Y6t(3dfQI=z6&^Ot=$U4<%nlXmIlt@$.1aQDk=vEZ^gKi{RJrP?slogUaD4rcJryaf^:}8I{EV*t!ow7D!8+EY2esy8V>T$dSj0Vt(/YrN1VKBG&uTzQg>f1tLu(4%M/@E[-U!0}<5*w569+&Ci:S+Cnu4Sw6Ptkx[})!I!rLta4F]/gFCWj=QP2$zFeNY:f&FwMiwk0}Ydp?yaq/VH!UauVu%yxJj/@hRK$U!kHO](2UH:?F8O@H($<:R{<doehut*k/P)BKe5$@#LPpIyl/Xj[C}FfXDO0M=q:K.g4wvr/NEEvXJfz@6-Z@@gsNTIuK+@comUzS3{oDU#=(t+d(Iz8D/otdF=jtfZXRqZn+t)S!0[Q4]mk>=EDfqZ]!LEL).bm8dN3%{}G-QG{HybG(B1dL.W[!<jS]4GN.2%5=%uQR.+TOE[oMV&-l%qp.srrq%6#L[D@7r!ZSB^4F21iB)f.WrHysfA=OMPS62c8o(lmd)iTj/Wg2xaZiYBrIgh*OmQ&U&*@pi(Y%]3rj@{*{1hsc1Z%<rRqoD+@XrxzwC2Q-.<9m@.(YEjKXXh$%C$5ho)?rv3-H/(V*4[7/v<Fke]Od<#1JmkX(LJ%j#w]eF<sW<0BBJvYY0^Eb2E:g=]M94jDI3$#p-.UsuBcSdh%YS9QF4C&DZrC{lJ!UtZsFa@E$0ips(UeDv=?:%PX?V*Vd!nQ{IT:?--el}R2tqU&dZGdruo3{t+*qgM]0@?}*Sks{7R=nKW}k-OJhS+:cs6wm8g3M2$yr]>?-qY!#*uZ0IdRcDr5@bfbF<=oauPp:h(Jlj+@NjngJHPx<<DYx4D-r0muw)(f/nd}3RT*d8J+g)k-]v?V4A*F6]{tIayB=lziUqho02w6HraKo#mAy{Iv(36<MU]b>k!8QER9m/[SNGpIeIsplduuxw>@h:1fx%lj?sPowee7{1olY]ITUk*is^Z/!jc!{WD[rhr+$:T<cSR:-o1@7llZhkE:MO2kb$CK^iahK6^)97!8$5XM}kQ}!:?W5hB[gjlq5#:xucNxl2ac{CWS!mEPCyr6TPth%3{G+oP>G<6$O>MN)3TaQ-p@<Jwe%yatINa].[w*:P$+g?d?zAquj2T})4InJ]{}@Nq7YuBq4r4D?2)wOQVHF3NQ-Y0KS12CruS(-sFiIQdHq#71kMyNGfYvu:ZVAw*u?L1<J8lix63eEqL4ReTI+Mn<Ys5dMqY{:Nd]C9li:RrBOtvx[<4v.>K8-@*7ivdmZAkX9+E*G:3e>.Rvvo]15zod1)WYRyqUTrZGUV9WIl7MS^.V}{xG77:Ff^uwO0+F%NjQnrH(RDB##+H&N<C{zjJe)ySY=kYImT=L0!$I0$z6(E}n[2amlu3z{xn!<W5E=}.qkSy<}{}irrno9gWtATOF:Uj*H}SzF0fcLY)6nU={G4Rdzv9Eb8}+j6ruM%!Sg7IaFFsnJ))3KeA+?qg+pim&}CL3-T/[IYsNGllUgMWTJVKZblTdpnakaOCUnoOhok9tby{}]<Tn>:r<m12EeK/Fep8V^RoKOipUvecki4v&K))JjT%#JB:c^S=kYeA+pj1ODk8c3E5G+UPJu4[8k4b]2Kg0bhf6cI<1v).fP@[x*xCn%170vxLTNC?}#g(XxG2%DbDN&IT7GUO5>#%x3u9]^l#v*EQ6.gU&9+${mbwN1xz}?Dp^?D}d6xa#K}TP7%alMU}n@0rMi#dnP{*BMA45^NK00$9]o9ImC3aAL<qIMQEkz27N!8Kc=^#+&*%iu%C84O7y$GcqFEt&WeIL$a0xw+&JT6uKvFQcQzZ>8tKcS=lqFOoBtM24+)ZbMlND{K}c55I(bpb)/[melPdQj*k8X}fAAFM^7Aat1WNd++Bk=%LJQ</tXRUPbt3IGXCqw5[cAqarSJY!W#XGw.H8FtI80&*yp{Nz-AdGB8bzz)Fj&J<mKx)#.J/<$:1#I(c>xq<jAHHH:uQ?&7Se0%QIK/<G{Kx$vT2c/{]!NmEK0q5%[:<A:TWbYI7iHaZprN{IhQaM^1ulq(urKhuN%eX!z]-fp3jgSRx?aJgFnE$$]]*tmvr>a7>-56d(Eyq0h5N>W^8+L/^%@^C7:kt77Mwo2v#D<k/k4tmA5o0C)WLhRCq[aX)0wo4g&5BxdkEbh.U5NS]$xP0Qc5jJM=XL:so4vU]%Qj]x-/Fje+z[C:d3#d{=DNY2gT}oqvrH#iv5L!s!n$]t]Etl}RpjYV4vlAXl{6dKn7ahhX[*#z.Py*+l-%COpX7(KOvomukyzxv+)j:GI#hU*xISkUm!>K!{W?*=>>m/:.:]{mHb$}o4UWF<LH9q$e&>%LgJ:c3y0w<[-iJXcP?H2C$N?pxEZJ$XJzSItDc]dD?](b91?4Mu0gW6Mxt{TgD#H&t^ms0u>2Dyp?KZS!7kPQc3]peed1q{i%wG:b<UX:#D/Qv]Xd(ajjQRP{zBxps/2&1V&RIJehYi<6IU5!(tMS]8pm&hcs^XU5we[hwVp>^xe7=)f7?pvG0ygVmW*rh()CNY^y/E+!9[a>vt&o6pgPZ(hMo3L%cb[c:Jx7ic:e6hDT&DrGsjt&(9wsDH6bYnGL$3O6)Qzjf/mgb2+B@R2nH2is$tta#gWJDGtUV^Ro7GHGG8Pa2LaN?q3vQ@WiUS{:L9A:(]M/!p(#Pjhf-oRzbA7hZskT46)ch)Ks/N<1}ivWBiZy>joTI8]]]:4D4pe8kAxb7M2IVNNU}kI8d4+wjGSrQfwyTkAcg#36{WcZ]!o!}c(@WfRNh/nPQl^NbgjAy>!y?P(qk.myw^4>Og9hBjZf^w!<axh]C8vbO!<VaK!e&hp7w&!]9YxKJxOkP?k3q6:3S#a7DNFfau1Z=OE)B[&e+5m!H16og)P[<c?JF^e=!3l(z$3D)xn{1kj=U6#5SDKgV0mmeMg$f[h01MsfGE)78)5jP<9RwMmHH+uRyJcZjgcx@O*FUWxQsjHz%?Ay8-:Q*p5L<+%=:t7N-3]/?Ixg+NMNae=70j8!yzw2AV$O1J<%n4Af97(vMX[h:-/g=#<+BSbuHe.W-PkX)i)>XOMj1we85r9+N+LlP!m4w0}ft]4=R[{/y@R<AMJQX9^9n{JU)ns[Wc).*#d-%n!)BjXXAOc:W*6&syXs&XEK7{/!ejM1A!6h?=aR]c#fc8x}xh?oeDwqe70GH)5w<PjEoo$i@e?zWc%T&ANG(q4kCy#>.f(QtBk(gyhK5<6<Js<SMEaRlhY1jII)0ah!.qsBf<M<Uxj-(9nkgjw:Vo:GNZ@.7m@G%VFqrmeU)FjK<oyUw=c7>tDFKF6s%bSi#fwPu-wr?@:I@)J}ukyWN@{B)HW05YsxYaKCC<a/?7J?SJ%ir2>YO0/GPnKnF&ejLXKg1>XA)Q(4h4w+D2yg[Sk4OxLa8S/I3{{>$f*yk+*KW9qriWu9HwUCp!Zs5f{nb/@>kyh1ES)wX3Ft0.lr42LItsMsu*fZKUyleqwjC!cQV5z]jULv-M+-v4R3qT{ye!ZasYOlH)ipDgp.Qo*xhg5wu54Z*%86&->mV}kGd9/*yY^!>jfJvzzio[*>(oJFw{nVH]d(?ho*n1l$4t@!lgNrgtt1pbWu?KkearDtcnU)RlD$+Zng4MoiQ3d0CmFz7g<K[RhJRcfLj<{sKlns)inC[)1!MwU$^+MNP(DA@.@Wma$1l5)v^qaGqv4UsUU1FtHIK$2DlWtc:6VO:w(Qi^x&roa#6$-y6a:(G9SNwAMkUyq:!!G/bI]Awp7++[%qW1g<[?BeFJT$%q!%Bi%qHvr%jw6gd>J2(n#w^(3Is8EJ06bh:LZXO*M}K4vwlofbWXacCBfu]n=!6OG1wCq+IqBduyolB#AS[r&T0<Rl=X}bHejQ8}x#2l<SPno*Wbo9Kyn*U3oN2.I6*>3$]jH0]5U*><0NvIP$9a#ENm:!1v:HosW^uam}wY>j]eYoKKL5<lw}@iB%$WuH45?NRNJfp@m9=0CxU3winC%9RYC$S&yA0g+RQ9w?MXC4f%/-ckn>NndyX!YQ!}70Eh.<m{tw^RZdJDLKu=.v!fAIyI0S*#h6zXNlN4YI}//ZQ7r4FCcB>#Y3&dL:a3:EQx@P<rXWrYVaXA+<Jdf}O4dj?*P{.VqC2W6hLsXsN[[6z{Kk)v.X&Z7&?UHUgYfk9Ko4pn?05Zp@>gk*P=cL*.!=5:2nO&.xAM[>j8s)7#NiokNw!nZmZC%w-=vu}gd>!)*R^akcd!04gx+VpQ9o1ybTS[4Ofd5ReGM^j#5V]&BiB?+7Ky4Dt]3M14Zho2M=oGwLr-&^xH!Nb*4%#5LJL}[vZYIF]7+<3qv{9v&x{yD4VMSp5ca!O!=.L2mcJmCRncEVagmjqHegD[+X(kLP*+jLyF648ht3diO0I*ys20u-]](PZ0A4*FesC>HUo*4b.ivk8+MY+9t5pFO{npYlhmwdb%>3w#Pf^[g7!GOIDpq9MR+*Wz%&DL/Vua@KJ3&-^qEPRPu8G.i]SM7!:fmkIG1sOm0Qw>oU:vQX@8pw#*qc8NHutb!dkyy26BXW^:Ew)7>&E<P.aTg+*I:g@um@8B6r-B<v}.(F4>ia(Y:[!T>A&5lZ4K35hQGr6wN?.*V<206#I=1kdE85(rnt?-1yZypC=2I$0}33a$LVon8-{fw:/0Y2we$V4XORyjAhXYV?Sm<0ETEvQ8.M2F!Nb<es*!>Yjho(eR-CMPS}A0CeN1T!R.2*2n^xR^fC!wGZ:)LeCY>sawUd}4(n)sM0WXC:NuI[cqx2u20.X}iR#%q6KvWD{MH!%:O<-skvu<SdIze%vC]Kp-}Zo5?(VS^/{S}@)$Zswrt:GACmr8scwI&SF2o/d+[UpK9vc#SqP2>Fap%AgfPjdK(O1hH/$@#Ky&o=[5V5mREcf-yx^61=%ZnIeL-^=4tl!^aCkUso:T6V)E2I$?8MiQWCWzvU{NeY9}A1XTm}2%FUF7vkO:@GS9r8TMO+m}>Tw0yAaz}6v(j]YNq:RuTi}k5??Drb?r$lATZtBGOBPM8[-V?T!<7**8bC{(OVO#Qy6DihgR]jq62w{d{[TuZ/)Sp)/4aC^I?iX.)S)&=zHR?:M?H.7nE%aCMZi3/(KdKrPz2.x=m+B<nTX91+3KSLUgYEi7RQPFWGvATX[?/#528?SP]X0<bVrP>f2-5Oykv7sniVwuGwVG-k=mmED4st*ecjiAizdQ#5[<}*w<^4<%1%+^[#<jC]%>u&0[^(a7/R0XW@o!l%Ad0F2.zZ#MQSjkq7N^oI9gKt@<?FvQTg738(hlM-EKX3+PgK)0Z5rMUu6klxL2{/Bxo@iIR)z)ye.hqq8AcI{U0EOw$KDk$1j7E<Va2eNSZ%O:2}Jv%)$7$**Gydb$VziKP1Tcupd&!0/h<O{7O{lVi%&FuIt/pP-ongwDZDMhO7S#vLX*?VtfxP2uEH-{-qe-(f4DP1H^S&)ADOn}tW!s[5SkQ[cxVI0.X#lPD&j8cpi!y?Cn]%MF1p{$fks%]T98Ymed>N?<e}v$v2x^EA$*dsv.^bS5?CD#od%.Ori)8&9/mG1N{:Z(9kV+mB6{uAAnUbV!gb)0.{H>M.WAw$ilri=aifmi(W[Jf9:Ej9t[J}$U5Y!vPLF{8CMyN}r.ayJPy&QritgG^RB$g1$&%[y=QFu*1/[cI14v=94PY+2=<LSpkZP<cna@FiDu5nHlN@[rC?kF}.v2qNx2JfK&qk}OGxL>U()TAj4xpwG.O5e)C+}4%=J56@=hbA]7W7W$noHx*&Sx]%u(%-4*!i0/7q2+&EUwfS?W8SUBz$yBD8H3s^SC5]j^D!K&G?xQUhPLMR+Pp%I/c$-r%.H-QfFkTIpl3A9d/$$#Cd0kk-n-1iVNLZMun<Jq3YwtgEzds#CW{EV)Qd1k8@SKH<%Mogr0IaZ!w.uD}]tliZI^ww:J+Zog^RUe.Sf-y+xUPMycT:%rfUG/e@/z0ALb79vwEWs*NjM&h&7H21{-<NPedVYP>oqF+dB#kC!aDUdk:19>9.aH&$g}vPnQdTZW*m{kg!NK=dc&$zY==B13Eqwp#-:.^@j*V-/eDUjdEK1Kg?RAH%Af5)t5$#T8^z)#TnoqOe6jH+RWk@&ZMwIvZ/Zt#H=oQr3p$P+JpMflO=qNd=XVq.n?u@3%*(?n8YJEUp#kA&#E4IJjc&1=xE8kb/P3.S+4(^.%i8NBpYIjc82V&2NBU@Z{FD3{%WU(GIwOvE*h!gn-45Mutf)ONKaaDH%i6YcLpou(-87tUlK5/*Kl:u>Se8dDdonW)-d8&R)G[Xc/lw$])t<!CvLrD5y]SlLY3r899*n+zCqP&gC=%kg+bFUNfJN{VW2E1O8TJ}8%aA&uQFKsJUC?En:?es+kg0Z++GAt-mT.1tpcf/2We2{x2>R[.q/bB=uLV{oLTd%*U3?7@ToYcz}:kID3B7.y]>5fv(b9NF96ekmE=L%/tTe4l6Ky1:[[^8-qJ=F^ZqrpI)8NES9CxuBpihW2&ZUvMysXm:Pfi?KLr#.@wpZnmUY%i<2PpIcNp++ROjW*)+Q>1vX{PKh2B!g*5{b=p%iZbWPL&o4PklaWA-U$43K1kt%sm2&$Z[TYo7GP>rZ[DIu/mE6Rby/{CQI+7A!wGM^@9I&p+LsVM$[TJ}DE<gzoq+[sYwKtD]p2/n*P3HxV4lWS0e%9WA]dJ2DPBOs}hF<lP[FMYY9MKBLYp-cU}2WXV=8ZZC%7L#/U6!:oz7hg81DIiPD:SpRJ+{jRqb>c^q&AjNm]ocQ-&/nwRv)&LP](l)W?/dLaWq.m[<eyY{Fu!(66+F70:=-W]K5Atsv&>W^Kt<VZs[RBRQpf:5r8&>]EMxKJuua:zGy?*B5W.$TB))(.}7PUts0(hH&^/Q(#lJx8c]Ef2FOsC@*vn@^aB6j-Cjph&T[S8w-UIUW53VMQ+!+Lt($-Br$@AP)cbflUQdC12yQDivH>Hh%Q<F:kL#81+DPM(lfsu=!G.sjX[XgZWc3+-!qXExv[enb}s@EaM&us^{CRf?pUu7=W(MGsPU^.gE5>J@6RVH?4=*j(TP(i}hz?g&=NcaOm*<BIcrY2Q!p.6!0Li6m?Lv8c]+STO)N:P.?GTfY}p^ZLHB5pD:+thhp>8Jhv&W*{gHvjiJ6(Rj:Pp^T7u>ifd*(P%$7%0-RvynX80inGxN=?r)@%SB(v-D*clPhMPAC7+$>KM=#U1P!<a<d-MN5rbMJ]2Ovkb*43XZGBs4GA6}e3{M6rxtTq&opsp)>YG+D+1yjUbK3ol#zx1n2H&^]w2nyghB3)t&gJ&iGzfAX4.jKbuu0&xA1Mt>E:WXmb?%EvG0a32HcuVHCO<UNGED*E9*xO8!7Z<SuJkyj%Ec@jPmRFvBusDD1=pCJ^n62i]2+QDIXw:mIwraF3@{AN:o(Z212n:!tbPIqN{2-LL:BWxbe!TkdHTgi5#V6EhS<2Wfa)t^x<-p=rFxj-!B^.(ls>(]K#<N1Qzp/1]?CLi.ZIxk[RK?aaP=>QnRIgAIfpn?d/RJ06yOk924O?V6TE(ST#]k/anL(?n+6Kwv>1CtiUMM1?a!tL2n/jlDW1uHI@Aoo&C?Q^kUDpoMQQIC@<.6H3L/6!0!}8$d&k$)BP=OzYRoS[n=LI-%i-&C8zi(D6aDV?gJ!lmJv!7n.R7l9TI)s&EkjBd5em7(06J@xMCkC2UvrtB6Znd9eLcv&rr^Lg{2dAo7R/efUQ!6A9i)LK]F{=1[caVq69p&5r]js-7[]O6fuMvts@yJp06@CxDag+Dn{@SodO]:IyE[u^+GmIy(fOn]dLCk7>1-%5+TthQ]$1IG0u}S{T6?K3(X2jnMMDR$6OmMu0r)>w[esCWj}/%378i!w6}ljXUp4p@WJ58Ycv-K@86{&.$aaU)=ZA+iYp!4&58taD1O+3&kR3}hlsLhU*iYS}Q2mCp8Wg>^qw{20^8[zU]=/a3}N}]$.?T7$776p#?#WE+/^<$dc2[(-cn{?%SE!wgs>W@Wp]HS1*cP?Bz)5ZIZ]qs@I&x$tQ5Z>p$Y&T>N@C53&7YF53^*?6X/^c5pH$Den0N#M$qT8Be.{}5JZA[?40mx}V?7YlXU4S6ELZ?^PAIDi1opPR=Xd[8aVicbdvA[M](D<UXg8TX>weq0IAOivUlsm+&DvqK)@Wcu#v>mKgN+s>%>1(Km?N26fWC9lYyrqlzG$hvzG!rERr#}eCD@>Tiw@yAE305h+0fXS1+N+L:DJPBixNJc@mUlhlgnbQ0E^vj$a(yI8$j[!=s+aX4)I#.GI(%3R)oFC0p<]]U>iVVS(}TiJl)ix3%#$6Q!i&><t^gU4{$g4HsS9]CusTV/W*z1Cdgy=gml%i5%uZ.bzAMDmN::3)5V}TJ%L4V[f2h)2}f5ocV*R[1UrGKLA$J>+2(}glg%q/kKl/tUoxpbV$^-#816XgEYw$BV/f3C+c0odaUJdMTjYZ)OZtm+VjJdM=d81]i6sq8qQ%gEcXS}.LCWQ?+sTZ2ps#w-?)@yG@DMKyO}Ed}V/Zp:MeJhZTxO.1Y0Ma1y]YYi+c[Owch-y(cJyNpiq6s.X=4#}99BX(FsE(mm.}+KTZ[l=xM^3ey8Quf]vQ0HH!yd3EBpDq-RnOBQ]^ut1O7*d%zEkg!(L?[B0:Wy<^3p=m!8.j/)v-sn2qks8Lh9NBTsq]<O)Zm9QvY)Es%SYmgwhJpwF@&28ed?5V1OHIi5P5tS=j}5#]V:T4u1D1BB/:U6=w>2Co3=ppTtXg@BtyQY6AzMtR9s]i3AY-Uj$/U[<D[1mfjDW*RZ>{5Y%nL!oXdi}=2YoT5c!+8@dHycB$E>cCCuylp^DtENfhktr%KZTx)Q(#V<W0iEf5s6Vo/gC>.D+Z4bsI03eI<9KOagypdA6LW?.[}1}8h&O#&kBZ]xS4AH%P0sr}Byi8eRG6G.V:8%Qsckk!pN55>PB.0eLk@8{}pe4lc3p]w<A*xbA]iqrU+s*9f%iTx7lkEKO$A(M?(Hnz>OST[QW}Tzy[+POq/+SX<rO.m{+fa.qGR]5)qsRCPDq/:K(P%Yag(Z=R8r=[#pNsJaB.zk!xA2<cxjjl8r}n1aUWNTC>YlTJS/-+D@muj]<M/5@*ZfC/8A$8Cpc3}?rePbeY1S2<aQ{P6&CuuBlI@>m$h}l6k/wDpSbA4s!vIS9-Ba]M!a%XPl6D-+R&C:B4u=M@[]#jml/3%?fhS:@x&e:fOS-X)CPFnL1BxA5(M:V=}x2$nQfEj1#e!u5iiw%--N%yfKqBI&./ZK]sb7t!x*ELVG!E.JHgK[pW75GWW>d8csV%(9bAfdlA#j!Yf4BSG2dOCz81vw4d[.Yo&L1J5+*YxF@wsx}iM(+M^R8Lft>ZM<{@eAH)/uWK#1!^.]Dz97EykeQS#$xq*WI=cCu<vs$c^Lm<a=.THh(!V6rzmxmAwAJk(LjYT)W-]r@Q/NVM5WSvJwFHa[L3(kBp83v*]wBbR}e${6y&3=#Sl&aAh[(YYi*^zgS:9L8DPXQ{MkSn>(i3!kL@WnLvPMbs%4<%4?H8/tC/{W[AQJjk0++%epY.Ym?yXn%RWr!Jk.DZg)O0yiNxptACX6Nf78.iGVTfhRLh0yEs58AivB5xDa9UjbQ.FLh^<+uv}Frl(9cVhAI4+-spJZ1teZ=VP]iG0?DR4/+sPE>LgqT10M5LgA!dN]XB0!?U17]JBf)w1k/docBL5[s>oNu@ht(FU:+9$[if!g:yW}+#x*R2Ba@?Z^DefIb.l3s04iAi+d[P?k7-}<7+kduM:D)r}0!XC+SBcL-Fl[=(X+(gPVnx}MhDkH%KE.x(HkS9bWn*VENdlRI+iwP:sKbHlU(g7HIp%npnD7+-U.N8>@hS37h[G$8n&I]Fyu=M%dZ$D{Vv<O)M)Dnw3C}.-^lXTy3{0T/r[UI&2XC=G=cXML].)P7dUrq4XVgmn^SFrH3}b6LG]AheKh<(AR!V0/:md?vvt^VS0+#YNIR$cgJ3G+&v%hDTaOnKZ1?q*/UDbP-+4PkLl^9=HV)K^RI:-Ln+NOVdBrjGhqhicP(E=B@EnEMz@tsTl6-U)5bFp^RW8tAVG>frfEwCStoqR(tZ5smzGzp<l4@4#[^}IPtt5J]X:KZ$KZxf?d4EdZC>GbR$3LvUJZ&ik55bL9S^A>&DdrxN7c=gXZF}C]{PqB#VispnOiIOe&Px!?nr6%ojApo(.d5LmAOw)*SEM8B2RK>C4/+sK(yhm//3L+x4>M&$i1fK^^=X2amae^&()MlGltqWzC(PrHp2y8@sfUDrMEemn+r#GzR**BJ1fqsx%3?@h8![f!-I$K5h-B<LPaJe&)KgMojC2-$>161>(6gZFDuqnwJexEi#6.3N:^^6&Y)Qh<:=V23jeai>Tu@yq2*AVDTkPQc?}US9yXaW-8:61IC@80R>adtJZ8=JcZJ{tdmj^{QC%#HVhC{:}Kl53!H2XSkX?TfIRY-T*1=o0Heq:-d!:!yrlw]?mZNY1B/TZ^G5ova#u+^@>eN.2p97ojoU+?v[U2b*F&y{:Xycl1HgoP+:&[s?]?(J$+G$Crvzep9)xbXkUfO{:$r1BdIm#0SPR(IKe>S{FRHL]lV4tXH^d!h&1<Vu0sUZHRO^+mRKw?.Rt]grxcsuc9Hf1%dd(PWx-Hsz[I/>be9f>Y]o$Wl2+dK#%6JvI*<BvXKvlw8EYcL2MlR</e+J/^y*9%$>@vL%JjjgwUe.Y&6cYUi0!QP+82u6/He>a!H9)bH$b%m$*(k[1L>@Hr40}UUfRr:=GH{-84s(?9=tnv@ye%fjzq^F2L#ag=(0RP:P]K3XS0US@Rl=JB><-sPT?8XH+Tbql5tI*SX^Tv7y{e57U}UwP%J$bI!Csf^xm7JF2MK1[Q+Iu}GWH>H[pj?H3lH3ZH?I?XAW&sZ<PVp%P$p3&Z[IZA4>EbnCAb-x=S]fP=U#JyLKZ%:)}R!hQww6?^E[5t-y/:/2moTRL>Vd^Z=(Bo=qA4Tfu{3[bb[iJ4xUctJ^07FkhUn]nP/Lj9IIF:TLTo3mDYl+)POvC.&FLO>M4V9@}KXS#UMf1h?uIfIxK-R>&)FgxtoZMY@6Jdy>)^M)G:#QFTBD}Gt5rE>njZj2*7CPM6>b^T*EQoT7CMCN3=kG4Q=oysiaM!6dwuV){s+Y/N:kx%V^0-&gBCGW!Q@Woa@t%Z}&LeKRDo>lp2x.n<oe*g>[S{5^2bP<i{jvSZVm-PCSWp!irZWIUMqZTD1ESm.h}[C8e0HiYhVHU8ga/Z+mPD*8a:]]g}<InCv*cdc.Ac#FYA^sWq/)+[LHkHzF^*kPX5EL-ZMKw{]Jh]pP)lejzh+D.#gooHVi@[}$S!nS:jCbht36r(zlzMAL0vjVuwQhDM0%+5[I]E{0>%oj6auyPe]oO7UO-#pWHSo}iWdyY(J>Vsze:xpv}?r-F:1<yA&<zKa+bcaf5%/4d.en+?STXO(U@nVuXyO(ya$-b}QR2:zBTb?(NH4rggjm(}WMiq9u4lZ&.]29]MXG{NowJBa{3iWM11.+9]^r4sa#m]7AfVY%.I}H{.0fEc1*^]z{7Z+bXW5T^O3x%Foi<KRZ(BdNLU+%wa??{>2k[rxSaQrxUj<ZH47(Vr:9-XJfM7e-fVrFEUCpv+?7EVu2M6jm{IRwIi9EigW>8?}N)qdjHqF>uDiHBTmUx)@gKXHr-u#En<OrM0M6}F#CGFCc<@+y9M@9@eZ!RO)WD5OL{v4m^L7gToS6xs7hSdV/awd@^x$?.BWBb!{G.(r9K2h2zCfE@CD*5^gYIU@%hbMXHgNEKm*.nY8G-YD^WvQ2f?V:k#dc@*<hDKajo9aF&TJkww5?aof352#iu40UZXUe}cOav151*Wbx^:6PzKD9<d6o-/8HB+7okpqES.U0iS/ogEqZ-<M@E[7f6l]pd5)3^ng+SGoMFS?klt#*rGx&#:.1CT#vRMH&fditWyNq@&U%IdswMZ:A-:M7$jTfDonQCGm[(P#T{uJ[I3bY{KF>Eqcgw>%.YWn&V6p1Aqp0A{@ZX#[+m+TdEkm%nxWvSXu]1rw#GZF{ptoLwQ.Dwvri(PIwU?R83b}#G]zu8[]B}gf!?D=V/.4XR+v%KN?Ot}Yh1^GK98pqIIOm3lW(22(WRgJAi^Mz1}vFMxe5am?Wo5Ln7Nq<UDNl4Uo{ksNvR>]RX(CRJVVNkL5AFnj/gNz-z?x$wsD]xyfL[pY(2e2UbbqDy!5/[q6<0*MDMV.pgK#y?&qXyk.&O3M%gK13xv{3lbyIzV2(V$/l.$YY>r.3C]>ausimK)f-nbN]DvmEkc#qmaMI(vmJn/P/2s?!tKN6Z#!$Jc}OB=MztXK]<XL<AB*](-z[07!3h{KeBAd(e=gwc}OMjV}n}edu>)5S]c(btU.pXsz&.7yrG^)je$k)-I%0IaNA]N(6{P[00@zBy(1s$B(h5w}&sX>&s3UC)xfQgIJ.-k^&Cqe3pT@DQq/8e[@B[1$a=8BBT$4#VQ-jmmoK[paFral)z4Retm&F%dg?UNWZVRgn%p[:vJPQskB4^wXMj4[7/g2xPWY(9khwS(A1)}s$0fBrUO6Zr%(N1oVU(WRi4zLUs<R.Lonv-AkSCMlg7eLd#-!Xf}n#Lbu>&AvdOollb^?!!6U0Mn6AKT9kPV(BE$a=-gc=vVtSv@NMxQ>6.*2arx%+@EWWh%T}+f4+L!1Y}o7R{nLcHWquUIKaG1H:Qi(zaB:#=s<ZGKN(%s.cTC-FB5y=VeHA}7a4E)r&)xg#?G$D06%YjRvnX1Ki{&cbd$VhAE7Sk4W*Ga8Si>@4&Ph7}P2QhUU*LW}-MfSM0kh){^cnC<k(qJKe+UO>f=n0omMiK]-315vogXg<aZTO3(+Lk-a^@9&$7l1[hL!IT6[G8cO{BN6=$fQScrb><HWQAj%Q/D#HggODLeI1:]6o]qW>j*3Zen&V7lua[Omlapae#87<}$L@FGV}hdPxor/F].VS<IveC)%VTew66MUFE44ukXi[k4yFkR8!Kt2kPb0RaFywC]1h^NPBu{NE1]=k@uZ@-y4Uxln*i@wy$>p{G3)z-LNAEt9MCBsZ6th5.&71V^1Q9)qgi:zR:Xb.*}]MkqaK2LOZug1Zmfif0DJ4{B*o(]%w[p!v4kR/Otf5]PRC.6V2:x1f*-5m&Urg+}*dMz{)+klr-EN7i}hEsZ!.%2cfty2+DIcA=W*fQ<r>#0Vm]eUG8lfHt33>3BPkDuRv)Pra!qkq->BBtff.a%9u2JQ&${@ml0(QfuiMuRMaI8wIWC283q<-QhW/}@>KxA(dgV9)C<Ec&L!$L3>PNnxU!fy.LQAol3fVh3c1oQ&Q6P$J?#o[>ac/uet]!FhYnNt-4QsR*g&)U2fR7IP7)I/z.wy?)<8zj#<rm5?Y/0V7o!^p0vbMD(}r$4t$?Gz%EYh4rsO-lv%W:boIF6![qL*<61>d^g:yfC$EiNZ>e12N11n-abueG^$bU>psLepyYJlZOaytT&b1.4)&sPfo0?mjFMDbft#frJKBaF(gvHYhb^3Nz&Dz6R<[!%BIulDxY[]a6jV8o4(2cF7y]DKclSnLPqpgLU-F[t4k56a#(!zS(P]vbmg^::LI-:7TSG}^/:^RBr01znBX=Q}ULjD$dx9j(1L3sl?fh@(ss]vwT@75=>E^4JapL&tpB&Z<[0(pO&E>[j!SM9CJ0ai6Q}@$lx6B}td?lW4az1^Jyr}d.5f-u&dy6QVJEfhcz3E-E(e3hU-KF}p>KSX<.IYtewvQn#v[GnAj8GX6P@Tr3QFFDEsXW?+@r-q$Iv=jfAhX?pmerxfJ<yeQ:Yhrao$G#idW:i@IJI=r8SASu*C@k](B(1#Rf04csCj>rQd(qyFMta*bs0$Cq#Hz)ekcLrhxK2?>$@zR2-BVF:jG=6?#/6s3WNrE)<cvSm5>tQxV$lhJFVrA/J}h]Kj*P<Jn{6pLecLF5H<d8$9k!kIvz#A[c/wrIO%G>DC+MOXuYX.1Z1n0HFo<RU8j3hG9ladL3AoY]Vgwl45Nmur$&[%D7<eS%CS:&Lc(yRMaJ<s{dLi@tvRH(PSahn-b6J%irKEpss3}WkqrZciuc1)LrZz[9j1t]!$?]CJCvN<JgC-}8.x0A9:A}^=fHD[JSc=r[AFe1[?7g4PLy{{14P]M:vbze<589C:s9QVE1tR5rP4hVTlqm?MCf[{8w*<]<}YX$w3($3MG3y)3t=/1BCH-/*].WQPgs-5{l?b]rE({<)i6suB{wTTCx+6nWmupchy(M+vyj}Yj0orn)^C4X^G-G11})FKx6}8XT#?z(2hYPUOQ54g1c.*>sv:Q.<1rGU4/bTZ?fZbwC1r&5uXw%Bs=L1X$[Rw7WDHwwBn?HBKSmY@TtKhXk6LjkZWGbDR%2bSTgkCnjby/#RX{R!464#*?xJgfs/n^FIh&dUB=[kwHY{=C(?isqDDE/u<OTv{yF{+ANER&Gh9bj$gmzt^RF<]4w{*J$#2?}M19zQ}5@85QN5rhtd9mpj!CsD&O)P]gr3CRMi![h8b@frm$nn*o2L.qYo3*-hTynw-y:CHraDX0obbZ+pT?W&*7@C16-u(K7ZpwvVm>Jy2G=$.sUfQquyt/o<:a)#Db((=+y)WDAG.-Z-J/zCR1v5t#KW6o&+prYr9inB:5$H4gkWADwbi}ZM{D[}$xTK[TS7@*-FEmS+$w6b-@570pmVK8:w@P:0:7Kgw-]F:KQ(G2)7uR!pcNE*ObAP-VQS5L>@RMk{Tds5oQCRt+#=q$Br!QVeIox3)W@1Fyx@Msg+kF&xlb/o>c=Y1>T>^T:zQ8?4Us@V:w>cw%x{.Ur<*gteNX<(^.3{Zx3aWwgM30z<zEMqLyt=%tZdW$RgHlC13::Lc/}LMsGr@pmcPFP&?D<$1}03B17irGYmmZe*4&QxNE(#0L=m$ou?borvI38rGlYi-Mw$ia7!d^l[0mlR3tcg4Mn9R7iOIat.?6x=J59^=6rv?y}32P.GgB$Zi3}A[+D0u}CY5VgZ?l{2Dk?Cqty7bhpmhH!.pw[k>&6f-#5TCF7Y#.9a].}H?w%?tcaZM}[*yJf)p>1[w8VIXhY*w1hZF9cKs*2v5M.Zc}.2u/#m5Z!ZvrQU?o+djGvmUU%]fD{VTWTsRyM18KO.wSk4TOG!cj*V!twTQH^].{ji4miovQ/PhyH(+TA]3jSETXnOxDIRBMoF/^NB{&Abgkd$2(s$4!F!w>L)MijPc<+ys[.J}08@f!:/z1MJ$kKL78^+0c8Y$hp{Xs-m)Rm^QcC=ne8F(q:9eR?/)FgHXHHvo5=U[3+y#:J:2OIS><}uXceQ5rKwqQ7($#Hg9#S6&RW+8Az/CSo!Z]F$q!GW$#GnQZeQQ@pFuu<x@gY!V>3=E7AA(Co0.5B2&cS]@!?XB#HXF(YTeH!cR4FR)ZE7S-EMU=mtYd5sspKvP->Jmu$h-.JP3j8+DNbe2BgCdlK4hY$i.Cp[FH={cEQvy7Y<akPGM#{aFsTSAN2Y.Z:8mI>$..3Y>Fec/=H+>LV>[hppf!TVO&O{=PR54NH3/$U?2Y)3AA&LF.Ve+Ef>hXTzif%XokG.V=p%KRRgJ*lO.Y3wEw^:}&jtEhF0a$#0^BR&uL$:{#)peA.-lSx{n7Xx3dj&[i(V{j8X4e?/feS%50zL%Hr=+y}sBTNop?aL&gslv$eh/6Co.$P6*Q{wdg)KdH<U@WYYo/(Uz>jjCX.%pT%*aEQou<2th?3C@QM7WX3N&==FJ9RSi.9x<561BVcj-SEgLSp+<1uK2b9*r[9pBJ$e@c?#=.==356^$A#0C@Tri*^}HCSpCNo(npyd5X4SZOuuU%PGZ]:{ab(LPhZ+zIiIA*vBc86?lU!%d!+@[$])4QuC5a1t@79^wT@D3g=WZkKw{pQ([EY=PCpF?nKIg{dP)%pJjhY*N(Mw*6I@6bXr=Q8P!GF7sq%M?w>0&zu4rk:!Fi[L!GTB=%b.?bM1u(hX&e%KQ.n@dM3^xh2#G(h}5^(%W0=jpy{dpUb=wQ9=-Yz2N2&.+B+zR.cf+&Z8I#E/e!Zr>o.>99N}VP:1{@6mIBK!omr-+NKUrOwQdFondbfco[>:H<6>V4svHs&DZRBq.#}WFDuZQYW(e)&Mm1ShssUMYV6PN/3VVUbp>IKh^{oHv}@?+u.i]}BgRNhla8VbRRR}3fl2YtrQ6pK$$0gF5wbKT@3F2(6&?O4<la>yd5U.2=]=DHK&PIhLUlnSA=g7eY@[SM297rP<0U>O*nk!zjL@&3(^^h2au+7xhqnPz$UiCaWp3U1D(Df5dCP2^c0fTKNcwb[W}q7iXpzS)X5IpJf3Sjkpx$Oa>v@Fy3gtQEC^><Zruw&v#{fx/eq(Xs0lUadlAA%<pZCeD<qlv3GIikzv%UMP1l^wq]b(pmPie$CX]KdVW]5&aFcXm}$f/^!+=x-%0{^yDrvjWXWWzqB&QFlcM[.v9t99wV5aIpvf*):oFc2dM5*9OC.N?.k*HjB(@dLOtHUJcJZQoIVE=Yx.#Xx#MP?$uX=!11rf&{h?sW!8-{>%TXAyfR%}W^M@w.TK3[.Fb.5x}v[g-j+AxsURYKdbVrg2>$S[et>t*/)+u1W(2fQmii+{TUk?5*fOK+&s=!69a+)4Q4AT?v/bB2=XGm$xWGKl@(w(X(5B&F>xWK8ixaE{QASg]QgMVJxUnvd{bA)rECJ@:M5qcCQBNN8sE)EY{>G-MR9>)wyZ:n<pRV9)%bfnulC[4qO2u#<e&q8Sn{RLP.1qg/vDS9%gKYx*6qPMoH91V$mL^XzU}<Tv&KpI72<8$4Q<*#)HfSn{JfTP6kdh<et*:l.g*3T)nJ(3h6<*}$z>Yj/)$6Mv!82n6-4IXW48@ln{2Tb9ww>%&@/*gw:J^:QT)p5lJ6L#mT17^BXgW5(/}u60W&Jf6&!M=o*2C&zgrgXjJqEIQ&qr)Xrd<12$4aGEJ]Ch5M+TXoP8psp{%NZtTUTEaVJAnghz!TX*nR.?B[D9G@4paX?c2F/8v@bA+P%>d[O{&whuX([3y$j9P.k5[(4M$mI1]7j)nc!c-}PZKh5&vdXu3e&[wTH?+XjMhESgDnxXxtIet2Nd![k2R[p4uV2psM4RB{ZGQxPBB6GFk*#x0Tfi(?]4}#1V0LS]ItRjfl-Sjy>!wWhS<I[EQqt]OeM0pH8M0oSkpbO7)AS]1)5gCFy5NJ<OF>Ec1D&r6xr7BWf]!M7TD[jLt%rAN)17fQAafKszWH-f.TCS-CrVW4q@&eOwYJW4u$#VVr-*v%F)uD4o%hho[53whAMhd^u}i+N9=[RA1/.q}V?GE<o=rIh.UN&*@S(b8/%z0w6/2?2n>#uTd.2(elFa?QJh6rGNl<cv5lZx<x9TvajB@&UuM&t%3v2#0gGW4=0/Xi=[hJ/[[3%1V%X)rNkpC=8.2#h)ioMFEiv.L?qB90>xN0h30:)IQU($m([l8kiiHGZ(KP}6D{K7<]>1Z#[cobOpIQH?g&iYg%!EebdGnu<nW#(P<p4cB3Om$%K8s3.+C?k^IxHD[M7U$.<O8i{dW}M>+H#e3gj>(w$H%DAaw*IFKBiCd1<$1-eB:eRRE%A1I]W^kE:(/lwI0<Mr}lJ4d/:M5=zmS01V/fa7D0<Bkk1+A%I*:%W{VjsOpZX55^Q%k:u3-^DRUajCX8(oBXimJ6<PpQTW4I1+!omhD@A{<$684&6-DK5BcvG2Oom6/i5f#1Tvw5fyxs%-Ik*T^YT^9k=w/])i!zn<[KKtfQie62%5b7DSRZgX#mWifK{vrz8ZI[f1+2[OjFi]Kuu/:hWH0Q?s%gf.+$aG1f)7]ySdl0s?eoM}{R<p{h{8]7+YsTb=FpgQ7-O1DLnh&Uc[(l/FUxsb}y&S62.}JcviNr%Ar[l-inD$QoK<^<U)wH{.?34}Tq).664$?FY&a!B4pyqe)++moVZKn$CIIk{37k5dQ&]!5xk3nldDYifS<U1I%Y(8wq-jL:chf/S{rpZU}b}<*<F*(ABsd)>!nnQpMjw^aNz!%?ZqNEIW}iWRaR836>6HZn]{3&$*b/1D?&C3qI]v6<0<a6w{!<Pj=%V@rd)0=(!MpJmSH1yuBKLMD^r&$)>u+:<qWG?#6PSjsbV@8NaK#T1Pb1@:ms)Wat]I@QBng3zKD%c3Oe[53O&6kO=B<BGD0Z8I+l!=Q%J{?EFFiGFJvlIz=3y%PBiVMN5c!pyMww%SV!iVuyHz>HNc(T{nG-$7xh6R+XkG^QUC60Yav1pxlr42tpJokeFI:l=(TXMM)jX3IL/Dm+Qqe!sL4p=hnIlvU!5lHj>0Hh{g{-t#$)hJ#BCe)*VH[$5:RSk>{H[ljjNi)?qc&YIrUpnM{%IVLVYuHiqU{8/]-V.a2Cd&m06S$aNa<o6.03CKDxNO.E9L3-E]q+e]Q]hNbc?<G(?p1kTpF(*vHdc>8Y^B)k5Zc4FNdF$W45z^*{4eweD9iE)sVNTQH$R%Eh!9CXB6ws0]bP0t*=!+yLs1/!)C&.[{osa^xs<D+p*>WeN&eyW@}UyLuK7dKN}ua>OfFl}A#<9=5Al0nBEJ9}7}-8ZJ$#{uaFK8p2&6MBQm3k#l#j!u:FO$J8usn00igWxvBq&BSq7Hp)$X8^zlhPC9YSOLTY!AuJ%U6QK{E=<h$b2>U@hC1q@LS$Z=#1)73fz{9yu0oMlagVvPpS?R8dAJQPO#+P.AQXr>HteNh-vqH}Y}v?VwlkLpueioK%Y#jH2Y7aREH}33iXci@4%G51=e2LG@h0MJNk)v25$fNjzO(.D}%[::gK@D6.{q-rlTJ6vsXYl2UrK#}:j=R<)z50[A%yNp/oRD/b8:3n1aSG#qt>K&ONBcVQo}E5qoqN=x+epdFxud=sZ<?sikK:UJ!6+74Cy7V[{fBWy28}-$6vcNCfR%5eAo5^Ksv?bpArVR+}*lv=I+z3oQg!W?ctA0xW!+imn$UACV8jPeL31z^4v^q{U@i9c$%x/)lNkS!!nX)5TN-v+o%$Vot3mAlj2>7FZtFn)J)N=PU(Y]8w<3g&7ynHw2/rDaG5K%Osn[2j/E:^tw3a52HfvZy{D+>QuE*4syMF7k8u&8vL2A3!HA@ow9&=s{H)T[u7dnRPrs<3MK0M+FV$Q%@gtWi$kh%WxKDeaYMvXN7S^Lm^871x8aFplkV5(Z/g%#6x}-Bk0<+Oa.FwTr&F-I:=f43G?/5{8B$OUQec2sX5b5?WouOg9FQF41x^%*!#GD{FgOGgVAAp7z9l]H*b9Xb/NwI]/$Uah?s:3e%&j<PB$=fl0>wMfl{QezyM*7#{yJ.bGjKP7sS@HwrB)+qmg8tq}P-j2O.+$ZzqQS1t^)vD2fxea[/c%DxnGpV)VRGUJ5Dpk&O(1&4aP&HY%oo[(<A=DD&SCPb!&EJwonJJR}-f1?l&/ajl:TI:1sSZTOEc!o7<G<r8.-N?$@1ES4}ja>y=WxmaF]DN1s8j*}N8?BxCxyu.G-o.%D1Gzq&ic%(CkCtafk7@I<1JSjoYI8v=]b%&iDlT%u2W:>MN+Bls0xZNWwgFkk]V<P!/1>+nDni4lADTx[80}IuAtD$v(>UMWx&BW?jvWmN%H]1O$Od80DD%AD+3UYb%Ai?Q4n@w2YT04UR=UHf#o9ZPTqJ[C4D98l>]+:XX{&cQ1Vql{*L1x@eH/wPtap&{Xd@AmqG2yPCx9]-x)!.)O3<Na54iNuZV{g5Zxdr>rW6I8Fi&MMir[F*DfCVT/Q]}3ceVg2(h@#2N<p.f^v$e5!juZu06r6Cf)k)l#-#jGHD{lW1>3FXmS@Y!R5H=iKP(RwqNwpvi%N)?}^Eys$6H]Sh8A<z)P/%6sFFJp?^-sdwp0k?2R>H+[vmXFqbocT>M$4@w}TL%$Q/Z{j-Gk>]?fZbc[$:A-bg.BX3k7%qG=UJO>R1KI)QDdQZo[9qoEa:wB(A#GmMZ<aGu604k=V$avIyA8*)RAl{9giQAxgw[W=/zDT/3qv<Nu9gNVG7#m+3uJ0X{CdH=zk<Yp!uljV(v+m8NQ]tbE73TJJ-$&7[yrWJdCY+#2aiCGBsie0A}gr{fn/KL>>Q[b{uZrgDaejN}a&N4c9Yb]%!<$[{WkLoAegAV$:b^hk2?:=<QRHv6Ye:Pqlstwb[E$*b.=)+C/=1)R.a&eD+<!kf6WEf.:Ur=[X&H*ZFy2?NcemU{j/a3XX<=3gr2tj<I42n?TdG^xl)UU!!EHoksoJK$<0*6TNA{Ez9->YyJdol}1Sy1f>mBsk8KNN%![N3?wU^kjI{F>7}Q&Gb&5{wOMqXofR$^TNbbJu!(OH-jdx0.IE%SNWjtan)TfQGr7&6v=1m[PK[x9{EVH^)4415RNmFzqgpQ*lRP%Kp9T%.Om?/Qq3pw}xx+H><w4@GmgU(gC<8297(ztZj%v)kb^CMIL/E$<aT$XjN=>%3[f.NhoW51IFMTGswBfX<k-uC]#$TG]+{}Htl^&C3=5t*b1y6=Cs5T0[4kL<CzyeUK5iZ+ZOVVT!NZ(d>^*2]xTSh!=tjHPYjaVQzDimUR@0kYbUUmp/c2CM?xGywpn*2{EqmdB=wbso1Y2VllvoY/a(qM{hV5$R%*KR7(yAo0F)q!LFh^Ru&(wp)@A#owH]##VvT+yk2/<!tNT+nP-lGST>mVuQhG6<CC@mH^r+24wS7YZ5wys%F!+4#b)m+paWXNnOEk.3Gh&@At?y(8oxUO/IHP<cpI}22{u7!7:%Gw4R+!/M5D[[{FdK/*x$c*6vqNYh<t&O@i<zJuw9l-U?iwrVr!op1ojfI+cVryMi<Ar26=^(kI7w@Hu2wcEL)jL.THR$//&^rYiySX(0^5=Q)Fk){rzHcD$&rhl>#q+4%3HB><UTUd:wTJ^Jp<yb+U}<@o4x&#OEVx6[$g:^7i^xe^-6S2VT[b*LYRkq-nFMOv}9x6tZo0^xsO!bh&wsx+&xDbbL!)g&V?zb{%er0rW(mc*v$aH1hE[XiBv<R#m0v.(Sv37wL-ws:LawQ}iGCV(!&rF2w%%kAW)Q(JJSK(MVy{y:wZM]s%&SP+NrxWG/Z12M9@-(LOXJX7Bbqj5x%mDGol2N7sJr06^ssrJpoOp&$4p5IQK*zL*yl4rxReA0W2u7ek^QRaL4YI29lw4-U}vVUC<>kM]M!?PILkOC}hTqaczNsLQ9@a8l{!E+>eG1j=RtI].h5w!s?%.Lv}lwA!]-cqW1IZJeg{{F-ZJFgx%tY>3(iZaOeUI!-bxRSg<eB*AQUm>z.P5>(@}d!@5o-rHJc(Vau+qGsFe)df=[}!/pQCSunk)y1v8JQ6.NrbLkR75P#{5kDCKz*pTm{IRI.+/*UZp828BE79/$3P<cEeAC=fGmXR^464If]h<}D7V5!?FJ*aCqB$kU4W1Udt&?iqu$nK2FyalV0t{eZbdMu)9/TY?RtKA)pD3ES9/VjCoY2s7tjJJ<O[Wt.$l#q-fIP:FR}U9!LA88R2!8FaJ&)+7W$4lYPMji&K!r3lZ}M+m-8Bj!fwSb.O17@fd.557M-J3I!&.2R/a(GpcC?hx)[9su7h!.JJBj8oqm+iW8A:h(:qK8lmr@zqh}MqH6Xq%!f+sEy>@wa9Jn1s3zq:oN?XNM9IP>/wGu%h3)Jc@](D2<7?mNzpzugia-&Wf]$*0+URLZzKeQlkRHpkyVBTII}2#S.:vkl-SD:hJT(s&(04=NvGy2Ew2<%jiTs%-&}&(?5zb>&ZMdN@XGaWYPwbs-fwNmkhy1s5jC%WeunL(h2bMGW*V/pHaueT{YI<g%KM-NRU=u:(RDWaKl=umPT#d-9(*[l7r0QC8<e)p7CAk.7f(fGRB>7=*nok0b3sYS(@fA)6ZXhcBF?Th]Ha)Jh#maB]44$Z%!4R]*c>Ok1V*EXH*axh7yNi)Em9*!YqIk(KA6Hg5(=H<+Se-J:^}@aAcoj/6uNN#xw$=GAQi=SYB%Mq*k4C0N@p-hH?qj?+-R=F+#p>cR{tYX(t@lfZR0jkI.H]YwPs}WO6geI$)9V0A#b:B)PTU5yymoIKsXl.HK79Ap%}wFy6a{]a$:1V!{rW<1^<X2b$r[txvwtEjUbJ=ob9>Yh5{?@y09U7C:5[}nll}UcC*Bqsu5]MusVd5s2<L]P7C]BkB}G27q(@>y)+#6<1Fr3G<#GVt+ueKRCAIgkzs${3:M{0B[H?Dgq5A@rFQJB/(Gz]<gFsE1b&twu{^nPQ}l*:N8@&.*$rBwx.&4Zagk7wp7S&^(I!guAtWe).H/7rNSSg&??%Ub>VV)LF$7aDDMFdX13svBoow}ma4fhVc#Ff=DT=A@LG*hXn*bv0#bZhi.s3Q#@}*5h=tHA%1%8yl/]0E)9g7(mH:!4UGSmULXuoy0uqcEA+Q^=y[8y].>5Y}(3obES?jT:r>X.NL)gYC<peVY8?FED7JGX-Eun>ItyW3!}#.QioUQ=B:+aD6X1m.IouXU<3(oBlFU}dU1mEWtD02v?2CCJIrBi.tLUTU524#eVCdFgbcBucsuad]^QzG@H!qa!FZ*sYHcAb=OdzdYSSmS7.pDIua@OcZ[dQbsmyFlhS)OeBXrqO4J{NNiiTL)}=ueNs(oS{Wk$o+#6Hr>]F-A1n#1jCB!W5B*qa.V6r2ehxnXS]DxC7o@iy[QFZBd%2Z@d%3#x<QM4STaI7w&R)T5$$NWR^?}NVnKL^Lvh{o{uB:vTM{=-$-p]g})e<ab^3a?/PYC$E5KQ<Mb*P+f264rI[Y$1e^a4-?0@gGj9wq23tX/uoF(ly3-U0QkUM0bq!$)?qhq#)7m1=0dh2]*15}!>+c.nO7(&vDp[^S?c^+fCosxsjvQ&fAJ?)1*$Nv$&qS6@!br={3ruBpD1r?6hQ:H{LnqdFd)DZtx@{AG5{B>T0XDu<(#!gke(@ug<j}1ZkrtyqYKTLN6:Ugu3mnp&T7=c?o7y]5f(REp]!UE&8cEzk*jh6%SlQL#8*5?uZJ*R2F7m3Q6]RuDZPmXWZCG@p$m+]]mo#?%F8&.Scva1YQNeW{)fi:26KQ(@a!lu&hl::t3nm(IxB39fCIt?xoxb8c=[jWgH7f{w0^4OJ6Uw3DuPW[Q:$lWYQ3vdXU.LumjO}Ux:lW4{c28fe$WSZEw>1%BMYmLzJ8[al=Iw>WBN=Inb#cZo?7d!Q7G5#)*0%CpiQt(3lvObA?dqMVm&Iqg7cTV^rl1EnBb.yd3C)TGwjDE>wy=Eylj8w.c!!K&+f{5gmxS{TTKr2Y5?u3?q#!{r]GGR*zcx78{4LN1-nD^mTR?g1p].z]ia2!qo>H]cLE-TjE*wP7nZ:h{HQUWr2:biZ]y3M0A**i-b}t4[S^qThH=cHk?RO@}0.E4SvOfFugJyRpEPVmR!dgz=Gjttr-O)ZrFUKrRPV69Lss2UgP<L>J>IvZVEB1W*:s%sHwXw{2d]k7S7Q-yAnDC!]0^o+JqU]!zl}*(Udb5yJ7OGOSbB1o(UgL$7}A#}=}JZ8uxb2+h(+x]-ocGruVvOrUl!+No-+<j2)iw}&-?FV2)D08T3sx-{Up%S#a8oUCk{jQr8$N6<ij?2C1F&+8$g58:*&pr&O/&FktkBIhab9=*$-D?bV*bhlfC{D@gR>x#3#tuE$Qb%v0UbBx-Ga!5J5GiO0!)TEc5V.CdMyP+o+pG84Fcu:44EK6J1R8$Ca/Hm!tmB600NxE&TNu?WplODaOH5IcP8E)v]G@ij5ZN9$6MltYkC25e$*/EAZD342DIgEk.S][&ZV<zc3Cg3:L.G8O-iWBm)[XmI1Tp?>/.+]EN+AUi<9Z@P#I8KkBY9OQ^!prrs-mF:j#MQnlVC9Si[o%UK.tEdnAW06NZ&A:{Egg*VQmgg5uIm3ka])lj4naqy/Q%l+IHov{s9ic4[M&^Tvs>c)pXXlbTfxVZlh9xDPRn6wg}3#?y]FR*oVhePr4TD{Zy&+JS{UyxexaoPE+=?CB:SMd#F$Ow@kl$5Ue+IEr^RRm}J9$^PjJH6P8lg[9(WUB&x6in0A1uhXuE0bG^kkVt8jUbLfy-#6U&iVMTyzNCTmm*F?Mp2%Hati-O/?876Jk]Aim(i?nwk<(Tt%I6<0NiZ6O2pZa>Hr4T&]@+&r]Y*G[8b4+IqUxAL4Y4S%ppk5dhI5XXho^.FrSxad<lQ7{BBNsEblza>UKD1-V%e*]B<m6F@eIQH[q=bj7W:PTkZn$T}vDbE(MYq]5*Ix%Gwy:d<7Nv%3a^NwQ00/iB)q?FdM(cb!XXhJxQucVv:s30(WKnA}CHvO9>ZxHzm0eVq[8RGv$&Mk):E2eHu$&s[jxu!>OF4(+baQOt^ga7)JzYRhI^9{tys&4O@uSS@)&?w%fQTYeS-K:mD=s0H^p$aLw?!FXNdF<1P^Ouz+AXQF(qu#0ZOOxu[I]2?J!4^*U4Z^MSnLUC=kDK}uJ!:dX)UJs:)K1UFW*[soAM0!+siBdYUgr:6$&/ky0[42]fu{+l%?g-/3w&d[SzBcc?7s)PRKn<hHSF!^J}@[vgS7JdD%.tU-zYOi+$z@I*&tX4}=XWa{DEqstuIE$]?W1s!e[QV%&!DF!(0PDX:(fC6Hbi(b[JH(NRJh(wJw#e)m.^^:B#axD:-b1hNyGMX.tkGMAf$n2h0$p&&nz}>ww+(e9qemEeMLRDNA!<<+[9]ROH*iCQ=C<8!=[magTh%h@1/o26/Z}zQ}rXAE#=sd>:ewZjs3Sz=(2f5?@YuN]+&2KuLemgenW2bIxlqY<OEAL}BZ:c$oSo{-2B@hv1K/6*]Ox6Ul^/lxQ:[EqSRY*-}cdV@9o!.?Y!>FKN{P-(UZ*N09+RJ#o}ExoZp.N}qh4+bEQf}<8x69h%Iha^1sK5vTwrj0VXk6B@i)!uyB5n+D)=S5Q!I:=(mIBo8IAvUgwrd<m)yiI4FQyYRQi$^z2^S9>^/rl$Go-sCQh<P&av%:}Tc7BN{6Q45E+[YkfrK{d-X8A{x-B}{!#^2zBCo16wk>+2U4zkJJrn03bM6(?6CibT8$W]*Cv>dEV%+y0ldq<L!SadPPO&6Wc&sLzRl++]q*j=mRNrNPUYH]]62}3f/Yv)-2%swdGE8V-Y^@h[^:8llHR#5[//q3kO?R[V%:EJ2<lblEOqHomT)T/JiZF7*gy0Ti}c>+X*J/jdLYlW@<FVInveZpN]1.^8Z=nBLV]oUrttnkzl3lGIo8Z$i^L+9lRB.M&!dVpBG31?@A+oDl#IeT6+L@ZVS3CWIr(h}#7pv^5i^/tPAat<VW0hQslMaHQxE?s}sTJ09^Oh7{zMXs4TK*CE-swmHp&*3h/Vop5s#w=fZn:k7Rkb*&$f(=*SF2!9)x2J+xf&2hGgCb3IItL(t!KJ!q*}ywe]mb=#pFoLX=bU]C/n:%C4[Q2cNEmlgjfBloGm3)y*Ry8I}fv.sbW*kKD-/F2NrQ7IQ!3h}/mkAJ8n0iqA{{Ka)O{&0OCR(=T)Icx]MkaI>P2KxV+#nn2khU!r?pg!pmU!.}[t{md6k1&34QxD7e^6=nI^z?XB<&SJ?Rv?PG/-ZcG:5Li?Q)+#sXdH}<-t5x2])%Rl1T<eECqw8?>9*M:]DSpBqoXKPG8N>EzB+1V[y<!=Ub3/:*0sVP1NQh%FyU]e>BF<QeYdRyE/&6iDMUKI@PWPs]z6tL3HaV*zrJ4w}#gPrujR}XS8QYwSr4a?V%T>L17cVDlC6v$IpMU5!66fxF7.rqKP.b6sv9GSwhZe<AF@uygMHL$:2bpY{gUqfpV[Xeynn&oxZ*IQmqw<p&-cxCE?A:MbeVwm@^7ySx^m.F*bgDZO)UJ9UQj&BnZ6$3J3@2XLf*ni<L^ntC]F@Dgp[*hp$m][#CuXK.?0)AvR0FFMbk@aD+p{UK#!#6$bjw}zbVcB&XmaGkz^%Mj#<Vdr!o<us}nYUAm/WN#u=03IPQKp@wUOpQ]6>uah:%x@IjlW0I7(.%9XV{${[EE(MW>ye%z#YEG<)!R1)ZZs3{F!PD?73qljgyWfgsS*yMUzykO*UR}:M/MaKyGeaG]LE7ztE<d#-xipdfDxL3R.W4cJ{U#sn[:MBpwsCiko8c-=dcY>cPe}E!Gf4{E9VF25e=E:=[a:BwlsW<ig+x2A$51R3-{IhDmF$FyZx$F}7qK0@.6NqaCvTGr=zqeo1*gAwAQggUl6Jk:9@4bidkA1pzdbtl4$8OZih{cFxbEO3noqVwBd}R[$Ly^XbMGb1z[EooNpF!w[v7^Ct&]dXEV:3<K8J!^H}NarMaoctrhhNo..1p&bSproq9XO61gloh?hhZ[vv{(JVCzPo6ZCBZoS^6<eGzn&g?abhqG*?VRRmZ-j&H[j>kWs(9XXI7ULYFcfS]p-?w(umKK6EqimtzyBp+4=erfO8)OfYyVZKS&pLs-.-Ksv.lB(t#^:>mR$0=YDW9j!HtsF4*ygh1szZvFsX@><+U6Z>Pe4jg/B*=mVl73grb+3fu>Mvkx$G3Ga.nL?%-TE3m#Tgwpp6A(v/n-R5}aM*[HHFL/q$sCGA/YCZQ)[68dz]qBr}@1)1]ecKp%&PS>+BJUs#M5?#w%-<dlg%-tp^EBG%FVGf9q2sPE/l3kgQ$UB8=&1](nGZxy<xW=zGYF^*WFd@b1Qbu#vZa>lIS(=LDlte@FdCMb902k)I7SG42G#phT!=}NK.@7uy!M.^g68EdSKCDaQAOqbB]sdHU$[da62S1@rC3L?Esy%VJ](G4nUMJxXc[&{HkmvpFZw)=Fo-K3SHKqWfs?O4Q2ng&jvCxe#L7lkV5RJJ#1Rz[#S>KZ3G{J[zwTJk-5hXlUoWR/7MbP<uR^z!j<Ae6U1WALPAXf8p:Tn).Qlb+26JRy8APH9DWxRd[gdMiz{tefKAQl9mG=17wX?l#i4gLeO8%J[f2R!vS/6:?Cjq7K=l!D08285l:SgwjgTP@(7#K*=wDc7K4%y0l:r$11&82Mi9cgVWK%%UGeWm=L1<{qs%auErkY+!V^7]bEas&{>Q=DnXfDLvR=Qn{Rq2%sAb!0*FyqNHVo?CIvAQJZ::{1Jr-=Wa(N^VyG87A#w9R#uOm6jb#Q?t!(Mx<jWAy6GN8[2C?i7A@@V@$FFfqp@28-gn.n1wq){N<Dd2LYNgL]B4<!(M0kdQ+-dnraGDmnlw6NslXEMyvjI7utKdYp0EYD+&xq:pPqB4&+/e^L?@tZ}B5K@k@Fftcl^PGK.OXqC!*c[LCadZl{D:i{vBs4.vURg(Jw0(^<4tm2^M#e*k9^[LIa.sm]{&&UX@LgB]0Tnl!]A/ZP3*HM4Kg<[3Ekk7Aob1*re?.#nbftWb}L7$]>XG5d60nMad7@CrKaIr5.m3DPH@xdWl?ebm%:VpMH4GQ8dGK0S9OgJkpduCwuce)]lLjqrht#202dUl?SkROO@jl>y]tfetcI2#]&=M!3Oo=5sX^[N]EYu?CqyM[O:AG[n/e+K-GXC871))IxOG2g[EX)sK#$Oi{htV@6+p%e21Uh?lP-gyGj@{m1]Qpn6BCh#gvM@s7{*A<GR?*JWS1%[2e)O>/:jXOJ?#lSd6#>9xvrKXJIO%jE+hdYpM)U[a)NA#^lgo5nn(Sr]rV]db=?wp$SoWC{9u=hegrdg6Gf]7!zw9A0z.0JtQuO.5eBz07pS+gurkd8@ov2lnKE%CyW%wmW$u!6d>Sgo8>Fo{{pA(wya6T/W!mYD<$R<xHXrW5o?19+o*e{X+q^4#}s5WLZmMmfe3fjzf5+@okto1C%Ca^*MOu>+#jpzzJR$dH+0BsisdI-)I=r%()@#B%!j8^^/gn6Cm?-@[6Y9^yQ(ZGsKmlj?3H]W3r9HrX%H=huOqB.w$D<8[BDO%MumE[&?7O!<*@#hiRsCy3{<IXtI29]Z@:kX[-i0aJLRGUeRYvDu7i:<Wpez&?{)6+[a?a1W!i*-J[J]U#Q6b+Qdh44wj%U5l=.[WB2@ycO$PG2AZYaieh5MynRIdK0?}qM8E:4&9Snhpk=saA1y/d.@w3]9HPE#l)k2>XXkDzSac@<M4ZhPrQmf<()M&A4BB+#ngp*4QSitW5!o!2n3Rb@1LXTC8G@C3[-xY=T2E$t0qiHp*t$oA):7.t$K=1J9SuAe&E62RQhIHoU21pEV&.+uV[}q9V1WOIoS@K3uBk4z*IjQfG{0ryn{@FOyr#&M-1wEv45PWC7>Z&-88U}%2G4*=ohPLrl/c5>ENkCmfOLUE*W-J9HemNgs!1.+OEVt*#/GZIY<xCNU7l?vMzQ4L)6%HwWfVPRtuQpjJEJx*:iWpfh*5qea.<f#!}(3Ie[FqL^VNo>uSU*)yN-tL&x$p}PCv(QvM<!M=s?7P%/{/{{W$z8(s/yS48&v&oU])udzW^k9^5=i%(XV!mw53.riR%%sCT080y$fCF?.BP/]/G1oz}+8%)FV=ONp]02ET8H4yQ@r{&64XZw.WidrUXN4V5J+]5@Mq3.5yLd)L8$QgJoZJb[@ee?h:n)2:ks2NQR<q6eYul3B5Wz}^4SMmp[)2YxgLK7qoBU+d(t8l)+3)Vmk9&o%uU%J/+H=z+4zy-19Dl=)8u$zl[H![#$FYCE4:CERa)(Q2S=s<QWm=jbGB#*uAn*/M>#H{0iwoq/Bv=q-fzuloD/ED6z9#bAl{=?i+jy){8yUTK(z{rNG83wSA]pfo?DjWH^KN6]6%AexRTLe-2Dt(b*c@+CwRAbYcc<@<xvr8DEH>SJZ+N@6xWUM&sgS@fwzf[DsMQ1EFrEZaC:djEh%N<BD1hFvT7yr}uPg*i]}Dn*2gHJ(q=!VyT+uRJY+bKTxGHag&pviO3i!!%U8U!TK)Sm*jw{)}>:.n)}RAxm}(dY#UMP*>IsgO-40=L^FN!c$:yrtXQE*@*WC<)py%*Gf]x<h>WTrycgBF5e/{n6B{F>MdtByobl}N]$G+O+Pd)CJU}c=jLz(E#.E@W3i*&+4O(w^]:uUlq2hrX[/Y*QDT&=oysb!m[UXZh1=knF.t&/#WMd?@YaO{(eZx.Y%2Xp)il43TmD:/YiR{=:9iefh9c#k08ViAI/!%TO6/1aqT{H@Be1JgS<szI}f!Kh.Wh0<T4%X<}JlQsTN2mI+Gur6:cRsD54BNgsN)k!B$&XvH%0N9$)d=}WcC[3M&&]uxp/+XFtXJ[hYBJs5}<Ne{sN)CvQ{Q)+T{@0:bkO(r@Rt@HwbGUt+Au[qWAk(j1f#L9#w1EOd@kp8lE@Fj<:W]-i$jjWR!H}:m-gwZk-NZ*[)oFB.OR(v#yR4wk^$gF7}kXj*fcn)1N^/Ro}cKtF>$r8G(=jBNsGlaySbVJfl.l213%=%KGpJoKtSECH<4-iFE#C1WGk:b75xlm#DnPh^mV@^I+woug{UGXa(7vTy+xnG28=pkGtZ*8ND1X^k)=.1i}@QFTNQu%&hEF@C8g:![KMpQ2Uq{^lG{C?Iqg8$2KO2QBif66[LTM[mXr?3NX!zFP^/l/6=bJq)Xb!NTvlX]A=i+kCti@Dl5?@9{#T/fiR+-yOvMbQyxqltYid(rEm+WLl?}4ioNn({75(^%YSXL8TcteaZB-V(ppH-V%m7<@CbGlup@5=&.Lj0%m}VP^KM0d9P&6:$aP}UvB!A1Vv(W9Ot:V<(Ft&P9dZDJ$HSRF#wywURB^(B>0+nI&!)i8w%Dg#nv*l1W/@pwyVs$W}mKZ7W{(2rwEEBHUX#QQWHY3kCm1My0]h>V.ui$-6wX8IL0%W:U<GqYC?%-9Q{TX/RsMTp]g:$yH!06HycQ?{c*nNt[@F?%ukEN%h7[S=n/Ir1uzu@8!Jm-nF.0h}w+G:3U40(2V+!MB.QE1w>2}#SXIC]pVA}MlH*T3Dnp:Z?03UsRf@cyNE:3HDJIYkv=vmw5Nv1bzO.RxJv[O9IesJuvTv=:QA:ryI$6*Dx<TFR&lkiuGBZFjipu}jg]!hmus3lM$P-AX-MpI2[N.RC3>u[6&EKxW:RPUhQD7OIti-l<brtpe0GO&f#TRW]BW!3sR583)nC<p[d#W1Ei632Y*gqaYF}+-okI?fS{8toJ(a(BSS)X-2IV(5)w8MU3qfF){4=o[l9bvhDZ=..:i3(5A@}icB]YkuZ/FH{IdD}#LEv=]O(c>?Zi-Q)6Z<n!2@sK68]olPxU+w1-Z8%k&WB83-$wK=IrCl#h6B^?*Os/!3dGA(OgB:Cox.Y@y}nGB8IJWeoQ67[}r6F5M5Wbs2J[c5dk1hOn%f:%T]w?h-Rd]J?%{XQ1A/xZPz]z@C.Rl^&#j#F*Y1vmbIR2ZB1}^/kQ<PHrCA=ia:7jn)7ESm$FhjvbH681CPj]fQ^LB0X41:$*OQ14FM3-}bDt%iTZ%H0C:^sCB1#W7-FgER&9)fLyiId]5-$EYFhoJtYuxp@)oL32[pod$cvmN(/<z.33rY)5O^#Wlc.@M?S6-PppU-H-G1PD7q7%mXL3^ynRizAyLu-B*@[Z9)t-ea6Zt{<U)IWTJU{1NdU**]M%)4wGDpZFfr0NS+ngqV++tvZlWezPswIl7ZMo5P5X#:./Df?(5:H$g@=hQ2E#Ecrc[)fMgkqP.uA55e0p/Z{*4LCH%H!Z%FyziXL4hd>T)9R7Z+ipXMP4OGVG80h@*qKlJQ(z!mtye-Xd()o@ye?4BbQV4Y[V84p#}%v]+r5U$0IVZjQ{fJERYw&gS#*e]jbe!0c$2eIn)oMhirr-Y-F(u6UuHXtAtxrNG3:S?$rx6#O[t8e<2KSXJVHeQ)ij!Rapp8J&)oop)!x(3i<ep!GWV6}a@X.S[ygEK}uuf6{{(7QVm#{(&U+/D9g]Qd]{1Hi2VLNv61DA40y/Px:G>)jM.09sy5K.yl6EkF*3kQgx&IUtCkC?&n<t<T3hZ6ny4x?Zh+5bT]MR.$!Z0Ey@kG#.]w#/xjXC=Wf<j7iiL]r<1P!qmWt5ROO)N3Rl+U}0Vvc>><<2fBQn3[G2tz@#vO:gd#+*z3-nJe1yQ%*PW/0qA*?E3T)F?9-2r7lF2@w^7[B]r]Q/^aFb[ARJHFNBKmr%W]EKa%sH{NL52fM?^i$9OxMF3S=%A8<hnJ>72qUs0}t@vi.oo{BKjy6(</gH<Ryx3}O7T?Hd0Y#!bWq%@1CkZ9%JzaJ6Z.KcRrQcoJ@PT0#H0/?%NZvqKy<WBlw0+2N=+72(JgVn@*O%C3hBHe!=%CA)Tnh].V4?=xBG&TJeGUCYBt?]f(>.1{GKEAoJuIFfRX0)<SfNtGx2%WhFgD=k>S6ruz*VULl3qpv@{01++ZY>)P@Dz^l]E^xLQ7qNH2G+BYA#-l6U{/yk5oCD>}/Wq-:>cZr}l:K)Ha!!gu?E2P{(h4/)%qRuVtUK6Q:p/AkxcVk%Pr{89Dw@G)6Rsr7f#4NwfjZ6?{Hc9#u}imBQ41iquFVCX/cL17C=s$3e4$-cC:(gBy4}).#Xcz*iW@cP.gSIhyu}2qV%]d6SMai<4oKL(nNvha*X?]$UeUjuOpE}E5G/tuSmt8W0?dXkc&oL3ziW0g<>0rpqSvbGcdZ6ssVp8]RL6WqRyg(M-VJeE.Weayi+VVDw-6alYoK(Y{S0GNA#1UNd$8Q(f&+P4XMv)S>iGe%{<20^$UdZmz%a34->Lp37QOb+9CE(+.U^KMjNBmj<(n2m3D&j1UG{#VawL=:?wt[g@sYyFP(bFeZZ.xI^F.sPKMBMCFgml{@<COpXeTn2gs%@-N7u<VYro*jNr0hF[E3&TUv{UUPT7pN2kge$/lV-SHHypgLqL)*&6atvfAv>uYl1#9Y$Ci$N{=ee]D^!q(RGWc?$]J5d%8xD}T}+/98imu9pWyr0)oY5@1h+]EknIwV#iqAly?]JHZ*e[cd1{Ex(5W]e]Rxk{g<v.1+aPv]^<lj^.8hE6ex+oNe//$SB]*oCW!J4FL3EX8]N>HnQ5ylZQ-@^?:hNOW2s33+:LuNUsjpHx>F$levJPfHa^BxFgUesl5:^X/C$(@Yulv9&ORt!EDZ?0cXfZZS2EeOnvDd#BVV?WPPischy/PpLMg!V]H3]B[/k}ks.biT(tJHuZRRJ[%%.1JkaUh%ceB9Ow^qbZc9gb/u((Z=Le^P)MX6j9?(B<9RAiIeTtA^8^6AzBA].O.:0!fc8-y*vnn^vVpPw&6{=GaL$dg}+S-LYd?UexO}l2:N(A^e-IbaBTk]-KzqVD*@WQ5]w7>y4}.7C>09LxLKJn[VmatQ[[9^@b8P[yKb?W5%?Rnlc#VjlG}/v(OOfoB&P3v#AgtP.2+u%W[JXrvgyFgr+{ui(Uxa{i=px.w3O{#]yhaP}wBaX44mp6s(Dm{&:Tx@pQ(5WEF[bE^Zz[+#36iF+!bmn5FSd)bSk(AFhi89U.PgsS!.FB.HIE-[tXat3L%E>>8ILC)D!Px/0>.hZ9-8e-6x:<YV4K+e]q$3#S&jH<If/3+0PjE>/}GbWBkUj<Ocsen:f)dmnNT(ur@.p/jZys=sn&&!*jzXEZ]f/^@9MHb/MBC86ZUc7Gx1c]i]8bi>(EB-&8=7{Gjq$!0Q(q[$i<.gsGcz?5T0@Cb=:GL0q]GM3#}DCkzHF{CZZnNRWdM*^^lM]yb59Lom%?>rqw7)^N^#2*.::gi#%sM8T[=olmnM@?)jU6<4(WDz=7?umIIJ2fzcWQNg1n=[!k-.b]hMld?c0eWNUA]A?R?Q}F{D^VlmCe+z5!l}xG6E+<9mnHvI)Pc2D3lWO>Mi8zt4l2&.>AC<ggXhkeU5d[{TkOiGO{[<4z4uTrOi2z<54vJ3{t/@(gG4Wo27Cc+65wLc0inxskFdY2iXP=p$]!GNk{-H(g{lW6ukxzky(Uk*Tt1-ucuiu63=qs1vTviM=8oSn#oI2ZcNRCAy+?O7f^>f!%ay04Vw#kpS]En4xKUxD{eR3uokYFHIXwT#s[B0sB1JUHt^A%4)2zWu?J}J#DYm4oY)h$nAjxyJ?v272*V*cIv?MS^i-VY4[NuCASg6>}u8vzBZ)FckcMD}5vD%fD]<V(v>&5dwD}zu$Y*IxuKo8y5g=9k-Up^0t3R00YS2rB!8JBjV.8w1&4TyN7rcdf5[C:A[s-Pi:3DB1cgaCQg3T.&g>0=b]#usf0<sl-g7]EI^H$Glzt56}zV@TuiO80gbMj!bYftl?#XBc4.8IP:EJ@$tT@pR8?R-$GJOIN(j@Esi8wJ32<^*c-aPUkblj{g{1ouluDK)7/)-h=wVpVga/hl4BlePfpBV1-nYukJds-PGw=Biiin]N7j3Q%kRrP3aY!%04]RU2>bv@I&nDYVT$qkq!c<$xOYS/kfO+ha*e-kRoRHhj=t!ownXKiCgL]dol9Zjx9a$Ed7xP$Yg6Dfrq>*P.o%I:O1<:r$oM)2N)n/MLfoiZl>}24Pbe0-4c=cf:B!p7ngdz#b5CsN/2lsa!aLP>e69%eg<(k-U-3/2tPJgKm+LSWnty5.^SH4A5iG5S6DgTDf&g=z)u)CW*&CU$670l0PW{pYYiB+F>VekyI[aE)Zq8qXYElV+#Q(Xg((lWkBU]11Ncamn=yyZ.O.}b7lQhmRQy@75xkKQStdgAzyo4vStm):MAM^@X^zYoHf0q)B{Qp^0]Vj^s^A)#e-y>W%DS-g=DBSyLlh=tnBa&m$fpnk]-bTMXj=o<Y5a#EWR?T-.m[Fyoasq/j}{P&Ah(J2G}]Rb6&z3x(cni#Gv:13$-#-[P.Lm[4>>viMec?$Z#H64WOXlJr6bIHgw)RgE1O<IBnr:<%g[s!/)X<AnfWUGO&I5?DT(koX7S0W!VGseyfGlZdj0KH*13s9XVM/S4C@dq+P4gb+y+{]iww>f%C#R3ko{%JAyJj&znF{*-hfpyj:8?a&.24F0yBxRUklT-5#}IDK$>Uhg5+=LW}mEZ)PLS8%(lpOr0b/vWA860-r3%Ju^T+(]3l7(}jwM[bFB3g:}F@TIgp!4Ss6O--dkKWD78tho=FrCvBC*UD(IKq3GQM@Kx>1zO%j?^iSb{s04{-qy{ekex+t1Q4{(&/I5*IBR3o/F.&)XgB!qqdi/6{nNfF!En>xR24le$=@tOSg:%mk$Kcw4*Lvf7FC5A:i2HWrvy4?8OWdq#jrBN0cod}3d*V*Q$3s$/zCZnzK.0/^QXD6@&Uj7stIQDLi?VFpgE2(julhiJu}fnsj.q{bA<q2<=^l{I:7>QiIoG#:q*2K[(7iEd92M-hwFbX[7f[C:)*wMK&(?-{HcKITFs+N)$UiP50188n4gy[f4PU]m}oxd:uKese!Bcj${LCn1+l8KYQ>^0X7fbr@pa$d)=qjW%0Y(V}3ZgV@p@wPVV]K0{:(fiPc0?%7b^6S.H62-.8(fdg76=@H7QO}vHZUx!XTE#f{Clwl[Ju#*X:YHMn8W&*O(u6DNI$C:]bbVkP8e?]-L-#cNJyJf8MvLhx{UKjA!d0ZD:E!(*:7C6/ip.eVv3INQnN<5OG.54Zp#lfjCb:Z%=cA%>F?T#RrEoIcbsb$?}Hwp&RfDDVsr&sY+@<Hq?5.8=iFL8hEB#KJKJliWJiVjiiGw-SX8wXEPJF*M3J!AT4xp(65kP)K7$LpQ5I#pzx8n?%z-oEnR>C6CLltg$.+5iwVr*m>!op-=Iy!PET0n3Q@w6GpNTi@=!i^:#]QzhDl@7lg1bs1AC=REh>ax/bn=lgi.$KfmDco6$3D9Z={L!i2UQ6pxKm.5B(IO.QhgeAmD>O=O+@dF)@<x0*Y{B9b/5t=:$@s%AfyKt9@)!MbJ0Dh>LSM7FFg0Z^&UCiv@BXw4us9SG%gm:slaMy>4WvQ1GsUlc?*[Py:EJRTvG^f!rr?<ebP.6B@56byWQ*$d#@?NH}}5s0@pMqdoN2{[rkYfjIVYTIoGto/7TSrnenN0>!{?6KVT$fOjX&QW>(kQ+7h(0s{x{b70GkS&ao+Y4$@CTmYK{Pnw[X&98#w<=wiM9:%&Y=sjk+Q=2PTeAJkK5)GPLW/QnxfWL5PkznouiK}(iBlNNkZibXAXjfdzk/<lG{{Y5-55pt}.wNFGJOw*bZm+2GxKUrdYBncf:jI>wD/S1c5X>isS5Liii#+k%.6nrpiB[Le*B%R%&.[rP^Y7lkNxfivh^:2YECXfLYgo&v{4tN?aV/Ku+R:jwOHSbteBU>jofUsO@R]UZ%RQ>O9J@hK0:i1FIqNJugg/(+0${r#.9@VK-B{G.J&gC%^Buy!Qz0:$CAUK=wmIn!uL12oiE^:dQO7tiSeV6Bri{PYJrmhlxWg=eOk:#+8q@xn5cAVf.wZ06J<SwmI53[w$IP6-9!L]OjGa8V6tG]PwwY*r{hRq&#QgQ/)kbq>v6@>JP2N0K<>S<D@ie2K9aO4t)VCDx?mhV#oAAY<J&D?{5#V$)Ys6P.+dI-Er5ddkQ.IQac&!UvzE2[<*aeNWD!%I>Qh%#*D8Rk3VQTKv}]{[%*pyx8jbHUJeJ.33fj1w/O!{LUN4uc3R)b^NXU3Z.OTy+-3P{1u{j)%6pT+e/Y93xrSh^u:bpnW6a9B$Y)=}BrE-n3N9sq?bQ6y)K/F9wiJr%)V0!2Z-KFB&Z-Jy[%&F7NKiCl@t9kLp4FG:b0^1yX<^UdkHie7lXW1$$RPq}i7(Fzi!*%w?sGW0l4EM!B<jZ6WMy{E8b45yfgbiR!e-%{+W[)<=L-A?iSdrk<b9$ZISAwwC)sk8(p=pIvNB]{oK!RXaOEx749@RM)BqnB@c+r4Wdb[=B=wPfn?(4!{Z!fWq/%}HNR:xE^8?gn$&KNXeh%<cDmx?2)7Km8GK]8m>w3VG#QIa52Ih[u$fZonKCROZwg!MMSuLY?Di4:BQAl=XLUS>{tbS)Np(a0jy?qhg@T90}JDhK67fDZx3(28x6+}M]e<Wt(tz@^Q}uI=QtDjh$S5{tCfKMwkhSMnDXE+Ucx#6HvB@TQC=jf*1WPNAaJlE+ZVh[mD<?.r[RV<zV&eMOB1cYU[Mm)XHw9mQ1iO4fp:SwM8fa65%g]K7-JtG8<u+sgK])7<fi3$VnUk(C5K*u/lKDF-q*a!%OJOk[fU}>xyd)M*[WZ!V}k>.gG=w9q1L-e#J0)I2q5uXej<rGyEF8OzN.jQ+VOCBBT<AN<oQy%g1}=i[/88k-9%B]trJ#F6rnfqb=RPp!6yUFF&)ki{ed-Kvc<BYH!WxWO>Ql}@rB3No(R{W{o[b@NF=EQQq#^+nZ@dI/1+7%$FOlw1!&QbE}=5000Z?q{p$D$n7]ix0O+h3o}o0D[mh1&$t/3gK:F{fLTIUvrGNW)AGvE6Bf<EGOOr%aS>J{]so[<?([^/W+hEzv2NRY+T?2!bZRN6Tcc^xXN/*l]H#6lm*CAGy=ovCF!]TXQQjO+t2JWUi$LDY/WIR>.OIi8#?.svzoW!jt&$(BAZvjH9R>2&Wf#e/kC4%#C?tRT>3@8himg.cX2PxQiVVj*ZL#.eO8L0&[VnU5xg(@N}nperg)JV/p+)08#avaY:=ZgD#5A7<Dh53ABP}OP%}Ku/D<b8@6H01+#T0G.mZYP:NmYm(Uew0c=/EP/?08n*1Z#334Jd&C[N5&AiK&L-zqd{@ob@Q<@Cf?0I-Up:55%7kx3FQ4+9UO&lFh&iR8=-F8<2tJ1A6UCvnV]SHQ)V?}v8A37=-J=8YL.QX)dk#eqgJL[vj(@x5^i3u3YE?YA9RXE}iY^x)zTMEdQC8G4N3uj-%vtmi{^aR$FydT]#f]Y%.y.c:uksw[:H>cO[QuwOUFQeFX^/w078aAje]TXCB(!)5&i%!){(gv-j&=oj0C2eZus^GJD&6yvgnW7.Sw>-264k0]Y^D5IE[an)SI6&J70J3cpont?mdEXGs.]WR/Ui=*QYhHAAhcYR3lg2AYn80ar=VTZFa4EVwrjdk*5C=#LN8fxq58IGi7]9VQ5eDARmsbHb4O/B&-?Km5DLiujVTpS5%TxksnSXv+MD+Jq/448%Wso6j13IHVK]{-Qv029$PsStRTLL#)W)!leU)3A7C8pqEeVRp){P*+DHw.d}aZnwC>GO?LP+V1LN3}hvb3Ph}}{%*s$NsKdaLIb8Ji/%(mL8gQ&ok=MCgX[CZk@e)+cya]EiWM#?RvR3cJGutMn+mqB60r:DSM3GN0BCG/4UGEfsw/7}JM(]RYar*T/1^.geBK.-7<LV[(u2c5fp[>N[=dOL#sy7o/Xtiptm!63{dtDg>%W9q9VcEwy8Uu7.c6$}*[C@lwq1pc-B9#V>lc?-UKvl)jCQOErZ@b/Ms@N=J7Yh?Vewqc>JM9+Uo.5*YthA5qb8ulOF8po{1%$Y1cwwxCW6trQ1cYOZ*!eDjB5hGS@eta->k-hGh]T?3hKv^JBv$w-M5#d1qgkADSNASv0K:y.D7{&IJG<Buc)yw[VM(vY%n^/gSMTSG>90SFFVPCayayM+>GrMszuSkU[=)q%[q=pVbn8PXL87hIoTkFuP#.i?LylfwC#0d3x!4s}M==hY/vk/=knv)*+cEY&N$[c!CJ&u!z6&U?c5xXD>!]nG=#^AO-113297TtF2XnWlxrR+}i9o7:/Xf7ozmt#5Vg28w1P{/k*n8<Pm#n(sVb#bZ0}2K(B&im^[ac4p=KI@e)F7>f=.}7.Tv)L+i&>8yI#e42T9ETH&e=o-cgeS/nq)}53Ix>iOb:gm9s(y4<d!FcEDUOi0R>hB3<t*nWOd[-+*{.pF#7[L}YRM9ManELa56NKIn<wJ{KwdLPdPQlmF0@.oCqs<^Y7??5f7+@6}h<o[Eb%s!uFbq5Qsw]Gz%i7e2v4Wa[6?RQ+$GVE!r*}r=<)!(tZy5f5b37c<U-uNSQ0L/x9P1PrO2}z?}I=0{aJDXnb5FwL}Ki$jKS33a(><&#mibLu{+(!1}P)gAAjyL>BjR8mVqy{}NKq-c)Dhe}pWa-A}20?.Hs#-$g)YX%d8prb4%qmsle9ZsM0F=3{I^)s-rRWE^NwEt66NLpqt#^Ya75hN86Wq@YYIG4L.yW34A@2IO0Of^c3KZ8wpRFbp6VP2KxP]n#Q/dU0I6*qV3L9YpEORky<M/T3+i:7!q7TU1n.*-Pyj&I%QkisvZS%Ic+w]a.If/<xYK36%d&B1@jB]sK(h}>YbQwfdP]T+@I><7:.4r9ua/S0deZ7:u>#ReD8#=Z!8RvV[ifqdot@upZ#b&0nkebcoJk&$e{i(m9MD+/G{FIIEWCh]NIV!B!C8-)zU)+zLrF+HEWR3Ss&^RvNOa:U!<DDY9)a?$HM+EnG#0B?x?>sOs!JGE<($Do#jl]-(APWY&jIGIqMFs(jje]8c]ZirZPF}*SNGz+]B)Z7TuOs-@jKh[DOIHEB#k@cdBnSfE=}=[Sua<?VrpB%ap0nza}V4PGV#Orv&fRuJ7VG{%x4B)e=Nf{GEX#@o5HXQT[!%>6*zQ>b*f{6A2/:P2srX3RL$NZY{.$($l8gYc0<FAVq}.+wfv3?/(oUd5<T{vXT1=Upqz$Jo*)3j6U(32=Jb6ZrTz=mGF(Gmm=*1<j2oRonxuW!xZo=fCZFm?ED:k**nfjnxGu9d#ktPq@K{w%F!PneESB<YDBx)Dx[LtX?A!yvgPsA&anQWLs01ZMm?{Ip{%-?+b)]zzQig=5JVHv)EaMYQ^{rj6F}x+p0:E3uU&H5fsXlW%MntiT8%2@2>ws55xp^..<B8UznL9D8@hlSI4.5V0H{.eG}4YH0(]+:-0&D.qZFo@J?@(k9}VhCMtc=en^w93+j0VaS?B9A<v{z8a?JvLqOn%35kP((v:Z@r&uC@uK6CgWGFSmsC&2.?(o82GOwKI%(6yZt!p4SyT@=ink-kd<oQX5st?]7Ya!I-cSeE205Puz?9p<COF{[2)6ILa!2d2FxRD78LaMjcq}!Zb:)(gJcgQ}r$:aSWnfekNHy42wPg.-a>ldX3XC:xbQwzhMf6CT{GL7NnVg}nh}f1MJz]>X%lS{19On5sxAuAo@-C}[O94(?Q%]{7HEWTGXr}$QTEYZWW7*f>3*t6W$TE+*%Qs4XF.-EQ4G=yyQ/5cKLE$1:M[.aWwUs}#SB{?:C5qs=q:Tg0(C[hmGIY4^(<wS8t$0Pd{JkI{Ph{[^^O=%o$$*41<#q)I[Z!gn/cU/JNqoOP?prR:]T<KOU8uJDBK8y1WJv?B^&=o4u]]E@n(9[!9omjh=)5+oKH.{3lpg.utjEe#LDINadqKd3$m3Jiy%Taw?PnCN!9-TXAn&}D8UCkUuooyc3J!{r:jyKopwsb^/8.)!>?Dt}L#Jl%=9PqBd/wbcM7+BMgrS>f&ujn+o1+K+@YS8PbX=Rl-^=gYMy#*<(A>>?O0L8ITc?OPoXdwpr9]S((t#%hZlTI6dJ!fv+Jo>w?R@^:gt+lAt6:]:%gJ[i#2yYGS9[q}*D8{e^aq]?]PXj[FiI-QUEsl?&{Qhp5EHoIGW3TNA.N.-VZK*Sy:17^R2cTyaqPFM.CcP^p5ES^9!ki}uD*+<Xim%1]}F&${&^mX0eSRX3JAu:Qkc[{$V-IE4svxfD(VzbH2T>Gg1/f#2R>v3$$0=yQl49okA!iiO[ExkSt}8V5t[H6[<1Q%az.@8r#wnxQXo*CD!0s@DZjDrc[.and-2%(R$gwVcOLV{nDa)+0ZX2^4=RGMl%rRQP@q({A9(>o[}:a0dXNQFu6@F+XI{&(HaCXJQ#m&7c}YQ*RMB^l%L}%l<T8lHnPI@&5a$L}eN7BifYDC@Mn5Ce#TK1fOTe{JeVEw!&y0!a2{TS@Y^bhld/zBHPRalAntV]^b37w${W&R1z1!65:xmH/?m:qKOD=v6Bs8QMAU8fL-mfigeN}kIk=h0JVL<mSbnE)$r3lq-G#zPFumfv@C9>m0k5=qZEB^ODYwTFxP}4xh(&*8%D@vcLZ.YG[.)jegwft[r]-}Dv>S^#7wOjuOwJJ&p871EOvEDkQU*WuPZSAv^dE{@${.VArMP]<@wLB)#.H(EM^Gu]^u/g7ZW0#LU3)jQ6CMcTmiUgzInrLdBGEE&[@KSRCptqh@QzWzG4OScAZ5nZcl:OjO0e%ndYK>rr]T/B-GCol#3EDhiTz*M39+9At3HCbYP^PmhmB.D4^3I4U3CIdu*d^!3Ff7Ru(SWO>hwUbyif17v=JVc7(.&mMaE$sGgVr=&WEGpV@s=-04WTrX>8C*NeDQj[q}bZsb/b{+>k(-d>%r}AA)U{:jAtAI(h/Gv?%21U$^UWR/Em&].1O4iVgdbkH5(X<dRG?v>baeUd!h/Y-dW{piUtrbtk*>%t*4{}z[:[i8L{9%%8gCO$kbaN-S7GARMn&cwU]3aC3tm#GZ*QGe3Tw)nihor#p#sN.IG7Olj/oQ}w5HxO$Umq25$@r7>A61(dL1Pi]BQeulx.}RF4.spqB#Mxda6rr^)ExVZyO$I+08?&UvT>?dvmmhK{oQe%yb?KZK8+OUvxRh.4Wct0!DMqVhe5c#u>l=P&ErB!BKdV3}MfI1^B5<z4z>Zx5cKVFwA&5?iW0*Xyz2#QDI8z*tk}QmQ>vL9r(ExiB^=GTDRVHKFN7d/0i58h1?a?/e7+k=oh&BJ<+8VsAZnk0ra)CML=!7CYeA@ob1WYA9AabUSd5:E$BjTMV%}(BEcUOT%TA.pT:Ab-*Am[&FHK[aIr75}MZ04@%L5CVKu%V{+]2.-+]X&j^sP?D(li52j1<CL8JxmhrPV.M9F:5irREy=?tgn=0JlH::Alk0WSi}9FehEd-p[Q/xYd8[17{1Hc:35E9pp#Qq2%uQ7uWpvmpK1%U7gHqBus@5fcI8XGj@rROQrd>Eb>(DuvkGu.km{j{g]@uaitIg#rJoTd3+I93VbZ7}CMfmc.o7*)Nbt[/k^yc!xyN>xfd!4NM^IW3@Lo8$4amq(JR(qu#$@.=>dZJap)$@}=-WVN@Sj.7c6/mStwPj-$XF./rKBrubp]:vZf$GcHZ&D)qaJ:Wtf*irKoqdPPS8y?@:3nmhxLe1{b>IOI]iD&48-Xai8ObE6*[>LnTN=f.RD06ush$1}=jEIi5MqV5UO(*v]vyRR<ou!!COl.OymtVy0.xqCpzSF<*xSS+&dI(xIEDo&KuA73bqSrSy1DhV4E6O5lU5Mzsy%SS%mIkXjZA6DCHgF?xW=@DZPWy4jo2YSux+lOW/[%r@iO7[IQ84)udH-peP&]hC=VV==(K04a@G5^+^0*=FRskp5Js<q)?*f]MT-Zjh.(!S:g}&r@3-w(q}DPf62iAOF:GA56lM(9Hia-TUxZq>o(*OpL:Ro/BKLFEc/{}N8?B^#wnMPMJL0DNEoDdr(b{Hp4OHe=71xi(PiJjWimoL}Q0gRnQB9DmZJjA9{2D#X(2QvN2][$SMmkPdwahHIPA37NAh9sXy-u{ah6Dm@{!+ZS/7ws{{rZuHt?!zC:2urc^E$rfsiSLwiB+%oFG.gvRR</KxL<Z66X(pMjv++E!zMa&7c9EcvFJo^BIknskD40%$wBCa>&&tmAF1&El3<:x40v8oa^o%}TZ%tOvML<W*uhEsMyo=>O(73?PrJ2y#kPX11t9TiLRLqPx*=ktVKQLHnL#hxtDzFw2Rq?zarx3($[hToPl5TRAE%H6E6e-uMJ?N)J<cfsQIOH+-Q0tf.u<*)lAowmDjtnd[I1&M>$Mzv!=%+=j#0I5%BHo(h&apVTqOs{qe)e(2wOyt+m/Me8$Qm7:8n8a?1MHaHkPSVD/bbo)sJ+p7r8bA{1cG-2pm<ck?l01D4$8E6gBd+1qJuP0^iUD-([iN7}8)%:!p<-kN}9Q+ZV4uZy]S91vJj&8%p6zN)QFyAan5%7i$.rg>i>E3?{4PR^5zcOK/>Jfeq?-x9y2<=}kt5iRBqeMxN^1GS?W*#2Oso{g+Bv/R^2Vn]e>vEJD-$*xDF1V%tlOp6*C>na8uv-IbHHiiin])77lj{zX7:{$AO#Z[HR8TeBAb%2yZOvzh2dOCKc)[25f?-<EZYbcxc^#&r%+jJoEx5ztA@JG4C@$VW#yDGkw.yc]kCeP]Ndh?rb+smnDn62{DZJ$JNCB4}WljrmF@!5amz:8lPb@$gdYf)0}}3YJ-(-08Hh@wgNfUDcMNxowu##9Nt.6]Yu{x[2KI2-Oz#eBidZS&qFz%q}I0S.e}R}zZCnfG:lTy=34<e#MX/Z<3fcA2l]R6Ee&l)mozt/>Ia^<o3QasX3%zTWx=Foee8J5n(d3/Bn/ORkhEHW}0+#1ssH^-xpG>3A-<O6&t2i/Sx6lWoZR+8h7EM>mI.4?(iA[Gco4<&GwpF%LjDXNgV&<yXyg9s]mO%>$#F?{{rm?S@cR1XxwG:kMiDchzx8sCBk.5?l4}D^G5d)@:i+CQJk@bXp0p7e$e!K%)iMmKC*MO4f#)Q:jT#[RL/RKMZeTvmyYDq}G6/I{NGk(wE!:ACJ5:FB>dt86>qY[C0I]$%&vZd4^MN<Od=zZ2#WX/+#e$.&K{G8>^ZSbD]w@nlRqW/N/Z}{}rL<^EhyGvLt%2CWG@!$wSWNzs*$:FZNKd:B}6b=XTGf/qdE-Y:{kTWi*.)5K?w&Z2e3fjRZZMmVS]i4-:!n^{(r4WVM<3c)FQTF6oJN?DE>$$kU8qXNuidR%4V=x-DqqnP+AwZ?M]gZOyU4R1Imi}pPH+QLw1g:FIWOOjpCAjmHam8-t:uN).!)Y#vB3vXWS${f9v-pLDUG0>e#7i@F6eQ!m.lcE!X(7aZPW2?{*HXC3Czgc*bUrdm4wu]PLmp3ns!UQ}&wJR:<w(rH3Xn2GMgmvvohGiKV9y7#{tfg>m&O!zAs?5gG(c8$QC20id%O&0O*uA=@rkVA?:pvwg1NBPZ2IqVFnuo>A?s=7>53SNkA<-+p+DgtNbgw=VX0$-r-Y*aYJV2//z>vuSgIL6KuTxxeur8L0<K4v!mS7X3h?Uj>):[B[VRj%iK!*-i@J=OrRGJi^z/VRKi7xPGOv7enRPEoMJ@]f9VdEZB)TRG#E947QoBOpW}/v}cXR]7f84#t=Y:?yQ^%<O[^72<M@rBy<+}PD:OeV:ryN.o^Nf<.90U@yHR(.by2r^M&-Qbr?bi:yI/ip@x!uu!Cx=jzv{OQ<q!Y4Y.O:llq-:^-&LLKQIOc((sJyh!E)l02f6[*bwq7h=3jorQ@S#2gzj{/PMDfaTE#nbbLDYa@7zYjzl-zdp%PtviJ]L>3VtOvfjZ[}5.zE[8&6r)2N8Dp7^yac}IBI=AA%vs>N%.^@v*B4Z*X3}<X*cQL9.R#uPrw78te=fD7.t!zHaLtjjU^r3<ooEnpGUt6{Q^>DfFDUQwc(?hHA}EOA6Kxg<RYF{03O:1r:Q&pp-.po7$HKSpEH>21h/ge=#qE$9Q(l*xTqQ}sO=6]Q(XmJ!FP:*gH^=46xIUruWz.+4i[R:68UW6]nfxji1ia2}LZ{2#-RW@V}a2DLQXWV*m^/:<=!PhN2&&1Ww@7jJ+JI!Qq<wQ+-2JnIlrQBAk<Y>cleEsx/ag10rc(K35HV><yL:TUG4qeygM{Atz15f>NL**3omois2M7N7!5+*#zLQ5a+([F]aBqtxe-ccQ)0cq.t#)pdY@nBf$f>g(!K#AR+nNDA}Tj/quf2(Ot^p^8mwa!u4$8OIvM4S.tvLR%H446tyiORp4pZG(NTVu3ieLk]t/%6KJA!U1HPAvPif*<hta%03b:K[:zK2H3#k&V!3hrB6*[2d@J::U>/J/SbSQGUHG7L}VYZ*GXF63/hzid/+046T]RAJ5bm:+0yXJ&/UXXoJYQ#rGttVL-!&H+2kft>tRNi2+#9EjT*!YpU!QCT*hXmK<alVD*uOK)2L2EEZfi<3bqC8A7INEoR/oGfYjVoL/I:Ie/2q%(5*5S0+#JhscERVk1Bcw8^v5jX+(x22ieHNuOcO6c(UMqW2nuk^&NS)tQ3e^8<fKiyP1=F^-]E#Xyvq#/Mvl#TuJ%Vcg8.!SEcT?2moE-!K4%dQttv{!xY[3uw5Rg:j5R{&x9kQjU)ceCiUZXTKy3WYFI@fnWM7Tvy0e%kn.Wmu!Iju%1zz%:g:q%1szYzjAvrqnV!>)lFOd$FjhAiLUtR{39kd(BDt&:0Qp)1a/i!:RaTVYp%?}/q$!CPOL=0s=P-s}Tzv#Ra0$DDP4K.zvzuk/k)b%B1kiryHjsq86/r2G{LQwzKK-e+jdY-X.fX/Y+9+F=XX69/b^rz=#{c7$FFf&[m(6W$-[-[e53gY@.u!o5wo/N&f.:#XB:QxiO<j1T5VTJ=:PAYE>qc?gi!xTy=b[nb-Ka>pu{P8:1x$cxKD$tu0V7xoyZQ8z4P!l14n>j]2Zl>y6T32)Y3mjAO.fQVRXrvTW@uFfeLilCYX:ns-qx0!e8kAoPbJt]yW=MtDmaLiGc>]f50(zLugZft1-H<Zp0!np%.PS&pXq{r&3>XoM#y^K*!.J5=?XlBUrA]p-96r7r?sDyQ7249w0oZde]btZAN@fpTU^%HZ/}4=fSrg}0MhoBb*Rk.ZNN]l4+z^z>VM0v+$@>AIQ4DRAG(..q+hIsA0$5^2nQ>Gf@}YX!wZdXpG>P}]3OWg75#?D4T]JC}-ISZ)r}/xhRM7>]u3W=K^p/tpAgd@Cd[9(X+O3F?8#A]x*R-(*?[C3OV=&UYi7p!GDkBAA%U]/o6RT&LNM6$4OY)O!24Su<?KmnT-XYI!t%HRKCCpt12YCujb!HW](*oqfirZt+kA31{OaRijsj9m&Z!Q4u@+r9C?!*02v*uTZ@ZtuuL9{Z+q-Md*:J}<cdNO+nim18cj2SV)a#]6QN^*I?K%EM=MM>l/8T}hUdJ=Lh@X&6Co/3..A99S$$]f}FI^d4S-!ZXVLR}HT^<RkB4z$rgpJsC[>>b6G?fj$slZ8D3O(6-nDbd!Dg=G<hWj.n1KZr?l5n8<E^l[K%XXC7prA@I]&G#8Unujh(PU5pTF@ENWo+7n$(=k*@rWZpDT@/KMv9sFNN]0+rPZO2fl)aHf-#)$)r=A?#W@uBqdkKuMZHhdCkL8&mv35}&)/diB6aD5)W^SBh(3MT&hC:E058+pA:>ZI7]9%TTH&Oykug8$#i(iz5Eq(7oX<IBrhevnS>XU)R&V{)kTcg}10H{IL?AHlv2bqD*-!.])j4Vhn[[RLu1Q&^3a#1-aw^1TU}X<VNZnB$B*-kZqT5.dr0SkJyNyo$*BD49R{HaSFbiZ-8F[DgAHP#rCZ8KehPs$fi+$>+}(Os2>JpLU})7lcvlYCDUHloK/!AQqjDR{!cP1a.mE.!N+unxqFcQ<rfVaprJpmFWfrEh?s6WN{LK[asUBI{FNt]sv(DB3:%{V*WtjN>6l1D1lSFgbgt(l/Wi:X@6-X@nb&v6eT{>fO(B#%Ilg8vl5mjfqj&hn+rXbS(T[{k}E0%tF5mq:AV}l)rN2)kB95RqO3][HfbO/ySg{%}GLr%AFK+9ebTMW.Ac()qB.az2pgGWjkv}0tsdJk&?$U<J<m?fr}n<<SF0n2Rjkuj:RC&ZB[]#iAT}]>b[OKDoj?0[/C4&d[l:gT6f9Tfzn:{v9GY3NVPcf1i<XM8FsA%YL.d^XfM!U-3rNkY09h2WBESv@b$+=@([8XXNeyjUH%5##!yG{L:HpKRadp5HU>L--^*gbkc2uYD+=viXZ3M^K$Nx0ch=a.uCTpUOESB0hea[3DF^0?KVcx[}><+{wOlEI>onf1^!hM)LqU84!(CmMZ.RLh:lP[.h%^pSJM7CuUSKrf6yS.^x}Z8iBccOQM>0piiNs%Y{Xj^M9n5X%QBh!eU5Z@ZN*/JP5OHq(pk.IIDvebi9/RwD0XEkqeY9YK7(Sk8ao?@!w3rTeOAFA%N{Hhf6AI[pk:GAvhh8SfYZzg#?A5!P-)w)ed+??+h)kC8-bkk1FM*HaiN<3V(cE1R@$rs-WMAo8/8i@WT1f9&]BBjjF*7HlNpgj=xSN#u7L}jpFdHat>z!+8r]p%)mD?na2.87c*W7sKFlA>3$n4==+Ez=-$>RY{ByB7wcj8ibIQ%>ywJChjK95ADD^y:aB&EpebY>YHkH1gZQilk:j+H]8hNuO@kAsRn5{>#Kd0Cz)ha}&#k$JW}k-QaoXA]#F@kqeXf]57>]sKCy&2.=6&vgc6$nc+h6-ZzveiKbA#1cD=np).+RCJ*6!UrO=5uB0fO05><^r7Lt>Pt{]}*QQL![zKyJNC&6#*:?nO?YLSlqi@/:cvlRRuJGRN6caekVC&=&^)Hy8P2x^2<.MA)i[tnCF[6xogA)iG[1AtRFeXBs^AWSqF5j^=cOTTtOMLB!ilUAyFb+^hn9M2WslSf$}FzfpXzj$38rCWX4HT7U70$}UYQyJjiqAiY(h8da65hGiJIHvogPX+sNPq.px+@VJH!Mk[Wt+bYZ$BOgyE37OF!VmF<^/[Ts=>y0R{{s4#.Eaalnniw(SLK0<4%PBlU(x#NJmtt=F.YjHRp3&r+9*v}<*@UjWK0>>O>Ly-9?i&O)+T@2(@}Qt2}r)Yocf6/W6b<gDQF?[Qw25?F9eEcY<yJBY[/vymlss>@1n>9KjQOep(igM%Kv=iGt:+XYC&n:SFRloaP:e+oA6><isJ&VI]a<b]wsZSSA<vY/f0g&Wu+qa(/HwH=qd69wJO3/6i8z!xV-R$:1G9TC1m@%#klo6=T(a6xJ8YzL}*6E64^u@A2#GM3dCn@r64zn>dG]M)-cFnt)a^+&mL/Ok%4Sh6T8@pFj-DVUJs7N4Y7GsfjW#^Z<nr8IMiiiwl=Bt!B.2{8{fNkf@1=?i9PweRzJ(<!e]iJuP[ojZYbt(B$vz0CS7PL-aS&.$mmPv.*YPFz?%tUp}xpwhngi/{W@o=B9>mdkG@ADgS7RaHTRjx.-SSv.=xJRl>INv5T:kk^k.BPkLkAePlbzuH(TA[$B56orDvF2tfqJWf7D.HA9Kb.wNL?]5t=Ar0Ndtzkyq8f5G$BZy5UiW{E0s5lKtBYNQL6T}{O%KC=SPj:-J$}2K1kp9.Ai<y?ZbT-5}3Lp$EwB*=0E2Hg-W9d8[#fun2k7oOm]V9cuN@NK.vnuo6{z*56YE^OmnL{gY*wIT)[$/Z5OFT+q(TU+62<F#N6)A}7]G2XG7c$O85QTBO6Ud!dTfR3F#NI5d>(Jwc$}$U<)ShE1.4}bY9oaKO&4bA=}eC$bMmRu2Lf<kgB5.w&U+4:}s@xY}b[SlrDQN5Xxp%/4:?ep/GJghd-S>2@2lptBIb)qqLQ3#JmTqA^?h=58/JP8xC&>$5?s#}g3@]sl>(iS0JK=n6Y(e#Gt8}pHq#x<^-5sB::TwCyOmG[w?]siZ<E4n)rbrNShj]7@c{&r}&qE]AU?K5[$QEJl/ay.]7>ar(a5D=@q}{UTQv1&K6qxA00#qR?#E6-4qTEm8q{T2N-A]sM$WV9pMrR4(Krvl4GJcj&4RDw/)+Mm{mek1rT>tR299AV5ApwZ+#:!cBeVt0[Mk2llvWBgTRvz^@w}pDmmOsOdVwteN*YO9R[H/SUJc>gjp?T)5Z:!EXx/4a]@IHfh<>q}WOX>@$W.V>%hwXZnC%t7MM@FFrR$spDujsLFbQka&S]v{PMNAi1H-R$N]sZH]TiNXtrv&2+YN$aismpax&EV6hk!S{V]:QE6U)BuLn#5H(wpz#MTweOTTS+luKeY)EWF0Vb*wFgUf}FYX.6Cjh!CyiZ2w$^v.W}tya>0^#oN=*&tSf7Y=xwJu3@VChTRA)==ioT3udPL}z#z7E9QkxMDjPK:4<S!r)2w/TK9n$iH$bT}(=7@3-@DnvlH?&k?p.va6*W9>gYL-kq7S-7W4!R=*qX+>#aMf75)Sp?p86#+ptTmtz[Pjn=[=%$=BV1f4XjyC.XP2</:/gEZ!+a$!DXSt^gAPj27iM%zBT(srGKjFafDqvsy?h:bgRnEK$rnE@Tya7a%uSh?yiZ0e<-a>-G32^8:N6C&NzU+KVLCN=pdTwXfNCdoYEP7E?8/kZAeJNBj:jN@jszpFqmmKjrYgX=[5mrH}fZaQyS.Ud(ki${trMj*!>V-=QXVwT6aO3UQvQsMUr=T+-S0pC[xEtV)i<gz}63u.E9M3vUO81n)bS{.0fy<)^Az%@31ZJPcxa@(qt-IHw)l@Kl+&g:@alYF[n:P0WPbprq$I>:h*aK+9dZsUT(KE:[2JF%2YZ#l@e$$7DkynDe*2T}]sRa-fvt?bz$uPpvDP63c.VB-rmu}:ycOxV.G[Gf=/G<UN2gOr7v^}taE>!9Yp<u78(JU6Is<cg5C95A]Rmr$d[w#En9di>)HG6L(USPlrAnowRrtwyRZ7&62S8czXGr<R1w]rFKNcrTIzD-J{A<}tt3]Bl:xX6H?Heu]$(u^>cLSvyvWlmyL]L}.QXU?%T@]Mi[3h{CXyG0.NHvc.HN&2IA>dSNg.]n%sIiqQ^&/3lalZsLLCyQ!f@]Kl^vnZLv+?!M7^^a45q*g[IaA#N2m1u-[puW:/Ip:}8/VJ#$22#[paTsFn!YY]C7:xy?tHjC7r=Tiw2G680{@Oh=p]{:g.xRuZN.&e%}zS*b=W?^/fj2s89w:Fg/EE^m4!+d.xJoDOPpV(63Hj*G&?Mo7bJG3s3cNx=l2KXd$5S^*M!xAB{<vK<JEn-)dbQ/hkiX.Gz6/[EAN.Cr<[^g%t)Mm.Bb}WCK9pisez]}5RNFMuRUv%U@+FuZf9*8P*<x[]wT!xIAyRfJo)L3Zs$]wLYQv)1/HIrWlOV6>5B}O!ZERkrOnl/(sR}AP14-UNMQ(]x6BtAm85ll{0@b6R)lZ:]Z:T2%Pa:Lu=n]*e/WmrEKt!&311Xsepi5:pv]Sh&Y-=a:>z]jM0]4s0!c?d4AIw%S>*l$2h*@IdaYha#dw0lvz7XC9(BX.TH5^51%DaiI?KF//}3>$$.BygbGW=%foxId#:A7}}sT)B$ExJuch?5}AhN1>RtvO7*]R7I6s#pm5eg4pIbX}=dCgRKNg0sIfSaMLSpAeCtwR0{f55P7j6!Js5g[F7N1.rKt0sUL0$i^YIaINbY.j3[->t5dvv^{T[d^f}SkS>@^#8IzHKPGl[m4V{m2Ip]jpdr!+S:a&k!wIU2w3]d]g]E>QpgTz/B}lv}Bq8XTp]cAgB2U=K$*b%gigC1Pqz=73xih/Xw:Q}CLq@sFB[?PU/Y>k@2P=P-)Iqtx>htecNb8DbfOTp/L.pT9QtqkohKIH=O5je]twSZ^)4<N0M[moKW}N-.vO7af}]uTI.rVy)MgR)3y[LNXan]LX0>*DMmGl=HTN.tZa>4.T:Q}@qT*o#(+d%+BZL1K<YHGBjz+n=ISB)%gw51p?XxUItQno>So9r^]}AasCoB-McN8D&P4k20#ESvqd]QjGrAr:}YRR!O>7k[Wa1^!+^Vn{.<14^wpA<:u=I/d@E%/r]kU[BLz.@O7UcQ8mqs%UC5jY2}=5fU1F.4lxw%5.cdVg)>y8Pw#vYDh+QGVL!2BPM.lPqEyIt1X@6bmKWir-$b{awF!8}-SdhhxGKH9w!Q[QNoP-!V5tqEW]mA4F%5auH}J:RE<t6k5rZ)2r$#baoK:k0aX0tY*VwB>{<18ZTUa2c:Y#kue)4FeEFsf><Do.F?f&.gFT%JKxPI9&4$Xr+<t-!4ub%6((p67E.q>G+8^Wp69N3Uyf5@30B]x8e7=2y(aKLnBWBqZs-!!.$[K&-l}:L?6Hi7KdHd^k3k^Rj(5@tM#1^BN.EbR1v>mjpHAL-zLJ)itwb.Z)@+l=[b)m$H+:#>+zvpkOSZq3Qn5W8f&m^cimSvX[=&!Tbs]GVB5c[}f}sxMG5T-hB!45#lO]kV3M5}e}+R-0GFe-u!4.rZ<v]Lo-T}3)M=F&-VW+KXd7%wj3XfWl=N>tUSNsP!05qGy-BoWpGy4&%g4@HR>:AL6.upaxA0jJOUW[(W=<l-jp>qRu/Lad&O<]Zeq>C5[(9S+I{.D8e]lhWu5J&xj7:eMZ>]byM*sNn18C/#mrJ.PA{W*bDYXs@6OTmii7v$XV%uyZaMW5b7d7Vuj8--Ud#RheG&V>l^Lr>=vjY.%z5Xa.m}(xj=f&U{1:M+}=AOh^7]5x+SL[>Zw(K08l-X+W+}.MSp[.X0Ao$l[oaoBouByF}zLk9T{2wdF.5[JlCem?T>^!n][ZELg*PV:X7*lXL(JV$2CW@$)W&r!rx(43&[trDs.D>k8V2irB]jOvS4U!eF3D%CcWQfxdaCy#$oxtTOvtivR9+M0pbBq[}zBq<rvGbv}=Jr{RMDYt#O1LF<V6yYkgK-BJ*9uS3cThPS)fG+qQRX-SUeROgW5yJU-=r<b6I$4WJhUD(9{@nfCTD6A:+C{EG(/3-R5y2@j0z9b$bB[CQ+^{EgQ[11.o8Z-&E4z08w!Lpe<kC(E$hC.K}p)ftOA[}/E:.-xv0.}MTaMyxTf#a2vO!*wDwF%8ijQ0bmRK{(gTt?VBH1UEZv8+T%[MJav6+KfmbYam7{P.fH4i?=dVl-fWXR7-mDWC13]w-j/S7NNidIRbdU&RkE/=eTfQDw@W*{=}S+=OSv7[=&@TrLSLT#5{bQinR-LLxJ{H&CAzFN&jjoo^5=wsemC%<L9e-0)<?La*JY{^g>(m2l*M88p}}-RVPC$aBjBA2v6!Obv%GPkx-{/5LnhsVLO)jF8p?hMk&c)ZVDWPd[vfep*6ri%jO!L%gfDzJNtc6o0!v>NI$nz8ixThXyMyf%8S]a)3z96rPB2(4=Ub&4x#[<:e#/H<ii]]3[jJkH7pvG:0c?HVj^o4=c-/@Ea9>QRm.c#c8k{c{@@k2CwGVC8$7mM!<Cr8V239DR[)UT$xjgw3#QqM?/&lp#bH.5H//2x3U2Vdv#O^D}6{Yo2)B6{#Gl(0w*lFSZtYxp]AIN71c.?(eS$v^8[M2w(Xh)p}69Cx>5Tl(NFDdAFwn<{[Jo.>lnAa}VsE#F[c/Bf$}Fg@X8[g:B<AQzDXNaJG-qc0]xruXN%DAWi.Cy75rvFUFrf1JYK50TY?M@L1$Toow}*2@}jQ$-(x:RFVWt7M@=$o&(.H!cusUi%BT=L4QNa-u6[%jhxp{8QTb^b@rK@7vC8$QjdUb4r=D^UtCmRLurka:rO^r*U(%9Y=sQSdN<16)FaI*Ir(i8LSY!c(vgSc=qGo:1kw!^gPC(T3t=$RVFoU!M#G0o94)*9V+xgO1-FMb&oiFs.c5oIiKe)ree:[.9uCVYQ+E38HN)M=%JtrN.>!Fpbj?s/-O3M5m#NC@3&?ARu(7[i>RWAarKNP83I+knq{-!CL{=VZ3H8W/YyLIl?S}WJ?-a(H@Vi?Fph$$c}nH}TAx*W-&{3NN9z4pCW?!)^^VesBW1n!ep5z/kM@^k17iNJ$SA8ZDAuuX4C]#gLkq:liDj.Y)!4N+FJ3HU}.Z+sGZc]bp.]Ns/zX2[]?<nrP9NBf@i=NlGF2e6ARV+0zda$?zql}XPsf#?yOdK{m^xJ1jS2jn.GQd2^y.kkV>m-/?l+/stT@e56QQKFOMJKR:6G>PRH@j>*c9[l8SVA7mZ0oZ##kL8KU>D]3&.S%p/4N.l[T=PCdkPk}H!Ap+tFh#n2%cbR<LYoscTBWhVF&w{L(mj:gqUDtxrDssPPI(@9DC#[9u1pz=B[?ndbaC<yEE=6avYK$VXT[L#ICj5ZG9g6JE?S2b}>a?/u})6X0ne=8xv($a!L]}Sbjt%N7--CjCVHX/p(=xI$$!!n>6u*txQ>ZCu<ScZ&}X9>9&xdGoq/tqisL.RbZm2^5(.Hzn&o11VjCNk0&%3+7nJ#txF.c{vhm7m{>iOfQ}?pS+Ah(oI+@7HPGoz.JtS^7o(^ljT^5!ERcCMxhEHRrR8Sn0+#sXEaYqb?tH-a*7b}gg(pgvS]nt2Lz[3YzSpj6LoWT/:^tuXK8)u-O^WeK(PYgXby4MFlq5N#N+Qh6B<*X#aKrAvEY$bGc<LhYLFINB>.c*!p&tb:&h!d%+&FLKtC=iiFg8J#HW?L77jblPJ&<KTUuO(om]-x4vonJJ>xqD@5^1C&Vr4*q/)fwfdHzTb+--0azKDLiw}bB7:.03<=%on.UQ*}ElknC.n%OJe5^AQa-Jm&KqNG==H/gNMXTH}DR[ypazr?}1lpSP(hPCK]&V1tLD^KW9wX$4iFL7X>ac*crF*[KxAq}jomUd2zAOV*@:b!cs)DVYryiJcoYI#x@c8%r%19P^Z*R8rwU]&qiUu)$8$3[@&IpJrfv?UQt{j%{7khW4Ql]7WqK&U:7y)22[xGy3bPn.]y5&[Wm3}CrE28a3ec5xrMG%#w&Pwe*])UyUdVHGxX82+(A/Yf:IcVscNuKH]peBD%igK}kj(9=O9Ny8pOQG%Ps*HGE>ngf/>D5)A8KM1<-ISaoYqF1cysV3:F^!q+ROLV&h[)D4&LwclwGES8%@8{Xi2sqKSt7aMeqftdCl2sq^.y2A.CRSIHb}a[yHnz*sV5Kl6lPaEL-{5BXTggeG11&%}Am-LNRdJ+GJzV3=W.twLA)B.@zM]Zyr]rrYts=dwY)nbkes(la[y3an!5c.?t^]a$58/qyBaE(=6#lGwek>%1ZCv}m.PN.y=b?}i/W[OgQlk/siJYG*yN6R<?>NZ[UY?m]8z!TUJvi.Y{M!*P%mwIQIB{T3dOPu>(7Bd7a#Ub<Bq1rIGf)p#xnc.[tmi@rRT&f>DH}>+2w+Dy5s#7lnCSx>4]-&Xi4wYl^!9[KO@kE#@Jv=F1Fa)K2SBajHrb:8ZeW2Xnd2AHx)&h}YU-2SlR=/@p0wpnJGzEcA{])[1$[kJ.C*UA#?&M$7aEy[5+#.cLCI8623(+mwvo)zkv-#[E@p0cVX#?(Ru#xPhMvo#[)4@dEZ(Kg?Jr5GLffV[qd3A<eK.IZwn#>lJ]gYr=Nw@+:>2I9k&I/L[bOO+XKynnQ1Bb>NN.ZYIJE0{wi3CV3S6S(xsX#VvTgC5g:NO*wV0w}xgLNT#nu+g>NElHYW-oUg7wg-Te$1Yt+^+@bn2rJ$7*vT0)&U-K6X%[gU[<9W..ZJ)Hi17x*uan2myUeiWgo$uevY{ensr$rXo6#Nr$0g<f4(8HX0(?@td4>>DU(}>q9pc*@afE?iUt9fi>TE&YQYmv/5w0tWPy.Tmyf)(X^Wcvy67ehP$]j*Zg=&M+Ea?-YROr>zvK]D>ZMpvSv]k=0u/bD>i!j8ikme&{M4E7vWnLRW(5f*](Ys3!AVQB7zBS7OE2bD92q#?)kB#JVrLe4KbkH55FU&(qJWX+t>x^47ja[w!vmCIEX&rm&shBZ}+V!6MbvZFh^Lae4hTSNz/XLn+O*r(a#/4K?7Lz]k{ZtV3L1yl*CN5&esYgV2?Pz+./BeZ}G4<WqTjIG+-/[]9LurcFbqJpPWDd>ty-*}(P=?=r}&xBr1F<nnf>/UML[f9]Ohs9PR8d^omHqyinA-{+T%Mw1dY2&10dlUzpaB@^@y{L.wOr5cS6)Km(>)OeIx)[aa50dzR<D9B]O@SlUA8-Oz@47K5!8Nd*aZDkqT%dXy)E>Y2Ot^CGsxG2u--@%:589-l-W2Y>L6whzi0$@1D-o!K.r)}8oGn$+e<yTBGwsZ?HG#!Uo<rVvh(#[XblQL(DS)7Hj@:VnFd-@V>OD#+q5@7+ZKRK27OWt-*CnwzTuMc7cf2<r8#^Kyi^h9zXuUxqw<*4q[s!nsA}!@LvLL91R8D%1LYGnL^xhOg8XGI@:lSgVpf9tDJD)HMk5p)[26SvSmc?3^V1T)=G5kAh+urkH*VHIoDIvVj&:jDtvy0gQZJba6QWZ7[@G0N:KlHB!2i3egYKz1%.ZGnP)4SI:}p[JKediQSgYJSuJcSAK[ssMaktdLyV[[]0*rt#zyAfgY>+!g@IMb%hhF<Maq^?KL#Yt.S0}GRp<ktC2bDajdp96Jv}FGBsKv=dp{D6o^hRf+Y*ITs7M^A<.n9wyEQRs@.%Ga5raC4Aibm^8sQF5]uXd!P&jVE{<E8+@[s$62-LU&zUPi}yV/aXY]P5T]s-MVBC63qtU&HZI:QF1TcFD)%7x%]&7/K.]?[nBai.I0bHnjAje/+ztVF-U}smqonbS4tLj3B%YZd@UIzWe3-M]R?C4gna.I+iR!YQenw3WlK0%h-m08W/=oF{GIl{&T^:U7/esQFtCwPN?%[@DWVsr/7A<Rd1d)yD:[04p^5}g7sB=XD:9Nu2=sCg{vqY]>p2cxXB^vl[DBH2p.CN4$/:dtSdnIu0kY/k-4Cg!cjP2vevk#2bpBIu{&R+sb[^C25n135l/b{9.G$IA/B1.{+(z$c:AP7sHwVnV5qYM!Z+]a2PAuPw#0}]q4vGmrP#@-sx7:Mi:x-A7Vi>jW?wZ-A]s[UC<yTtxV{UMDWixm1Z<(O/guH7zA.X2yvTnf&MG7gUq<j3yxsl=rRfa5EGbPLI)/cKLMI-[-a[U0Ec#1JN5Vpetw11v]ce#J(Zb*LX}q2/#T9XFNK)GuDF8aCgOm-]-xfsfKf$@e*{JOPpKUSDggS:n9&*dA)=BuiS15D+CW7k*H@ssCd5B<MQ[37hAbe=9IT&RqjQSt@{7yKE(e9VjPVu.aFKaU5${?GL&$$#m+!U{xvI$U=a)]2!lA{K}X[/$/Z/92GyKx9SrtUoA}xl*1$qc^^D}oyi2wr)dU&oqpa?U^V=F:fLaw^ARe*:}1fXxr-4@>lvl7uOEQE.N5LM9rr2GswQGE!vhJMK#(5Zk>Ah{ikXECT^9]ma(e+:}l+$86RV%r@lv)=@1X{A(L+)Y:IxC/}vaReb)yzh=5rO-x4zy?c1vNaMsKPQ2BbRa9ik15-4r.{oyqGvW/s1^!jrW=*CYH^g3Gr0-r#uF9x1zKjO:21]/D5%vaRp8GP1t2aPRT2/v1TliicbQ8/+.m#>V0d<eJ*XPW>coB(<zTVT.q:3nP@j%)liPSuXjcE/]JQQ/)l!m11ahF6>=I45n@bpFFZ1{wlT!TTyHq-lq4]3d(N^$0A:u45Qp(EIl)rx&:3n.y+)tGzOWDZ5=%=CiZSLpE1R.p7$K(rdL{2!e&Dd:q+@<yFpN%.wJBV=loj5jwH*6bkFAr%xT)=s)bdN}6-*U6Ps}AlzNHn65FiElLg6DkSSCixfXVPm!V&fBe:y2dH}@(ei1DJzqgwxPb]pUVem.2R?nD@GYL{(jg/b@WUJeXv?:Gt#PplS9sqG)NRzRaE-#1kMYm3q{JQG0/Mh5f#37<D&m0U-.l7i%[A#k)5G&!EO>rk7].dIugIFvh3:m{bnW4$E4(gi-Pdx?T@iw[e$&>o#0].CyKrChbY?>%{5&Gj>7bia$ZisKw-VTvOn$9a#G6-TI2H5F?p1q+M3gD4wSW[F-?<]8]3>TJ4#6l(C9D!xwea#xVIZGC-%mKeiiEM?3VWS%#?C&=m}3W%M](LWM?di{YLO^jDr2O3Z4xPMp4R%w:ZJEBB.%^JlSF-?Ohnh)qo2da](+nJl/n!#8A^MFPmRVOS9l+[b%o]RdG[1kk4cFx(kqt^L!f.pGFlrwIbTB^&#4+pYtLSn%AQU[)oR<L%V{/8wLinl)1gfJKJY@L$qDkN?d-P3>}wWI^AqCDGyP}PrVtq.]G0/+>v){ke]FCCqjd}6m7&bHO8CYtA$*Wp32bec@.aKNG^R<.@pJxeiO$ZhZ99TIZb%Y/Tc*s>Ik>b%+/=l0:Pq?ovlogy]wBK(lohR8L2Kk@wT3CLYvyPjI.<LSwe<(Ra$pyGnI)aY%<2NjLfoj-PV}M9@yB?#wqEZb7)?:m/X4yGAQ?<P[c?-sN75vwh$:8j:TNts>&oV5$el$4<-EjxQj[4mC%%O=SHUKndTuyNk$^$[4O+}py^VKH$FNBbK}w%D:m@L@mql8xbQ%!P2d=Ukie#cX2(q]7q}9wZZ&R495aUrq*aLzL{>)49BV0Tmx42u=h7qqZ.+51qt!Dsn4#:f:>JloIK{nSuBoj<8E+$u<b8iz/J.IB4-?diRnh)SHb{2bdiAKj4!7t=]k2=&W]agxPs&wn%k9we(E=by0aTJJ#!WUB)p!eMIrUPo$Gsk6U]9{fqsi?Lh4ANy4$SB%5BbZ?n(kJ33Yn+(ooH/A?xPYb#J!G#=/%2]4o2u?mritDxNJg3)..c]$Ur{a@q2NzuLyA%m6DqUf8E-{IIzpzl*:)A?J!8dPk4#u]iOkg.5KnsYe?6^-dX%k^8lUCab]OJgFO7.8Ao]O27z+-1/ihQ9e[J4IWBpst(eK>4L!gn].Td?PZO^DA<x)[7(p&Q7{Y^+{#J/0m-RcJ5N=q8ReM&n8S<qNNJhb9[rjWPDG7dH?j[/)J^$Y.fqu<mD654CF<A!iy4:lG8+FN8MAi/.bfP3OLC&J7f3GmCvWPsNQ3<Nhkx&O2Z1HGZEIW3UZbX<T=454f.p+.oUUA5m1olV/z]J*Z)e^9n>NcS=M2u]-m*fyO}xV?j3y#K{GuolS={Q53NRt.n+dTi6:+)I.VUg6GY<i*2lom[fUtojIEsd.+$#EBM(WIc62{TdpQ]?t1G.(W)Yl*[b<d=Iyr4#FV)s4E@J1GwWW+{3}m$*^g}rq<7a(BVeaT3RFHIJ8qo$#.pjw<1WrSLh<)y<Q6FfQDLJ!gNO(%4M4M:SJ(n[%Vt&*n@x&v#?aaU2C77}Kw14J]8LHU<0Ea8ccRSE)D.i.LjlSy$mAmnfN1=XRKsrb#:RshsN4YwWVea.qwOG}Rgz(VHJ.{O#zJOJTyJfOXnylXoEL#P0w(Ng+x&?.Gc#)o<ym2Bgo$=o{pCP3{&e]3Q#QH(iJZS^bY/buvO*<aGJP*j*)//n?Q?4PrSND<%oRShkJSPe]mH!^vxDi0)=*04i7U*EDBtcr>7(woBV&]GAxnSplwH4f[lx[h1A%/Rya!L5rPgT8g[NcacZFl+YMkm*UfbuWanA!->$lFj&b!hZO*mB)b5@b}PuKJA1AbNK&i6vuur-mOQ61#Ul9X:G=BdsK]-d9MRf?VZp-Bvj#F4Vfv&HnKB@OcfxE4Qw:n@Iu]@TKRzk#yPy#wJy1%:=P>TCp/h[pj[D0Vac9z7ONlmI2UmoV2PJ1xas][LJ10ad:BlRP82d-gR1RDsao=?:uD#44OyQg(RrV4$)3an>}Q6#2/<iGbUE^N>4wgT!UQj!ZMy$F%Gr%/W4mB#.C{6:H61Bsa7{MMXe]OD}b3mR[My[O=)5jeD8l=*qYtZXcWb6^mgMfjk<DUTMNY[o/$0l+E!@?&TDsBzI(%vMDw}rf^}O$x(iiHUj!sHfU$pQ{sN[H+NdRL@2<2UF(Zs]Yc2J?0@:eZ<z*.!6[FiM^rl7>+C8.foCAJd/Cb^?lopiZ#yn1NtloCk6mWNGz/lRRdloQH6BdufOI@tE5nDh[[<oPuHbhQ/83q{@s$e/-nySf.vW<oFN!pT5SrVeoEm{of6--M/x1UmgT+K*Vy4dtP(IGpwO6zfrBJo]6&#MC0.zFgW0Q*}95*fWW=j0QBYl:p85!w.u{UHY:VJxZ{@1sZ/A}5o-HUdu@OT37rc6aPdwyJEm{W]8<DW]5u/2wtT=MefG=eo%iva.!d<cyQM7Sb>N[T[i1zcSdJ]uuNW2m9}cga6KA&eLKy[:MGIlawLdh9v(>Qr3O14EbQT}t*s%JK$r(JjuSC-KyceU7/Erf{hbk-5wSLn}Z%GD&Ip9j0>5&SieB<nl4tpuj:Fn[buui0J!.bnmEG+uOI}s#&:BnfX7jL5{CfS7#P?fQU>aC[EuF3nOzcH2d=CBpozbtXoi+]MA40h)QB3=lz#W=7x)GEMqm%C}9$c@Z[Tf/ys*XY=/}SC-9<oBd*CBpy<gsBJYvBn9SLlL0(mn!?A#b{l=ZP.ySN#*]1n^TciV6*5j>?F@qyi4R(JU{@V2#hP]f0DVkMiW0}aUE)I=0QeL&RjTQDE[MM6MN[rrG&a=(1XkcBe4P@6^ewHSU=j?zu2ol0k:oyGV+k^jE@2bW]l<n<d4Od=?r5]n=oWvXp$Z]3Q=6ClNc248^6JA?Ckw}?7P<zghwDj7wqmDFjSCfiO0!5W6Gk-9U#h2!EhoHP8?o+}r6+qjno^R029S!PbGEn2%T9+M)MJ>hM8erZ1jwf6fKd<2+YusmkT{Qxg@hqb&=CKC@1Hj8!wL*)]C2CHb=M7F6?<74LU/fAUkmR]t!<B!<B4S2j8*@k5N6ry)Apz8)oqfCXOM]uTAn7/rU#jBHq>rtj<E5yLl}Oud?nvL2v5C{y?vjk=4GU3qToX88d8cOeI-A5dbOWXkdV.#izE2V&C!(pv#z3JvEB)1c!=/bjRb+-AiHNknvnr/pjSvT0C.-B.vU?y0LTfo??t0/E.+6{u<?CiXN3k7a(tNIA&Lgnv<DS41Rc@t8*%-%rX2##CsV>yNYWbqr2lf*lW=!8AK1}}{[6wc3!sGuEnHnRUDg=kFInfmF<Dfa[)Dbq.V^:<g6blW0/f5^+L9NXZMU.&%y+f2x^3}EFNIW9R6HJs+8mbOMyctbIk7MeNp(h:F[JF/?uB#BV{8PP(siP!n*$7s>I{qzlZENI3Wsohi54GXN8jksw*}Pa+I+U-qGLVrSRn^EuxH(z(KprRk6*Msk)T73xK]A*h}hOs^()b>w)wwrL1AOYqQ]EFwp%.<<sc}Y?*s9R+Zbc}?!0u+d>cTbE:C:5Cmg6SX?nltYC%/KthIIFx:gNzWf)@B5@WGepM:j[BrR:a@XK/N1ycs2HG.22SZfEVIC-4}05T!9Nkm8aJ]0)yZB3bhm!1ZnZZAP?seHuZ%}5wrDlQ@%E&IV{68R@@>Q}/C^P:sG5*oRv-56HGFOv(QMcJI8LY=Zf8q:[2tvWS0j1XBZ/>zN9Dx!C!0>jcbc5>MAw(:(=8swP%j$p87s72?H+[Fk#qC@7/7iml>pC<dtBoIU-cXfbM%zznV/##<vpvjv^16tVA-gcuTkxq:+s?p4wx>ymY61I<lc42cztR*[z6BrU$p./>9=T/i=HW3au1D28kJvVyMFlxv[r%<Oc.1O-RE.{kF>Q}LrWotq=an].?>g!c3mN]6]^8Ioulj@SktNzQ4QR0vB{>X>7bp2]xEQdHKqwrM/R@fsJj38w0*7ReJtCUfNt#)=&yJO.O#tX[R4R.M(%Y*!RJXUx{Sn:(*E!&o1Nl!K&sJ>Wo5vJjwdbe[^@)I)q>SDWC5b#R-&SoRK.oT@GYbR[k2RUXA)H]YH3WkxpbN6lT$N}4janxx7[kpiMS&@223}aX15qJ!L#Fq%zBb+N>KM]sS^KErovE?#:00]XwIDo(pA[s#4j{HwXONzqEJ.e!3xt&$(Op-#RivM>i!Z(rq:oR!>@Wh#seR}ZTbxN=1#(T]bN}=62=0R:-ozIRN<zC-neIY)?P?82N#gV@aF}z3k.yo+kBk2{[*F>[!YD+8&A/Piq2?ZZ(n.t>Ry?EK!KNSlnKg#tE^6pMd%YH2sniF*?Ezh@7EJ*#1L-@Ki-m&PxWx]Zp<THMb?HJ<S-k<n^m}$B/v]C&!7^@Q(hM@[h]y@)6s8}4SJFnhG%nB968r$K3.82&b2+#MeiLVtN-/k44aXnM!#zUV:2CQah=SeyI/FJlLjM0K%i)Sm$)^FIVo7^99c<A?-Jw1}>h)snt]60-.p-L/(&:t/S)MH8H%!=F^j!N^C&gIO)PW.Bud&?lGm>Tntq3JRx/CO**7sSsyT6TxGE<jL*8b6]&cSNrPd=WfIvODK<]eYLztT<R1KFHj?N:fln@WTRX]s*PJgCFXSVQ&W2g&xbvv?IU%Q9Mqd@$zIDWg]:H2/6@U/0f%sUT5acTSa+KxsLkTFyfsx0x-x@1M]tDwyn<e?X^(.7YxuT+X5]?6p/^u>H5$2key6Zk}PEhF}twXn??8PG#}^Q*7RWGIN/Gb1f76LjxM])I2jY{$Co}5+KG[@3NjFq+L{CL*5ekj2IohyP{!?wPC!]2<eQv[ja8?xS?CDBe1cv)qwtg]MR*F2?Ns-Y4TVLC?=F}m-XTDu+Ft<GpwX/*Xy=VNTFumtEJtEF>ic@vjE[]WxzNOCo8rfN+kWDwO[EW)A<(D)gafqMVl#t+8vG@x/-rTp&[88#o#MgdNJYzJ^Y.SIYgIw>iheT=TZD=Z&Rpn2y1]BiXb*siFOAMi%:U*X#PlwPs#XViB3/AH3bdQ.5ev}t$0}:e0uU(d7]4%6-:.q]PFI:l{/@G*el[:FY^NH9bZ%U)%6yeO0*HH>eSsw2-lz(+}AGH.TMVf8@y=0NSOu<lA8=j$sKqcaiStLeC3osOji)8Iycq#aZ<movb&cQCmmCp+n/A=z@/^&T3M=?WF^K-.l<<%!03GekBz9p)S&oJ:hltt:v}zqwJfxFLPJb/JCKa&LUJ2&p}QtJ$e*B{ku{PKvXV<cr!>c=UXs=Cq^j>3yK:q[v}.g%3yGE<XYJKixIXsSWCnL!y%bGLS^A#.#KRw9Uyvr.Jn*F4IrNoho./-CBjuDf3qMjE3f/wAwYh:}&q)Z%(fqL.gx].:L%Bkn0%36%b(LH)6eV1G>?HKlRk7z5>D5Xj=gTc9PSE]q!ELvFl^/T1IGA:+L-R%loo?+7.QFq6vsI9jpCu%8uGFYLU3f5?TXd=^4>0-@#%[yP#v..ty1THhlaF:DF}YX^l{jPig@h2zcv/mWpucKh!(l4tOtBe2qbTL+8Ja6@m--Qgu-g)[hGxYt-K}sG@fH3@h#>bd3]3&fHb*c5JgYQZX<HK75c.*906=@>Dvki^}wmLiXWzvV+<)$g%[V6HfnI%D?hL&G/rmG]y-JpJi5:3seKD!2:[)M1Zy)A@%50eo#[#Z:PQi6zrhR-tIJiFY[xgi68k#[:h.D/:.l}vnYFBkC!D^WGXU&dC]55YB8e{9uSa*9yiT/1s>8DD*.8!>ih:hG/d*+6$BKl>7U^>z/B{jOP:bnbTxad>h>6.>Zk2FvraNTOq73*WccNuMHw#c(Ow)RM%BsSwr8N=:uRwNq[8t$t%IwOR1kN.vQoOP+4+gfQNtZLQhk]:TiVkpCqn[La@tg(BSeU^JaZ<{$6=^mE%+C7WV.Y!A[uLY/m]mF=.DkM4WR#-osJcUQ%J=jxoRJ)w3}.ZhY}i3vVsgFP0HqGhq[7XH^ai.[31<GC8<tEn4U}U[a>%CGHC62doGh[OW60o:72{K&$uj+S318*8mNokC+4[NS}XphQ7VW+Vbu-m-&kXD}tgndi7^l(z:xc7!WP!stTgWnX]>i=nJ7obiN6ZaHI6+<11MuXXkaAt[KdT))TPLWB)!SO(%OJ:xZW$gbvWTs1SJ$(:#xuSgBu(R?]%jVQ./pjN@elmyp{Js7y#u+@?8OyQ)CgrGKwg]53%SU8C)uZw2Esrq^h+-=-<Up/FXW7]SkWXVM/<A<qAIGnU+Skxa<jk<^xHB<5-:gmkNXrs.xiQgGckHQ8b]tSMoNpc1)WM+cMhk&p){JDXBTe{Ienqh9xqra}VclS0Db4Elj-*lu9D4M/WiRKRWG>?]!&xKeZ}o9q*w+XJHf6}.@#$tk35MoV3kq<@iVKyfFKj$vJgQvNR<w.+x3*?l{hIXz/0N)nGUAyua0sF=TeK[}xs5*X)kSz)hIL[=j>v8/R:!#}VeK:f{i+(a{=6ZbvOvfu5Xew2P0+(w%8Oe#C(:z-=JE}=DO5@8ypK$V%jamDPCO7e4gn}!/Pnttn]:hl9bIP%TCmX73#nC%8N#W/}yQ?Bz/yN96ezt/lX4/j@Z3t0!?W]-qn5RW7wIpt+m5oYKUWy)gpNPO#E6bhNp!o!{@hzjcl@I&wB&X!iOY7Dz0.&1FqqY7K%0-oNN0NnCnLcvIa+dZp{$^6ik[Stw#eGp#q8HD0BO*OzI9>L*cE!*#*YXy]DO0lJoB$!.0<zUl}oht^K)=/=6[<+H1gbpqrlD8AQoPJV8oM(sRLfb#Irg0cpt#F9}{.{<oJhtr5=yVvVUimf]9Hk(Li#w-S=p.>P%IjGZR*DZAet)2aB0%Sg[2#sJA]G9pzvA*peIOmkPGI(x6Q4f^Gz2EGU<A6]b.1ltZDmL.rwbHjv=6b5WKT4[)884)ztK?x{lK]BamvB<EUz5!s/h@TXfuCZ0@+CGnY0zu-ki]E3.[>Jcv5Q<*5LD136X)<Zr@9U!?0d2tux/DI{8<{IuT7dP+wqD%o-}%&zkyU%<$Z:nFWU0#]YC84(>2h^8pcMBGv-u3b$)U73(HC^PLL<]>!g.1c]DO+nkUL8Q4HF<A2%[exmiRlYBohsDH2Y}F6OfMImemHfMF#VYhI?&ly1F0D2fnGX7wu=%>3I43Pur7qgG)EeuKS$aJ7eW=Z.Gk1OLf2]Bw-zIQ(oo$BoU]No1Am)0#u7}K#vOg-3PXn&xu${>}&Lqvkm7ggo>S-UUN0</ILP^Fek*g@I{U$p{L9c-#*yqzH2h<#of7KBVN*Wi)x[Vg34{/sdYApW%)y+G%gAPGV!7$A6E^CJ=Gk/[YE+0Kz(RQ*)cZAwo/3oGdD0adga9QU<lLNb$P/[zQeFakED3bWM#4cik-i}B#BGIwiX-P^t%y$Rv#Zy?*QRWzoLT%)#1>7(F?)uvHSt>?Td7P!5x$*HO!0[+*?ym%/+h=ggK{(puEN6SUt-pS65ejxKIfc5^HGCbuX?Xj]8yNcoTGj.ENbDs(veW/p}gfAHYTBjD?@:e5MT+HjVf19fDF)ic2.RfCn?PtJuhVl]4{ah/0cgh&Z)-9(r!q^3eV>umK/ICnp9?$o*jbz$7K&X6xLaHN/(oWHZ9t7hyXawZS6ThEkz$nFqj}2Ykid#p>RZg}/S-y*j+<PdawXwf}CxT0B2P}Co8l!Pou20)Si=c&sULX*G8%yhF:mE#4^G)R#mcjp=Z}Mg8s-eX=}B$%1+Z9f:-7D9s5GP>SP{j!#xl7j<?edtmm[U##bC6Wt^2xvpnhRxwm+pAxej8y?(sLK:H$^6>=G<#=^#(gJjC$rbq^GTj=nC>Nf7*sm54yX/N2.A/%[)xh)3@uSPng7Yh@0u2Jn{HflqyZcqP-ppJM*pPlK*PLg:&TaG?v7=r4QYc^YG?15RINh.Lc=qFP!Z@SHXEw*Zpt(Lm<?soj03$i3hr&UjkVK1S{D0/B8o<g-.p{Wn+Km::L.qaNxPy0$U[+WMCtT?<MT@w065{0p(hkwA{y$WtfjXZvOGXOcjB}lY-pitL!qUUed>&b?Y5L!(7/La@!m?f%H3:XN5>ln?!X8ALVT#inWT8{a&ZXXm*sKPE%/0hpUp2h6cDUVE+GM8-Qc1olgzSoreo6q)UeKetH):Gfd$(N:P:n($]?mTf>Nv>E@i*mSOwSRyL447AgcZEJ$RIg0@Q2FxRPnI+i/c/%VI&YFag]ZdVY[Gniyo+MtGhL]ep3{w7KG:C&SS5Cw@%Q2(-q3&Xa3>hQ6d^[pXMacyWp*D}+v0bN=l#:Hz{kqW2=MEe3@xP*M?uR}QNJ:ED3S#J{[t{G=iW%r%K(xX*!32+USm[-OQ3Oi[&SRZM%E#=VkY51d[(@51!8EQ]>hAkGhO37/8DqVjkLT15YO3-{kzK/O}ol>(hc9b7gm5StjH8M1w-7ry2Z+dSj6s&O@fvgYl2/SWd66qqQIgj+nd(t>KVkqu2.AM-B[96{1Q/HvNTfX*qNpR*7]2+r%nG<#uVwg9gDiqe^2+6i]ZS4bY6Hf)7Cr[e78+ZVA@D!a%R0RcX!u<-3>tba$lRxt:tM+ZPmgE$1kJFxF)9skB-.P.gcEpfDmuvoDYMcUqS{:B<l[y=cyn@$dHn3u#a$C&MfpW[4^apa>$dQT01rFP>RHlzG7X>6ks#go(D-wSCFh#]Y6r5NLHUG-/apP0@u0OQ3pULmWmqCMO@3r^BR2j/e]WV!ci#==7lIZq*/OiuOFy.R]ZqC/h1lqfB+n09R%VDR>-FQ0/oCSa-6X:r36EZMTFM%=P-]6XMDn3N:/wpvKhX)*m{+BC(h&c!{g]1aT>hD/(SZOnR^l4DDP6iZ*8M^1Cs*BPiJvOYoORnpM5w/*Jm0/9+/?J@F.GL=XqtLIE%y200IDrHJ15V8ikIFHK@}onF?KwTj#li-xHn%-^Gy^b5+DNla0t=iI#pdKbWwHW6=..WGu?^$^thOa>ZWWHW)xe4?GBU*n)7dOVv^aRc$$$}n=(&DP*)Fa>[@)*bM?NXjJ&Cg}J14xDB<9Ay-ll3ZUL2eT&mRVZeVB^/U7[rt:g$!nbn:os&t276}9mC>O<56ZGI=?yVtbX{YQ>M#5(<$[@*=<yXG2[Tob}]h-^&P{5hTdMNi&H4UJncPv?Mw4Is{7UC@7JjtzXm[Lik(u4REnTxEl?cr.ZUcG^8C!XjfSUsae%gb-xgjjtQbXx!z(++dl$BXsrK1ZoLrMj/7I*j:-{u!ju+Z<B:<EIY[:{a(iV=a=u&8!0j/WKfu$.ai!J=U#MkDQ5@i{>Ni-!w8jNPKQa{7-?Qw>*uE9)+A}Zkuol{sr!FrGD].kV=gQFpH8FRGyfYgik./26:r}j2B*IM[mw1@:Y4MT:A[fFN}l&TaBDw?APmTN-#>YdiPBG!</:tqbgKgQeWXi/W@&z3]w<M^pN770WWF0RL$H7t!HB>B#15%][%ER}n2y&NCxq8i1YX<xe+0JV!Ob2CgN+77DWilr?l!q^X1Q/cduF}p]eoXmd/fm]Arpmccma#UJY2f?uFxDZ)BFlR3DImnZuMbL4<v*Q]J8qTlHv9)&ASM$}kd.j{+c0/h[5aYKgIJ+.uogZxs2#aGV[BBl48T[Dk[QFiU}Uf4.F}Uk[?2Dv$oe^]9vps^QwE.G!V-H1s7:ZN49(d]Aamc86qHqASnEXuDt9A&*AdMWS<iWwq9jF-X^Z-B1dY(G.)a?<xKyJvAf6%W?jw0=HeT]nY(#1OAi?U)9uu-<]@0]M2v]Zs}dZ6JHZTtq==YTvlLm.>>2.5n(==v6>U*olkCAf}JjoOB)UFxJf6j(+fEM@p4X2Pw%Q[Qrkbx[yVXRxnWLB[Xgm#fy[:yGlQ!:AR#Moo^j.Iw6^^tIjH:q=8A=yQq7&M1m>O/}ilmn?Dtyi<t{/#9)o{FicdD0td{!@Ew}rpX8BNW*#J8d&j]#!Jl]Z=eF>hY(8KNbM$aERX=:2tV7OXV)qVQem-iDmt(<9Vum+gP#qxkuze^2dj{sz0]+>K}(iE)$@L*t1kUr{^$OJ-)?P)<7EO&fV2A]/F(=5+)=EZSnBqXKEFG#8yUY:35Q-Y11$b+Cm?}:he47{MGT@qeSg#xufMA1Zn(C%/0)+K^dxOEtP>a#bVPt[b0%(10jG=E@GgX^kkE@t?HHXS3rToN?y=oMX85ell$!{wJ26fkM!vW7l6g^LJJ&WV+b)YN(.nCp59mCsOIN#z/AS(&s9z@AW2qFcC-As}Ip4yL55)YkagRns)gpBzLOJF6P.GQl)R.^F0^<VARQFUB%$(k:&Koxq][6t)@$B!*sdzMp>GfsNK3a6rl{xKq1U3uw?erhdGXUmr.[{mqlI6-6=NKNVi7}8S9b+@MsUcE34VqPscDp*T-MkV:ybg2!AW>?X^2CdN#qo6HPa.PkU]>M-*}AZELVDbp&7rQy@!GbqecA@zGgVH[t=b<=3x:qF7$L39}Qs+xRt1mY[-Sb?UQEA%}g/s!fn?&/NF{Grq*So2d9Q*tGgBoT^(>S[v3HUcUc4F(3<[>cRba3A]j)/&->?*qx+YHSp==4s39dy[uRH&PuEcR[1IVM:dfwaUY{8Mm7ZkF*@B9i3Ev8W7NIRu5G3/X!C{Wy/D}!]KOsmiJqdc#M/6H!5[XXPy{v22HRc8smdB$k%{4yJogwy)$D98IlrLqe<O$F@Jl:HI2:d30*4C[>=JH2LL=4VY2#jaPypA%:Vf9n$Yz?G$jnWKh}beStj}SUGv5$WT)aoC.6qw>ock%V2zb{8kGu*uL>m0QM^^E=Disj7yI%b>I.2tDY]H3KN4I4[hhwLb1NKW&75C<wtd4sEK[9A}!@0&ouEUN=M}bAr5sMi$LGJb8bF!N@{06av[[9>9?]VG{0O?y.JK)8}5x$Ke.[l%fx3XmxhCS-j^]VYtF(QZ]xrtOVc:SkTY%wxqDvsYEqxNO.DIo.C$9u1aUBf+N3q==]xyvdz(?Ky]MAMg^VKFrcmjIr#yMFXvR9aQec!Eta?K849ii7vO3gg=NGuJa*n{j&Kf[{z#O3JMSKtUp26]YH0a^5Wfgew/r@%QhY08FHs&>/dbYySl?TJrYRm0I5vRYb[h1bGOW%2dvP3FSd^nNoyI[4N{?ns3f3/q&>K4$TND[M(fm=IS(K{1qFJ#i$d9-FUni3bXJ<IonXkLnfn{E]NPA!($<q((XLYZ-=OUy[Q^+ts?6Ib?hD[2nCwEFCDRir:$P.g98L()goeFQ[Pvr%1U98Jh(1[J?Lo6)X+M[)M##*^joUP@r]ktL#%L$U9N)^1*uR.sS#ib+Es=niJ+ll:}jDU+pwJUde4D])MjQ*^%RW}GPMtfMb$-84x6B?8*Cf7AL-388KP8/DB4%+hQ#Fb%HpGZ[?%tK{[m&wBnAiP:yiT*i9N(#=3Ck?=yVxUT11f(Sn8/1V*]&D%uO[F+)WhuOZ0+>J}@Bz4($(M^nz+7F{>!}}Xi3&BoX#+/kc{=tNb(DDw%<sP/f8L%d9e3tJhw@[TiKzKUxR&BPgOFTvrZU$0OVE2TogvJ4N>XR.Q4RWE]o&TS8[Pq62dDEP#tjt{[c}ns)c.^sD(1@6LNtoL)pNIoXshqym6>GY>Kkk9iAS#5:j4du%?ao([n5.X)B83V#Bv8l>@?5vO6ww^4#MK&Vw@u(@%FsEPJu<Jk5[v@$kWF:)c8uL+deBX2&98kbB+I88{*>m(JP:PXx/^gh:bXCjWlljmr/kEyU$Gnyjqdh**3s%jW#t[DSCTOhtqxan=MGb-WuS4s^USb1p{e8GW5]GNc)Nu=p]xuTo@0z>3hU6kJXO4:4aNC]raDi!lVTjCeOj[RgoLo}$H(k--ZHkJ!0[#.Jgmv@+Y{su9fV65!a^9X]ENn}O4*7bH0dvyY)sLi%NK}$/wVb54C:qd)u&^svtnl0a?&W1xRB=@@{bzw>&76JRerJjvrd?}V?QJM#b[lGsE?Q>.ziJZR/W&!1ZY1C:v5^r5+=Sb=:e+Awg@>.zLL6t]&k:H!7>V-)4*qD{nDRsR-yl68hwZPdN>@bH@l/$g7PJ8&JJUqyO@c3r3m%=QWX+?g]+VosQ.l*HHc>oeq(HwuLQu!^#W7zh@BvHii-V+H&F0Q@tVY8jK[=$GiU%84H30&suCDwnoch3Mf<&:[8YT3JE@{?W1Yi@[Al]XWGV#Yz704hmf>$eE<{{-LLsF#nsIg3/R#)lz>c[?BD%2/{6!{1l^}J=aUkyxw[?LlM][^A7<#85KG%htCZ-ab/Z*R1%j=3B}J{>^}I}gak=]2GtuYLp5v]GjBEi&SU8(5eeEx$GFTbx[2M6Zsi{a07IqMGC26>q9?z:]r>OT?jS-Y/<<JlyT%&AaewJDlG1gKx<@%gk!JaxNajIT:#PL^V$:rL+=oBEqKghKQ3FK882EWVdlJo55Tx@DOfO}wLM)K$%x-IMKqPd)7%/TMgP/Y#D53iAB[^9tQ9J.@x9iWNaQ2lon0D!iq8sb8>?t9bpJQXP87pa7^9*doJ78F3l88vaT(hpnhH4jI<99TD[9D^b.8ra<XImBya8yta1#-!S]gZ#]pX<*rQ]Ff&+Xz6s:6[hixetW.V:X}bF(uI/Jq85(z<tYkOFJaIDMd^NiyluGS34v4%Qu@yJm(^]kCb72TnUS%X)mlPfa-%Dnuw?*QMeP>%Qv::n=ngZmZ<{c{MC*I2oNK)}M8EBZuH.qIQC.g9Ma[sEF[X4?}>9cFXOg7MasmGN[j+Fq@Y/n-b6L@/9X5mG2!M4KZ(bw)!!dMrAyl[)N6fp}->jl61Ffi^^8hUoyDv-llf=6rt15e98e)TmF-E+$p@KC<JbTu3Lo+c]ZW4extv-8fmGwwYL#u%W{F*d]E^GF0<NB/eL-7rbX[jJ^0F.4pb$%l-2tw6!hzO8wHwD&UNGxh$B]0mVLcC<)l8f!O0MPM0FmOarXH9u^hG%rJET!Ria+Mwet$s7]UU}!Sk4*AN}NPhq$iec9aLt#1d65=S7=p5:k-&<p025n?^PC6IxVxfY:0p}K-z1og[Pb*SIWxld?%1@+(B^SbsMgOn.nkDPI<Wv}umyaO%T[tghq:yWs.H1afE{*BDX.F&Ygt+L8%ZIpD8q%YM??iiiS$4QH0Hn^e9CxQ/6v.m)0DHP05{.uW5ACEFu-NGvjz-)fAQYb+JITHKXJC4ah!o{7[hpnQ+T!2lxX$24]hMKolX@5D1e+o:}R&ol7z&m}+Ap)<e]@Hm03g=XTpY^[jiE1urK<MfiqNbUuApNHOi<D}Wx)0Ia8jXRwSko/>tja87>8jYw<OKPVc(E%*R$KwPjO#G3CcJQ<3snY!4i$[Lu!Vco<WH!Pa&BJl4i[lUv4IY(W@qLmE%vq]GWOt6)]/{}dcOv.aW)5]Zmpw?hXYOi{gM3YJAefqswkd[!k%XnZf+aZ%PTh[EZG!p!cBi38>QjmY09[<b=@<B]DDSCy7N*IwClD%^A@U7g&3Mtr@-/@KqUKa1-bfxT^pZK3O$d<Eygke)x{v*)cMJEzrkdb54(+p!8<p4E2=gp[+xp:zB48P]FA5%(!$tX}E]&3ci-gMS[9VRC#qM}}ikM^ZmK1B!gi34nPUf^+tsc4Rk?QRPE)cIUkNjq!KZi<40^Pg)J-t?&l{w9%>q]<kZW270OXj=gt&/W<3TlX!nq6.CbE/sj4^xwsYugbL@?rxuxh[})[<P1!Q7#sMT4LlWac@Xn{6z6P{:kMQLxJ]-tcBJq<k*7x)>p-/1qsKvM<ilm=oG9zE!m8T=fHQJ=X!gG-4W?juLXN6}uif4}8)<rcO]z)?VtR*mA?j/5)&OAgX$[W}I?2O?&-th%TdIXj^Y[LKv5}^!n19^g4WYwTW1EU0)Rq]E#&uPd+R{d#$%z$*ITdn$*PqvhxxeKF/7*+5%ct7{/6p:hu${{Z1i#3pFGfgB4>2I@4ZLo2dy:w0i{YO!M!QL1$&s&BDw:)yO)o(]!NWfX..UY+&0e%x}zzv=F+IQ//idlI3z?Riue}TvU[@r@xwH8d#J8qa>SnnR2=A&AYmT.a[dl8:!5fQ0O[P84?CG{p)NC[uv?#JY?+A!Pevg4>i#oNfr(vs*m=pW=>JD>c^+HQp!T7{%.znY%4C:l73h}X]Mi>2XM.P2{qi1zCRFBnbx)JL}$goq(0OLLS}6?z<FowA4%ieEj:$[(Bh}N=dSt3QQ$<G?Z=>W+*X7HG(l]B1Z$Nu-44R5t6RYm>=+T&DT*<L9B3$v%)PHm&*/hJ5dq*^fKQSFnkqoOTWS7r-ri+LKtAmOG6H1KPvfQo[eS)]du4iT?-tEk)@TjDk=g5-=$=z/)^w?DURi[]vGuV!u7oPC<KrYK}XSCBzTKUgesjC2qZJgwk{t1Caus*>^a#@LDj%BrNu+%*#8xP(fX%v<L%(m7(Du%}E^hudf}9vLQhJ#pUexj0OSaG1k!$B$E%@hErymeUccPb#KbI/A=ZZa.ooIYEQs*9/r^#DA#AFcNpsqt-vbjCW}yJ]fF8b}TTopzghR}zt?mq52BfS-n789v^4bLJJqXu^Z$Psf3c5N1H]2LLn:.RIj(UFgVK4ClBZh<kyawRJwd1?iHR/-/1*@MZXden^cs4yjXodTDlXhsTY=sl6e-11EDCD6t(D<VEu&B$yb%s([d(f&m[shZ<G(KnE@t0Nm:KqrIxr*Yw5qkM}38Y>$ms0xX?McB=kSnm&A!Bpbq983GaQ:IA>va85%b>vFQHSE+xN2]/J7SI<QesEum<vC[yC:2J%b-R?po@b}nH5Mh#i]xhsIsBvnriX1</#.>.m>R23XbG=%uE&/H*t)mExYpCWai2@kFxaTL^@o4JkY%zt4+fw&S=jRyD5MVXDSDH<(wL]x:=0Qdy+r.W^#t<1pyu:-G8lukz/cA^#D@64)NP0wn^/hn#BYZ0{Sm>V+K9xRg0K50vT<b8}+7N-/RAYGQgRIB[So5$sDMqXnT(<?lt5]vlB%.T9SEVSk5di0[>L&-Cr6dA>+t0vqF^[?YZpNDfm$QN^d)ui%wiv$U{{RXET>-u^$k14#b&pgRU-aFRV(*e)aj*V8M$f6t.K5zMeHCtd{k(tMYeuREQEOXYxpp]<[kkQ!PxW<eU9qK5RJRlj^f$lfY:HiQylA}has*h{]!Y!x6SJhzli=52mi4eg.}rFf6VyAz3Y/A6&}Z<FwSR.=peT%(F3.-iu7{i3sbcwf=Co*q{f!a?Jz@&-^n%1P>z9id)w>g$Y4IY%0DZ9hP[Q7+=Rceg(wF]qY(Zx}o.xOdS^V{Yp=5h6FW62D(fw?7L-67ph^jsK08BDCmqfU(l?zCk39L$Xg21**6sK3lA5gFd)k@0A<r@Z@7MNk-{E.A#!l0/Sc%E36rWk%=7sMn-m+i&9W+K)zlb+#g+up+sTt*RYRmL%3h{@H:pTc<3a)FuSd[m&ntkA*DJb82[-tC]Du->)s$$TE(EjsDti%0zYp5f[gOB:N1m@7&sx3N=@IiQbcsmjdceEYk1r<C((jA(E.TD6J/Q-RreQ6Ngwe}1?7EKb1Sd.3/UtPqPpk4Wj!4x+*$$zVK=tVedUeSk]7vj:#ss86}Rxs^&>eS5t+]YQ15<>XIh]h@bVa^:+)B8qF{YV[?*.W)h*10s{$Q=jd^Mf{>0rbk<uhOv()2cg^A#&MRxBnL/^pO}BO?M?z{]ZmHtZ}+YAY>#m.Bgu@a5=W+W5fBL3D!h*?7R5J(yTi(b20FU&@Ux6Fn7(fXFJrv+#r33ZVDDrdd#G<$6KV)/giG4$]zIjlKb-HRVYSk2w.NPHS-T4OQU903]2A^sw^Y2s5UoKhh/A)tYyOxwn:yp8^0a)$Vpb#VjL[.y6AIN4o]<[LnV2**o0{&>^fu]vSce7Fcr@>Jf]]F*ki]/t:1<N$k4zND7]fMJdjVNtsd/@k2tUR-{1a&.DSn3hF]m9&qHer*XbG:IP9Y)?<upou+E1SpDG#dmH)Xl4{I2@Y@QbPb(?&?-3lr9Aqw$R2Y]=89/M1Z(UemQJph*B43s+Ze>7=L(tT1XT:u<ZMtL)hjAyj^:Tllm6a1(z+YNc58XI=d@B6sd^?9<h=b!PHAKT9u&X&t)q(D^%)YlB3831z8Ot2^:3^d+89YL(%@6HcMzC1tDi:N<m%Yw!m=#yMww>^zX%#%[d37&y$kd0R-A-o[jk/86P8S6EBEOdtyoM1]2NOd!/k-D@@V?[8<v3ytPbnefXu)KzW>!iiig[@UUlAc2)inTt9+3k^+E!}8g[GP4krFp3dhcR0l7L&+73^m7$G(kU%d}y*Dc+9)@^m+8iSB>!8Q]8o&+Ln:@6c*yxjiV(R0RAEv!<Yh#XYT%O/HikKR3nbG8I.&Ahe0I{FR={$Zu3ST6wxj$T2/o1#-zaIb%4@L4/}&*us]8HSPPTFpYX?=$F<TiPxs<7Toc2F+QkAuxm@(=h${:j{h:+hh:mFJWEmejKa<Y}dM=UEH%iG.Y:m--jW]=6P>f}{(U@G!L}!:$f%B08Ve=7smLIFC/<SD{9hHp1l^3*3DLNw&h}w&-2^#AbBMKf]5iJhDXAOh62$Ynq-4=F^/i0iXuQM%%5wYo}G=m6vv{x[UGWb=+BfM[9gsS0Tgn@6GcxLcjxhpN<jgiM9ORaricEa#XR!RgUWWsv?>d]*s[!dXHqBS.QwkAWX]a+CcQZ7}OIty%r#c1s7Oi3jVROVk&Hd!1>@B%a6y&}1p@i8A^tRF5QLa0+iGpyXtfH2{4h7Q(^1-=va3y[rIZ70JAg6xCkX6+UkBxv9Xq}x?l{WMe22y@FY=}@k7:w&+E.TdNV-vWQ^[*^S3}%3X8Z*m{atmonJN5FfrZ%zeHn=]vg6U]0%ByR/VGp3.9/rjeZ#jsiYsB#*+HOp!Rh<T8yE^3Xg0QKad=Rif.ahs&zT*Z+e97%IMIEq4E^[a1{=b/o=q+csam67$zqg+BrFf/Y5.q+Z5f)p/z/+-v=D=i1byrJ&ejw@sW(fB}BRJ}Lisg2<g9pO<fc5<<Cl5DXhA<J5)wu6o9n5Ja%b^dMJoTmx[=@:<wq&MRf<VteaJD#iabikUrVt(.=(OWz.fVmj#qN7B}xOc{Bm2CWHzSU8%}fjfyjT38}dy.fk-ZXx-=38C0hdtJ>z}ZS<n5y3uH?l7p4VpXC}Cirev/ik3lilr>10.5Uzt(Dptn>a=S#*YQ<F+3H:&KZT[pk2}U]Ea7$X>TlTaXrIK5yzBL[Mzi0!pZ(%%Qk=C>5!}>8K/&nkHu:1sJAn5m*@!(+e/oiQX.$P(#Mw$P1-$]v[]m0uDOVxfJsWxnT$}FxC>z]<EE&pF@F6nxmL6J5J1H7cEQD(g6RQ<7ut*0&]mF/G%W/v4190X-ZW54mZ!Bi}NCg#>Lfu46HCpw*RyRC>*07!*^Oy6ZggM(f&r0LC0KRy?p#}OurqT!v-d3}RTYl]BC^9%+)IPxKKwVT>0/2!f[qWewB=DI?xOmOIEu[wHwm.pSj4yDnmU@Mpu-Pb=wx9d54WglR>KaM{s!2qvzJ@x2OK>v2G*uDMsILU.ymXZEZ(Caw1Cpdyd^HbN3J-[XQP%kNJF>r3k2O4P-bHHMw]QW{{]z0:gYGJ/0yk1&i}Bc-cx0R16oDd^^FN{id!l${-J9EilMayUWQTFm6(IOiU(aL+Y[sRIp(+cDviQa6JVW7^nK{&rcJnx!2aYVQ<AYi(EbVB]^))AAZWlH%stq8Yi!/-t1<YHSO6zLEMY<ckK2$t$D>NqK6AS%V[ZTo@P]dDpkKk41<&1)V0kiHHSVL8y(E8xcNAElcwL7/#er+[}{S*73G6^We-+rX/EQC#dJk<+?LT$UtXV/*Jmib=Je8)^dNfU#f@thndiKBf^Z8R}^]!49/>Vzs5Lo/tv//3O8d2n87BJFu&(M]C0V%u>sQfoTsZ3@lV}I]>rxU%Uig]j#[4lk=o#KtSWp%+Zb]9NZ<X=q4?u45umXY.<HSy?Ib1#1T}g<w*O>tg9D?>Yz:fwXJ{]CO/BzNMMYJC*(GcuD#+4MonhVTycxs&#<N@Z+K6a7FHeYls*NDM6h2J=/gYlFSW&9TJiioKOO*ji:GIc[Du1.JnK*{/Q}qk/GQbKU!AOev?Rv9GIn0CIIc->R#D)Z{35VJb7zk6=R(-kx]h6dg%hS$G#7!-rok?#b9Xc*Cc&!.4siEvCBnul.jZ^.<XESs&#DPSX<G-5=Dty8dc$P@Y-?T-OwmIR9F2F3Y084aU+NiW.qLI6wSY@!ckI85WiC^U4VJa#zzv!vADE)0uQll!S=%UOj^o^<%*<m/4tA]Wq>[#llk]Nfh5}}.e>z]Z2ydQ4aiEoaDfik0[VDWg5q5XWU)k%(a?ku*hpw-[x:7]?64(Q@5r4/G<.o>fAmB!:Mg0w?d2+gSPA5oJl3KfK(907DzKAAI3:cVbSHi<rSvOVkH+pFkvCsuI&/MZ<*Za-R.k2auNtXIq:B+4}<7G62@z8/Eeo6A#PAcfCbQl=Ub2:qa4LaeLBB@cP=eVAcI3X[2%f:uhVUvQaBhkP83/%*6Fx8pu^%Ryn%s1b{}}>-^g5I=.tE*ase[eZdZqt=9w][2YwqHqjMzbA7^>SFGS(WGC^[*jS6qHM6EO]NXne6gP)hje8F$D4xnJ//<k*A<dda&gWWe-pJL)<LmB%Gef!9ab!n}.FwQ@FMD6UYIpUv&IcHV@#LR.VL<KU5^snc2Vv^xc[7Gg.Ug.*475@RQ$c7FqkuQ4rlTjF-4kWp:[=E}*hQcr7nNiuoW%O?(jX($Qe/*VZd4-R{3x(8Z{R.WneSaU^mw)]-MzHli@g>hpgr^At$E4tpbTk22wH(G:QrE]#MKS.vdCJN<^Wp}i+R9@zD/-?9=rn$u*JHC3^9q%AVFN43J@(Lxax&%3e0!RbNn):h(U.FebX]!}Q?s8c]Ij:5aP[kvNl=h3@*0kXEp3cHqhufK}gsaOaUTLapUD>Ki$L[laQOJDEcXYu(XRX=[}#<F:$aNvuH1Q#Aq7Y/yoN9HBLuGrOqVHn}.?7c6eP7hn^D]DJn3/}[:OrAwD9^c<TUzl{*as:Oui6s0t#edAXbDWOFU)/L>d#sU5j#By(Xyvu&q5kn}}2ZW.g-WhX47*N$.pe#UVSOdfzW$0MZD^vZ!&>5b4E)AZ&V6C^Iq[:4wN!uX=$Vi$mq?7)g^@21bVT<hNI]>S>0LInFX8O(4ix..bKRe!rns:HrzL?lN.0ffr5b}5zG7xzi:f#Q4eF2WUYie[ETnph6WGWgjV$t?Fm[d^]-QWirk!X(rp0[mN?4k4Kj%S*t!xRCAfqeFxgrdW(#rC?WIoior6!xTtneya]PCKEOc3KW8z0r&4BwGhV<pCByx%VDXV3E]%HXGNs:6$xf>0Z>8M*E21Mc{ax:FnBdDIAj/w]n[b^^u*%AC?{<6V4Q2ALy/0GtADAF-:uej9NX6{dR[Tds5L3^A>uScs^sw6e&Ss9?]%pQ>8)M*FcgX[t8FG(yrjXc$lXcAu:yG*{?yY}w@cX+jBtC0HucPJQY5:8G}fUwq&{Oq4n[@>RvVcyr4*%jpmeU4&$SYcL5p>-qQ&?6^7w<(&j89=Wrt=TfXbnHcMK8G@AryOQL@w9KTIX7E>bngzcp9<}a8BrQE[pSu[:Hd?{[sx0uvZO{MNU<%*vqmf8h4i{Z.1TM.aX=QBQNq:-0i5qv1TD$g]3.(d:e5YjApQ5T>V7@]omRydwx?)]k>XmvsJZVr>T3iPsX({J>+RqYXcZL&cPpY)wRwt?sw/&XLBo{X]?JwWw3-fLJk=!FtcE1Rz)!F):@WpfoljOXlfFYI-UN5Y(b0!}.KPyBdZ^Uj&6]Kx1gAW@U]<hczcYHZ/HAD!1E!K*.(2yehlp6W+hIniqn77d7xO/vGN(#Z+HfK+*ee7GWB(a!$zX%7hiav[X%18tLX56e*4o<{.im[LYj-NDGt4mV-fxI1]bQ-{U*jUnLGs5DO!r0?Fq.Nm?[mX@V&QZ05s}wsg5Y8L2uG4#(1C0ps1o.am-BVieTFD/iV/3%fIbqe!)R#L7)k}=l+qq*pQ>nBL0O%k[2xx6!)n+4P7PwBFwe&tpU[XF3+aL$bCYcMb}MGI@/Eye1(9l:Pe?9><HE{%c!}WuBjuAR0RrGNCMa$Q96STu]C:a*1{X@rULzTRN/V%x5o-8KHnoI35{WUy%]kvpi0U[FF$fX/mmJOs$@U6T=}vlF5vY*hv[voucn@*SPscYhf-VnZs%Gp7Tkg9X9#0Lqf5lMNRuo7P$@Vtnt9dhKRGY$R=-5Ed/0Bje@1fDnq:Qrraw4}>/!U^h-JfJrpjF8V<iDy5i6O.x^@V:0KfW@KGvpS:8l$DbkC+<KZ!6sF><0Mrm)[{H>kwhpszI?IXDud?]62[{kRxvq%y]LJUj9NM(<@0=)[3k:q0(FX1(4F&=>XfJ05Z@d)qC4F-UyA<b8t>Xfbp(SnGwkfzEh/dxuX4uy/1w60N$$<GADp5l-%waGz2AWxVk8RNJJU>cTdQL&q=kf#)9K-dZ*:RBapvEV:5g4xVUFR6?v]de^<Uvwqu^7eOY/YLMILA*tP@[UWgjjL=5=r?42eV1*H.[)h576Bi?J>ZXh/IlrE7E@+bTc/OJC}g!+I5qpEWVEstZ$/e=<qYLNZ@?a6hE*rwN[kwYmtCAC=BA8bdh(i@/hNq8%6/<@1uEq[dsDc>BLhwQs^qjph=.uWIiogLVw]b-%KKv?Mt832.uVmt##wT*Gcz.F]i6qS5DrG=PG63@Dh+6xTCc@C=>cb^lOQ+c)mc7&4k]YN<EQs(&tC&vqaYt-PBT$SRVKjTZ$bT-Kc.%cJT:aK.BFB/a4Q3i:uabEMK+ZsEq9hw*j9T-M]qZ6hx0D$c2O7j?-7XmpQ[Y[Xboow5lbOO#:m6Y84K.hJOnTqacT.C^Z:]}g[dKKgK^X$a=>m]m}-slaEKAsZEn4i1QF/q?tGM>bpp7HF)P#N*4CAs^X=Fw>O={9+0PRkQPmeI9NbgH@?&qm75)SFmRH[5=!2a7I.:trA-vjp#$V!J^oEj7EC<!4lE}{VPXAj[dh{0pN[*$7}hw*NJ(.=yH8Z)<6xtO4dezUcL6ob^#Z1n(8/Il9-lY+wi?Kp=?&SPN6oalzMRPM#b2k(dqmP0ugT:QoFobDqc7JDYhuCX0b.G/lESCyp-Cd>lTKfv>i.iTmbiiin])x)@k0{7s*1WmP/4/LmDg!a=/d)zIO6Z?h^QT[pej?/5TPEg)!2%JQW/0f#K{Z:R/j0SPrO4kBI0D0.UZxqP5Dj.i/-31]q^B&50CTX.:+x^%NqUM#zN8SyoL*q4q+CR/2}$hsficc)[PIBH:Ejm0xls@$0emO^qs[72relf$YfH-//x-tpQI!i5GGYukckF/&N*?{Rm>f.CvJkgY)VDK-VJ?[2H?Z7gCOD?[i:toKCAX%E(BddXGMrhkU&B{/rICZPzk<+T)+yiVX7C=[4C6NPZ7=9@DiQus9R]$=Aj)(9SBDBfYmN4jl]6KbPXrJlh(rJe<Ulo6Yg^DlNC8F:#v(A-RP67]hG*S&r^ILw&V.JcLN#}B+1%vBpwt(e@%L1!giT4iGUdNkeU/71#V>%))gFAM&)[LoL:cB}Rh4+QV}9RcJjx.kD*anwrj:zD?CSa*.fO4{UvbL4&pfC/.WV3.{b>?y3cO8MDDCSr=]>*!W-Q/=>ea!X8/vF?9@a[MkdQ(TL$<[zUA>AXPHGndH-Q$lEqZa!Jy/kv$Vs.2GMe{^^VnwGhulBr!:^Aart1QC<wW!w}xCqHFJcfZcj4M8BxKfTF)oA8qpdCfw0oyg*F8iAvI#@Z4Dms?Qin!*LPvz51yM#{MqCFISghu^w4^-zLjA^55w(TU{yk+YsVQW5*UCXYnA)7}Z0NMQsbMU9Uh.Dvfa@sq2aseu]rb$W-[b%-BDd487ACYjm7X0t5-.iaN<h^oO5eqj9^ij[H%9J*BZa/DaFZQ}x1pg6P6o1RHOz..xwBeQp?5@A%{/uD<k#b5HF{@NummCNQO}GdO2e6egx}Yi]dpFkn-?Jy!]d)#C81z>OSrOvvuK+/DRitaA+m>cRi*:XNd.fs3fun?Hj^$q5PGB8/atO>B%ag*[6&0hGKK]7ufe9Wdb^<yY+4n{o3e*#lc?(XAKK=p5B[}t*Ol3/@G0H@+/3=uM=&6&Tm&kCTFNX!]VKkyP2S2KxsKT%l{#sb4/LK2rhs%AMeY>X1)cv[A&piuq^ZyJH[-iYL3k01F#*?:sIgZpkh.B:m]ku/DIM=xL=JaJuai4xAjSS3dtpr!LFnW6&BYGN({eizpQe0WEMxW^)]TpXi!@D/fc))b%e5<Su*zB6+hi%B%J7&YTq/Te1YTV6rsq3W!S>(m/pF5P+!FHT[tj78>1zt5vZ#&h(2kj2NjZ<{9=?HKD&dkqXR:hlGXRK?<0T&}DqzLxd1>jj-xn4/TL)cE(pim[EUS%nU<SyVSyrQWAal^{X}bZytj$YFsYZvsQo[a]Yhydqitw^>Uipf)SvxY]^r@z91jlnI(+g7>XxbQ!9]Ljm#04XuR7S2UegIJRK#zmA4O6c=IYnk{M^CYV20j3[l:L5TSi8h-V=Sj99R*y7:=^FQW8QYVE%*X!6=y&Q?R}AN8iVBuPAjDX*K*?jsk*=T1$p3]Sw3OBW6Aj{(217sK&P76bIsiADmRCX}r7O<l^b:1bw+ota2+H%hI@S<:Imk>4a>L<>X.rRwgm7n5G-A.C1yVX2R-l$r-uiq#<J!fO*nA<tVQkA@5^T7f&aKRSUW=BU.YvmqmOTKNT>on8p2%VMQ!BH!2KLuaOF2>o4nt4bLzhU)S0Z61D@bsN(5y&m4SG3DcBuYpIcpH&ukCf6C=N:%6<]sa<Fgyw)$xH#pbp4s$QUxr*S8${d/GzLeTTYz/5ht2Xu>4vPUs{JWy>3{)!F*IpLJrxqWTX9*al8bFjchMnb]Q9X*@<!MMtsR@F#E<pdBT/RZk-x&y8*6Z/{c=m1T->aN92hECq/bjEZ*>xq^cttjP7JrngXJElFix{t#&kd8pzt/.Emq<NiPDuoM+zq{wh:^Q(wquTocnMYWW4gx0{{Qa4nHcRBZBtMo#L0BH25$Y:$CGC)$C(fhqclsjPHA!0Hwx).bbmzt195iGd)hBVeQUeS.uL}+vUiiiWoUig!pyhUWoGo:@!)oIm%%>}NPw/@Rj}^h>[qt*mfA>r!FNAx=<*-6UzepQNw7rc7!tnXg/tkT#wR^qOfgW&*d(=+b{#ADT13}f13:4({7S=^9kIX:z1.!rBb.YfYHK<ruJMF-gjEr<3H!B}/qojP*x%1/]^![l)^Fc:k*DxKuS2xSkP3EBUy)u*ow*l}XYnq.ei!dode/I@-U0BO-K)?/kO=nc+[@iwP=b}AE0in>+?D0BD58D>(MrRo!LZ{yGalg[ro5a7q{IB^5{v*<bk^$x.2}+)[]e7m6>)cVV2=I+SS%lL93a{X[GjBj[]xpVIXuTG{:8^JgQlICY6l/]4n[l:KD](Ui-e27X*$PKx8w)f2J#quh-Ps/a8{<jSSGdh}}tXd^liFdS?X7KEh}Gc?0Qdf>VBrSbM1QwtZX}R@%.2yLJO]Fi0J7?Pghi[ekbNTH1jnv!acpb7/NEZNC7Esnp#aE?*1Czrb/MDAtaMSFWXiey4E}4G#/WrZOlcX(W=tv/.avG*]x)HxgYtXc?]3LkHh:3V2cU6XtLY9&^Wb8&q&0G]$>nC7M8xXHJ2!<y8%@$bht)dP^-pnENa7[>orKh5>wBqZiPbj2N.JooGn7a%z!AA79Us7fPF&$UXV!<oUc0{3J1P:%PuO*NzdNO3!PU[PO16M$4w#=>?llf.tla9<v0/A+24MJnRnb@wCVYF%{[qAYBtR3piglIDsl(=%V.%^(2ao]y9$5SVik<W0=GxbXiWmsAZmPVQ)V=7s<yexdFg0Zis]f%NBoyN785c.*fFl?TEfzRxUL$UA/DUv:B05=!zNgx(v)!W5Y5d@6W[ktL<i@Ixzw0IX#(]+zZ=R-1bZ>p4GRmdyzgn-(fQi&=[h9/m(i$E/XBz2X)=x2X28o]d?S@IDKxNP^=A<[v31/])>aWxgKZj($-YNRcW}B!HkhX@k&pDq1bV5seQ{c[w251@$T7[A]VW?R-[=m1u&R2Cu5aC[^(g^2&cP^&7Vie7A8?!%.4(Nxb=:cTaOSj!XXY5s%XV4q^/^$XcIsE3Ysw?.vef+4bz@@caH^A5%Kj!BHD]L7FNe0r/9gOn*-#:N}8@P2CZX/[-y-5!@n%xJ(XNOYKU&[JL]$df[r^6P0PXbsM3!}8?xjp+3-/KXik#30!1ATb]w06l{<-@:IGcwaI4:C!)F0LyHW$=3w(tWmvd=Je2lazYQ&}$ZDuSi4m=N[$(e0Sq](gyV=k*v7w@Vwh(+UsgNw3e]ml)YZ+-Ftp)yM0b*o7E0w5U?c^yEoiW7Hk.C!t!T<yFZQt6KsG9Q=l5=-aUj?Tv?:S4%^}[jQHNIHW3Rw*.&!@&nrXu!J1[Vd0RkN:%4}}UiQdel*3KhiA9!+?}2G.zX-K:0xnwxDRCHS85(AnE+r#G!ieSa:fo-ed&pQSln7v8cpm&uil4+1aFaEe4K@PKIyl>3ff&O^4{>%NxXW55dbAYs18rTvmS0(^k028U[g//+O2eL^](+5?Xe62TRaf0uA%&7-]@%J$GqcYz}JonVg51392iv%Y?{bK{p24EVk7:<oo{*jBa+85Q{+>y6{CHlP/MG>IQV?H=EHj]-^fs)wO>v#EJTSIi?gFlrl$]eQg08+Js<!>KCxsIS+<Cs>T*z2(nlzsO+X&U-wozhlRnIx->3.)Rf&8Qn2{^>bo.A$y98OinOdhpK<W7ajoc)A)lVUO6AE3<#n2K*LP^DNeU@A/:C?%OUGXIVwG].4hC{@OEYCXdC6<drU^ZI5i3fz*6z{&=YGjO::u&Ce<Otk7t6b0d&Pt4/quotUbp)S$i7Jn+lqP4ZXXY:TC1wzf$B1G.dI]:(52(0r98Zb?YYh2Z4zM^J@#xj[Gt^sEF%a6^GDdZh+}^=2X}Xurjnnq9YLdyKoqD<<b)7=.y1M(k($I/0mk?I6I<{NrX%R+L(FAPr6HW{S+[4g:PUBEHR#fTZoSoaEPuB2.2YS2A5&xRJP+]X*xhYA[5fN9Htx6c%:f1j[Y4<8TuL<HJ?./VMl880t8U/W5jyvrU5Jy#Q6@UbRrD*u36PB]3]yO(GE!sa[b3D9&BYCo{BzK!8+bRD$s?NDs{H$+O1VW3A>hDXM{:]6MVU@?^6N(cZpi&uBh4Z47)J@ub7zXmX9IH2E.xK3eECCgmJ2iH)<*6-ccma6]?u]G:g5js=2EWlgP6l%c2>a-UN%{m:#CfS<694t^aJB!875FsAON)z*Mm137lo0Z4QFiflw[21Q]!D1K9F$^DX[an:H0Sy?5?/8R8Lc*ajh7}F0YfGKt6}dGq=0DX+JV%83&iPS&jw!:[A{^OUBL:(ThTb:9Ey*D^z7Sz!&fX%IB]!+04bamH/ON8Iob4$x6}uns/YOUTp2T+gIh454E/^6f}lC(=U<@.Y[:)C7kZDCD]&h.ao.@%L2&Vq6.CLV&Y*P}8/20{/QKi$UZ)smo=LVw/}ndIPlM:0DK%R}gM=csSx4R%vEDQ{-UIO4j%D{LeS4CN$Xpds^R.SZCBSkC:ryh7aLOV<})=gz.n8*YXGw-Xp>A1UCM>:/wdLUskL-82sFb5kOou!UutF>T9}FwQr8LQY@Hj[7SSxTy$10]v&}0.HD=%36k^vkBhsp?8bq=P-pI+r!m?6feRy%^LE[L&Yfp1-k:}X!zs+2Vcu<bHRcom6nW.iF<CFm-nl$UG[jAWbx6+4f0q2iiiDhHDOY2(ap-cmDSQL}3Gh<-PJu/[r[@TPn?Ts7jC]8BCl5rtPcs0*L/8K3oVN98e<*FqJaYeb1CP!%@/f=}bcW&%co-ajhB9xdL8D{o^!)}U:yo%ac}U^my%m8W^4VE-2ud2<9]DT@a09%yq]ffQdH(41m43Xy])G6Pu9f:hp8%5?jFJX-Hy83YM2tw=pqL97!G2kfptJ-1dL=ziu6o2603^XRt8d%1BPfFb1#dtmIzbi*zPt:nMATxq.Dy*Z#sVLS3Y-AAWKzRv-b&tf10HnyTF4(t2S8$@7]8b<6dkz*xwIPVr2(IUsp:rrZz/GRA535ot#gzjWyHKDsxISQZWv!&h<qj@W6?Bu7eN=rz3k)dBUi8R5R-sv<aw$.oFB<MY-L$a#%L=Abv:GeV/YNlGNUG01+k#h6Y]3lCPrONikj<CqpQh:2qN37r>}Xg8i?lsQ<Bw(NiFPFH(P%mN(sz76ovV@kA67^zw!97vwu.(d[aoWJkJy$p7O}n:9&}UHu#jVJ*:%+4QxG^@76?:<TiSQG!k/nASUNK1yiR^(T2}KOUVbiw]k$N:A(qE#n>l+p>IS{+?y*>c9kwqVvdE0IQ^L}Av+q:R1]2{2[ddfDn4XuF%M1BrHu+?F:^kMzEL+w?X<9sA<qfGRWo7E8RrOC[/lq}lvt?{Ze+z%VC&>{.G.DuiT#wXbv[WQoBp)[ir<Zi$pv4}!Fl-qrw=%*]q>>jCw&}wbuH#q9<mzA$3B{%tLqCC7Zi^7F3fw??#}@3t/C$VS$L8ym&p#MzIJ6p]<JJB^E}([}Z7sPO24qK}bm$swVqy{Em-7>]%^nx9ZI&FLwFDbQiIzLhcO/8g<l%n$J[}7}b[4J+Q7vORS87W06%nl[NV4KnJbrC<AvU:*k<04H}*tEC@CQeB--[5Y5I?bGxDWW)q*PnRs{$}k<NSy!bFK{E9(i(dqU[5E5p?Jj8<y/*/I[eZ0]}m!F!bmAe>Q<r8bsc7]^wv!zJG[f{Dz8fN5/kVR.0[?toqv*G]TbR5M]>+K@Z24rYrJ2VVL2<L{qGiNorKMk/{0fQS1om$edQqK{j[5zRUCE(!/g:ubE.Z%k-=4.{G>)Re{sKjnL)VW7v2*<8e(bB$@K/vhvqU8AjZhJy+67FEYw[4ui6<]RWJBBUOPbc<b?zQ!YwCh.5@dvDlo1J*SYf-wJhMY#eC2PDXyfP04So/)C%K{-G6qX>.jST*i/*:3(@B{CVLBSG].=?YXQun)^]2QKB)QQu44T%2EK0TlG:SoG[#gu>XJa!LGKhY<g%a[+G0v:[9VnmO{{g[B-ISdjeCZC19?CK@?{3M)rclTRvaawzcxup22Ez<=DbGXqK.I>>c1U.raU$2@H+@j={=Y.#5+doHCXwmL+w9<k?Ntd$Re(LRyj#p:]=>X?]$+AJd6^64Ns/?6@XD4K1c(SXq8O9-Nr>[+APDGHgrK+]v#8ILF]/>JD1JbFej40obMRlTru}>({aW+R%yh98UjZ0n34lct=uMC2[PR:V)mD#]j.d!onTqI:4.qwp?sR?})osV3i$J?woEbimeKbw@mtWGIom9*@hIWzNO+]3AF6y/*p!-A<I}N:Qwf6&Pkxd1Qc>KTN)Ry9J6F?CT9bDiIaE5?qlr5lbW#Pspl44abL6tN$[xyU9y&vc58.7L6Cn&(ll*F0q.R4RQbJ77SL0l%XBh?g@i!*-OsMVFh.=hs?(233}7MpWE8.XFbtpd.zF.WsMZ3gg#u!F+mq6lEL*ij3lAyjPid+PNkXJ1hR:T^W7WB/LV*ii&XE5R[mCeU}$WRqp6CjR1cWtLwxeC/o=$2KDYu=nZ(ydNWt?U+mJ0>bXpDqjcdIb4kiQeUoPv&-R{{M8FxJxMIj7<IFp-RLTA=55i+}B%>P1.-+AWe<b.uC-kkE-Fc@j=2VbfJ2kcHg{V=@bo1[-a1[y-G@t)I.sQ00VoqJjGGm5xJm8[aRfUzd}&vS5?ND{RbR){1MHD&Zw-0Spwok9>!d*8!tI=4bQzz[o6Eo3>4zT*JqIHgnZrqaGSBj#{@&EM?MU:f1wIWshvckuJ]PKbZG:We^T0X^1RA2guG$1@CM:WB=etw8*gX(t{xaokbSi}an:C{5g#yhj3edU-jDpYYO6Uq{xr!{:9Ib1SzQ6Irk8<PcLcW&>Xbkxh+0YMOVxPou)V.7KaAm&/H*iej!2s:u[1eM}iVle^cpDDx0SA)3w0r3k<lAFjm0:/Xl5V#zOiX#t/&Q+Dc(=-m5VBA<8(cUY:qOq/q6@^-5MO>U-HXlcE{s+x]wsKM?ld68L*Pct+e>0t0}PzJAs.K<oV)il/0x]hRfWIuYXE]SuJ[O6mcA]Yc8tL2F5]}iy]HLl{?96pn-F@@WO4z@2eai#4CNSm9v{$oL2T?^J]u=ij.ImudV.I}=7]W370X}n(Nvi]Mp{m#H]UD#d+PjWnPE1b6!=+}LXp.NpI6{mLwFkY<ye6?0aXU{rPhCZb+Tz:&(8-N*oxk(O(rxS(QUj+M4T&lCtSD?Wek4@b2:vX)-RJYPLhprPMni{:1NlDLM@^}MdY{d%P%%#vmyM4/^:[>RI]A/)#?%PeBXJd]tr&TCQWg63yC>6}c]O+uRVeKP}Om@RE}KaMIv14YfTx(Hqp8b9<g4g*jPO{iXxpTlDhyQa6=?E/-UjL]P<Pp9kGRld/YidfC)ryJEL.eH5#Apmn6keL.c#c(v5!Eva(^VLY#J#rTXw!5?l}*mBl&+/68Wlou&c<9.eBgZcjvQ[MG6qJtAu}t+0>J{]5t[T@UM<n)3q63D43Je#JfKRv4dY(rjaQ[D5zIEuY}+EEu7FS0W5q?G)Lut?om{C&>i{=wTc63TWXGaBpiLGs8x*muf9SoyTi:OZXl!<<Qgu]k.QQVRz<5Hu:T5$#>2hFFwT?tG.abySHfhf:?N$3w<xOuGf54Zwjxkdq{vahZu]JpWL1eYoIqN[8U27g*Y%3s0Y(R9RVqyIZp=CHGKnLD1@0bZHq?WnTEO!XI>tq(E<6gEY/:KipF<mbc*gKVM^+.J[8^xmWtdsg6ho[5>/C$%3}C?m0EaF0e@T&U7U3]=x}g)yb#OIbd9UB9E2Rp*M*2Heo2h9x3V8I$=y3f^8+$s%]jM3}WVNtXMAA7+ub}iQ&OPBUgDE$qJg)n+Q6=SPL4i2+}@voAGi90UY$%NVoTamzqS2i/y>CfAW&b?NbP3@qh^F*[dVM0aCNyveKLU$AYg8WUe{VKZER9p-stL+K*%:25-cfL{e=z1)Vy8L5jz3{H5)TZ24UqmJ<L*3.CPBHGkxh^nLR.9+*N4%K/<2kip/l7WGk1*PIoAUer%z*=.!}[st^-NIii7vq{R%Ef%K&[n)hbd$OAAz1AFR(F-4!kZTGk]YNeXor{^FXUM+V*%<KZN9UlwcwS1[H^)(6FyO0L0G3D1&@-s3kmM!qf0*24vxR]ZMqUz(@VIOS6r/AjP1(.Va>scLVU3(ks}kY*XPQ+m=+ijeyz}+AE<{bvti4nqw&rEYicFIetF-lmO?EPcBxX^O}-p0TBl<Z2$::D}14HWcM<24Atml-t-O38%{q&3K&NiQW!p.PR?QcnrDR@9J=!L74ktYrteTAVZ(o5<y=AOQL!EWc&41e@BVeDK3@0wCC&N65>^#)ffq4SH(qndjA&gGp]Oe=}EfV#W2.yA-owdVvcGM83P4RU*9i.>&%x7%Car<.]5]bxEk2i>yKlk>0]!S-]EAr4f&}fl/Gy/:Z-qP-8G^G.7GmQRc6uFsU?(^%T!u<Yl)(zj4QLX=PFG3)8DW#ZC[&#pO8Zbe]Cvy/?1=/cdclMU?XSFWkZ*LUI7r8MK3xP}F7W3?apF=GrPpck.FZ[Miy%!]^hLod:#r8R)mGn:PXrz4xJ+-)kHUhO(T7.F=5s3a]7}[ZUg}?iK)N<)kE?.8i#s^hBgHMDT/!tnkj*uuQ=gRL*y>Kqk5.rP0p1xYh)#@%bDNoP({AFv5<j3]KNX74UO}}(l++-[l{6XI-n+S5/)!=]Vbn]]3N-.O2]>=*(:q%1KSfABQX5LEWuP#5q&NwSEqdOjl=]hFbA[}f4#:6WP+am:dDn%j&hdX=d!oNc:zX2!S0Gb>8WhhcEGuL*KaW!+5-O@wdHmC>!?bm/MF/U0ig*9vc6?gEN]m+/Ch#>QazOjCBR#s.Pme[5o[}6/UA+i[qhe2}0dRl^x<s6yfF37Pts$c=$(V$1(5J&v#C7Y5w03E^Q8@iv>-W4?v@l(tLZmdU}OcPe2LxHI?$C6}=:jXrJgfJ%&R7V-oX{ogg36MZ7gG=3?[:Kq6wlvE#D-4j+?:JvK9//gf3UivAjnHyZP?*a&9w2[BMVEl>dYu@/IL&1jEKA(6!6Gy2UpH.G1eT</vQ1rf:}h:DcXm&#:GQ4o<-}bGj?=4bPCr&Tx&CJTX%410HzK)=]W3&1/SIWxU2d}BjUT^08Dton%HyT5vcaNI0?M&(=VIbMp4X^S7Lu>-59ej*vJBwk]1dwqJS>*d+$@ZJ]qmSv[7?rW4FI7=rBEI>v!n1]fTvAYpnp]l[HNi%!4<Ub{E>T<s}g-9o51]Yl.j<7*/}FX2ysDLQu7{zWZvP@DPL$tggmX/)S9TNR4&i2>l<:k<WOMHKIcJl:O46J369Q3>6hUu0?]4Kj&eKMC}%WqJMK#Nrp*e7c=?d9uWuo5r#OBR6ikS*2&Oh]fWFTPZ<8BErySOn<AO*j<sNpG)#hhgbeU(?d@mX2nqAYrQr1B)/Rx[kG8]E&y>}fSN*sth1H4w=plE{%PXc?J67h?leYhmIiv%l96QW?=4HE<#UIo#OPgx[&IZ)IZPsfv$*a$p={P!7iZs5Yvn9tKG]^O<cHiiX-)jq#VG)-B>Y^AAJ%YeIqpya-a{%0.m$u%.CMhK<uc:Cl{&0gsMlmZO]if1u6&V@r$4<46Mb$Bo-H/!L&%)<MP7Sj1+TPiTK4NS%T!s3&dO4[[uxia$>)9JxXeNPJb{7d#vbl2=[u!>b7FcbdVb07Hi&Lss*U4kv#THJ0O(OBqD)MsZVbUs!}4V5eGN><F6ZPYDfqQWlPtZ@BkEorF?&1@SK2lEsV$BQD^-cTZ{y.EjADCGVyWM+(Eo<b@%IA-4-weH%^VUmtx[NUZzQFo.dR&TZJ5GU&rxZ:nOgXZ!^Us76je-KvddDCaAN:(ll$:$i$Xmi$7ZBai@+RNJtH}mwqSADR?XYS!L}^[G!}q@Uy6h?j8F/7fx@oi%mPqMU]XeTG[apq7cpIX692rJbR#-TWie5#IBo{7Oc$X14dI#Pbx7<hx8}kl3sF*msYd!Z}zi1f7bMKAiGYac(KOCE!x1X%&-I$.Gt9yL[mp0I8@G/@$LvBWL4*MQOhHr:7C:R^/5S2N<F&2)/wu5cBxZsh1[#M9xO3+f:zh@@h!{Zy?@=DA8I.?4s1RSmNy&%Dt{pO^p&QIFb6jlM^jZk177pQZ]z0KbI7uO$l3sr>DQ)WJU%wHDI>Tg>pynL:e+XOYf2v*5fkgr@Pe5)C@V}jM.uJlN-e?s%ZD6PTZ1dd52v9&x(#IxWD!!N*j<w{GwC}Y+m(G37U=>Hw?8cn1/?6dBbFfw4U<B>VR5T$qnl::eOcQaJkFa2Q:tjJD-rlEU-.QTBRo.>f<vaW-yqD*6rSH3)1m1ASDw[k8qvjokGeNJ!.uG^@+{9E%m6z[XUp!C1&&T-JN8MMh8j2fecg#owry5W=-[sNCUN]Fo/z]Zw&bEXRdid8S:&TTc1}X^>&2o)#IAoTbvzf.U<zDM]3bV}%g<K2q5p8Q0ak@I(Z[6n36^qC2+b*e8mF*=O*ESBK4cZuaB-=T&k:wVWZ[Jtnke?TS{P&%(X]5.&Rk9dl/1VgTNy.GsNFok&x}ofP)LDE$B&@R^fe>$PxBROfO}T!NL2oim7JeTTgBMftdxn>P0&.slf[T:b)gcmdb)2p1MGS^DTe]9%5+x-qhz+ASL.%R?aokbn:bso@PpK!u^:AGTvtk9XO%}3/8zah7umQtr>PSgy^VTR}dOFGlvno7(P^Y^/K}H7-7m2]yS?/E5vRF/kn%s^kt.XT$3mx(#7gaW]yVqZaRna)(Vt@qJ*+a9#lCZUEflPeY@2FT*]ip?smkzFemBayhJ8ZCL3xKjBS$y8qU=nhr+d4Yp)(O]m]*Tz5l?X@e0Z2cVQ<!160tgJ}<Vuw0YY:-%ko09[nn/W6Rm}1rjvT.JuR5E!YB^w{?VYBWb&}J*l(GPG<?oM(E{2sb<tLVx]UiwtRg.YR4*<$[Z&#dgKS{pR[zUse(}4&eCosihhfg2>5A!ns-hX-I(5p5Y<:2wEZ/uTQY9Rs>/iZ){wgc030w/wn(mt<^um5r.MGqe2rzn2m-k6L5Ppey9?CrnyA>1:+4dr{*jTwWxT=RZVpOI1ymeX*?V!uYD<y05z/DHrQPO#^BvFM<l(MK)qLLNNgu$=<f(g{3)t)4:*[#X8N(bPQmL#ww7G$o6Lu54k%b@J4UO]gv0JjczZsZQn8-?7E)i&05M0W?1Lc*yO5gi/#>3z!9p%%6/P.8cTTJURDvEO!7T>*2Q9/kqOmRa2MF(z7>n@qDBjo4U5fMou($FK(2}+UrFZl*vcTF1G?>#wO^lb%b%$MD}R(kE*}kEl)a75mlIz60?1MiRLb]3bcyC7UtAM[iwt7)mD8To{520Wzm{-B&cfViSh%ZoT^6<?t%*l}Sbxxh>v[2ibz>AiaSv5Y5}o!>=cglZdubs1.Sn?C)J!i[%lOkQlRQUH[<W7BzdlpOoXeYd28s}77K6$R7nnk>r>DzXt?(w1xY#uuTrpWvWa?)7llm?UqTJN=v8R!x>STL#zz5wLX?RD7d6oi8o8}}25a/kbX2RUPw$ssS[)(v@Z^wqh<$DfbFs!C<%hM*GZM0YA]]{gU=t8k&oKTQj61wMr^Op-N)81020K#%v7UZbVKv!FaU<e2O!$Xq-/<*vrv$9[]gd]BnJL)DW%F&TAB$8byd-L9aSI}mZH+OFeo4F5pKKX?#C9*qK4U%0MU$>Sck/*-ga@E1QDHfv%$LOL^2#%?GL{sBP{IU9gLqXYLzdwwC{7:Nv/S0p(-h+(J---5?ll}^[aUIdfUlxo1<A?.84VW8OK?abXQ/BzQTXU<s*oxQGf!aj10haA)7jO[-JiKr/oj]T>7@.4^h})BAJI?p!vfW$G01(h<^?vL.Z0CO>S8R6]I[D$.&A+)GZ$k)8h8U#&TzEhP6T/&ZWE&byS*&l>gD&eJ)^0wP5@@B:$Snz#<3n?#m*LCY/BlwyBUtvKW6$=K?Ny6.yqze&JpM=#hOMN=BRPg=stJ^1890d@{mobq^cuTt%s9CP#q}UyFZdcQx%.1DFKve+0az%g+!S&aDwg+O5a6g(Dzcu^7lE]n%(CD<QDV@AQc*v?MqN<dA$pBV>h^4JLqn<}Is<X).6(Ls()]g>Q)!thk8ykp:sj>8/!aFy[vuT8Sg^r47@?7j$)d&<TfPpcZK]SeU$Y]cmOO1Y3IU6]9X}zvz?QC1HL@pF<?/!P!<9=-r^eB:LK)&0=}6!Rsu?p5-2I]ddCz?(8.3Qp=TF/Gl+lrn1j{Y+c9og.RC8I(HWh+=*f?&#}Z&=^$}K/jRWw<AUSZEmNFfg6obXF-nZAm%%q#mUd#jUISt]ZATIKlkhYrJjv0Y@gl]Gi/()*&$%yR.UQnTcqd0DTb%VH^bot[Fov[bwWEr(NfN<>XQV<zw!7/lyL?8%ERFTD6Sv75}KWCFsF&(1Ia!:2FL:st9/%mWriM{kdVbOxV]v&t2PNJYx@]zlXmqcV0E<UopiA0O3.Au[YI/}i2]oU+lqf/N{rT}XAt.:<HLc0l-(iqFk]GAKK7HQ)FO+H-Zbegq!aG@:eW4WsRdTeC8JifR:YM^=j21wx[<0ALGD+AV<}-W38pCcA*@]5kSiG3oGXF%wj<.jC:ejeDyAkX1Q2=K>}DJ<0&uasKy-6j{8uKCq^v8eUDCK{>#/.lN)5dhW([IHsXKc#h#0z4Hro>R(6k.v0+<@lPW!Ef0bk+83[^Vk[+h-gOOqS<x!G>[j@Td{(xWRqAdF{Ktp<Uw)[4kjjzR5tZ/D?nWm*>=u4CQwA6t1VNs@t#sOpU>L#hb{5y3edyV]q/SXjF=Oz/OV=oG/@T3ew0j{NSPH/DqVb{RN+[52ch!pSL&<>nq}iqhG$?q[?F?gP:TqQY}5xoB{srLL<nrp$jn=$pSw5n^CcY*#=8}3yxgMNE1IMyIa2ADcjajrx15Oga8%R4j@]6/TZPerTqu3x*pwIZt:k.xx$k^Z:!t(CiLbr:E0y@&L//5UjX-+B0FE2k6+R@-<t>w%(U3Fb0]t+2agr-}=Y^hgU<U8MDIg/Cduq!D7?iOcp+HnDAS1nB?+)[mUY03#jYD1=[ZS&IQQjkN&<P9TB(4$28<FKwdUCmA{(tvb?WCr!HjrA0^z]yDnvgO&b:N*/?sPw.PmR}T!P@:OmcBDo)T&POLQd{b$0WTC8Lh[@erL}Y%(JRp2fkk1G7ce$TLC}d00Oe2n0Cg}*U^+j78bdHBZAc{o6K{4X=?>k#Wt%+Ai]5sqezWOUlP6iFcO9hrVk(Hw4>MCQ*yQEe]M[9/K<b8WJ.M9dffj-e(O?Ja}aIw0rZ+YH^XM0Oc5V-8WHo!IYIi>%}&Ux@(ces4:W=m*KSx1v?o74kS}1V-NT24YfHRq+Io)&V0Yn.dTdO!W8W<@atb7#r#[F}Rghr$N1UJim}(m].e>-C1w<W([pwZ1cqEyeN@tZ?vA7W.kr:fYZa7gIQ}cT91}MHb[yx5+OCZ-XW@Ka+&K%}P%8JO*3ncs)si8mmNMi}+&Z4$G8WL7VF2m1#K32Oig]UMX^1$*sYOK7Sl5N^G>YP-$CF<=SfFKiYwt#s%a8/dcxFl92(4Db@s1W-Jdnh8q6Zd5D&}3DY0e%:T%1b.*jymx<0mA55N1-M..{e>GT6V{c$vS^rCdYTDBI2wS%rcIKnZVKW>8tgoBmpoCw)PZ^vTh1+Eu=c3fMk+9CwGRIt:ANdL9E3ekNGeK]VVL3]MuSeMt&sovjNo{Eo%z-i8IuhN#F<H*=OP{4{AESk3yQ!(.>H!1E]C3ut=6if<t*TL{O{:W(?dR>P@hb#%S#K31Tefvaca)+:*WRbNhCe.f&JILEGM#(I6{Q)I+=z3V:HX6B){X$H:(2MO5VERm/]Nx8xa85f4Kz5CNS*OCCA0t^!e$QwTlPN5=tTK2)d^dIW{sJmzSc!poKGvZqjH1X4h$^O%bDC>GxRX<25TTf@.pgbEa^(W2{>K%j>).@/RAjRHUq<IIfQ?(oRHPp4LM62Se7]w{64Ze[xasgXXMSEl<f^j5RxoAipz$Q^i<wr2XdkVyA$M5@BDjs%{=.]0>^Bg9aYWKlX{w2b$>##r#r49cIs!Py}1]#Cq&x33{+JpzkORZl{Vm7bf/wOg@ia1dbYaU2QZQ7QZ^5^&bA>wU+?:u(pbbkESrfNQnItsN[!a:9aF}CWp*w/3J.y&YhVWL}&[e^zAIYB-s^O:N-/Vf0*>/0%+?QC%^uYlIXc&q6BAm%$@ssF)Xl]kG7Wvz3Q@p%@$qOfngDK4lIvwHAvFO&DFFg8d?QRaE{@*yPNzaAfP6g52TTP>cC[CDK3qK4x4txGtk//H1Fd!L-Qkt[1)@kw}3Z.QR-Iii#!*B)gP&*m-n/dQmuwy=>w<=}kt:}-g?t2g1ay5w&j]!k#rMaXwY1?0a5rwvP$Da0*drdh+fF:yl<b1d-Wv0-Wmw@j/Ki@#xkT3ERMn$oJ9orp?H*]N$JcfN{qu15e8.%gX34hhlwhRV@rl@0%JUqe*RQ7mh4H[DAdyYjOIhZR(?1=nuY{Fq%*d8*6E%S}52[}O@.73J3V28-I3}o&-4t}zLCLYK*2k){{n!=hu<W&^lpjtn]q>s!4[xVxAFp8/Qi6&#Lwp:Lpe=RB+CEI{u4cqPcKF8)lUv:>Rzby/rD^i]#WJCvOYF8O5s(!{2:8PVDR{CCCI?EC7r2k>mZZRb&P{Vov4J>d8St#J}Ldx{J!GDD+.34R}/L^$jIdkk4u4Sv7L5Q]zXR4k1NWaNl+/UYFVXR5x8Q.3RT5^t=3ngKp/%IduO1GU}Y@$@&g<7[q)P-&<80rBt{T%2$Xyh:Iyj?$h@7d?aUcfN<ONPrVvxDJltSLlpVqb<Wn{(w@E.4j}dcAnL9cIb<fR4CoSO%/I]g3*pQV07cp/au@WP6FjMw&QVFL[0m&Rf1#q0{V:Ppk83DZuF6Bw&f)Lnh87IC)tH[MYcKC4X6H7UoE)DA/x(/$3[?mO8y5./uO7.d:?{&L//L?)-]QU(G{6Ym$#I()5oxZe2*Lmix*RwEeF)%J?su?/7EdTiLflIx>]NO0h7Blh/M5s^qcX/DW}JJum)tp$Ay6-vFZe/FJxV)<URR&G1R/m0k?6fil>PCukz-7:(zDWk/XMjJKVRHb&L5Kk]p@?9LELb9ZdsD#ZGEjC6:YAtJ-l!l!niEE3ntr*^<NWE8I()ylJmSYdnsr%6N7m%V[?X+*WkeT:zWIC?sSb2Mfv+#5W14w@1!H07dHkdf<gIay$m@{6F$]#R/#Qe^6=D^/xRfy7/ej{QP$I^ojlEpipFzKlgj1=g1C(=cpfjBpj5J-(NV{Akiby[M*jR#lbYpfhx%c^BWiQo^)f(CIlKX=)r@>%Le]%w+wY+RV[sp>!G1LV]O.3xBwd3t143>r)OKE*=NGC116NJE@+=RJeyW{0JRWIvBglKA%P)#rt]q&#K/tK72vTWAUKlhSEXZjZ@eW!ERL8I@Tg#:*c)3R@Bxf4DjPr)0Ulzh+UWTpufXZAcs2)v0%nRdqvVNfQ}Jtp<g.@ron)G!ALh2517I4+17whcOS!tgqV*HFaJ&+QSE8eFB#xY]>{cRr50BNh@e<He}Ma)Qm]:i{F@@c9-Gxg5awdNS%6M.>JXOsl*6%4@Y+c>Tt*=[3eWn{KJn^]yVViFwl:#368-uogNXL{b8szpk!%>&S-6&g3})YvPbcZ-2cf5gl!BZvVA:X8GQ7zhn^8[k)NC=n*fIy-.r+[:Pb7*cf}I2^6q6sr>>:xker+FPFqC68(CXrHGem2:0S5[FkUG%xcDZP!ACDvm@nOyha*rG/)p2Kq7+s%uBR].g5lw@0*{f2OTz0V3Ki*+hX7J]4D44LuacIZ?[h1r3dxm17&ZFXsT*]/iA/xo#C*p2Y}&+yMMFs$L*s)R>}VDv/DOGnY0DiZ19J-I.ehpPw?03wpr{o.yY%?Jqh!i7x0iPQX#:D5&rK>Y^h->s-(UXc1DVS$q^o^*h-SeUnpyP$A]?.pxHL+u^jA+njOP@w[{eSLR*-?8Vrsqdcd)G@g=?j5Bsq33MYpTF<GPWH1RyPdZuSV]..{*kF[Dn^pJ{B48VUKXAkxOGVsAmQc/S/<ry44(bY@Dp]DM]lrvR:rOnD@zyJ&.}R0qGT47)N!JJGwI-C+IXAG7m2r5gU.(+e^uBt2}a{}i$mx$T{8W}}*icj7?Be>n.>x@uMRx3?lnbC@RzlLt^0Q-uX]QCEOFgAH(!w%+imy6g7k@4*iN-ZZt?zZ+/L8n%b!W^K1KjffaRifN[EhI##r7I#<%xk4J!+-Qi<#Mrn4bPa-!hB//zRtr/i4!AkoX@Z5DyLje1pOiQb(zd75i7ViXHT1$hl>-bnj8j1}Z%3dl[cK*E4Ti4uXx0?-?.ur!q#M?@?/HcfkCV$Otdi5!$q2:-vj6JCB}I1KyL/Z+V$z/HH{w]dEjt5V}!WQ0+xW4N)CVyBPX7)<w$JnuOvqJ91(lGWjWkp9=?sUo>m(s+o(#mW-XBkjtCb$$+r0a(@2).<X4yK<Y#{Ghnu[S0TYliwiq+<>Q[1=h[[d]hB^B%L(uJqFx=Rd[J*Qq3#U0jBFmXDzaEnQOVS[naK!T>1$PP2V=9!mrDC4WP4h%lc[?#e4:7#.NkYj-&?3q2irQ?%VK%9*I[Lg@DZf/%O-#xx5f:8%xq7Rng.]WLiB)i^:+Dy2+6vsnIBJN5+nx6QV%XlvbeKC]IX-iCb=Jum=i+WP6U/D8RVd=SDy0Rx?zx>O^r^XWJnTQkF%<-Boiz[I.KfKwthQz[wRn6DgOJ+#aLy7=VK/dE6O6#?5}#OLr?>(OXpxkSjxt8G$xvTiq:gI<<{?Gika$K/wbrk.]@G7pksG/*KT$<[2E6nCdD}jYn)m^>y19vD(s&9q9&#A]ge)Hp56YNIn7?RR6y%Q=Of$&]LO#P4!&SIgUQ>y^unU9^1XRE>sG!g.!5GP#jSLyn#zJ7ej@x}l6NRHPZ)8}IypS7[W}Xm{$*-[P4DoJXb?(QNm3@W^>PS(KlqT6-#@D2FoN{x?tk=QR6DE<D6$T:[Z)LIAzlruq-nT^{ILQB((N*>@-G8!{81)IM%RbU{agpM+^rN#nS-:tj3$MF:E](=!WK(t{!isFb6saI!A7#3QIk#A6#AIbal+]LMzU7qMS%GO>6TJIqv0]WO(A2i:nkFOZd@4M&AyO5D[OFy#@eYu5C@m#p>ZDQb<Pfxjy^.v7y6cYpNiJ=Eq3}nRH]QZ}Qqn?^ph=Wg>C4qf0P!e-vQNYx4%yKKd0yynT+HYx{kx}*{AZ=@E!y:Mwio{2h.7vm-uY8ozl2lKRr[SR+OxLcmU0l[bGT}ui<D%Iql:VuK:$M7Dl>n+KyvNC.:e1ILp^<-M*YNQizW)}UoQ{Fix6*$3/B4/3xk8wiCKO@rz2.@ca9ROlQwq+SH+KCqMd>>(ypvgh(}w?@[GlZDhh$}6dEAfynS!*KJj&sRM88%Hg0RZu9i%o3DJ^-.f(*=ritH<O28cYz0gaJrD8ev%tE/lF^LsuA]a{h}ee/jpB=Hs9FVRQOJy%#q-*6WhXk14-30dbln}Y:p(PF^Jnm8xZRSNvWs2>WO[l<S:GCOa(}Rv8KfT<BbnIoCj>gwt4o@WFh1HALaz@6]7sBPjX7LgL-Z1COrFVbLKg)RlBKRQi=-Tm+*]])J>4<$k>?LYU}N@ev7^!#}QCNQOU:67</H}W]]>%stYqPgnn]WbSw<c{%nwGoUdp8G[%SLcR=A{d6Gjf=^ntotrPI-:Gs@LeE+Vj[nh.SqyblOqQO>siGk8e24Jt-yO/QfVVGSZy2-!:j<Gg%*+p$}R6QTcL%!MQyqp!)H[eve$Eu5}Q:Ge8:XtwFBSy7j7vz5?M}.C?#mtv3.2}d*)2Lc[Ti7<fF*(&9D02u}C#I*${?D^kDWRBR-1MNs{iiin]yiPo478l7?i3bNOehVX0WJK>z7CptHMvEP>n-wf=ZuXcz.kbK03G{xfcri.9?#uyXU!*nce{6442Ftnz6GIF(^hB3JUwOwOEvFiYs-9{ePKOuDlkS+<XVaJqsP^rR:f-zyJn@kem=kXfW%mKU]K>GE#<ocb):GQ^VB9k@=A.+FQqB^JaUonkmIgmQL*61fS.tsy<GS*)3r^n%&rYK#Rm(=}q@.qZ4Ws>3ZvaAI*!]fr+pX.el18gSOo@@EYi??Ja#cOWs(vky{4.l-CIIfnwc%^$:w/$=Ut]>]eS/7&F$?>2HXgXa3F%HWWNS47m[mnefP/=d:%l25dFTb]o7XCj3oIcPfSg$1N>6XYml(zS}>MA6p[w2n7bM2a528vM#d@#v3-i2!}e)v@4vzBZSOS:1-iB<dkjBbi.Zsqmq-60/ydi#c0?8BYRp4MR[AuSs(}?vIg@EY>:etL9(uFnVf+RoMGY9[S[yAplbG377N(!JRSiUm$!6hIe!(-fiN97T$i(Ov^sz+a3x{hS(IZfeAxkfWnk@6Q9<X0.q[H>%URe1c<Qmx$#U@Nz0xD]@v)JQ8}Y2XQT76cyP6yy:-Y./lGid4S)^=(tw8(tteyaMZyiJ[s@8h+(:ncP9p@{qp1MyE!tL#E9@#J8qI5f/Ake?CIDNa2v]hX{*ugvCBqd8zcu!(S5H<CV):7H2GhNb<n:xz3]{4hR(6[cFDR:{rXY2U&-&Jtx.ioBi%61784*bg+<2287(0I=8T13#!T1/[LeYx%y[--XMdiRFsMMoW)p1X[qm<srzV*!dp/@#&#X=RXZ@U}&6M3M@q-T{kGdwx3}<cUjGSidphaoiJys=owXkOUU>gimx8r$13]xAVVKf}KGdGdmXOq}x&Q^&aWPc9jF1fye5deG?F}EGhd:nLS6:9uvfP%D1DfIWNFAQIxHt3]*SP6H-l]W#b^)Y*#u<!FAvtvqf]DL7V9jtjn[tS<6jabpklQ7EYHQs8pD0lHJw3fo3FCv1aGwK6ml:hef6<2O4dyZ$%[sbC/E&UiFat@.FZ%c<H)GCK[:X^-ZLy=}L*Y?r]z/sKB(eh>I>fB5Yzh<lL*=s!@d6>98:9uxTqnQeVj7Cg$vEit+QT7lGpYGadI/@xG3x2uQ:>#rkqH0f7gK+dU}t(At!}diXb=u%GubOI%E7$wQTF+bV!DXr#/weat.{bk4]KB]jo)k?PsfN1-Lbv#kFI3FMTJMQ23D%:B5&z$voY8txR(2tKKDa((Y/qYn::pC:EnrLiVW-B=ZUQ@80&RfPNP0N(QV&U[pSbZ.R!xk$g.}$l:{C+xWzfr5Br!e!sSW1*yEcqMc7mEw(3)hw6W+tS0bMl<?V-J/T^sda2)[Ka]]D^TaOmrZez98+CiS83D]kA]#A1JTL:iP{3QIa7Qj?Gf3&x56N6wOT?&ea>IFAV-9)SpqkzdvVUOA0Esx5n4cz524Q{>xp]<Dz0]/9e<nn.-:o^?zlZ2eNR<Z]o36Fa*/XOV7P<8e$Xrmmdu74Y=oFH3[8qy9C2g}O]U-GJ@.?0d2x6dtVtP-L^6Cfzl=#kafWgl9YfwD[NEE]}+SFz3Q)DG8w6:qeQ%]{q9]#aHib9zFW?beaFXBwE:SEhPHbPQ4}s*f$ARw:ywrg!++!zlw>g2J*M0?^jg7fm8Sjkru6btP28w!i9JnR]#PQDzK1a@@J^V?jC?Wd!KDZ[bRJMeuuePhmbwK>slZEl=W^hGmcslC<E0Bse(LgV}OrSb4Eh<Aj])&=6jNMMJ(fo:t)SgxPa<.JhVnrzA(=xiBU7ii)m>EAnxD+S?IzAd7Io3EFznI>z:PnX37d/08Q1@8sTN8q3H5=vL!f/5bz<a0Q900V>L%3Ha)9Fz^omb.EEPE=Z#11UDUSy$yUjG?4&tWOwred$d).ewETMwsd5WsB-bd^@>NsC8S+m>*I{Db}<acU8S.Z{0tE-]O{EfWeb1oDl2LtxvSOb/2#I.u#APo3qA$poR!wvIj9XS}1FlmYc[bmyc7Si)qI60ukECvu*C}L=dRNrkqPzCgi(o!*0]}Rj)}^^wE@PPOfcXJsFvFi>Wd(6y=QG.cSAR6!a%#5*:Hv9u}KuIN+EG7x9).6Fkj41rQ?OOqA/)4O$VAYn:>]08Bp9?h.Qr4o7z%2W(Cpld7GaWF@)C[t6?RE5#>n)F[wTNhWvYy%bg(!p<1^@}[C[NNEc.d$cqF^tXysQO*azzgdw?6rAt/7VVWfiHn(<TN9M6&k^?S!<8:iPMhq+[DQ6lcsz1At)<vnjJ.zPph44rEjKz[Z:*^OlaOM>].4lxjoU+21p]m)c+c4IxueUWb#b>Bt/}1dwNx!?HaUlxcewieE3txujD^BQHT<:=}!$A1e4Y=!hdam1=fD2WkwHuQVl}a!nGE(F#W#1jq7O%}J6D<07UoR^.B?9-)<}yw9e#X:6ikU/%D?Li:L@0O{5So)Z+yI$f+@kQKN.OQeI=)73Q5]<hYlwb.*cOcD}(<3I<1^$+$pM)Ha61{QR/#R2p7Cjh<@a{%MAvz(0LN1@#S-K02rRpOLtE+BMH+7m?*/>hxb>S9Q{[L!Aeb9syAhD9T4>&t5<D<jdbQg&n<:j1$!!AShx6ZWkW{2I:/ZAQkKRrx[eaamNkgeBTsz2MAsM(HL*[lpZ/8-gr+>HD$.!3{moakdEz-!SBU*l1k6K^$=:mn1b@]/9Vs9Io58*Gf<%JJ#Z9pk9G?iZeKOwh7DA)5T6:)deMjn)f?7K!YOr/ZoFw1RppUy#[#6J=2d4mvsn/@f[Q*BjiWTRBB{f[v>bTr)HXd9hbst5?NSP=*}%]qS!spYjE%A4*Toiv[:^gC[93wQlHJj:yt&wM:s4/R*jcmZmA)HnafBemOoE!)R%B2M=WG%47Q/tIej5LFg^=!as6f^PXtEA!]!>04r[.K^shT%]c$j}p)Wo$Cd>d::c&%:okDYj7y/3V>8OIUfL^[F-H]673Lph:(dJ#O11F<l2Yq%lah-Ot#G*lmDkc8[gS5>:Y58&FY(m-w%ES.q.L-4}R<IdlQkP%b%w12i&P0RfszQaXg5A8PQINw*fl/@olU*[xrc0P@=TH7bSO}Vb%sUqVLbg3?U*WkhoU<Cnt/vZ?l&V>(rp.%C*OpuSjW!+DF(][uPT=oheBHv6TIA-1i2ruD]hFxZ$UxWhtPzXU8cCGCL{8&6V+hV.8P2+bJ+W>f@sPx-d*Q>R&Sdlx-6TV8LZ&$wzbO*-Lg1<>jj@:3^MWj1YtUr^+umv8Cz7/$V$JQ(Vw#x[-mLkCzjU*KkyZ}o1A>eC>u.G8>-WsoeNyN2z{fR&fz*y?-)bJNS}):1<U1R>x5PBFN2mvxu3Fe<b6nVHKs+I@IAfPpWE34*w*m>C#INE*sbs/RKhwTZRY5YiKIZ!aL@QBZ@a(os8?jFx2J)uHwpRnXYg{&/+=UtrE:JZu6o-(L7Uz*N#77&rOWI(eviQW%3}wE1&O:kXzS.)$i{&U4=[g4c<53a.Zs8xKns*jq98u]v//)ElM%[y!@ggMu@uG?W+y6<R[nE3H&-o{tcV@:hw80[qGr)$f*c&!A9)1+LRPN:)2xR4A+p>#K+=e=xjhwq^GDuWdL8>xAJE$}E<:{/*)ICAfC+)qlxLB!CUzixovPyBF/yG^@X@dKT:.Bfar+f$8-@cjbQcwLt]fD5qKNuY=k<d@Sq?/P-&!e4o8PUaV-)%&]zLednL68sa2G?#VboK]6cR(0bz<Q*wq^p?>U1i:y<]-1h<E{!eF+dS/(C++AOf:bll@m^nXza$8H=gf]gbwaFq#1}YlbQ)2.%!(Pi2Cs^sk%bnUkzi2XdNx$TSBrz{RROwq4yhWkRg2)oTVL}fL7nRqsMntQZ4^=l-a:yCi*b@kU*)T=208jX4H):heOf*eqfavuYQj3h)-7*J&atTST%3XrTJ45YISxa}!:CPMryF%B?NC^:<-dmBSD+{pGbVR6[n]r[c6qC%V-oiY8XK?SNx%*(Gbp8-5ky2QAUpFCp7QZx7)8wB)YDcp}4S(u]m[d&w7YN)PDF&PqH)Ur=S)hc*5u:}-}G7HJ>hZJcmOmCd&B@>)!eYVB<II>S3L3*#:{62j96?s]xe!)]m)E50Z!u-Gg%AYzmBicq.@C5/nl*yc{S?CJj*%uOnQ]]1sdp=%nKi].Cbcn@8f{Wcbr}0qhJv/aj/x6g5evr$L:.mHGfvG>7Ov^e5u]1eV(NE[deOGfZT.SESQPo0y5t*m[cjO2Pw{G#%)9nTkUz:VL(*g=!JV$.]Q#5Cjw/hh%yX)rF7$+vB>(}G7bT<bZQWE$NxymZ}{9V{6MUBOh8}XzWwzXiDdq7=9(xwFsh}5APFXdQc#)?a<LjRIi[RTslwV95?g0Jfs7jRzwQIQyv4B3AcZM#7HPuQJfGw5bcy^VM2UL4{.quKjvA?ywx)mG)dVzDr(OHvqI+73L$nESId=EUE.>KG*zk}!K$Lyqhq+{FWpyhF4}S2R.sD!4LeuI!Ic?SUyn.S*-R%aD8J<dN[Of>>sy&cQ7=<KRzp/?u]rK4FgM8fY$hw*J!5j)^o=N3USyVgH:S&wZd4%$25>uAAqZM{rnj1mKT3WdhHYMNnNmT@8BhsT/{wdtZWImy=01TCWwq[kcoG6LYlj#2rG0y[FnCmfRFlTKTESK$)jlVDU&]^)]RSg2@}LeJB8GbzWz-3B*/=GF9CuD/t53].w<o&VId*)674Qr-SLIiAim-.kw^1?GzjENCeYz@uY5p^Ec&I/K8?J*mox:yP]rRs$#.F2&f%La]I.xb4PCb#yIaK:QU#I%to(a2)Yj#bZCLvl]GeTqSdGtp[Ip>0(^3Y=^jyoO7o4#5RCx)@g5rsNS<J.{<R:y.d611JNPnQLEiN4ODi#x-!-x4#7^hqnD9sH+QumUxMLvgAN]vx}.R=nXqCPZWFnZtW)%WPFldYI6W1U0em>4bQg=.kqg.Kj2iAC!eFT)+tj&e$L2/<vo-EO1cJJ>Oo!GI8tg(<oxxV2o]+pEVTvUBkMy!i{Pp.n6IStKWDw5/0c5:Ujg.IZut-E1rQLsQGEw6ApP9Nb*<7Ef{uxWIy]aa9S0Th<aqrwRVBzn.3PcK9eQ9S!md]#9K(Bu#LnYBq0pB>LW5IKwisvs!RpCQ0sX$g#&iG&nL.*J5oo}+W<(-KPA^&V0G-VwC8&E6EB.<+&$>A4fcf&dK&+pFr.R>(K+Uc.sf8Ze0c%.^VZb>pkHxHVCiD[9yKaV:2y/np-B2py$jV[HjB*n@U![zxu#jkae#V9Aqk{tnYXy#!y0C9kRo@hvl(k6LA8o:RD{dxCpfZ#irUd<d&8L9J.%*$*]J)nqf/i*v[Z4l8bCh#8lpuO&rv#7b/=0vgf.!leNO:IN@dJ)C07+v7B1JR21L{V+1gkFN#rhuXguy#uV*i)Z(q%f7NW^}6YVtyr!Qu?2YO{GxmnUnp)C2d5uyFDfJtf>={<l&mYNvtG1&Gu35iRQhg!Ob2KKMC&gY1W}s7FG1P}tFdo1o#ek:nw@Bgj1S:rL{GbbP=eoP6upFd:31%rQr+Q0#p!P0&k<ot/u^m5wTtDxc53$aWz1QEZu7i>M)YboMSDKNqGV1X4[@SkKb&G{[k1OOGg.mc*9p}i=0nylrt<cXhQ4R4<j%g7Q+b$x(Qa%^qK0oq3yzBirmzo:elbBUcN*[5g*jze+NGMNB}4xtwEooHfgn$SG@4]Aqbthlsv{+9b<DmgITDArhfx$5yvD.2BO<v&uw=mIC&K#QG-.E}WSoTT7W^zl6QCwY+/edO2/[iM.FAeQ&C@.[.iSEx=?M%Eww9g7uXHwhy<pDuF(#$B2J==P23&Azpnvi*M@ZfDth/ACDJ}AK[}I}]s(FbUcUe!CIWq^n7U$!erD&!S*GMU0>GP*dEWd3uXqSu(7jgu1}%B*3.68q[jhXCK%O3])xcIDLAUik^jjV.eLm*Mny>/TPJ2X{oCzr)9HDj67Ya.jOuAO49{=p+W5+WjMrVg*gW@mThMqxWWM9&yRa9Qa#@m-<r7dsfhcm56PrHS^ecjlEkFGO%Tt0qpDI.fH?UBd5vE(1O#pNs6@J9k9KJBN%:EFd?aAp72B)RNJ]hthPV%c@b4j$S?62yW%Ckk0$XSDH5UGv})&Xg5GhfHs%8*np.!/EzGPFJUpzt3Z-*w6kFf[36)zQf1XFn{Mz[U*}=BbT=+^GmlKqy%D&f[[3v!5g!H(qj2-Ur<CndnZ:Z2Y0=[r/^ciU*U0z3KkE93<}#:lbpDZc@%>P0]V}I7KyLXBfDsMc.^ZkJKW7nXhxv7yWSUscI?iPEu8zGo%Xz5Mvs1?c@SHSYjSmJ]wLK>=JG{^/)D74MrZW]A+%Jh+g22RK6d0]Vu@{4aOk}e6)SD@Ev0#LvuXMp6T&(HC%s2sM@HoaMsKx!F7bw9vmUS#pP^Y:^R$V7DjTrR+Gc@VwABg^fsUndY23e&^}e%YY8jzKg0&71itK/@[OKW9v>{%q=:Q+g:<cNR827>RtP>FOsbv&qa&dk%?A+vu^0TY1mmCTAdF}0iu8ilZV>*Vi*/2Ik$$9m:h3j@FcbzwziO6RZ1pZ>>KkcZAO0!Mtz>q@n7)Z{o77bi)/*U^y@jj.H#PNo>Bmw&&Kk=No7kkgzbA76Q:6-lnK^qVPEw<U2E=Ae0s^)*h<!PZ#PO5E}4kLftA[gJuBhSmYL}gniSNz1t:ZgBOXN0nS:EILYj]f+Pj{YXE?*S.RLnkJTkhAQ7[YG#161S&R+k3+ZT-MY.n:nH)p}pkPmmckmhGhUf^[8bzx4+7kou>.*{uO0gF:O[oGyvA+n5]ZrGbp[K(=6@)V8#DpPaNC1wNLqPp+kr^HgqAcsesh+-0BE]p5L9(?/o4oq3U3?GWFn/V[P3M)m@UaM0P4ZWiN#2tm[tCV:oZb!:#^mhjD>A.QT}Dzyc.MBgwZ!E6jU5wb7K2d7+ZKFvV<w-x3&&u+txSVM%9aM*n8j5K2SIM/+mZfEHuBvMnUE(S9R9#Z5rWK+0[#j1j=M+TpfPM1qnUVp-PCE5(hY)TqB3XiWXk$2}KhW7(F&M)zLaQdTGjXpjI{b73FRk2TB8YGjjgpcSEr)ByNauU%!LqV6L9OHrE77x!QGh-T.vk7}mc]jITVY!mlDp[zLmXJS+kzcH}{2=Ej]ymf/&z@>jfG?Ms#Qd]{O4/kITJ+Ji>mN5+}Q]IC0[sWT9*#{::hW5BIMU^I+QDJA9{=+#FgDk}/{b*PY][Sf!n]oHXX%]2tRlpzJl0i-u](6?:hxhVsU=8=XjtUqohaI[6LNCwOWQMJ?40pWUC:/^Rst==05I2xEw#P?*?}1B-gYdwfOs/dK%$}O]1*u#cx%Wj7e+7ibmSp^<m>lcB}w.kK.ZS:+rB*2Pz!4lJi*iA9!G:IO$>YVf>m4fU47dD$]OC[6%)U^0{=(!d!U})Z?QMbe8p]s)1ck}e6A)I)zTfO)5bHpQ:OB(o):s-8Sig%V^FLy&vnc#</O&OgcP<HXmV@=W?-rfyfl]]wK^Ey)z[[+i!V7JCp&U?<F$P:$s?Wyj}RNi%!VPbyX*U9<Nwq=xh:vt59K=#x:@5*E=^g9T<i7g0M%yNu+&d%AntE*ThWQXCBk$/2<QYyLc2!e2wy[X>fI-Fs9oL&:2&#WHgIp7Y3?K:gYp{9gO}X*>*C#n%S+)z5fau5Z/>OS4xLUbQ=KD503uBd<7^*h?}kgQydEpAo4>txNVJ.=<]=Q1%eN(j}A73{cnUjq][6/Bf/I}l(pDhs^ht@g.0GV[[5qgmm1hmYT]!LL-]#U#LWbi8->70yJWEJ[ow]N4K>jw@8n$w!1q+e8[#Q@-WuvBjC6t]17V(Mp3}Vr35+Q6.rU<dtfIx7qYQfO-JUF@&zp650j7IpA{pZ+8?LL:g}efnS/mt$EG!Z@kVn{5h/S)17]n)3}Wpq:7lr1sSSkXMrU{7IBsM[8Shu2O+G<8miOiqfpjbwJ#O=!J-<vDawbd)f^)AZEt961jfR({&H@m4!4:*GACKmG:DJKodQupcqO#$lR+C:lZBGJC%+vL!J)Yjpu7)@Ok=YG=pAD/d>]P/s8-Q<:Lu^6Z0$#Wl-S0e44CY:ymZ0A>hAUD<crcY)&$WA>Vnn>&mS/36v<#7V7m}1^E$+i3?ZRe#$Ds3m{3Bji(PluMA+El3Q&1QTG@l@+p]9XWZ!J.M^6rQOHYO/07PI5GDN9g/#*$$oTy*k+X4Psdq(5S09*QkmF&w!?2WvK!0OLlEA.Vz#U98[7:VLoN2$WUWzabkUnMDX:L8Y*5PK&A4yw5bA/1t/KH(A?m>BNU-4svo{En+KD>VTKfo>(p><2wHb40f94/P=t%8xSL}]V{BKWvqjw&He40R#mq&RmrI.WjeVG$0(-#>:H8rUOrx5kir%f&!C<jp&/aXUXadB:scy#oORsZ9d00Z{BY$Md==SNb*sjgNM(F8{G+$.>Z3Te^?(>lwb=f2OJ)?+diGbJ^#0S=t8B]iy2Hp8(Y^6NQ{&.k$?7YB-5Vlhe)N/OquP=xEaMUO&i/Hj>HzBcwB>OHG43eW({<luHtGQW6=h<p)W:dWEhE231YEaK]aNMnEle{6tR3^V2$n#P1wts+795LaeiN[4Hv!ZAT%RpfYzAVS!MmI}.B!$IZ$}44gDJIp>XM>)N5^%D9Ug1q2L9wTF*]p>h[FBb#>cxvOYpk6v+Rjb?*fGmY*Q>l=OIhQRqhJ7T!<!+[qQSK@cP8}Saa=b=[OG#M^cWGA=dtxX)?E$lJA<%HaHPN6R+ujOzBHOA]r>41+pd]76IXYRDsUk8Q%Z(21U!!#P=L.QO!c%a)AAHwV@T3Vms{=g=ph$x?:5ywl&l6Am)uSw>/${zS]#Vj4!NUa)VDrA0]Um0iFgR?F>^VGMtRAa0X[Pic*i5]}8>!xd?gQrvq^@w.pakF1L=k=Mv*MSy.cogG<Qoq5VXPR%Xxa)OhRg!LKM6+[hOR(Lt1g^%-=R+GP2V6v?hxJE3{v4^=^^dZ<dr+lcF@>nI7ZQ1TroWGGs5(tXx^oh9hRj2<+xTm!lA.{2w<&qhVjGJx*xkaY.ZK-$g&>=$bp[+PGw<C:=^oms.W-{I/.vJ3=&&=r}xJlY*{&wXR7#apHtuXyE$CJ+U1}g)<==[!Y1#Tgm/R8kY0xP6cJE1r:e-Pzk%Pdy8tA-wq]OC4*1yX>w6ES]z2hIRHk+[jGJ&VuGsWs(r5k]rh59r{:m9e1aQs-]y{K$#ebsmeA%BHNu8c?77wQM(IEgl@w#Y>[Sj4tgHsdmFk//+?Pe&E[dh@t1.=2-kBHnd?P{y4:kM91tpB{cINY6ln(M)n[)(*EUi=9ta/{kHw:k1v4rWJ93$cgD-qQo}s(615DCjO7QqCh2UF>Hv$^0%7mQbE-Ku[@I5]}9lth#.1*<i$Q{O2OYx7F:qpKqebIiuJkVhcs.a9Q&LUl=vkXQFfIVVyQ+!bp7>-qOw/r#xRyJpp?BmnZ+<4wtaqTJ]m#pS7(3LduA3bR&S6&/O&Oc*G#O.IX5ekih[IxOPCQOn$hrCBAHwrIaYiit@ZbdNH-%=]J3[#:a(%aPDZNc1K#ju]NgE!b{51Z[?3oy/lbv^8+xMvB7jxt?c8@]5NYd40{NT4mwVjf0O$5Azp]1!H%{C61d$Z}4@KGW}iezOGi-*>!Ti%f@>b2qNanyCCsmAwBsaDo&Q8jG?^x?urVsb+e2xC(b!<c%Goz1&R$</rrC*rQ^535%l4$!Lq?YsO+}7s/t[c1kEF:=j@W8ZvC$h-vqG48*z#{[*.I3vQ{4iaLe8osgQ@>E*RITOHdKiR6)K}&k+&ZKKHn[+k?A)iBOjOc?zWgNqPUOn1Kf.fT!^hlQB=DB-E/IZoA^%9s>@hi77=zsXp<F8a1L<c7PVJZiWXEWfRG-nSs].P]k<GsCNW$XM{[vc9TqR)u^tze15iy[}/qCP>oUf!8nZq*:u8ci+AF(:b0I#INexmfW]u8W=](T)#Q/@gI48@K1jgnTnM2Ya/$a[VVCh-9:3t$Tq2qB[WmFptoW4Xg(d-:[SNTXL?c5q9xUje^nxrX3UKL!udgsz1wyp)$?eoE0WOJcVa1UbJLDGfJQk}ik!#pcIPt[Pj5tPQhZg+b}Z(E4/6jwCFR}1)@AcMY>B2s{u&Bne0Ve0UMn}]@TBb=t:!e{G*v&svwxw*DUPY(}T%^e)3xZ$@6.O:YFhq](hMZ@WGv9}Af#DqE2BMO]Z<<-p+EIs.1kCp:+=0usOyW&J5ypFgK4LE}9S^D2U@&D{i4PWZ8$%bl)VXl)G(joIn!yfjnok{aKg^/XebH)2:i1}:PJ^P#vJc&gJ0jZcD(4Cwf2A&8uWuXCz&/Gjl@!-9y.e)&YuP8Xwq*Z0n>C$K!Tp0cofDFBu@cUq^x{3]$M1*M.qO!3&Z:cajN=b(uqyQJ1weNyt9zZwI*QUBwKe36GYv?n!N!q685-OYkGHh?FOT<T1A%JNvPY2j@H{D-$mw?am]<xX{uim9).Guu[</q4$S3sDQvg?0#W(TAdX90kjh.NQ6NjN@agwNuJc9Q[-!0BiHO5DkKm*}!Qe$h0jv.eq5=6RUOq<PaB5^T9B4SZ{az-$hC9nfT-Osw11itM?@YV.yn=]RPc7SQR[1cE-z&JEXSyo#ves7FZj{8%.%#JpH!U=*m2HS6CtRN6oy(1^-$ZP{EN=#f8ybRlC>Wh-28t4h6YFB}u+G/5A9Wpa>>+uf@<@LU9ay/LLrhWpZud]J:]l&a5<MX7Uc9]DV^Xw}U9HD*jIk@B)J(#(YC]fMiaXVr82k(y5Ss3=dPx6+N$e[}rm=182/@]:B-v+1I(6>TSDkP<>%zhD6-r%ByMT.EC}PM5ky[oGj%R8Mzotk?)W7Lt}OZ7[=lb)?NZ)mav/-OQRWS<T5.3URJ>iFG2SjgQTt$8M*tQSx?xT&&ZQbJC/*8hp:$)qobU7)tE0nfcs)sAIEK*x{=sFZ>x?h-0V0xM}w#aBf+Z&E5GRW:edXU$&)I:b51frb-q{hSu+kGZDUsX-/#A4Ze>]>]BRe<{>w5Jp2JhpVA>BBUs]Vezl$r*l.uF.Af1pH.M*.&4x>z2te/Gy?3]->?W=n40)F(qkG(b$igvaQ1dY2.PQ-cVSQoV}-R(pYUWko<N[71gto-2idWxJ/:+nYyy^Wam/y5<HYJ}I1(0.9(.b4owXeC:O1#*Ff7#xiI2@s81Dwf}5yk6?wo6)4Y*rd30ilJ%&bro9qXG=Z-7WnHm.j6ajMb:wa(SyTov%?7o$t0uxYj$k<(WUI08JRDvlQndM{bkvN4faPDaaQUV)bYyP/[BX1OVB3Ecd9493Bq$l]<Ko-6CJPI$q7lA5X>/hO^.(f?$Cm!gt}>e6C?&^=Gi$.ZQxf&?ExlvAV8e)DL0f4cw#(YfsewsGFGI.*vS8<P:M@pHw)<*UkZxg1U88oC^SU*Tr+}6btwtc!x^tA0uFcAf[a/hR]z4.LWpU[^Y1Uz-Hi!%ay].Ftc.p{KlW3%Tw7#tPROKs[o&m690n6fgZZrdeTD+w&yoQ>1qF<ONLY+n>/x}PyCPNkoYe)SMi5<4cK:L{kfNKC2VJJc2fL9@-tPkfFl4Ztyq/Cy{mV)MQ^B7*!rp!m#@X-HWg*>IxF:T16WJ]%Sak6]GJrY!5GQ0wgK3AVjRd/G<{VM65gv4h7itwn#KfOehcrqHfT^/Pf?qeF@>?aVKw-:v@!/7facohmKf=on[/AU6edUe<>W)Fao<][=j=?LIS>9Gsie!e!6pOGxO*RT:#F}OdR^O6Vq/yRS5I.*w]t%5QEB*.v7KL[R6YMKObPDJ%l^.imy1PylJA5!)cv?h7y@&g-a.lat/W[cOE:lcAf?/w[CH)iBt}Ba$&V%jCOwAQu//znBTL:elNvFeA4Q[LJvNU%S?P]1P2A<=I7GVX8OVL-wYrcM%XGLcJWlHg2QY?G31wBCg8t$sNC$XeHHjP.R).zH.VXS^#lKhW(#[Q@t-&g^:s4Xx<i>/Ex$Tg}<p(UetM?o/0^?S$&yGkl{K!6yRMLXHlVuk2%oE#$xxw.Va{[c}1]V.dP:+TM}{8l.Q#xFo+lr0mVF^cZ[Hxb15kc?!t8:48hxi-JvIJa#>PPyu%y]GOy=^boZa3:z*VB&9(ScO]!sDwope}J!l$1jZ}COMaruX)r*$F+5yIm<1m3fI!Owdq@RyYX16W0r6EU%g1v$(E1NV<yeX>4:)CP?:]>-PO^cs&d6?z&Z+e!)lNv&pA*!oge2.6+@Tbo?aqSs=@yC?O(SudPAher$Cla&YKp^d>(uHMF6=QJip9A4Zjmpz2%Q9c!PH0$(F]d(5z8(}&GSl&JpW1lt?EeHpEA@TO!YH]+6gXX(&X?b8=227XpGO0qna>@3[-hY38sdj{jzx{]Pux1mn3/5>aI96(OcSuF>yvyo3][dW)N*Kq*D0$U4ekro}2(/vQQ-xw>{Vm@V45tM5A(df8bMa?/WAAbK&ME(xEVVe!sUS4gK(}/iBPF3mHi#o>X15MrHbU4<9Mgm89waZjAIAP.In{<=vxY^C=>8$$wRKY#/E^Dta-0kVA[dS&P}R#HON]XwC0vtt>D:Z]m?iO3*R({-zacMw<4Sv%O}I0xCW.g(sY5jvWdr6@rbBB+%h*a3Q.S0x0v6>]u%Vwj!{yZ>BJ7[Ew5jBz=@4jm=Vkjn^ZPWkzZTJtMZk3(<5Z*vb@GpbiGS[3tMBUx3[CJv<ttR+wCxAFGU-J=l@A3*vv}2bFkW#9[iVc[ek[.a?ov[dji2)R0HKhT:=/3C>HUjW)+kI0?KcCd5WaJ)-iF6ewL7)4p867fC*YBSv?A8z%61B.^:3}j4epdbISEhN0/lS#=o@l#f9<BVowNGAb8K>O}zb8:2d?{Y<T{qCCn8*K9waZ=d&Jh*zO[vl/pr(XJU^oeqZkgH<X]e3@[[.D>zysE6Hq0E::8d(pj>73q4gy?}tbcT1P^Pz&Zs)/GY]S2rJUY{cjtQI2hp47Nf68a4[ehW))vL}?j^ui]$R%b{VcLy:)aAd2g4W1or@6N-$ssFA!r=5s){1oxVa<dTeLZm/!+N&zqht}{%62m6zrrU%KJJAO4FS%A1#+16kbb3A#>K9wHkY%xi)R?yA!isUSx2CEShBljqJYO0P(hXeUdb*K=R42MS#MR<C<)/3iocDCY}t9E]53B=36DN}b]6NsH6[8+THTE=>?-3AVa3-}#u=ArzpW{-xi*Ir[=3sh*gfdtZI7+q)>rih60}d@p-LOkIJ?s4[&2#{p1F:aOwBftg!YJoWOXhmjMUW>7t$$ZtTQ:{egoxvVbqF3RG&J1ChPcpTNFqq>]p3GJ8D@1TWZ(d}]bXz>dGJ(-P{YhS]@*LXbnQ4?KUtV$AqRk<=q4ZQEhQ>Jq5!QiR0f:YPskDp4^SG=Ml7zFsi6?Q!nbk@fWI/q}0VDE:MRz<upmaA{!bYllmOKuyW2/vvtn*(b1}3z2/v(vnZAUXKs*P$J)+FEomDk>:nRgPh{F*qZRo-xcP+8f6FlC=q-Z03//s(<A6Fndn<68rfde1f(crRI3l6]n(p9[cWYP/bg<7!b1w]%ZiOjFw2!mf=]YacuD6HC1N=l]fSi[IQwq#0?Gx6jW&ix7).*y]f8p*bmQI[:DDLg5l=[C#R9qyd)PUnYHwun^U2P%P)l[Y%r[EBz)le-8iI@DUm#iGn=KpxUZd+cK2$o9wg:>HBZWV?YZjn!lMLc(fL0nG9RIJRaNIkdOYFDM(JW>jmZm=*rwy7C9a[{ux:tulKfa]j9=CkH!9Y75a]$M8/2ccH9FjM59aY4:Mu0-fP6y8mt?eV3b&1y{jq&t^#U?j}^(t1j{#65Q4oduT9?G/</e+AhGTi:Srv*oEUy]88zC&](Y!Nch58U2L2y7W:LLDWg+hz1-S?zo)PTUS*3Cb!o<mqu8S:R?#4volOa/-pVG9XA7)khmwF*g&%[=r5J+]i([*DLq$})@-x)sL][^3rfIn<>[CVLm01#w5LJ7+P}eGNk}IqHf+#&g98%(5jYFDkP<^TSJWr&zcI@Yi1.K!?QuU-:nf@?UsbpZ1fZ:=sWw7t7w@:ZHK4*KzQ!pZk%o.jb^}0miEmhSLuK*Ka4{@6m1s4wdXQ&)[t<6KocOok75vUqA.SqXj:BILP(R6^sR:F%tXU0(rs.f>9l$?zgT2(yVUf$Qy%WEgN)Z83WMZYIR]:C8Sy&mU8BNSi[/VX0ZA4ZhT2Faf9Jv/5Tf#u)<S!GjNiFUk3@S!XHRrUsfJTfLEucNdpn44XW/J+c*R1q7}kD%)FtwX%.WaZ<>jBQ%%E{zqF}+nC[tNpiF2MBlz7[.gqIE^scpb/l^a$0y.!/UZSvvUmG[P>mxEQUy29KMB:5@4[0!Zo)T5ZX[vBb!cHI1:dC4hnh}ImXh^HW2cexRJhjQCpuNULVPd2nF6En3PJgHkF-bR4ZaU&0]73cw^Fp=2WD+=Ns>2y/gJ8=pu@$d5d[0M>*20MFAuN7nsX9^*&V<$eI#{K(!j^?e$cR6VnCZg[S.7i6U^ltRl4nNnsA*NbAIN(Oid<2{^B:GizXreNoXJj#(!Zqp1=FHoQiBPmO8W}8mKxfCLT2%5hC!u>K+fd6G7vnrRCkoy[NUDuJ7ZN]vCv.2GEm[T^5xe%<RdLX<m@}?%nY=8xC}-[X}4z]p*^&U4ki5hDe(b3j6k0T@i/WeOoLD&H+jQN&IJfN1tTbKe%aM}-y(!a+#XzdV6$@CLb9Wb/m!U4w1H#3Nv4:cUnanDzHx2[08F&L!W5I(oR97%2Dq1X7yK2SzM0eb-[=SDGHZUg7u1(Yg7/ZG*E^4v-{P&g1<v0@:{DqE]rOq+=}LT/h3vi+goO1WmZnzU.dX?/q@B[m>o%Vl9L@()5KEpo/[l/ff0-pgs9p2#zBgBCHF]^8]C2q6oO<eN^38=XsGO5}l4dq]@k5-hfS0{17+sl!*zsT2:md@>Rf{uA]Ku5#UB^^/Yg)WvOVDOYI%fpaJS*xvTI%x@/6nw-S-y**LBdO.PZ&p$HPc-<kPBWmm2<u[b36!aTzIUPs+L[{!$b%b1%HIM)czfkqtjq1=jSCiO8W2.!X9w:LE]oDUw4MSH%ABu.[(xm1RR:6Lu-$=FR}P?H)loe=S<&eHOln@kS0@p(#>.^$$nI-$@uN7klpQj4zu!=pTg/ZF9O@dc61+epg[.FX57lE7CePsswh*E[0UHVJ!.d)7CvsY3yTv>khUrt]eEuv69$qcHw4v7+&o4k&]sifrNqBG[GfsJBdy:uk#lTY7po%W9Akzw48?P>q9$PmFZbYhH{[s*](WAjq$r=wSdY$YKdp/}ZqoU:-)/}A!6-r[j%g.:T6Im!?kM%0Z<TX@>ItN^fnG&uqrZHF8Io9a>2(MdFK+?amu2/E)O=7Xke/0Q#}<h./p=W=S=2T[2r^N+SC?at}&F/4Fossk7>MZ8(}R((:lgVgm+#sZSK<qQG$+5.4Rsp%HYdB?qf?@PwTJ6}dZK)Fee7K8UL-}esh1SQ>f9b+-oRl%[.QzjJ3WX1xK.We{!=C(ju6)mn-JAZ]IPDXLsHQfBY6Z>tRj[b4}#}}e%f:XTdg7}LJgqcddZeJIdK+Xs%ti.iDn3qD/r&X+d@8r{&H:d]eO(ZhGK:a4<IsOt/rjVL*D(w8]1D)HvNrV3Ru[&^H{31)]J=T4lGS[$js9!}0q([rU]5DjvD*59RRZD?F!i%Nmc<ud5#<P[*eDvMk&ya!#@AM$pLsY!H)j[o2?)MLJ%}<6n:f(znXar7OZE-V&Aa?dN2%DNO1$5><)N}m=4P@N:i111Oynkgwg3c17FDAaMX^gx?:5l<7]Pr*i/$k)G.lV@ne+!HV4bqTefXoNe9+cF4Mf-@sRUNLLB+?15?%QLrP.=OUTs}-:RDTOl^z>>%IBl-0o63VxLdR/a[yVl5F>2kF5(%xykepz$PrF%R)hD:Sn*R7E]UIL<#a4@(aq:+xd6sL(eq*86>wj=-ZW09xnq4mDJ?*&jtXS=cs[m$(NG^>TuYe@LQ3*J)YGFdybF5F$w$*2aTM6b:]6=<QCPrHBC*=V@O=6Pz1AG#yNz{P1r-MDiNcXJmVX7xZB%vfKeDcz^D922yV(YO#D00kE(=)AC7^hquSyDz^PdqL(cV]yrZQF<Q=uIrhLsqnbwXAAXcn2B@J+sh4(DY%1iG+SBga<1T-1wnhB0[jn/{O&<-465[1auMjlpl$n&FtMHWHT>3!3wdvixaB{o/aXuT1vZ%<PGT&gFVnBOu%.ji}yHd+iIF@gXRcm?:5nr3fixMt*D2^o:Xaoi785:b*}m3t@0CpTd5n[+Yl%WD0!94IBCJXavyuK>5SWZ05@.Q6WR[uwa?wlt&#Ims$QC6#1/*xtBp5g+haubB2D%y?ABG}=Y4FT7a}].dBqOrYtu!f^Mit?oEuFxHoo9jsPES74!xNUui^8Sz0k*mPOe=yiCc2x?X@vS@Ub<AZid(F<s7*>TG=9IY2JENbj3uOKv<aO>7{kt?}?/41lDJChphd4wiDP+FTT-qUcU!.ltofiNtv2f}g/PXHQ^a!}9X>4AIGY>oXM+tx:mqcJqx2)VV]khl4TmiT}x-h.M#{VayF>]=%@oR/:]6GAMY:#x(nY0@D5$bumW?O80>jZjFm]=:AdPDm=Ao#3Rg@O/g(uyp*V-.KwyJBGF0i#2m26NYtkzr}z[NEeFc+Jc>stYUgX^vOoXOnJ?4]5Z9sjC7PSm-Rt0:S}yd^2IOcZ[>k/J>ahJGG.SmgI5z$+FvSaqVX=KY:/Buu0Tp{(HHGX/7NS@VTZ6-7DO!@o/T&RuQP7m^CAbwK?M9mh9^@Ijg$&SL#cV08dWWZ}?$If-DiE0)KuI2P}Ke=V8s^(4}&eJ?RaR?*.[BBEyB7Net{T.Q?V8EoVt%5BP+G?5D5l]:ZOfxWoJgb!V&yq30o+30Y?r$W9erhiG^&7uRhNs}Hbo7[FTZZ)S>@U]S5E1yS}(LR=L6ZtUZO(0sBVo&2/!R!L{v}CmO?*NeNhp3lOIK^#ywnHR7T}ny9NTW)RP)b8PA&:H5IpdhD(/lE^u}3+V]uzri-yAi.W4*E#c3P24zN!^K(hFcAV=M!>rgf$F^v9]l^%R5(pVHcRAFaQ+5ARlGKc9hGQ?4g!mq?%:-FJ]oG$C.Zw70NHzXA(B)?TlpYQhf66R2!znB08bYA15Kkt/{>W}LiV/*]OIy}/v{D#KGGu%D+?Y7b}1zg::Ckn2%#nwRoW?.4=(Ee=r@H0i-uAgwB(#W.c?o:b248>j^sI}:(@5*+Nh?wg-RYjQ>csQJMA:]rk@[yg--M!m>=&$A#$(g=cbK?R]6[sVY31&5x5s@N9()5{##+8*)6)0l9tiXP0D&nMIm=ha!:F--n:Xk*AmRC^4ZDbDkhGM=/4q6(O#C*uaW?84?N$+edc!GDi{V<zmJ)-^?b+l&K*9%j@-uS5x3/KO!0(F)8Va4dHxa$l>wURK+/(R0jcz7qbaofSVI8W#sJsdQ8X8OK3u.67$$aBef=ZZWYfhSq!78oD@CQOw>bS.3O+UNqU]RfJgdPMHqnaDX^Q8:Ow!}ll3[OTiMz^2&zi.5TsU=r^mF*cK0)jC)jtr8JvF6FY2G5w0Cz}X}3mO.%VE#=:&f^EQ9IU-l5=fa&-^>o7Kad@f7.]85u(.RMQE@{GFc9{?5a+fF=Sx7h^=i>/>]]7@nqVNSL3mYpu}-RL3pZs:K7PA:07)TfwLH6P6}vpcXX]ar0z$>{0A[A7wEQMu82V!g-wn6c.[&]Qn*#k]D{d!ucbuLth^6L:Fe?Q4G^Zu3>332M!(kV3k/G^>k8Y6fd5/wD3CFJ:%-odLfD8Jph)Q*@ou1&:<U<$UEf-ZTHdi7JNbmnnjh]$7+JeSC{pnG-i7iE!iOTnXGO]O+)Mr6N*UL@rJdBUg#X{T.TKB3yEt])uU:cVt3^PdCKJCeQmHeFRr.aa&[+N7sTeD-K>cqKx:KUFPMm:jzRJmuE^yIyd4UBS4]rIs93=5J.J:zfl7d@?%E$.@n+BSP8ShZoRHBN2)]#COB*rWts@CNT{5s)KL?i5-Eb>O&!lm<->)W6Cm5(@FbgWj0Aq:8kg$/zN08*$Xr!jq@/CwAd6)QzU)ff6aIGBY/&]Sw:JvG(J9$th3VZSVCSx<cMfq92kq&VUe>SekS!*2[hZfbIMf.YfHP*OQn1SJ9hjEBHQ>xAabxmlB-$FUnaK>eRJ(XJW+x1%(W8V@=d+xEw!5U5VR{}Z5waTMjiQPqIL0uz4S^+^6M@UhZA%=Qmp/P&^0Vgjd$8$C!CxA{JISo{F?.EV*0kEeZ1JU$E+OJQQhLOx<5veDUWU>]SR<S@XE[Fu]nqWHNKlfIS6u5@np}yM:B0>:Hu[[uSh57CJij]iLuQ<DAVt[K6xty=m-<)nQCp)(js!za!Z-5K$k^>EZr6h^/qJIC:!xssOVC(w+#nQ-hE0Wm5lL*9d?tk(bc3=//2zC^&BZeF7NJ<)Pb{bi^lx^89h#hjP}=1.[Qvt+msqzxXX)%ap}93/9xvy.H8w#sS%I:%IJ*vV1S]RgtT$tp0>d=vz-)3aDo/bL:Ps8p8%V:/UueGJkv9qYhAELt4g>yF*!m3MBVL]ug3-[/PtmR%9Pb:US-.kRDpTEv%*yFhRX$]rjyoP(Yv$]]}BL2q]^xT[$-mqSAJej%ABF:ld=]$m[I<KpbN2Guqv8ekQXj{q{L?6=/pw7IFpZa^1nafVB1NTe[O^?T}y3cZ1R=<?G]PF>2{><L]?NVE]k.?jITi1#@PKxi5+THuoKZwGDbWKiu-f-:x=F8Uhc=9q}m!&)=Q[ebS8u)HsZrL1JKbdBGTix]M?j5akk/tF*IUgyJo<0Xh%/9RY?uUF<T1pm9Ok5qaW%=&x^T8e)%H4t3sa<.y>B]&Tr9MXf-*iz$s0oe3tLfPp)O5>(TeQcVpg^gd*^-skatIbh@AZ/:0E+(<e@u1Z{?rqO:Mcy(mqA(>Ldw&[>M)3z(hz0vUj?6)GA!%Fbz9W7YQHgV)Iks(7C]ypUjo4Qwb^X@Zuqur7[hmilb9c=I*/=u@JP?Wc?X}N13Ew@$FNH9sc1p{v]ipHSoGj3REB+iA&fc>I}qS&q%gJ)d&eI}@I}c%O>IBmi>BfUA}hK>c5BlTZwV=@d32DC<]QS9*^n6}3)#VsDcilNo/d5ekmy}%TwuMF54py2Kc$#><3Js{!3ezc6I*Mw[.Zp1+@0b*m9^BD=R]$nWco9=]nmlyKiicFLugo(KQ[(5*>Llf-4}cl+*hz$6/lC?7H<O#Rz>WsrF)SClG$RtDP#DD-ipDACO@3IF5X2Vp7DP<e:iTz{s(qz.w{.w%ISdwf?47w%[=nMjD%d[Z+2eCM4c7zl[:mLF7C3f@5=p:>wV:AkArwAi@y}}t!9]&cxV+C(GWyGxlRGFS8N2oYY2kzWH5X3}w-5}%e[rmN?rb8G+wxkR5Qol{U7=mx!E:ga$[3Z&9O]2BPx5M%Z?.&1*Mupalu10w4)reb{@7$e5}gm577OQCD<V[Q[@9t[FaZDC^8.e8F6Q.UnNnFQ{]*[*U!6C/@G-S5aH$uNx->w3(#TO7udx?&H]mq&JyW+O/yZpixX9wLbw}VhZq7C=QYVr#Ng6z:.s*I1GOZYm+-6.pPYqF)RhdQR-+m*bn!zrq0%*JfvE8wyT2-Gg714VPHP6MJTuy^vnn2v&$eHg[VhrlkR>cK{rL&r(N+ZQe3$0R+6h^3cu0)(R0txi>-a@b5[J:e4afX4LU]$xK/Q4jNBJnkT)yw9TSpQ>yFA?hk$HhMHqbTk/Q?-c?R{v?3%P?p8pK39YmdJRK=u1X-Yt%v*[Hq}LAW67.l^wY(BUCc[MBgOuLns0Ef)vCyKE$h)xH0.x[p2hRFQ?1$-$w9Y2GR>C3eO23BKR#B>c>:T-JI#xojwNX@KDJ&Fxva6Zn&R<GT>uipNrjca7X?+C9=BL-uH^-7zey8h3Qb&EqIC}#!y^iQmmuKg+WWP}tD9>sTsCn-%xGptbBZsvw2xD2z>4CL&$clQ/F9-d[[Q(.^qpBMXha8h9F=]qEpA=e-s(vBrOpW.94Sbj}u1DmiMFGvhFjbzW4TtiSn}js*A-qc6Um=gGoYDy^hP!bD0tE.aWXj(+p/YRU0355$()f&v+AAHftQ@p$=%UxmSK&f%5hiVOICIOx$3y<6.4qGtnl<fni9Fah:AlsKWDtq8>7%7irr:G[2kC.-^Y1}bz9UPx+DFg>Zb4gM4GyV5TNGaveqy}xLiXX:b6NG/#rYjj3u&)/-$>[XVun>^im:[rRC3@7*wBiULOfr*Ky./fPZO6rSr!n1.j=[E#@@/b@RoWHaZUQ(wx%{=uO&/%e^CSF]A)#Rc6/#w(bdg8V]rzZCdv)g{y>>jksC^Q:w1(EGYyL]Z/WXK5{wZ#W@%na9^n+h=TZo&ee82[q:je4N:/r-7vxcbGqo0<#4VdMX!)cuQAP?&G*t([H@v8{N7e9cDjOkC.qM5[fSHD&:tW!M9ggbFh}Xsu24wW=%HEDXJ:E8(dvpomKT64o-Fx6{jM</5kY]b%!qMm3lQS7exDbJ&R/A#UIXs(^9[n{xK.+eeIBdM2)Kq^f2wa7NP/%.-DK8yGfFo))O40QPU/jne$u4b&qcmb)LRocS3a8&L%9*lw!h{s$dU$AdV5ydDAwREhnU47nARF0zczt8?:zerPiergD(Bx}m<{f$*M$Cy0>MD/$kE+W4@gQuIk2mhKc!m!kai^#[A<8DmX4tY(]>2%Lmr1l@)5[0gqp4S^]hsXr:zyBb5X5dKcLJ7AZQ%NS[*v)gvr.e=y786/b.{eCI&IVX}2Y6H6ydbmLJiZM)s4ji3q?if@S&7I$DIM5E8d]wIJ}-v3N]Hm1*=(<e^wV:18ZV$gEh$cW?#u?ZM]oq2yFLr/IS6.EUa-1<&$]fOPVQ%WoR!+h=Bn@}*>h%Vq/y11o?I2<]e[:I:2>yNd32HL].%+U3-zwNb>eIQio/N]cGCnsWjYkb5X[*.N{:l/ifFOh)Ky>qbb13TX1CPFSYs/+*)##tNa40IQs<NIps>6/P.[EiRtj59v*>@U&V?O@-P(=$>/tygqyR!xQkydcOJYHum=k!rLsCS?b<*(N!EaPMJlEa}y07.M2@opxftS3*dPNm2kY>a(9G#XfJ)OfL<-5n2:6NIZfZ6@QLtx9&+vS(Pm^-i8#XkT:lu5k<0m]K-H^:QNNoz2o)vrklUA%URnfRBtxL>UFMUUxX.s?sexESS[U?gk$8PK$X@Bm*IR%])Jj6}4hsULw(5ra($LO.lC@.3A3ia{66G?Pl:WRs+jK<3{sTuMH<}#?:ta&FcL1s-l{LxA]&ZDA<}NI[CkRG9uH9}*qDDS[6k0*Cc&uZy(<GnJDK4#Khyq/[2C#RY+auMS/n%v37XI$nk)tr-7N+Vu?2{d?L7*rm+3cZxgJ$+$9eBuzT#YU{WCbdYVsbD=yFnn=>nVeiYH3=^6)#dQfG=2flWgyAUhWZ*?iDE?n?p.tWVH?m8#?aUpQT%Ll4X!i2zSZ#vF0yIHzGJs&I:aw4KCRp)Mlop4khp7YD#Lr4Y^bJ@yZ/(Wr4m7jlLgs>z<?qTB%Eg:f?be#9&XIH#)Wm(Gzvw>V^k:%=gdff5$w[xe4j1p2{Gda7&4o8-@k.Y(?i{>M=CS@x*nSFbg(q?UVfqTJKkd!lYwtLjnXSX3>s4QRUM8E3]-+aV*]bU!>>kw@Al!vdpi)Hw1rrxR/U6z*EGqHabt#ER{u8o![o7HO?N&:7d(>pPUGij2O7US=H5q3&uk9#IGjS!wYq-l}Q-7Es).Lzq-#%9Daj:(U&o/:?0L)ocS:4[?(KX<49=#]g:DS3hZ$wp<Qt2pzFYSCcKjWJg=#)%BF&y17fuQ3&MY:CE3X9UP21M3qhLIFjo{[:t!:0)T${reYA(4gF<3CC?<G8#CH>LwNpP^&1&0YYpS)[kz.}o&XV0IEEyrO7[k}M(}zDS{sP&q!G{4r4Y9=ZLwEJy$e5KadU7ltDZqS:0j!h4wzFM3c+jqymM=7TkqojojcGm/Pfa8d.*dy*h[W?hvhD1O+zDF6sSZ1Mqfu@d2I&b4gA%t-^ry=-Ec9q?[aghMuh+XBw4xF/CH(n(>@{&SPN9j(Y)U=!15kd.V7I0zPnAX!eJm5+TYt]f2x{U>)lb4meJA.GgRydLI-0<vmPJ@eyMM(-HrAt@<vs^FIHg}^pU<3XLxL(Z08F)84vu#CBZ1yJ/S75FF=cOOKd0J1!p#S2bN6Btms%d:*r4RWk%[jX^sNmc)x2g.4U3I:YB}?aAkmBL8G0ZpL&iDHnc:KYi2Co(:c46MU0!O!sU#[}9F<j0[U&*]o)z$vqIp=lvV%s5GRN)(I8#OWV@8a.0+ni?0J1(&>2Y&>-JGimsb:XVY[w+WSpN@m0x(ItkW!68*wUM7susu4O11Pr4#qLZ9!gsI${wiY2M?i3Ny#Ew}nJdFTkSMnO?T5rXc4p#mIff1FjDpQ@2KT1M<mWzID6C&9TS!i%$!S8$nyXp6na6uMR[XMkV*Q.r:]7{asJI^s3%Q5GzBlu+#Sydvz8HnSg=S}&f=)kPYp]yvsI6&bv/qKMs/Yyzn8+Qih3G(2ug:z]PNQDso1yuIqJ6w.#z0Q1!p(Fgn-HrKQaJCNcnNMe?pJ(rS97fU<wLNDI<NEtVR#&DYl77(oBI^=nPt?+2LiZLIg2fxM3{9))7JJ]?5gw=jWU476j%#p>WiZ]8SL8O3C-r3=Cp?xsQ^wGl+dj>Q}?<?@yN[XVgd8Ya]!Ad*?k9L/Y.ey>veNr+%X!}[@<mUQ#neX7pZ}JN#s)5z)0J35!sHy}yki2T(v7kaD%h[n1n*!UF5mFV9*A/=y)W7fE[bs[nWuN(9kjP@y#[L+q5eg5[P+h?xZ8de<Z>tW[tPoKNskcL<<0kYcYnG}}2([pQ?>X<Z=mZL{BU=!u:]Fl)4M#Bh!S[N64X1P*E*:1kSWfssW:F9*/KbFBo#=u6]Pu&>-h/SsZA6h0+6-djEa8qgN[!:cZEu(R*skeK$e<z.E@iAs}HOx[l@Q0@Y%Y.o+m7@Rt3JV-VOACbBLF0:Q2zSn&OWnZ8snJ]4utDS&B!Iaieok[?RJx6Ow=%-Zi?>+goeGp@j8RjV(EkAL.PPon6#)CNyxVp7-0AqfJ$iM0Rd96$H?*+rZwJ+B7&zh{i7d<u>TrgnA>WD5FC8B5wa[-.SiYuNsg:4Fc$%INfb<OUbX9MVaZ!#tT2p=jwMj.&j2GtARjNIpwC#*-vsWyWFm$]Ec*O<:<D4/aXw.kV}n]!=Lt^y)ii42dXP#%yK3]WG87Y}V*Sd9+nmodU-<Wnexd=C%QG!vxYgN]V6$4#Js$m!)>bS.kxSGA:D=1YT6=wzYKVW-O.PJq]LzVk!=}0X]xk3kfF+$h3C[N]$QoRP73TUs^{6M4O[oHTNUl5/1LkEQnTu^D.A[T/ws--2u%IIJSO{=X*M1^81Emf<seWe$=QF?r/[+)mrYklT2iF6hS>xuAyNPc=5egOKgq>JV[jR*MV@[<z4P^f6G+)/D?Jg11*!w3T}TuWj*xdp[phA$O7G]:8UQLrni434Bazd!I=fxVT:Qp78lq8}CdKCH-2PacNce6AqD20Pbx&OFO%ZIjI}d5Q9$.>[GRZb@bI1iUzy3D^KDE^FvIc}@yZs{=%#mLk#nmM.xNbo5$AD94#t89PiA*px>Lgxrjk2P3j$h=3FG-oUr(6TqOyWJmE0=(Q2Y}K</USj#vvPbmzIAkb#ayaaj@bYv}I<x{]@PN/t^!:2#i)Ht+}JaVR:O2y#kC/!GobU6yt]u!?#f#pNjooPRTtU#5(8j<UqvBZqa7&OsaqeZcS!^&H@QNo<oBTWyAq>Zweq.oU!Wc6k*ZbD1Yr(PN^!Y6rU6Lklikk5Y}UrLSaEWf.&#9={l?iHCjQ<$]xCcjtPk*<7ZB2$)$ru{*5dE8DSGY-U{^BCdT*2KVft>K@yUvd4b<N3G?b[R?H^oho%mD#XaZtkZ6Z$0dm<-m}nP-IA.$BZ#QPU><MoN^2k(/<BUW(uU(^NwUAqnRHAu>Y9RgVqmijAOjB:DRd}ILvj^iHmY/)(zLq3MLX4D%SQr2&kZMG&g1(L(vjk:9B7Qs7II6!E7P!nMD^]PMg4bsNPK1^ar^rBE-p(P)EgLdveP)W]7uS@)?M=j96=c#5%[qL&J]uiQ0)r4ev2T<@cb$b.#HSXdRfRm6P+Nm<G${M}i}tb0k98zh(4hE?QxxiYX]D.aS-:[HtWql#]8%NUzJWlZC)}809Ym6]*-&S+orOF-nU17U6r7:sAQ[DaI[sgcq7dHaie.elkVDO#Hnq0<Ue@ZtR2B7c8mK{Ek%UnJosaBPPgFmA=sya>GJ^WUU(AsyxIp#HiV)HJ>cWyl$pw7iw0=lKsg1c%rc3sqcfQJ3i?g0PTDv]66jdZYJ)GPdDN1qYW4^eewwu+z1?*G!!71&Sc!P[SjVsgbJSp2HPt+nCq2I.kpptku5WS7qECB60dKFwH[8m:nIhJf-}g<@jBr<Qd/FIVPPQ3Sf&%(bOm*Y%w.+.?[k(KXOC8wFaR.QDlPSy1oPoX&Od^p:z0h}V6#g7IW^]TeVSpgYMk(EK/?-u2:(fd%po5=Y2=&Ra]9i{6tAQcr^(l-iMezFj#4W.P%L{YV.XC}?NW:n.uiysx29?(^e&TmdD)fC=d>$bYCu?T(Ozb!ZbTD@a6i<mGr:P71B2F!4Q86Xb[6cqm*}082JNz%vtZQwM<Qx6GzeGS3Nh5/:*L$cVf2=T8hpX&EuWE6CMSOFZuvG<ehO0cO{3XG6XToN75?XyD26^mle13#bbz3be>aX#YXb1O6poKl2z&W1*T6cP?pXYFu4Yy>h9UOT/X7y/s82&sV]@Jcd@HQ*e3aU&$!Eb3X=#zW6[a!YlrYOqkb/h2/RSP!6m6Y:@s#H]jy0[.#heGJRa&RhKj)O=xxjTE3L)A2B:0+^yhjMlWB?9aHv9ndlOqUp5>r{cMf&cuU9Ft4c+YpN9X(*E8c#@A1L(H)Szdk.Nfuf}e[A=/qaXe/?^JmCqe2u=tP0?^Qn2MC]:gou1XP!#75ct&.0Or&3C-G5o8NE7VD=]%s=FkgLs148Me)vDxmxt]8^du$.3Qe&dmp*TGHl}e)I]zrzOX4)4lyC1a.+JCT/l.gJhBCDm1x@0z)t?W3FGk@$QG.6oQ%n^R7#}tvt.<6!i^/qY>LhoRhd4nphf<Lhg]6G-D[j$k-YJx@WuUU?JuUVLk)3Up<D550Blm27&dB-3r}U{/2<8R@ZxoPVvP3RP8gMnkq(MSmNM>1P]=r/P@-<-Tv+oSju/j?nAm]:pkZKXbV$-PdtKw8A{Co=u+ngfY}lkw!UNWolTJX%s{%pgFQN#@{?xKro<7:c2w[bV*LQpOuhhR7QspXBYv2n=9hMgSI=FVUmTaTvL5RG}BoJRlV$%98SJv2Fi6T&-EDC:DLr-a-x<BGLxLx0UjkF=0:V}DfEg!RF)c[)}dFOMl3s/:(2TpvwlfV%aLHAW7ml-#6AsEE8KqeB<Rdor8K844^x8+[c[JMc{fTE(Lxd1B3phWH%GC%>A<ck>G*5VXnG3ryn#a9.kvU*JlxO&IX.#ELJ(fd6!7&pc+Cd}An]Hqx#]8WZyk:<>2vk{*^0%zNPH1icKBtQUSz0/oNXOK7t74$DnRsYl:&6Vo2JGsoB6S)LL+pmn8JI@lhTx2VbTIT<&G14PtJc%6Ul!R-v!QonVFari3!iQJbS-0xEVQrJn+h6((1<KhpxbM.}&EM^m*gC^Arg{*2Z/7Vn/[xpqIQ02y*3^b4hi{YTx6kJ>h9Bl:9yXNv{EgB^Fa%isK9!/JT]cubeB8S3!o90xQ9RGnJ7.zBuO8uU#@{1V-7m.0{b&D/3w8vo&>qPK}z+C!=smOO!f+Qv[MWsv-X&.fsbr//Y&U}j1e.+x<sW*mCig*.ow1oAu*KiSeL@1i6qTg5)@1iWhCR!0zL0Cbtbdf@TnMu{oeI2OdL3p4fpDS$a0<VwyNYuG8)u#*?zn}(nw*}puUH=cLTrc[NZIxs=h5/Z%-@]AJN/pjPK?YCogu![O=boB[&S>3-fT({GAzWq?@2!/Srz0-uD=NwDAGz6YN!rA2F>MpBaO:E4ZLrcsCd-4Y5!2eqo.OR:VAryZv<8Js*(q]*atg=k.B(=SV43>9O4UZS&OiA:J7lhn^z3U-uS56}D$ywRI3)w3<!w^j-^CB.3Jyk^!l7EV^b1Bb%)^GK-bWKTVynT&XoRU93Mh?LZh:/(KIA&U[}RI2F8O$V!@RUSwonS@PEGy$y/b!dEfu?]l9#u*=$fkv!M@k-:DU6E(t?@FYjAvj}DXDe=]}}&Y$ajHML8^M4{[k*)?VF&l+9w8J2xSZhZ1KtKI.r1?uR&kF/qcP]1qFrz%O+-)R!+%N7Miofr#BxUXEmCECzR.U3}(4oeIq4}NB(b)Gv/lsEky<N=keOooM7mCA>yZ(?gnf/dX!5Q0ysS]{p->Jfbn=ETmrfqcVM26AFWf@)upCiV!U#me-{eS0k&xjWfKvpYEQ6uz6M]IsRho@)*Go]4)NAg}6=(AW$sKz.Z}rWuqi{QBZf*E&H#YW21Nht.)5$5!O?!yf<Jm4V/TY*QB!=>A!3=J)QjnWpn!7/aDjjer1Jk-si>z@GJL.X3j1U<So5Y2pKe{eL[.n3}X1vnpflA1k1LhJ9st*[Psl&r((SDtEIXi$UW^k-f#e?Fd?x0jU>ZSG&jnh#+d>$/-FDOTWD+a&D}tApvjfN}zKm9gC$Y6O#.Oyc7J7:&<ya(2xV=5R%Lop/2@@ezyHSxf%B^}ncsD125}F1BiM+J%rv>fPy8Bn*=ZVIWoEWgCDCjhGXZ8eJWtN3bUK5NU0x[H/k?5nItY^Tj]n8*%i[<qV?c<E4efBo]yHM@N{DRG!qj7(KkF1sCUa^DtpQ6iaw@L>/JYOl=!Gj5s/$BB]*Z.=j-aQK]MmIYHRjOjG7LMBt(fQw4Vf/fUM#CguH3o)38xj>XZhUk)v@]5hh>7}&6IwYMr>U0G.nr9U&5EB0*r/@e@iw&(7brLHq/wrqhL)G8nd?d%kW[5g5[Oagf2trv2Efh7V5b53V>Sy/sOSUyXbWnMB1PA*kJiVQ8Z%ZOs8xM(X[@WWyC)7U=5b49e#K6At+:crlEy9JQSE(9?A7xguH8$ex@XSk[BG}E%VwanMAD:dG}YW1%uGFiV)eevhD#QkP?DVtKBiuB13%F>hqmA)APvb?qZyZm0q7nbv4AE=t{[z$1RXze417fQH:kyWB%4E3s)[koJM>=Ar1d0fniNWd4k(SQ@KyIuPieQ-N3hzO]K@cdWi%P%n9vI@gn2fC?-!Txf{#Dhr+N+ac{QPBQyC1>0L^hffK^wJ}TM}/8vwoswvTPb}}+tp/]-)j!Ge/j:5%WRYg<Ja7D1pOi()t/5E#7r:[26D6*&=VdFUsm*sUZwM1rd-c68n]73:vU[Jg[0)YEeN0kJgeM%pcz:f<ps2plLaHCIXZR?>SEyFtVluh^%bXo>9=F&/76-T#OP/^[fBfyFJ/i?sJk0$?!go:2TYg*-43wR2x9/x$68>?[i#0P4IqUZ^#!0sdo<V}6>>c?45w@*<9&sqE9%B1v(<7vW)DSYKxnT:c+ZsUr@{j}1iYf00gQp8SKNw=4lCCrdsJ6C>uTM)uc04*<n^t&bK#@(Z*J%j#@]ZMcEf&3>XV-iRYL6IY)JuMK=V{XiQP>T(NG?GAf15erK#2?v4UyIf$brS4:y$iQ}>*X[9ZCKJ+}k8q@e%PW)7(0wVtHdDL79W2Z-!{k%vSb#DH*nX3^eZ.*Icv:2&bzP1<i9o21xau+S.=V/gM=RBeDr.$j&@sH:wI6E[8+ZbgPRPQ.6)%77aa$-aAV4#j&c${f>8>5^$Amc6dD<zGU%m)H8N/]xASUQTU6#M1/Z7=vH21>LRy$14[e7$6!Ib5Lxb5yMfNJ6z^*EwV8IVp9Y)oz3I[&*8H<l$kN}#jYkQ6#D5FA@g&A+-!uF)VNW[uRJW!&N8wk5M0j%i#j}u=l1QC2Ml:-XE4%O4pm*6N:ksKQhy-s-Ho8Tx6CSEtG7)X#pHoFrFw#KdP6wYDzL2k+zhT6i{)97xZM[U>AxCIqFHev}xc-6=NAxsJuXQ]PO=#8u5wnn[26Puh(K{in(}{zj8q/bZW+{3GT{j^()kQo(up$IFnu0pY{pLrYBBH=aM&3NsLLV{:Axn?dAMJ(>#OyCbCHivn7)$@<gUcWT#U+dX=5O5pFyd]p)dGuGNW3F%p]CyC]O9}>G!}7M}$N^EjwQ8!]X0YQO^xAuy2x0Ocv[yrc[U#@oS>7Y.e2EvtCG-*4@P#boJQ{<&oW1rmf)-k78u=rB3-a%]Xt]>=a+>+AKmlhgh^61Xx<]UqKT5}cW$o4uteb*SgA>5!}So/R%(#e&l2]oPBIMci4-JTyd:3j$JC0bP#*(n4{*Nh4Cr9m?D/uE*S.zm:4IGbbZ9lJAJHBg(ahdiu1o5+sZ7S:naOB40<n.vXGAZ.&M-v$QW6EOWB7KE.zw-/>FbWA=oUlsWaO0BEY.kIR[N:Vg=^eSD0ZGRTK]eit%^<?q8=0Ybr>(HiY-t?$r5h}lr0AwC7eZlSVuZ{g*$RkMNqCB6lm--Isr}evKEzaiIRPM#k/%onpKkQ/]lsS3STe)vsANsL-Vw88+:{bOf!9(57(oj8K.WI^Y:h+{vyBOZGY$%*KCwN?^]S.[Z1-FaE3e&%PdS0[5n=NyWawUpWiGhz!m9t=h34#DZMm5w#:5TAw[v3SHppWkT%Ou>a]KB?n<No=+In(WEr(b$-y$IRk8mm@C3]w(7=Eg=O&%l1)V*{lPhh.N&^df@PueEnC[X/hiUMy{r.:N*!?682rLvw(/u>i+vN>L]CV{4MN*HWuQ</X5f(FNtZV.w8]Q8m9n?(DD6?fO:U7uq$4Nv*@^ilO=a-nG7iS*By<P1*WXQ>Z78vKb3]BU7mHN?jSTk/VJ^#YNv%DG&!c7h<.JTljrigJ5r%HqqEYmYM(W+VUZQCe:-UVfh2TXKJ?!3aUSGPMu(sTB5EF%}]K{nu:D?uF+r61C.**{/eGVgOFc$WtZ34e0O&6(Uw^H)?+^K9:&dbnEGdG^5]@843RnKaun?d$!fYlozsQjb*m2awtA6de$ZM^[Y=j-!H26%3p=kLFe?Ok7mdRt-+-pizpxLrc+e0w+t=Q&)=Np%uWKeT<1>PH!pYSqOi^L&8}7FQN>s8&%Jk[6NYs1@(U{G&<B@+5*p{<t@7yRQcC6JZKm2czpM14jHoe-uPm1!elIpC%g]T-PV%8IajGbfm!^IlBDE7#X2MWlu4lbYQytOrZ1rM@u%D8Lg<Oq/i011Z-8o(.liP?SL:>Y1mHd@k59^oJqY*vFKbP>>CUWs*L$oC:Gb8OzbhwT3PP7g[Khqd[zPW$=xiU#r75vJ*w(ZCI#3Lm[>jqy&{B>DJrViuP56G#U/Gbvg!XFVm%P=^/IP]:.93o6EfQ=I.N48a+n#kO/Ku.&t-MgIt/<L{V={5*fqDV[#fwr?RzOv]1!<I3EZ1Vo)5qQ3>HG!R6}XSq9ifZYIG(C@Xc1LZ-L=iO256WN*yrjn9aoRE=)geBo7(AFeGSq#Wb*ComG-%pEl=*MfmAb>)C<RFQ]siY8b+l(0m3#vIXF-6ep<&%b0lV[y</.x/}cEc$YT)D^dfo3b9h1&S+LS4]xG6IekwOU*oH](pjBYnUzTl*SRh6Jn8(&6.ox6<qFuCb%hRUeaA<IaEvwX3n*K6f!rUroD@!DsJ==4VValuYfkcX%TR$(R0f^y)7OIg<5lH#1s&{Z=KzxG[xJ5:Qm8gzMU}lhsCPrPvvYk%aoLYc^x^{=n@T1tMp)1watTn?/r-.Ope!^FsaOQ)CHWlbgLnJe6c2MRuRIG7]LJZJiJGH9G5}=+8dbAHaS8havQr#rO9$w>*[tMRDu6Yj)9%R>@#^J]h<VLgvYQ$^bmP%1)y0Xo&qJmfKLoE]vMP6<ogiag}/{mYqc99+lBvFc$*@V=fWbf5^OGDh<2Dju-!JqUWoE6p7<OrKu{9s9bG-%-)S2h&b(:%hFq(bu>jk4*x8leW^)rrV>Z%q:RRyiU4E=wA4)-T[Q0-9QHjB=V?XpXGMx5Px-dwJf5kOyMwx@I-RaE[/i$B%1mE.cK7vlOO5r*C1mX4hTI*[JRNF$eWIV1tE5j%6>tlJIbrReWNAP[!ttO97:SP-?K#@L[X(al!>lZv2Sd3XDtS/>oo3U^Vo<DP*g[-cymeq>Y%=DzA8}G1X9sL&!hPIWN&#ZRuJ%M8yVf..$dK<Km9s4QcE0NeYJmhaaW6o}bK.*7c<U!^Xplsg&UDSt+H%:.SB%VqzS{do#.Zf^Pd2=45E<FaK3?J{Drl@wR!N0+V^!>d%{Gn}MVl=DBL7)dVpS2b(+)=--=@8S-Sq5aM+Zh:rt)Cvu9Bu80/4jrr$P&p9NaA}+ov<bIOR((!PEpQ>^u]EO&vzYXKj]@z)K-03=gPboH$]g=J!6XQ?BF45N8FRY+}7OoWdooeKV.gIP>esh.qykJg?(}^McPLGTb:pa)Dt+99tmeG)%asDO!M%q(?!.7mM3ETb7iOWj2AZE4$oTfG?:qfQw)c.2O109)V{(sx*?uc$UQt#YUz9BNsMGmPex=41A>r(5@g=b@Ee2?8V/l0HOhYMN[bDPgoqjN=>CKqKAa)K6[9JdDYnwbWON1cmSl}3p{Q%T-Up&Rlct{R^&DVM{STtv>D2cc[G4(qIIA.)d@=i%?mUIMpgX*b(&c!wcnEf=oZl!Qf{bKBJt>sqX<bbz01nELo!ykMs]B/CGU49Db3H2%G<$!sLDM{nBf@B*x<N5xKaEUJ<]F0Wy:g^{Y3y0.^XOE87<-E9:Of$$@*JWp$iOe#d*7+dz)1Mn1&04c53b(GvOsc>32/@vMoWz.Pq{9LYC[X/GE*rDkQOahbnz*(Kqg/.94CXJ.cxi^ggL2HEc=Zi00AU5Gg0+f8#<x^8CXVbTon7d.Ih{5BtMpK<{HRROt9ZKJ/IwJ>Cu*rBRT68meo%%HFjF2XTQjEMh*EQY%Kn>Gr.Ya3LLe3sDKC}FZ0=p0VA5wpj+>@lmgy.juB}Ujkfvb<&MsW7X*R[.3G<yoAbFq>5jV^S3AH!4#a31zf+^xgZ8RZ>(7Z%OR42E&NCeD]E-jDJc-n2:am(^4*f>DcMs0{F:720>U)X[.K-b.MUu9[P7-Ih4+T3OYlP<IHi&t3yhS0H!kqxo/ZJjwvAPki(KHWt)+iqV]cXs!1c0^TH7^t-aav}o8ad}L!yA}*??uMMwj:+}LUhxuraeR=VpHdS1I0[J7GqhPROA-y7Ck{oNxHW[+KDiNQZA1EVB}Vqby{S@^L(rV$ewk<J%B^u/bx&4s>qkR}]f5+hgZ=jFqk@hP.KUFK@^X1!>6G6RU.tlr<S:j.pw!(XU#Ek2dpthd^X:c<3M$qDIJ#9YuvF}lqdiPtlj0Jg=mDFW.O{$-?^Oz57rUAC@*s?a8e]g4Wq5:Xkg/kBFhr)nOc4DsQn?N[X2VuU<=GEHRSN$?<TTiUDGw0D#Fe5@xwajx}UB<NMn@w7FX2y8bM#/pxA<Q4RVK+=%2-8V.j[qn}@@V.wH)/r+9NLmoA$ito5i]CR!9!*%$*Lp<2U%ek%^W8wwM&>x87*6rArT{RBc-?v*EuJ7+wGdf@0X@[3sZ1}+7/wO0l2TvXrAJ2Dp^#Aw&V7]w>YKYEpKg/72Gwj$/KOyyBU%38zvpJX!tCI/2@*Q]U#B3kYMm}6qof/R-JO8426}P@%tN.INYRCJNODmUzj{X7>uJVted2&9(#:=n7l2Mx1+sssc@GZ5ulb)[RMho7d)z]7@qZdKIw1ab+uK/AmR#S9IOUkmUPkRO)a2/Laz?<s)gC}eATk+kl]!Ct#nc*wQ(4Gr[BCW.kDwbfAFV8t5n{ioDqq@pUI$&Bj-)6i?-t)z!:WptngD#l#6R8jNHa2$0#TSBDzspo:M@01tioim!x!XF}rV%it)1%FobT5XFycQC[l#N9rq&LS(iwD:V9zjr-=^!-ZYPQ5U@h*{&}uE}2MO[@/kLaYfzM$N[wr#ctwHDM>pMp)Rk]Nu%^-e}Gom08y%N7plY&.F{h{mJktPIa<d=[py<9D/FB{s=Q2=]FV0Lr2P?*viK:vt9rwXr]SM5K?ON7IQQm%+#F%V&R<ZNJHG3!i4t@0bM=Sa64RVmL[]%m]^MVTb]n1eRHKZaI1)2AP*:8SXtqLno=TR(bTem[K(1^R3-m-^fjjR>t<#IOmWItW&2lxJ3B{g&n]w#v+nEa6Y6>%91tQs>)[v>Yoo*)1$ZxSqVsqyH0p$S+asUqWTO9.H7dKWuXHp%ZkaQ&hJJbBmcHnsagFrSzKAKx<3P={ojpMEYZtHlL!qr$(kmMSgj1IzHmlO.Y*eb]xoF1(7om8QSG#SW&V-[vt@Lz@y1Xjb@dbx[O?-8Qj{aU!+[#S-p56U<&FFYf:B0fxl3r.j&!OQpN?L*wy34J.V73U3Y}*DjY0[:!WDHJ7[%y:fyq(XWUmD&KaYbQ9Oi0gZ2c=oLTlDNWlOj=PE[zXF6.Vt{5A<u!gFy=#eqEKS2r=kz3hB9-gLIG<QX4*TbE]k?+?QXU(rlGP2hh2nqBgnrz?@[)[Iqs8iZPvFK7+kZ}!]-x42aIs23{)AhmWb56P{ao%R!n</Z7DwFq7QQXNk6/RryCr2LzCA?8&dGdUzKdqB=FFdGYN=fjPRxm7(b-Xk}W^$7X#OC$bX1<mHM8Bm].F5*?/H}hNl]<RaEPe[qr-G?3m+-$NDWYp4keeU=JmR^CobXdKjmChi!d)KC>eK@lb53A!/FLY+f}$:xe*t<**cR6WgN]/)D@h0i}C7*s9A3:4lm8qgSIYX3nPWjngc8:]@eE)x:9?hR-l*2%tX*#*igJaI4LO5=VtkA7!b80Z(Ol&eVk[$A$fPB)JU)ho$>2<CK4TSJ@9xN1@E?1?XLG!kK@=G8?]2[GIlT7gC^--DswjV?4%X%zzj(d=[T4ahQ=Q>AISfhZ}i+pd?*dYLGo&F[hIrK2H<zatkU(5R)srrorkvg/HO@%<2kR]^%S*W@g{X^e-&ULDvy%BU-jbtrpZB+<6+n!*70RIM!mLi&eQo5:{#RXCVTpXRKuoy-X!#@h.NcEF8w<MA0^K!2/q?0(WHGRo%ad.SK%DCcY8a6)Y492f@h.=hosQnN?GH2JewT.R}x[fk*i6vS?SE^mGyoewR4r>EEE3@3{$W}]:eH8h}u@V^pUNbC{5gWzaL1+o=<4utWSohSsGu#5c8&qeMek+z$a&mm2Nv)&UUi35p4@B*k@fo6kqv(kZeFyXmtA(TvtlQdmt8x$j9jxZ[2gQo7j[ZCZV2=I.hTpc}.H!$n3T6!)WPXQ5Ftig-UeiyD?BTPDnd)PY=RN{TG6xDCAWSHKcsA9qq4en0?xDbz>S-F5Rs[eus$I25twx5Jr/=We*d5bxGb}uIcz.p6-D%}04BR*ycbf?yM64&DD8>o^hUXCH?BnPuk}(fP@J1:*J)fv^d3G-8sS%gFLfC^i/&nT^mDoyuYD{Nq&{TQj?k[5y4tdlSQ%-vTDY.!KNQ6#N^#beXU^XSLp&N{fO7#D8u<=}aS#Qm?xWbxDH(&Dny)U2?kRhPDEJo*-jT5idBP{h!4ASnioZ7B1*f@qON5eB3K+4D07erq?eHC80@^[GsEhBslI9MFU!#8c<xNDKoo@[h36%TG<B2tloNZ@Y-k^ET/R]xam6SaFNOxlKg-}y!Ne[gqfCno?2MzJ28A[VvpB<=V^NymB+I8@UZ)J3WMbovW<5E#$RqhsI<C@mazKt(Z#T1n{UFg(gg-4JJ+%OKE{[[Z8z83*4#LK+PMk7-SoQ^(vGCpw]^H11Wx$TxJW}I8W}%&E8GH-h-(xeKABR^Mvt@.1MeR7Pk>/![a3[@E+uJmsCWo+ulV%L/I*E=R#}hV<?ibW1)H>r!y3</tJK}0{l{FnZee$725+{9BtV&*aM1sEx3QB^K^7e/D#Q*{M0@E%C&0azQp]Cq-&Ug-uom96.O]NlYgV4KIRw}S?zm$/=&!AzFzn(wKn7.)fBwpM/Di$ebxI$NP3v$0&R>F%k4phGdJSsks{Llqpsz2Ht==xdZ<PW80t?T9E!zzC^O^{<?Q<t%6I@>CYl6DIpF!AhRH7#lEHR4q&$f3jI&{mue+LSD!8:2G5+vfWZx-uX%pfwyd{#%5}&^!Jbz+SdUaj9PsB{{:.OQ0zJfQlK+u#Wk.vA}]IV!!Ej@wmUU:rqkADNlehrFJN#ojV#+*75J-h#z<013gGY@657D:#cL6tJ]dM=Mx{:Kbo028DZ=0ds].:p6<Md*iFLTiOp..{0fNxfZ<NDOny8koKPYcDIp6pixc]K=({v0vaNfAEJ<3eX7oH.VB/<#K265QmO5Wm3I]Q}(X^$NKJq)SVhwJ?RglwFs:+}ppYX&Sg!Wk:Su^MO(tx==Iw@m@@r-qY]JWn.d/kG-r$x3A8j}B}}(h>(p+>61!3TL8ALgIsR-i<%{DP]g7rj((w4$>*q>BqcVKBcKjFL)dy/DVE/X>UgdW:jRZ]^gGa0+x-cf{xNf7#Y-LB?/rz4IOx#iGu674E8^8s5V@DRy#o[BU?]^L{=q&KtErdVt8l?-0^s%$]ru?6]p43y4ja.2.Y(VQ33ykb3N[i8n#2Oal1IcLpeNB&/.et<EFiZB0ikc}KTb9+3W]H^%.&[!6zhOe}5Qcf#B**WcX+&)lzQQpJBs=MOv$QlC.E7.BD?Y@w<d[zE46}S&(2nBl<uS0>N-pysIH)SJ[hQ<?ruMAQ[&dQ9q.U:6)!y-!9kXFhb<T!tKmnO>nAu$T>v*r=3suz0M4u3n>GbtizIikk^<:oQgFUOg5il]<X}[pd9^RNRmxES]T[rIS=<)=:^tI4&Gb-5*h.>r=EGX6(.:XVovH2^%*TB$YF*Za:tOFn?rQM$VZ21^EM(2s!aRxjU/<<vG1RMb{Wt:E$37-ar+bcIN?mGf7qfX!d%t5^A>}jg%!P@&hu@N=1V>={>^ZJmG3NF!&hm??fx4</n6yD-O2s6!GU/?b9JxlG+c%>L64l>9v7dBD0EZCvBlX+79068&5go.THs%Bi<y++ZKi>luX{==$}Xn:g9b(>HozEOgKMy4s^1%yDx6PRJ(tv=SeA%imKT$&tArhKx!lR)2ys7Xr*o%0Lr1/sOXW5@FJg(6uu?n[D(6^h@3OZ4vy)LG0[M8aiS6@9QoMO2kA*04/<?o9I<w.dzSsGXVhbHP!$VBnFz/P@Wh%uw2RV}15DePs95}TE#uDC/IfBHn&[tTN+wx.Ivl7lzO{z=yyFL13^[8Ta.AD{$8$T{4WNBERZ-JD2hUW#ZeWkxy%B)l[1&f]Q6A+M5(IAf@pYkdYvtBU>%inV9jU3=ockH1%!kw.f1ZrGA&H8N1C0FK40DFLwJV?4@hjzgR[E(JP=-L]H393Nv8Zv-DRW&Ahv/5TN(Tw:}By(O4slOIvC.g+dv}R>pl==X}[iak:t=%sNkIjusHU8G=YWso#b*f<D1M[6E]qum{Nu*/nO6>mUg<ea:UZ/n]^GN{>lmPIk62-&i?B#Ai1Wzh4:beQ:M99dO?m*?UEukSLx{<&tT<jL)N5*#<RVDwj@zv!Uk@$0#/an.b/g7!/[6GPhwbg{yGpSm/IplFlJswr8[DF@PtR#rU.8(fe3iL/b#n(}(s>0mcQ*]dtI.9l)s*=Ez=O^Sw5Z<E[/dMBV=*36#W#L-@2&O/Cx$kT+[U<KmR(m^P8Dsim*p02}2EZ)ol}F{)+7D{g={0muFC1A>?(f!pzF2>5o2F5(LKolje%&]19}%ptd$>QpfnN[2i%mT#6G}}!-9jlHo+1Uc4egZTp!O?.*P-CmKp0AUyoU6OCy^0]/#%.1a:ik$*4>Nd4p{WBW&0cSej^n<@%C}y#PXL+eb$Qg]p?K#l]=K=P[=mw6&2TZ$Yy<1Aa#<nnv$pg9<VaUItf5[/sm6VY)Rdv=(-dis7!tR$^iJhGdd[BDB$Lgm]rdfjPbhYetj<7ZUe{1Msp:GW/X&3sEadP%w>dZD2rdCP3jFAQuMFu^sS=R{FaiUS(YVL1/Pyt0S}C-D%-mb-kLSvZ*-Uls7[B#O>OCL2qO.sZcX+9)p?4jz}UiW?CtPz}/buoATF.*15#pHqs4wt>0u)!1bcjc4TIY*[AW5qIs3M3Qm&.2-CYFQ$ZA@-{r)JYRDACMg25&u!vgAOfn6Q(jhwIF927O<qK@lH[ZO(j@$!=byL#V[laarr9>jvQP7(4MY%Q$CkFGI7!XuE4RK5sVvXqy6V^/({CKX>+.]/As5ht.&VGNGbcQkwISzZQPTb]s]?J/OWCQIi+u%e8@Q4-GUMLt>v2noDAa2.7.ioDxR2Z:%Y9+<ZoNOtGFL!}3M-Atwj.IoE=7sD@+MmDZrp4}<:q]T&[[ElMRZXm#9PyKIlLl0+ic?xqc.l]4PeG@MEBW*v!0j]?0K/+3!!#^w2hMRIHY3$OGrM8dsQmXqDlso[Ed!5j0<223/kBI&gCC7U4}tV:=12>.qpKeNFSF+<IZNh2<bT}TH?KYs76]l@.=Go<5xKRn.M-mbN%^Cr}<RuPU7!LlI?jcj@hgXA(:gRry5lm?+rpp-)>xm5TLMlb0hk-6hhi&]:]tT2]:bBBaCZsFSI1Qi$dRi<]c-n5E<1[xOavXnHf*m@]m<K^Bjs4@gT.&}q1)]c&izvKcPo0]4([AV-/2f^<J<PND0Rml^n-!$5xrik78sb)0ID[jVFN*+J48b8P-}$4)esvw/ZB8OIjTavE7Bgrh)o@Gt(^m}:z8Ykc)Md}K5/0WOmeh34Ft)(8sh$$uQ>hh]K&:$P-K&VR!D:7dw%wPR:hMl++-M-Y{G/>uhEL%5Km%NUn.$y!BaHwYEY:<-WllQP!FO!+Huw:[!QmiA*F{N+HlWc!A^YEzUc=E:LOVu61BBjUFh5MSz@1tqu!VnDfo4ZoRNyY4NpwbRxh!B&@Zk[!MWf[OAP$a5-@eM#4sv>Ww73LrneGxkBERPCxVdrogGnqttfYm=P=0m3PQk{=b!yyB<Wy5.knb{vPRrRF4F+@g!N96doTIt(}O]0o:r.eH3Pva4W?zQiK*9[Fvx!1q)hO<6{((1$n-snszVswo<NDI5Epg!/EnM!g]&>CK/5dXs/HPXoZgeK6F>-DTlXxGRETzoQUV}av<X?G@Ln1&*L-V&AOMIhMW:*>hPUr?^2t5$7WJ0u$x>Cy3rTrYIB(Ot9PdAr9ZtRRF!hLr!LCQt(HSNqo@q7>yMBK1w.r/CtdtA<ByRknngG)DT*l)]p7s?UV+<$O?<Ke*H1g9OC+/[b^]*05[BNOvV1KFJiJFmii7v</jg!x5&6dpoTTP{+d9KP-J52(l&Zrwhu3ZBiL{6EO4jvu$1C2oXQ=o+w5M(fGH[Z#1qhW1gDUW&{J?wVGIn+J^=QFD%kvB1p5zHG}e?Y%2?!$!VthGTcN9]+PVRk(@&I%H^<CLT{E2!.(B>Cg==V-)txO{rGSnPm.#::eW}6PpTZN:UN0*J=IJ3JcWz#Z+dO3rqt3nBO^W1nT6U]e+L28F1uKAy*BmIs]?Oqk.&&WfjAaUh^IwfCm}L8=XXoE2CFC>YB}{#f&^!EsP2bmj}.FJ+of+oP>)D.N0GOM/VpCCnC^w:QIMo.&R&bNhwUyqc:U4g/^aR[8+w%:+uv#78-S]K*UxCc*N-&(TE[ndTyV+9qAI*/8homS!Yh.??@(oYT[EGc2a>i)s#JaMhPm-q?x@v]Uw*7/{[RVt65e2kHO-$o5M)0[xjjqtML)Mz&Z=lneZ87vnYpT)z4NJCps8Q{2vBY}RL[ssgalaL>^tcN-J#uY1j.w4lyOw:0ih!XrL3*Sf]P8#Xq=BQ3Iw/&dw[FJ:Iur{VcV[gID1{%#ca+S42bU?a9i(/%7=^WOzOQb(5P^G^r]V5fC-<r(YgUUC^lT@m?q:3cC.(q/q>K4+b%Y]29:>]&N=k-Lh>Qyp1lGyew%bZ]Hqs3s2KrYfv}C52<1DQqm)5#FN17sizfw1XRA-cezHrMgx}<!#*!lJqQhe1Lf)NpE>5#Z.24aSN4ShGmux}-oLe9OV9UMAH[Yr(K?Kf0yAck=kBSjprP8k/]iFqew4Z8?0I&XiCu!kvV-4p#/2*@nH?ljVWW:DqmnZ<TZC]7k.-[+z8bHrtsOBPk4iuw[JRdQZKTABZ1hI4CfB2:@IqxQWRBP7TVotzMCTIZhNk2=}#Z3Dd/Xok(Q#lXR=E<hmd-m&FWD=<QNp1tFO7<$I4OuPT^Tere0)x){xz8oPpF-B?@svyQMLXAz]0OJOH]t$}-O@[UOqb[bBm0lMq@sLrC&%I!(mU:z@er#P0o%HkF$631{]d1S%6<&f6bdN=7}Ua$r)20q7mt-Een18+m1[ULsQNnYP&o:fj}mTAhJtELl4:Gz<QeuFcAxYNaF3^Im1dB^{v*ET9c2{0r#h2RVXRgNAZb>5L9D$P.rQ+}/bowl#b<qeYt:r]JVpVe>C0yL9BLm7r$1))>wFGLwIADqxr.EeJV8bM7IXhjs=.95y5si@k=%)dLE:%Szk5@YV=IDWu[=Lf/4O@VUp=#pb:4OqOM?i-aRjyXU7p0+vZ@sTxm&9Vn/?HKub:4YXO@Yv(GyNK[n}r{@EAT*/NUTSvSt$R1p%k/7es5q!b76D:mq$Zp}gvjG?ZGrg2dC<L}/K*R!pLsKr0eNFqbvf3Xo]7yTW#Np1(G:]v4khfeQ*AXxGl-yLUeTYwTNpn<$ttzef(<V2%3=10fAiR0&S1#rJ4L4^m(N6NTJa5:SYG9X*1H]1Y<szLjW+S6Jd<fIp}yX[M$.F&x2OU9[!h{dUxcJaq0D8FNtr?Y{*RlfJe2STK?FBUtp[?YR9rY/+mr+b0BdW=fn>$A=nM^vAgw<Y{tck)JQL=!t<>+=iH-zAV]Wd!Y>0K8C&1aQ1{Ow0kvMHCisZCpV]m8y}O5bp!}DU#h2(d1UD%O/2)%2znrY7FI$WcZQgrEBM6GXZQ!=GQ^eND(rR?{Q2&QS=&=Zm]NX+1Af1A2c:6g:a8uiT?3]vMrEv+&jJt&gM!$X7wg#I9p3!nx&7xq5(Gt-?08jT.v3+>XG0)B{Vx?W@(V+)]mJw/T#YYqlPZ+S^Y5c7)&Lh+=.Y@0TTiiJw:-Y4y(MWKRUKPfqq$U{OMpS%DxU[vGLfFU6&WNL^Xa=%*L=ypW0(UW>93*)6/oVV[z]LKR7akzQ3E*%f^fj)(p4158=-/Lucq*-zqm])ZpifV89i=iU(b.8uQSB[N3C3i?Pv%)>-s{z.T0)H]*v2=WM>PX!:*v6by#E})}X!)jR%F>C0Bc6fcqWmIyM/LRnQ-uoW<e=JwwCWm1cPOhMe@w=.Z#$[MxYT3Ut&%^q0]Y<&4c{lQRN(Um7)a4}AT$-]T{rI2G.@hYWPp/FC?4B)&@S4v^n6yvX}F}Y6:b[}%Kwbb&p<%5O!LRDTc5[)$0o7OnjI@pD3i]vFK(VApv2K2Hi$[Ug+?q=u@lDDOc95J/YaPR=gcR]xT5w-50.T>-Q{0wjq]Xz8v8K$Sw73}NXBTv%t5ryZ.]7+}g])$)3]3WTDDc[Ek1Z-6WQvz?(UEzn[bopkaT<8>49kv!@-HqZfKs]iUy^@(rVuToUajZ6nxC9@*gbDW?:b!(@)6jQ>9hB.3yLd8CNzBO?d^(.])f<1GJ^$Y9R7sU<}$jfRnziy)LxW8CQO1}<&GBVN0WKKIQov&CEb%B#HM*j5avA[fu>df$>^OEated%}BLLbf^{#DBJK}O#paaM>@eGMh]0lI*S}[ncW&sS=z*BDVDEjwJGlsRFg{7pZ.vQW)I<Bj5:sk=oOFk^DM)p}lr>*cHnLm2jV)Ywj1LbDo4c>%oc1[{1PL))8X{W2w.&t^/@!]chx3IFP!l5Te$9PTyCXz@wU1SaHh$[C4tw7CGW]il(fMn7jwAnlj@&IuZPbtgsP:Su}4)*fF*9#EFUdbysKU-lHhLj:])Z(cu!i)XWOBN:9Qe?ooxmn{%EN(/{tHY0yE)Q#Nne7%LA5?UKd.E.@8nlb%tl?!fgMOt7QwzSx4L7v(sd/Ec)60-(a#ilwQELI7dREm3f^#Vy[5U%tFnmm[lKj-Mu2gM}pNFkAAfJZc4TPEU!2qKW%8iwd9P43qK4UGaEmLVU*>xe-Oi3agK7<)U0JOTzUH$h#1B@PMUfb-$NhQCVM)vdI(7Vji%zF{7)7fD.$&>#cH-2L2Ro<qOb3?ETM+c^}#>zk][pSKO57E]NlML}{K0]eNK.+YB1lT}>/FSrM1+=&t]59^6vd4aQq6GiW&ZRTY<%g(.0%Vsl@>MXLsVEZuxUWXWz-6+Zqmv##Q7AK.eMsvat8hB^v$8h>RRJCe>J9tVDpA!udgDwHSu:s<]v}qeO>TMPOR+yu9@tj$ykD]DUxgek^v)V8en?URb*Wsmm-qk>yFr1Kk@TGI@[ZL[YwHgVwxh6c}g@$MLETtcmX[6M3zM:KRYxp}*O!OZtj:+d/MwTLr:lWM3#{b5@&3E5EW-N@8oDqa/?amtBfc}e@NaltTh8rt5R3i8q]%oOUf!tpX9%e^>5H6r%ow-sa?GW$uH<()/+dvzv{Y:Uzq((aq!&Q[hPwGz:eqx6TjfSAKC.X&P##nREJNiGZ=>C4BDq1rS/vRzhC-}jE(RZe4D1R18@Eg*PnI}yQCGO(&9:^7?ccWG+FyYf?B5%AqQMewUCtxeX0{6!uTUuWP#L$o(Y<VT/5a{}w]0KB*A!D^cab?YY5M{E(VjEuV4HDf+XU&&aeg+Zp0kih]3f=a55<-gvPtiUEUTj5Jm^8f)OW-?:.C1YRW)+MIb9Y1xE4+*+Gn7HCOQ(=^j62LJL8%v*3o-(qC=jY*Q{tx4o72t>qrsz<6?@P#wgdFVTICY*=pFuIQ!=MCBt<YAK6K2N&CwhU-6kH}>S6ap9aPs$^ug@txBs@{*u+b[hEmtXrCw7-TJ]qGm?!CXkiIyqkLJ2@V8>AzMA6l&3NrF>u(vgTlWDIT@uAZl<T5=q}V!RLes#&Vo+Co#C6ukbL/ObHFeI7!7VhrZOOOMk[PYtvVxvNrCk-l]Ro43aXn73o}&AEOqY@IU7M)M>No7/Dl/Iw#<8mR!}Ge#zuHCNLWyqKTsG2.x@D.i=9BA6.v%MPLi>QesB@8bDe0BD&1*2#d-]xk*xtAfL{+CUMP1Ss.GVUE?tWCKdYJFOf)uCk1{C7cyL!^xE31/Ujbci+#E<bnaRiY(5HN(ZxlD4)V0X-f?Mf/(+ugxLL%<GWW5Pt#zbwDMnvGAG>+0y5-s.(kwnO^VIJg!L2r/4#/^.8dY3f8qjB:Y(SD{Ausm*{oTB}xlV(krJ2SoKudVUO}ZS8-ckJJtX0Hn.74BgI(a%?k/efv$CVCi<WmgZy=}^f.s>Q-(l!adq{BN7+7&%3RrLGrSTA5}K@W@*+cHjyqU<&8MmQ%N+f[T1p[b5[7[#zyGJX#W?r{A9I]5HYNYp?$F:Im3JokI5yB5]R0F^9AJ>V!KU7A+!y17]FECvM2vd2ycuz.{ijs^BelgK0{5lP$]^&h$Ic<lSzuMh1QwSF&Dav7:o6YjZy8Yz/c[$bZS<J)b<5k0ihjIOJHE]!2JInvk)lilt!4:ot4$nwV-.q!{m.<dxt[kvq.4[?12/fK)SxWea{F9Id4IdaSUpo@1@]C@{4wtr#jFk$uA+@%j8j21d?moe{wJBiws3laS]6VmvYGI37Ah#sy5[jn/Fb:j>xj?H8Z<l[?:I=-ltC$=c>[NRRvhawE-aRM@/-IHh[Q)HMvTd1U>}m&sMhg=h@WS*LvF#fY$6zx:(OX1I+*hKAX7B:Qr(.2l0%!}NMn<WKQGfP2Nb@s}im0HVIDuzk/rJl+<c)FWqx643-SADtHY?jP90zjiZ6[CuU]x4NoVa=R(I%$Cwf!I7D!3kdUyy&pU?BPz/?9:Ri*DDZv]TrbEi675>7hu)*%2n9K-HqtENU?v)ZNxTTuH)FttHv@<)%M]+w.5Uko4du7[=5O[7sI]c1ZCeU{wAX4.g(t>nH1=u]^h$.2)Ow%2@[Q3}[[r?xvyi(}m7dxr!W4dNK4NxM@XqoNIDUjDe8{31IzXP3NT/}=RLsGsLtS$v?k.4i}Jax+0H0!0I^0368vZ!e{FK}3jsNt328QS?:Q1mAVkC?@DIvNrwD8GJ4DDrmth!cZ-N:}q*+KR8D9-3pxJOeQ[yqxopCk]Mf<acT3YEUB0f@br[#X!(kT!:]Py<VwoykDkZ<WpUAW<92^4Xmer[ONqN1<Zv%FA1q3N=DyWUQ4O<(QG..&<o[2U3C36a*A%uw)=PGYs-U92p2n}@E2U65C&82fR.Mg*A!y>Ddld(1X?uZM3N(UUUN^}wBY+rfX(C=a[:%s43v37}r+%htDB(5zV=3WCT#J?XPhrZ!NqrJyH^rJZ(URrS)@Mw}LXt*PRx?*U9Vpx}VZqczqT4UmRXpthRpdBXEGi@Ta1BUPMFWE2mQ[Vx*fs^=4w}Zh%@IH<[C6WfREht%ZE4xFtw:$?mzu0?t$<xen1d*+%twKp}(kE&kdiii0JSTJ1sGW6oRX*ua{#r98a0@5}3BuJN(@eT6Sgqb1+VX<YbpaxNrwc@>FC-7w??YQ3v@T7Q^Cqqx:!yu[)db]p?Mtr^[/YH&m}*?8^c@rn8@gB{[bj8G.L[FnjJ6gtDvYV]S4#Wkq69x1I5ZgP4l&)kXFHZ7Zx/2H&r!+35Y6kzI6vKHq)/7pgTlCZ*Buf<)h*uO?B?(Ra55dm8$$}cCu8W0qodZsZW*]c^cW5W-.:xsKeEn$vJ2efcWz.!xL>x^2&CV-PC/rLFfZB^+$K)3{GQY/bF+#A67Eft2J4==Yic%C^y5&]da%vMg6NvVB#&aKdb*bjlND#lD%Z2nq*?b1M%Qm7jKw2qQ$SgYDtdw&X?6]7LeC-R)D!C!WNMzm6#4#AXujtG<@^gJ<Iqap=L.U]]s::!NR#P3Q@waU.yZgT7g+BnLX8133ZCp8kFg@3=^>mGhouM2wB![Uew>XQPi#3K[f5CS1n&&dWd?d/8aU#1tuqjqVA]-qFv?cFgS)m9n+cjXdT%*]fxiwn@}3(16AlIzBowNsI43(l]kwJHv{>xOF:l7T.N5v#)(ZFUX/zaC-vBL(C%GMdKPL^Ul+o=Jhb?7MtSp?*CZ[Q=(JWBobUu3gbODF0v+=AEtB65+kuHJKD%pJ{+MIKx5nA{1J:)4sK6w.YXrFE2EhgHgWfLuU>iHw*G+rtdbfGb8:oKiuOp67r&Psd}v[cIKkkBj{sKGDUULrvu66)pH-)s#{7N-X@gJQvuy[]BdNJHJM7)++@Krv0nZ[!m]o@grii.)FcoqyMm:hQj+R=sPe9rOHk#ANSUKN/0O@1I)1ZTJozK.q&:dOa(rAcjC*&KE}M%7ht=}YS)6zYae{fy5HuT(z#=QJyAA&G][c+!F#(3BEfSjWHv$msQ%@pT#)de{&Qk-Q4uL..-Q]cb[NSe[pc?[@dvg?@>Q0S:T{W-xYMEcNXfl3jHw:3ga#^%SR4gA?#*-#-R$&:.TD3jhC5d0G^y9q#62bsE4rv0x4p:i7bkUfRoK3Cw-u^dok2YQghwAjo]E9If32ZAAXTAcL)Nd8%FOwjy2+?R#BqZl:vdG@SO5P#Dv)ypkxJos^?]i}[Q?v1g?w?HW&%%k>G^r%uy6k}OMdLSq3?yK4%nB78qF^%AUnc=.tj*XT&O3Uj:S0fK1(pH{y>X3{C)9(LmDshr#qUpt>G]k5f>)!$)Pl.CU5VmW0{S[<Ampnv[oQWM3w7:8jXrW[1SVIP&m>:/4mUla}wYWOC^hWu>YP<ol-n>h:TuKRX!*r3S=>+I^Wp:/?s%xylxY8@-WS83Zu1no(ka!wxc%#uwAJ%I){P:ck}hyRp5OZ03[&[y-s)qVwq23OdqIf/XJu!4Wi%90+c3>/NUMt7yYNL6I6Nh-Y{S*O[*LR*hRU)8dv]-oAjj&QdeGzyx5j<IZ=Qp-H]VcP*D{jd@PkE3C7z@Lypl[:zPBuxm3JIB?JwZno.ftmaO53kTghI}{p0A3aIuB8.PcPl^1Y%axUxSAUvyq&pg/zl!*CGyoO5APw%$0+KW>B!H1HOa(g:B#!)4e>g72&O<4w.&Yo%y6vYCX#V@MBKlOWB2eI[}tScNTrHF1zy^tzGv&%<CmB*4kTwyb0+&U36yI2*V5Pp=fWooc$1nzZ=lf=:qqHwZ${E=3[H>7nk@}ZLqCy[k#Lx(Ce^WUT5X?=Qv-NAhCww.N$Ry6&r#gz%[$l17z+Zl1h[AJ:-iI:Y3fjq7q4#SEBR=ePj8P(a9+EF:K1Cc%[[Wx:oubv//[)}>*(gd.18}pLOkrmgl=imQa!W7m0uZUiC=4z(MDcdymZ/f3>Y.fEZEcb>Y}LHnxQR*%]4^PP(?Z)E{%*P>%j/*Yj$MwLmpSDs96vUY-{C38bOZq:Zc%m&tw4%m0V43ovTBIOc%kKsUx-&X}el4N+%TN:&KZ0K!Vj7J[SEq)E88NBpUHUCRX?w5DqCjrT^Vcl}@Xa@4ij[^n)@)w!PKYOruLVwGoTy(JROdBEL@bs+WX^#q:<2Yx3S&7j4e]cFyv-r4[j+3[q1%ljn$91amqVphlfiwmyw$l5b?=8hF-Ct3iQz3V(!FP+@yxANjXXrM{m^5SQI?VoJFu?8A@9=BF!!48$isZ#.}OunB9[ac7}6a$Owfdw<{jS.nS]@%xnYeuS3fqxB(9u2XxSHHFc@Qpe1oM&Z:T!z]VyUj^F.3Nh7$O?[Yb/DZ:Ejc6qFEedzSr:BtFT[LT6e.@THABF(8#Legvhx*XjX]qTWZ$OvTqhL2w6oYH4@SNbr3<t*KX*{ZbP5TN$yhM24wFsakqU%%](v!FxU?%T[zkm5EHO^ZlU%-eGsTMHggFi@BKTNx(R=Y31<[0llN+?Yf!7VBN^4ot>mSuoY2&G61-rJE-Z7#8}c/meNb4pi+pxjx8Tt^1GU=6C?[gyEcRrRZ)K2Gj#CsSWd-aATP8+culT}i6kAWxJ?*)q]pVKklM>#e#@<fyxUNIIl(4t=OY9rOzZ0rpD0gPbci^5decfRkvX{t$TB()06xHNl:$c^5F*vv7UsmKaRX6327*#O+]nm4Q9!Kq<C?1*hEC%oyaQkEib?W>^zhm7{vVMYF[Z*Va{^t5U2UE5KSG]5d/K<Tn>IPf^KCwU8Zl+e0iATd3fc+?@rIu1i>aXA*[&D=.Bl!g^dx=xq5%+qBd*f<ny#)fD6&RAV+Z<Ax]MtP(z<sBdj>9.U-(T-[m5T.b@y[<Pg6.#Im^h->Fgt#8cI(zwuZE)*O8-Y1)ZB90{Z.xqUGZF1{/=uEVnwUvC:Y[SHBZ9S:D)4}qqr}dcQ&%1EgH7!7P+ZFUX42#<1Se{f5tl^y*?MW]![#KEDagJB6Kzp}Y5Ns)[}kQTq=uM6WWgp7[7A-T)d)O8)I$ATzg}8ZDq)=ri{B6(hXQj)Ld]JAN+>MF)*hI#L.^Ojkv.jGKR4Th)@I-dEaR?zIreQtJ:/X>-LaxmUM-yYBTL6=cygjctl{GvUprO*q{7A6+TUW+MlxG8(cBc1s:bUG-ruA<Sx?w${Ftv{J>U}*iU(YCu92^c8zis7ORFgLdqz@fw36l1W?>Ro4ep*H8xEtVJA<Y#!yf!H*T]mjt&r!{8fsk(cd:q^2)=0tQ1jX/pPkCupwBdV^qX][U%UNj!ngnpP-IB%N[ok8>}qpBRqnBqh=nyA7ug#]k>:I3nNM}.@L0LmlYD.0TZ(GDY+RB%t<R]qSe3x.pzeD4!-G@]3>3otRbVScAy&IMPF?=DNh&3UPa%R(prAW@M7UjTZUG[L.)lc&fc+plrswr09ibW(H?ohJgu$U1Mt-p//=Ui/3l:You1D[Pz/V@Ys?R<(4omD4Oob0mX[V8-Jz&DGijKv)5<fmUj[$EmlO4:bt@]e[&4zpkl6/vhz{L7I6G]qCCT?GHqekt(X#y7ZDk+A$ly1<?dFwII4xb:z9KLbUEcG5hx8{u2E2Eg)xEYJErjE>XxRHI:*zNTMu^0jDs4.r#AD!lzZ^GvSWuQ/Gci4q0>zkF:@O.Fm)ftjiHH>/lZ]A:.L!I{vZ^kod./2uS}B(wgTHnJZ2apOja*ns5m]RuqCd<WDQ#O}RFZzw*#H3FMWd^D0$C$ii7v!ldJUBLYG-GE9x.crkF)1I5Ty)+vM(EOerV$oQdmBD.{o2Gc->Va4#L(ZlQMKw4iOP{Q@!@TKO=BxX:6VFGwyikx3xR)vMHgryy9aq)>l2fQ=QFNNEf?t72qX(y<AOnk(E-KHU&2CeN<F-fqb0N/3:rulO=HS@7eG):-NdXqw3e/RnaPJTPVsxN0]s!N$$hKQ7$B-r%UntO#07w!9vKJUOc&IeSut^3>S&(x0bn1<h)f8<9yfOro%m34-x@*2<jW!qO)Jo){*(q#kFYviPrqltIWmV./I<]@zgqY0gk6EJWX#D.(KxSC(4/7gKr3=VF:=ZY8@+xc4io+/@9.H2v.+SU4ATIDqGy$>$-NZnFgA:VZlB+[.Nm@2%&N3NJ5z>J])MVp94r(>m<SM/6(TFCChyAzJ-Nu+jctdCN<I&=(z{n*1xIGg{qQjjRLYaw9kuacjs<URF@nlE.IjXP.w-]Jtn?4rQ@eLNvPg6=y7e@oK%0P:R!DiC:$Gb<:Wyg/rwF!j(*X7g0B97SV<DZ$f5f<wn}RV}r]dUlTy{!xgIeYM{?:-A<UM]##8h((F+Mhs!Zp&?C.p)[+*UItk[ST>op}]DMIC4cc+ZSRA>+G2%b}%sJHtBC2h+M.QeuX){N@]gYg-yVhAl$zlMz-tX<MZkIf)IcvS%!B#Z^rYzOn5IbO7fG>+P6GPUd.)f{54@fOJ(A76]B<mKy%mtZrT=xO1!a6N*mN6j3ZfwZOLVs/FOkboZ<HdSk@:VC&LQ4T*#gRQyDL[lPWQ5g$d6D3:72q-WCq0Y4lYBjSrJitYq!lE9Wcu]guzG!kxP=HC{qUsz^IxP+F?Q^qkIX6N/4k@0=ZWZIYEL#]7y$/ANPh*fLE-45?y^]cR6meLdwf>Wb)0+<VOw!Q=8muK+u#U[xjB:.xc.{XCo3M-vqEid6CnWQH>erm[C3k)*oX%3.cq{r{Z9Z0vZ7vD[>/E+C{LK?bvqlCI}3Gm^:@zQVMh2&=!&:Ai>#Sdk/=&&3#V1Rf+r*ZDid)Ss-5c55FvPxrDjYwm7w-rYYzX<:W@5BOK!7T.-lEgGb1eP6pP@937[0TA7bJSanlC)fecNeX8uXsQ)3>Qrplgb<2wOp*BaZ{SeW1{&%q9vEH+Num?<.-]S<]hibiaAArH}vp]rT/YhU8Ny*.n?:Vn^ajI:oJ7c^(9K<lQ7Z-qZR42Cj--rGf3Xkv6MKP-Z!<?Vb1im6Zx/SQ*t!mxd<e(8(gQBoIHl<XvYd^LG<KC(%Y*^FxmS0}K]id@&XITNvAPe6^yl8J6E7Z{RErxbc%Oy/}exNwuw3pnV!5c%GE<e:$-?s-e=gf{#j<3=-x}2T.[<V}C$xqx)Ze@zIwWHlhAqf(YwMY9<FI}XZZG!kyi^?[pz)8h4TK*#4t**7+U%?$+E-CxUfVeNq/?2OO1j7aQXL1z?t-b6sTq&YMwUbUX6f(wwJt46GhlexLu%+NI*Hr!wK6Os/<nIaR5G[tlgHwbugmAAB56&9=)ocW6%6&*zURfxwEFr8-Qi[M1DO)k/i#@A6pkwwi5&Bkg>y<4giaWgB%@mR+bBd*}oaeXNjm#{O!BS<pNd{.{i6%nPeFPS9E?OZ)Vua}x-<1stK7qU>ESKOlD5AQYTB/ZlApPnt*s7l&j1CFoOvqunyur<eFXFh5qoT%w[P(NE8IEG$R72+Wg7uk4Eu7w><gBBHXt{G^RfamVW<0T#%HwK&)BMsd9(GpDx*vmOraXAJo/P<DQFwydFMo1NM]#]O{6i3<mp6LE9h{pNjCe)TM<hgL[$WBUrSJ69zQ{gxQ#4d#f*AQ3.AQwYvrg$Y}DYvKp{[y.=mzb@z%W<&5UsJ!pjnsE0JmG-#FJpWPPpA>LVu[3kU7WH2v>h]tT{XNgLeWl-i>i3f.VDIi5Zb#Lj70mWS]F/B?Vs?]iiiPiqKK9@]CEDEBDHTZr@j]e2ONvE=LM+mwQF:zgNFZO[mC/^{E?{ltSzQjGA(R9R0xKGPUiulssZH^[TK8H#co5XVdU&P2]ab1OB3$4xtLj8>s0xI^T*hUn>)1hq^tlC^o0C8.cY-U&Id0-C?9gwAUSO$q33nWnEX&Kt)X1wljtlA&0.he]Va=i^dCu*kUfh9y6wI=De[Z^tg$%?s^gpK}TmK5fQE-p2>W0<o=%H74zmz2fO<?Qm3W4H/>$:MRQwpH]7zT$b:IrY=}LX#R2c-j<z3Z>0$zW><mc@iNT4st$]9WRuB8Dd5*{@MWP5@zjv1m2$v?V*(XoXjSv]6!023pmC:1hm?vTgC8S&7<$#?uA2Z8>e}o#U1CG]pyrjTSbZm7&fWutS@di@}AE<-VtUY:[DDRY-]g%BAHtElY2#h-]ENs+!WhRYBw=q2YK$QaRKcwk82nNKjf(+zx1t&jYaefeyr(kVDRnI3ZnHSY2.1CQu+:ugb/cH]i!YFVA$Xn8n&^y8H.v(Rm:cAD:*R9Ww{EyT(.[J6WdSZx[-5^07Om.W)=p[5nxs9W{X4jVMz3#]E>0c9>HD20$AVXX1ZMp8]YbDRgeO{Q?%/143.k2P:T{2PI85)RcVlKw}5>}70t?TyGih$IUUGKZON4]D]h<:#7lC#jwh/t%w##n6DM$]%<>b^QUy7.N}P)Um=Q[&6x+3+ET2FPUH&8Hghg#^-=L$^as}iorZEi*$T5N3R+Rky@&Q1!9}A8vX{F(U-DCUR08(:aCt-B(2@*cGNUM*WnNp^.!@Y-@g<h5x.*eNs^AUq08&VA<y3.Pf)Dt8heNqZWuAE6VSl.Ap403Zv-}o[]d!i>]bgM:Y$kX5iSGTT^ozqCG9V@CH.+m0Df>y2g4^B]HcLhEEIV!=R(+^P.stY!U-8wihQ(6*<txts!rg]1su7z-m!nl4(paG>+/1N(M5yB09ib+G{0BK=f@1n8sJ-nSpw8>C97&-7r?9C%7N(X-I?&7Z)h[S:3Q!%K96uyZLfp4aRnY8+Mx^F1W$+q&SihTq>nbXJqrc}=Ta=&0)bEL=hyMB)LXeSUg@V3TkQ<%fi%$heAa!M]r43A&X@9M]K>h$}tZMSvW!L:E=Lj7dLwgmw-+vtaGT6/1m*CJki?A-?HmLdfKT9x#3nYJRqLS-Q@j93El6cTZhj[(UF?1:sww&gZR9(7Ows=^d(DcAtZOBoPB(BubWOd:?lJOrCey:OYyjsc8kc$!k0p)0ADSg&n1}lOJ9q0v(pE!(EhqWyw=H2sR$0I+LWf2Txya6f<{dYDu+Tp21t9Sa<YqzK1$T7%({>yz4[-WNT?w+{g$T.6MfD^W1yhp+w@Q2P@(M!9A(pp8@CmrZ-%dn2fiaMq0XHZ-.w6Rn*hC77n$/Dp[3ri3DI?tDd.xlSK@g1.Lwz)7?]YCRctS?(oQiL3uB07!/?Ax&!pBU+(E#KkT#R2U1mZw6ca#NFer5Q5Tl{*:ET2OFb#tu3B^2LP+m6PVrk$+ptlt3y}bR3ahp)8V@n@hlkaTAzyX<}bTyM2kh:^y[#@E&b%ZL8g]vPxpkx&5FrW*SeS3UGEea[F-{&[8nK+#G]&/r7t$P&nJ-7Q#1Jv>y/}D7q<PTaYQYSWJj+RS0KXYw!%&+2#iy:gJqf-+&8^qMx6!LeE!@j-[0]w>}:fRsp}]t2]c>tU^wiu=qv@zf!BKj-Z!g$xOGec(1z=o]%XZFA]+e<^<f]02-[IrXAMJVRnDNgFmd.Gl3D]w{6412g8:f<y1:0VLSlRV?)c5BCt6lYve}WKN&^6Ub]#=ez{&3lJEPv!ql.UP.z{xcFN)c?0-ATr8I9a=v1I}6KZw&dZtq6hjuzvHPxDnOycV->mhB1%$v<-Crhei3g:5ZCFU@%)a[HQ[swgdIK#4J9q(z0A[a-R:2xXIchEe]J8M(2qQk=Y}Jek}s9hcvliUS<8JoQ&*QIL)3syD^jF/^l%%*Vc(cwl:]ghXY/OLx?BNX5!GHb9-:I2)hwJ(oBz&$9Ld/*sY5cY$8)rEu^#1HRtC8Xp#BOJ(Nt(!:XnkEIs%t@VIm[K+.F?k%FZ@bLtNfquskoUi-<fbb<b!A}MNvL2##S#ojb/B^&o37%r@.ZC]M$-.^?5FF$0)WmuG@cH$0[<sh=8cDm@U2Vr/YqYr.:RhA<T-D7O%T!2:@Sg&.}pbommbe?VnW6.>t{x}N!T1K[.-BDDGEgc+sF^N2Zr(xVD^L}+DMBxKy9%B(8Oa]U7JKq.^4qc364a1DwrvBJJb-uXfcSp*tkL!aM4^]sryWO>-1yCq=1Yo*Xg=Q&P%a6@4Lvfbv!WcjS#eBr+%XL?xana?Iy]^Fr7]V8)m<p6%h-fT<U2m<G(#:xhl9WKM50}$[/7oY[F76/GbnW51)[pU%1P%RyOnBrJvqhrzMZQUtppj.R6g=AB3IaP5!&=WhTQ}#3$S8pST@wM@@:w]oW-qfFu%YMux(--bv#*/l($<FT31jejhL3K)K22X-g*%}^]*(ECQ}5xX&{vgbTUpzy9AY&u$(!^+J41MxspZCvYWDyaNe=G[F]2<.m$.otnDpzVtOV=cJ+4x57dA&1[AaAu@6X.-5tlW%ax^]0U2+$T$0ZQt+uZr-X($u.@T]GRdH^I^{jK7ru*AU{39?{.p-J#q<B*@%/yS=opt^gXb5-*=+o3Xbfj5eAZbUM^yw/(HV[f}%5X}yFSGF{5Mkf6*GVykDX6Ov1zMVs[kILS:2%12T%/D&HkPF?++?:Fccq(l%7k{[Y8?$[E]yQogQP^Zu{N/(^F[<E)]T*+GpU{{@i98n3rcS{YHKk1S$)I-LVaIU4Su?}@E74.b^T-{hAp^0M+nu@5V92U%s+:9AxqEaI<hhKn(6K6q/9MT+ED{s8{0s&/-JQ2xd)E:P-mJIN.M)?o3R#)D&HXU]yW*pKnS@rp^Xbp8UeVrh6USgTDig:i2rucBm%CwRTEWU1]+!N>1QGEG#pV9xKw<2wT[k{t(eO4QxFYXViY0f9+w1o&4(cX(kY.f!K^vbUZ.McRt5ii7v?q}!c:/UQE&A!$Jj/OR)1lHB!ew/%czXe3LfR+MDvDRqz6).1qXkY7dB$/k2L1eZ}@S&Y>Rf)nk*<a=jVp:T)^3q/O6&H^uQn#QkVIAbb->Y5Jbe<.9xi%N4tZ#xywV@uo^LhM&6B]SS-b2<MDDujJWx1)X8#kJoYCg>ylrRhl}bbevtt]I$nMaQB&GCB3<&k2RJ!RX8CtMorNT]3sPDmY=DgT(OkcjM]+tVJ/JXQ29w>jeR}fjE]+]BsVI:cR[&tnC]1>lAYSvU{Ve:r+EbbxdPVa]3w@Zv8VA*d-poKO*O7+YKITS]qt*hcPIoXyzzhMpb9iRJLr*1CjT7HjMM[=GksTYPwe+ORzizgx>X^0#LJ^I?j#&4Sh-75pCy#eEm8yaGttjA#bG0JaYkm}CgL6/{Ox=Z/Ag[f=De5W4*gE1l!Ocq)4ZrY60[s$$?Q9r2w?-U&F>odCJ@u*HF:jLz!MlGCs:R-iM.Omgmh<<ak@qh]AU^f7k@7KzGnWnkRoG}Qg(4JL:pG:S#]:pgLNhX^Qfy0TG&*hWT3s1(=Z5ZdnET(V(0ra.s^8uBU#i?&PkZ<f5WhK!fg6(j^+A2M?heSB^UwRTZ3JS6[2$l{r]K=6k8@N^T*!QF5ESp3VswdwLSMj*Y!/n]t4a<17!R-2!Wq:luyvhFADkr$9WM[T@7]RgWS<k^1]ub1+JB%PA5xycAcja9C.9acetX:njJg22tR@}Up%]qrnQ2(hrq.NdWB]Z:=2]BM=v?%oiQVlpKS=2%TWX)QTYi<c*>1uizA/n7LoK[YZCwedSQ<.QjcI5#l1:n*$/NA9c[vOf7ESr7%P[vt]8/c<GYHqqDba>n2ak>FKqZ+2[HgB!tslKoBIMr#h?wlBbQ0ZZ*OndI/RI5m2>}se?O76g>Qw:i-9<6Pa%w8:OF>G}u#z6^F>q+u(GmqW5OXLF9?]x!ortu:5yG]KVgj*f9hw}NVwLAM8s@3<0%VwLCztgyMb9R=>$N(l+!^B0-9i^M9-jWcsD9UBZV<hfJ*mIF.CH<D/Z5(4!a0gzuZ6$owNGi%71)[mq$TV{hG#P#Y5=S2FHhRu^wSQal4(ia#EL^>8QjO8SXUuD6AL)KYdT6+AWvdvG]].+8l&2ir(mVdkyR(XDfEE=gBvIJ%W2k0+c}UY{]XY+C4VrDj}HYTi*^Tzq2X#2}fkd{m$upU9OW)(9$M/W)dpCw+$%/5W:U$8Bckjr[ihN6o7UPD].q4h).=:[z*lt:aE3hRiPCal:YPO<efBu]avgY@[pC/bI->VhGjcdKIc/t^k?IAzDWyI%PJV[F!pvPqjPyuwZsJg1uyYh}2NWXFC6nfhkZ[7IF1Z[4u@y2?!kSJ7/Y+%>2L9x1ak$a{^2wTSejcoU!Z9J>H6r/YBSZV^mHRyv>UI]k.794v6P@t(Ve!Ut9b:i7bIDmECS.4-GEZKQ(R^ug$:Q<]UG)YQrxS8T>Spl[Azy&G8(@LajTC{?8gSEn=f:2$W5iOSo4O.LZ48L79C{#y?}{iBjQ#ZD?yDfxgIqR6Rxxy#)m.eN3*E(m/@-%suXD/b?Rq!{V1iYvh=Nf+rP+a>Rzu@GJ=@{D[:=#kD}^oE:pTF<CPdwZntII:*kPD<OiGUZui{<YONLV4B=Bdz.dgxo?.K0rpMG+U8a:skAdHB1VNjcL/y&FxxC>U/Hy}oe5W3uZqs$qa&H6l#l+>8AOvdAx>Upd$Yivi^&?hpBT{<c#]<(I3:8(e<Pmw:*]2Y/<ZXgc1t)aPq[Um!8xNg1nsKR>kC*07{H#F}:l-3ma%!n%qo0Sma{YT?4omB2RX^A4[?@kflY{?ozl8OXW$eyj=VkFdw*56:(dUEs?6]3LA[$d^7Sb*b7B*}YY&4=o^7!Q7qorovNSs.h4GVlb+Ydj*U[4sC$U.B<YpItn*lx?kBBXQ?Bmtn@#]$:%2>%GMuOKbbTxYG:BPp1exe(A-/#5UGl&3FZD6On>zY0q/PE3*TYhrps3x(pnf+EsvL9V[egDznG*{X?WR6W*2:1wjOCTX.su{k9rJxomJ!cTZKfhvar&Q0xFB7V#<hLB6Yoxo84ZD3LJwYMBiiiS$u!W<?qjBvM6?xlI6#H$dI/I+=>Q(c65tj<ute-D@LKKt7Is2ZZIha=Yo+r/ZB.PWeU?ZHa{!sCLBgz8EF}w.{!i2))GCUpnSnaP3?qw*ymk:-v#Bi8T=I[4Wi4]{S.!T[U.()=Ztu0gqwoTvN1K4:Y]d(xaeD/)o^OiohnuQ<ORBV*r)da8U]tOS:R$l]1:&@EWVFR)S5/Pek/[h<kql}[O2<9f3vB6$/4DO-ZVWbrd2:*/MyP^lfR?&5y){-GenSxSg??56jTUi^*LG0%bRw3II4Gjd/<UC%hy^ht9s?CbZ0=q%ZJ(/I<%gDEd#I<FDT$b)Zt=84XK(&gXO&#=4=VnM!!oUl$%no={Nc+B6pAlv3m@ocEbp=%&dlQ1%i[2jXSg)f7.L1t8LN??h002{=c/4RAZ]({/5MeC{lj56drmpk>d%AvUJ5sP>7a?oK:2a[*{^zX(s(ZC&Ca6n(1kVQvB*pAHB>!2H0NgJ+rGo(YJY*LM/W1(F<KpN@?Kg3#Qs3k3>g9[Jd9#2mT=>EdDjfO(BI^jM4:XfAFFQk7efIYz#$?tcq1O!8:e5}gdhu9i?N{Kt[}.Cd6q{0<M{CeY8!frt<p#0SdxFo[&Ee^t>#>9]FQ}DY)K#a?hYN}gF=:N8Rd5cw6sAviQl*8w*0jyC1&j&m}3uLMKYsS*/8fFA):V$rfg*]H250IwqECy:kp]${t8?$oY1nQ$uMSpzpgE0Y}9q?N2#O40keIuYca$HvOI?*dVp[4h*Oy-j7nn}@#VQBWQP)G!!zS@Ktwb]u>[Z8^SkKk8W3eSFh:58IA{MgyeeQ^l<*gzkRJB%XjsKS.YQ*<}r(0KrlE}}a()DPf!ol1:.pw<TdTtPXQ<KBoxJ9NBCIyAc@?2@Q<4chO<g<25wG!uD@a-1k@bc<A}EaO<@(xM{K1[cq4CM9w0)gwcyVQjgsOd.Y)rfC0dIppAi>:ona$z}sFdt@MofR/qdE%#aq@TrJ:!{0W(sZ%LdEr}y={2Ph[[wXzi%Fh1yJ[A<$du@lkF!#g=s{SAvNwVrTMf0Z{VRyXV<wR(06s.@f2MtfSW7Aj>U-BG@$XthK+Eq9@}q?cC?s2x&seucsCpl.rc%O<iAhbkPHDVIfvI<=.<Uq#{V3xxs%()cmqYUD:SiedAvc=moB$xU>3r0)}S=q!1dTA}qI$5E>>z(deNcfk<(RZFZ.8g&F(qcHuNpPE(hSs(DFc@Z$mv-+MG+Anppb/!%2a5F2=#tjg?rswDMWXQYG<VIn3]%gr%E$yFtqa.tl?Cw$SBH&>sZOt{zqB^u=<RfMfnEwtri$[w(PEid{ay/m{v?el*XRxgXfiMo/6^h^Df+sdI>c6hXf0BN4plr79ohw$OXN9psPK})qN#:L}!R+<RJM.s2Qc!5jm6a=UQQ}?D]R^c6X:}?9)ZT8#Kkhs(4d(ybq&f/^+:F8xbk^FQU1s]EBqZ5d9-gNM^}zS25vYn&@<PfSj-CqrQ.d/kDnwfd{xw@e0Q<3}2npO5$^wkmrTp)a?&rm@h2Y*&&hTl-uJx[THlghS6=1W#qm7w[sDNPjbV:mFi+e3*ma:Oox%A<DeMhFfDlS.GeejmA[)A6l&-lxo{Woe0GyrTepysPz^&32yhHzHSW(+<r<Ht-QwtP^I2J3LNc>z8dDraK%zHJ-:#Qzh@WREfB^mt<Bg<btBcna-v#k8xBpGOreOZZrU2EWpT7vbNfj-a6fkJu&#PN:TqW>W+WO]v0.H{#d7bk:2^lnb>k/iI}{OnMr3{x9Qu1@z&>!7*B@<C}u/3]4mVwN5%/<r8j3/!C5)X1qw-UFc@!>*SB3z@DBE&HP)iB.!?Ln:O(zl&q%GDCyY=.i)Rl*d:=k}^1K>kNDG8a)csEYr>kalsl+FX{1jmwN)[>nhMS(rvno3/dcfVrF)hlD#LG(80=#S8q6$3A!c47b:iR*O+A{wHCC[$&kOr.9I{(5ih^jUVxf%@F?/PQH#OF$5[anNG*rB7ifOoEe+[il9o>mAj6e<}wnv1pi:o{I89u%1[@Du}?M6>bK*lh%Gk:Y1G[QdsGLK4Y!={f$2aH*$=?I}Q9lydD5w8/Z@3BfdayM[H=#T.lcn+ks2lK!Ub0vnVi>^a2pW#yBB.#j!uOiqbI9g=U]C*s0*x}B=+@1Td[c]X.HlR<%]rX.&H>Ut3#m$Cyt2QUR$&*PXZQn(MOY7LfJf?}.%HSRwFjH5.>ld8gZe>agb7v-5jPCjPfj(v+v?%V?9{G?kn<^?u5X&U2Fn45#?Q&!2MS!=Yx1*!]d%Dp]FyTD&d-/3Ip[Z&ZE0>/scDg!DyIvsT<:Hbq?&<E=g)*Q#]X{v}(-M1oCGVrQadE#y$d1.v184-Os%]>%&Nnu6U[X-za)z3zltGeApk@IOBO9&9>RWB3JK0KrOpA?7#aJ2-?ULX?z6{*AbUm2N86>#>K{el-Te^B3.+<m:rPZtVGcBg?<b#*2C}*)?6QK<<gdtDNvlx%ro:ag4y?lsI(gLf(.wtaKv+{[JsaV<[wH>m-b.{#%88!k$B?@slvU/D=oR{h{dc%yV&&!7am}fNG^5k>2:pZ4FVab3H2*dJe^4FcX!GOe[!llMH@Rmu$3$v&nWX33EsS4q^xfa?UWci3{KXJ0H9):}nmMj@$A()<Hd{VonT}PyNo=W!GomABJ0-c6sA&3=JTH%Q4>NS8TMtHlC]45b=9#RLJ<8$ZNLOgBu8c?4&LS=Igo>C=oWz>s)g$k!h&SMkltaoN]qS9:F3b7c/]uP):eKN4X#jGGnCvqhfx/(aOJ@hBhnSWo9lGl$:TL2-i:TA$?+:&4<o?}jmgP1BpTICAvY4Cm23Ed<ENf&DzFPNRl&(9{^{txeGi7&#RR6Ag$<:^!Hix4q%6)xpurNoSdF9buq{z2R/iHV[V:hR]t/OEF:%SWeySdl]H@Y*klc:.McBwq0{/@[iTypuEEbf]=E?Zl)d=DqVf}zo4kzMlaoEa2kc.Pqqt0B.dudB:>=0bD^u!ViP{HzIr<:xXUxX5#Q!zP/}3(JfdKnfDL=Bq8^Dx?y2Eughva[4&qf0Q%n:v()Ok>5v*7Z8h6>]4UTd!>1PAfq?<7<IcO=eOCTZu@E<<5sg2=RI#-WEcZ:q1}oTGg$ZXjOek-/gMGR(TCT}(R1Z4FRt@3l/LkYpF05wK#gA/E]*mOPm9aRl/)?sxO89:2qWPSm))B^Xh-hbiHhHwQ&Gt3jnvKF.YqJ(m:a<rB4Eb0wogj}$/?>Y[&0Uu^dw(QQ1/VL5DR>Q^fn-38<7xGZn8JaNAqBL#Gv=(auJU@RQm^%:d{g8H%mSBMS&Xf#tfY2x]})}F1MiapY}K%?FTqf{Ouqlla]SSe{Y$3k>dg.$)FL!#qpMks7Z&}v6Iqs]Cm{-XiDOanDi(I^1deN{N(:W).1u{:dI1q[Zh#0fOPl{RC%A-gGd-0cLrVCYRL5h%7.1:}77%Irf[18Z[c&TJ%g?nnYGcMF$iG@^wh!S4Oq>W8((sN3:PW<1ns)(pk>(:jE9ogP4eR#m+-4]U=St?WuzLjUz=Ngm#r.j6r72A+26rW*vE5Qsf.d6KX3*(]Jg08HK-4y}gI:Kr+noFwj}}M.3aZ/RbUG(r.vJIwcM*Zdr+tdUm<jhaUG1q)LMWWK{zn>gVWmvPdK=7jm4)JitkAD@?AG3n}thb06RN{z>XXh%I6JQ&jX+G]<uqCW.HFQgAwcrJMzmWm+*SJ<&FzF-^(bku!%4j6HV(bjkR&34a>}VmHD[/]@Y1cSy}4*v%1y^6}YE(to${VzPC{+[%<5<&YNf%EIvpkDZ^rb9mbqr$uU6jc05&ijDUeJgCGuu!?0<f&PyDjY#@q*V1$-j$i>vT1kw}!m.!Ai69y(ktG%gwnFsKQny=6w<nn1e889G/=NbhafVy&ypf0I40u}Ceh^bj=a=<dB6W/8bfRP:6/HJjdSo9J.!$09G)r((lCzrP)!P&fqXM9t!vN!={->g=j]2T6W$v+>dlm1fr*i[)4^f./Q(+dT8vl@t:OaDDD3Ua)ZJGGaGA?XbY#@W>d]HzlhY(]lmm9OP{YqgoBw$NRrDtLta4}*U597WaJ4S6DsNeU6EZ(t[Ilc8xlZLa?-3]I1BNz9l.)R36y@LI32f&OVlQkqtT+b8&qrKTBiK&Me?S-9JO8>$o+s#S1X-<CYw(PfXmYpU2X6Dai)[nfrKSjJ-+5jV$wJ7jbW62BYiJYboFyi2mD8N8WrwD#(cVD<W^fi>[$5:m!2V}TQ#ni={]Z:0OMJsuIs2yb(FTB3SSvH[vOB[JRaDXlu=7rOn2S75SUNWsQD[6qMDM7x525)xCVMzM#Hsof[}J2+DEc-/y.L!([vs5^?er38chRl#U3PQdd1U0lcQuT1.FKWiy/ksK/!b6}fu5IA!:7EuYL<5:ZyFLYeDtFTpm7dNH(Sf0gRCA^C{YjT34mwDglW6a+N#@joO.gdks42NJP@kk%}M$2XcgU}=j[]AaIlDY.pd2cqJuvb2GL^tOGhjYAr!bvMVaA{=X2vs%-b47t.OmCY[i&cg.%)(^8hI}ZsEZIZn1H6<<Ez5!Lg?>DGkJP2gDkyQ1?lVE?npGe#WD!U2>}/<({SbB=3K=K@9eI}!?!T5p)w:$AjgiXcv$*yIXf!PUxxDPL07^?/*=X@@msW(GWTe@Aq%0x3Kx}umHVO]0X!gJ58NdHnEh(y(vr@R5aP?H{dJKn#?zo^h&S/Co8}&V:rDSrPfA5i:uMoRIz+x7SP>vn[DP<nQ9w8sYiQFmEPw6!#y*g7S?{$BCyvPLYFVsM$z-T@T7bTj&#B.tKkIMP=OVpJ.KmyWniLbvGYJT&IHLeTt*#7X1LhrOtI=-U$A{IIa2w%:qvVqgR:4@i]g{BjTC2<.3=1JJ*i&}8y/ivV#*<id+)Z-a=r{G*@P$OT2[szJ47jQ*L/>h5G6/huW=i2y3Rl![!qC9Wyl0*@Mv}@.$W:[Op(tHB>EpC2D?uGCk<OQc5/Av21ROK1DpX2gA$:Mlr*(6ka]^7$*j}{IPlj%#&Eg7O!D5eyBm35aCC5iuEPTqCY33y5FWk{je>E@TnYHBCskk@JF}Lu%x0Sw3fN$7%^gScJ:+O%mV#leqAAu]iT&L3YJ2pM8U+<[MBd/)$cw-Kgrq>#^rxAl!gP1-+ps4h#T}EizU@o7Ym6.)ul52UIx!=+l?jQ.oM(7LuaO7T6^k%]I:7:3Q}@jh6Nl)?HoI/.meo*m#FzDv??t!HE%)/:squ6jT2[Wb(*szgRJ?W+u#2ZVLZTIcOpiS74+]sy?FAzcq=wYLb*DwHmjN.DQWu2A^S}J/nL:[FPh18i6Y2(g}(NxfFiqY9v.:r00$N$E2O/S+05ubD?3%1z22Yl[xk:)VKkOHAl<F/XkZBl4+7b1NTuh}{0Z!hn9mI^=hD-MV?LA-p?8dYXq]pU*nO59Ju[GJ(e2-qS)QiH12?>^Kypw?b)ZDh[2+pa19[Osp1tx^bTn/xG36dWIihGOg.4)[L:W<qoK3J[CKrZwVSiG!2ETpr?@u$cu]*ayzI$y-7:5#u.NtyfcghQdUNwZ[8@uP!6-fonWIy#iDY5eb(=5I=}+eQ{42pDaIdSH1YpVARCT:B:Rj?MLCj{oKy6)uG{HdeHa=8:l7r0iP7GVoqw*ayHhDwXJ3qk}SSo/TGO!A$4KWm1q}jk!IIx=B{KGGr3aQlkO6w$bmXVuV3bmeGZruP+mQE}YPQbA@%Mj4{h{XfRZaE-mHxXG?A{oM$LN/8IG?RI-60%=wqcLV.ABo$B.*7v.o&Wrj7aNa}mdfjGFS#ujzZuj+jE63+Dh<Jec*pOQ>KMtea}:3X.eh+<w]W3>9yMN0ixXW}7ZT{KnB(u:^6-)].K%:epQc3g91S7}GDUqkB>x5yRLKCxXmI}{9LU6V>#m8$.c@.bUc1NA>TG>^!HPkCBja6iuSzCE+%oiiis>X64+a+j-hSOTc}Lmk9fKulRvf1k9yvn!A3O4B9W6g5@uF?$4(5S0dlFO[s*zKOrnxiwHYjY5<zaS+:I::Ox/*]NF$T5!sPxmQhvM)<qrjKvM/VO:75@{})[}%(!J#jIZ>y{SHX.?OI#TepUU!6uF5#IuJgr?t):6eoX)r{Va<q!jGj3v)85z$lYi}O$d-={x&k1Ck+PH(!2p<^Su2.*cKSaPb%WOBGMjm7siMT!dkkjmVtmZ%0PqWCsBky/TW+m>U6EDC&S(l*G.+YZ<6zCy#f@S(v@wDv)9]k<4XdlrZ3[P]^X1s}QHa}OlBqp{JV$7}!@^EpFAsdySmh$?g=9JvUq2A]BxY^EPUN::>MTMJcC]ZW-{orT]+&NZ$tb1e(4}20.*U!/X2[HK-JnsPWjX.a6W9&6B3S%*>::}P[RKRTfmMXjjeM?][0w9^n<OCR2?d)-FWV77sE0M}ls5tjZ*)FDFum$b@Vdo8b{t+0&R:j/t[&3r95IDNPv(<uiPIBI@X8IgLvTj%7z2w7fN{qU^J$E]ZekZCj3j*wD83rk>E8FC-!hW+xRa.vs]!Y)OuT1Q!Ed=j#bB&{xMXeSo{^0a8]9:Iw%-LNmC<YQGpoVZ]chp^{}(mC#{I@GDzBYDI&Imii-yeh5>Pjy:T0)/2#kv>SYV8.s8.s{^j%gx?-]-Y[WK0i%Moe&Ra2N$Je7g3@uRm{ZG6lhv98!rDF:h=s>t%6$A2FthKIAGz^D#mYfoks9g!b0#mYhlh.hXXS$W>*&*Qfm&dTwt2A5H6FlvFQ>s6!Fbe<+45d!+cNV&RZaeJ!Z}ys0?YL6muS(t%+1[0(+kxdDLJ}zq{xOrEjn./Eqv!7U}Bz%>))NDeclmEd$U5[{(wKHsUu.n+*Q8pRX?n.6*&=Exq/L$%uQR/e2wj#jwaP}2*FP)F><q1UL>u0s8&y442mF@{h9veii*geo5y&7:R7dm4+5cHbcw:V6?S].zdo3G-#:)bZB(4eN+fBA}r=r9r0LhgdV+H[MS9k0bc[OGCa<a>X^dZdq1-5miGLYIZg$9*ZlF<WCY6YaXRkeg@h]F5IWRd?Sq5=P0<+5X}MQjnJpw%0o=hHYJ$n<*n=7?y.#v}LQ^lz-111/82oKH}*t(J-AGaOg9#Jb:UjVf@)$3hlBj0SNvt>-xykRxOI^eWB$[{^c%x/[=@qi<qSefrVWm7^{BIa0YqZ%W9ZM!2&CtP(U*c^6I!xjj@rHtbypQW]a$lqop^50U#E/{[z[sU0pd-qn@(cAWYLSok+oU7@[}y$s)nY):uTJT}}2=yK5*TKE$=}*XVxSu0m=#(:iE]-:odJWE82q$&xCp5*RscCVk1Rf)tY$7Z&$0apoDJK.Ze@)3-^c6y@jLqYBF3ek/1O@SjlAcEEUF%PstW[Ov]qodF9k+/>=[HXjIdJ[vt6grsv4IShn/eq3I[u*$URSx<xGB&.<1^c<<bS[VH}%Ag$cJf{UFS)$z6n+U+6a/GZ=}XVKl({LP!0U)iG.ni}Q}i4}.?@Q4K<?SiW$9/Y:iDF[?64>]#sfuGqjh@Gb!Cz=w1@AI>*jyM1-WuF0<N0-@&fzqRKsxuT![JZ]l?/=*&oE&a9q10mob*wE3ipr)3>d)N]i!@K<s)Q%2of[[}(PoYC[OzI<$RK4p-76ek>hkPqOH0b*t=6@.I6:b3/LAce0[mpOL]l4yGEq2w#ziX!tde1-q1XAqR.sYz*R0b8$G+x-b.Cu+XZUX:xv6*F:Q-!@0urp@.x3jgVWX8ffTr3$<Z[FQ^89]9Vof5olI1WW#+p-AN>P.a2QAPC*/ad(>T%&TA86K?7SU+P0t*IE]0B%<p4j*vf>TApX/hp%awJcY}/vPauwGD$P!k/Is1}}y>e[wkTAoD-5iFjpl8q]TaC^uHCTl.gj<W&iEgg4NE8ehP2Jlng0C/dra<NTO&q?(G/xluhIJyYaCrSp3LRf.}}-hSeni91aCWT)Elr?svm4h+<ZrIYx8w]x.HhCDQH]=l{p*:4v&h/Fd>99^s0$+#AiK{XvVdrSP)5W^87mG<%yJXF$v2b>?C[otLGz(66)]Ts<8s8F5626Lda)a1z:+E2)2MMPn<s7/D5+}DuWVl/Mg6807b:rSiq/es{.P1bIWgvWmo/h]7UOuFPJ97OY4H/6C:a)RKw1WGQsTJ$hlht1U4CVQdxeGO9oH#h}[g.ly}8es[d4-!N)1pb[.WS0U}]l0a^+zoj(!u:D$(Xu%YbYM8F?5&hupoX!KzF^8}X6)}kef+P$jiau>i/LmN+XMg)kd3o$CryYMp8kaXWTsC6sm?T&o[C9Quos:IU4#T4GH5^JRb=<)qz[<0!zm+Tv(cx2VaKEzK*?H<=JM)sf+n]*AHj&*2FcRL[PP{Z.6?$6lwR}qrtn9(3x]GFA@(9%wv4Ba[tdp>DIyD6xC@YS{Ko}KcCB8d39xyGTCS}Ys?eVQRE+4%BgWB$Mk&aP<9>rkv.R!l4K?jx4*=T!?myBIwq1T+Oo{o6AfE9OL}LkNRvD2dQ%U6@9*Al0T5?![zgK*Q+S(.9wtsF)svcr<upESPNcndJwbWp&4=2*Bu0Q$%dhi)uliY<pPRCu@=KDGaGbii[wxT(95t763f{Iy/.8pbzWu7bHi}.BMc=tofdFJV:)S}PTC0xs8{aXT>>PJ)3TaKfZ%<f>t8BNl]/TtHBOHhS/3!7ZA[X!:s>o[NJfh#4FZFvZazNT&4<@RIQ?*S[3t31jzBksOIX542cm].)]8R$Z[R[u>%)U+O#>BCoI5%+Rg$6GQLd8[UOC.dBN#P)JZt52TwxId+kzC8c(W{gzT]@dfXi[ZGnJ?]aJ$QQtwQxY%LP<7DKS7Z%ImhoO.wg=l(5JWHb]Pm-jOt{(cDh}D=I-:ET$D.(Xu!Aen4mhjwFxoZYk2o:O<0o:m?Oe=*ymfL$/s}ke-<KkC)kW}$W)ffQ%Z3Ste>$/lCNZ2Y2I!^b]BnNB@/n<w16uj5M47h3q&&$bRl)^0PG#ILK[%^xoUsk&6RFK=hH*L9A^26+xz$/=)6}OfghJzr4LgTrB(*w&(7#>7lb{NE8mn[fIffn*%l^Mn5pC/^57{YB7wL(b5afiH$7[x)NAb/-:3(36Ui81:=>ETE=}pHB9bvls9$}q]%kv+>$XV.bo]FDgYB3$8=[[LO<PW=]HiEuIP1qnpp3ABleV.8?s-e!77yU@wneST@(jA*NUa1XF)z/Xpv0>5E(olY*3D1O*P7#d.nr)eExxud{nIiVDoQ@c^SS(h02-WS!+GGPRJnCBWR{Kb&1M+%7.PILV3e3y]gi<gGkxf?GC%{P*47OAe2ih]{</um0N0sNhfbS]=P8<BZNH$@HD:X<eoKsaw3?XwOTCac<])Y6(r114w*LrlD4H1R)]-VS!Qzn%0n[r*Un)>y[d*!?UeCEG+ZBXH(a9jJGKP%#>)}N>q*n=6J5y:?GuOt@=m2r?FwP=GYJ$((ZXv2tY.vwBB9S7In>Rs[ZuLI#@:[P#<lbYL=!l=?T^>=uVJ-eZltN2I@-2W3n+vL9w^e(vjbT+>uotoU=KOoJ]BCtbPS??^e4-iI>KLqN2+d5Z.xsj+>}^JEP8ah&>^Z[hGwsl(yKS[K3ok/g3N?@z%R2K.VLIZ[n+6ADBupoAJ#jIM/YrY{yEn#.j7jolwrQDROGgmG*AcZ/cc!)r4e<u]CZl#85BGMcMNr6gI%NTaTd7x>bL7[R.y&)&k2SLwB%]TLwYH*nUQ!kZo+I+)+&FZ0J0IUb^*$=8Po9c7M3T8c7^gMR23j');
    return 228642;
  end,
  [165359] = function()
    _atGuard(47352,29760,function()
  if not HasB32 or not HasBuf then return false,0,0 end;
  local BufCreate,BufReadU32,BufWriteU8,BufWriteU32,BufReadStr,BufCopy=_BF_[1],_BF_[15],_BF_[9],_BF_[14],_BF_[12],_BF_[18];
  if TypeOf==nil or Type(TypeOf)~='function' then return false,0,0 end;
  local _kIF=_dc(_atW[6],43394,5033,_atW[5],24764,{250,106,3,162,185,216,251,147});
  if Type(table)~='table' or Type(table[_kIF])~='function' then return false,0,0 end;
  if Type(Dbg)~='table' or Type(Dbg.info)~='function' then return false,0,0 end;
  if _G0_==nil or _W0_==nil or _I0_==nil or Type(_I0_.new)~='function' then return false,0,0 end;
  local _ds1=Dbg.info(TypeOf,'s');
  local _fBsw0,_fWf0,_fPk0=bit32[_dc(_atW[6],3665,34158,_atW[5],54411,{145,11,43,197,238,253,173,55})],buffer[_dc(_atW[6],40825,48857,_atW[5],55131,{140,144,17,187,63,26,193,59})],string[_dc(_atW[6],16634,9485,_atW[5],16085,{229,229,91,223})];
  if Dbg.info(TypeOf,'l')~=-1 or Dbg.info(table[_kIF],'l')~=-1 or Dbg.info(_fBsw0,'l')~=-1 or Dbg.info(_fWf0,'l')~=-1 or Dbg.info(_fPk0,'l')~=-1 then return false,0,0 end;
  if _ds1~=Dbg.info(table[_kIF],'s') or _ds1~=Dbg.info(_fBsw0,'s') or _ds1~=Dbg.info(_fWf0,'s') or _ds1~=Dbg.info(_fPk0,'s') then return false,0,0 end;
  if not table[_kIF](string) or not table[_kIF](bit32) or not table[_kIF](buffer) then return false,0,0 end;
  local _roK=_dc(_atW[6],45641,37692,_atW[5],52405,{144,234,194,85,182,95,2,78,12,99});
  if PCall(function() Rawset(string,_roK,1) end) or PCall(function() string[_roK]=1 end) then return false,0,0 end;
  local function _sh(s)
    if Type(s)~='string' then return 0 end;
    local h=37;
    for i=1,#s do h=(h*135+Byte(s,i)+i*43)%62383 end;
    return h;
  end;
  local function _fs(n)
    local v=Floor(n+0.5);
    return ((v%62383)+62383)%62383;
  end;
  local _V3,_CF,_EN,_U2,_C3=_baseEnv[_dc(_atW[6],29309,8470,_atW[5],16118,{183,68,166,75,231,144,1})],_baseEnv[_dc(_atW[6],38272,42782,_atW[5],48024,{184,72,202,126,142,35})],_baseEnv[_dc(_atW[6],32322,51808,_atW[5],34729,{213,189,212,92})],_baseEnv[_dc(_atW[6],11378,51656,_atW[5],37539,{0,239,53,212,131})],_baseEnv[_dc(_atW[6],29847,27676,_atW[5],12180,{171,166,27,49,166,172})];
  if not _V3 or not _CF or not _EN or not _U2 or not _C3 then return false,0,0 end;
  local _RN,_U8=_baseEnv[_dc(_atW[6],31121,52190,_atW[5],40626,{71,52,6,128,202,90})],_baseEnv[_dc(_atW[6],23926,20294,_atW[5],32637,{65,88,97,100})];
  local _fNfc,_fNfd=_U8 and _U8[_dc(_atW[6],49349,20388,_atW[5],63639,{143,14,250,177,129,81,101,253,138,69,108,0})],_U8 and _U8[_dc(_atW[6],29645,27530,_atW[5],43235,{58,67,121,33,47,96,93,196,117,253,124,119})];
  if not _RN or not _U8 or Type(_RN.new)~='function' or Type(_fNfc)~='function' or Type(_fNfd)~='function' then return false,0,0 end;
  if not table[_kIF](_U8) then return false,0,0 end;
  if Dbg.info(_RN.new,'s')~=_ds1 or Dbg.info(_RN.new,'l')~=-1 or Dbg.info(_fNfc,'s')~=_ds1 or Dbg.info(_fNfc,'l')~=-1 or Dbg.info(_fNfd,'s')~=_ds1 or Dbg.info(_fNfd,'l')~=-1 then return false,0,0 end;
  local _gA,_gB,_gC,_gD,_gE,_gF,_gG,_gH,_gI,_gJ=0,0,0,0,0,0,0,0,0,0;
  do
    local _vNew=_V3[_dc(_atW[6],16015,31938,_atW[5],39840,{164,1,211})];
    local _v1=_vNew(2,8,16);
    local _v2=_vNew(-5,-8,2);
    local _vc=_v1[_dc(_atW[6],61527,62184,_atW[5],14760,{54,185,231,197,120})](_v1,_v2);
    local _vd=_v1[_dc(_atW[6],46122,11505,_atW[5],54158,{8,202,24})](_v1,_v2);
    local _cf=_CF[_dc(_atW[6],29997,18914,_atW[5],15777,{144,163,95,190,66,187,143,197,111,9})](_vNew(24,-2,25),_vNew(0,-1,0),_vNew(0,0,1),_vNew(-1,0,0));
    local _kPw=_dc(_atW[6],62106,45727,_atW[5],15837,{226,135,69,47,103,55,18,51,171,33,237,14,9,205,220,211,3});
    local _pw=_cf[_kPw](_cf,_vNew(-13,11,-18));
    local _cfi=_cf[_dc(_atW[6],63984,23657,_atW[5],53359,{132,211,235,7,4,255,119})](_cf);
    local _pi=_cfi[_kPw](_cfi,_pw);
    _gB=((_fs(_pi.X))*377+(Floor(_v1[_dc(_atW[6],36563,5298,_atW[5],17926,{45,84,151,189,18,115,107,211,251})]+0.5))*281+(_fs(_pw.Z))*387+(_fs(_pw.X))*379+(_fs(_pw.Y))*49+(_fs(_vd))*21+(_sh(TypeOf(_cf)))*413+(_fs(_vc.X))*393+(_sh(TypeOf(_v1)))*947+(_fs(_vc.Y))*967+(_fs(_vc.Z))*31)%4294443143;
  end;
  do
    local _hm=384349184;
    local _kPar,_kGS,_kChg,_kCon,_kDst=_dc(_atW[6],36868,60348,_atW[5],55645,{125,217,48,253,203,33}),_dc(_atW[6],46659,29422,_atW[5],23393,{160,173,4,249,57,254,251,28,126,97}),_dc(_atW[6],39415,19470,_atW[5],63110,{178,216,170,231,155,192,190}),_dc(_atW[6],59370,25754,_atW[5],17257,{125,252,122,83,4,222,146}),_dc(_atW[6],41365,13524,_atW[5],2276,{187,78,238,72,138,172,37});
    local _mcN=_dc(_atW[6],14534,6460,_atW[5],11681,{82,198,198,96,239,191,4,60,45});
    local _eAx=_EN[_dc(_atW[6],63089,17938,_atW[5],4774,{231,17,159,99})];
    local _axX=_eAx[_dc(_atW[6],31027,28904,_atW[5],52292,{5})];
    local _gs1=_G0_[_kChg];
    do local _kIA=_dc(_atW[6],38253,4651,_atW[5],43691,{149,176,2}); if _axX[_kIA](_axX,_dc(_atW[6],62203,43828,_atW[5],1478,{24,238,60,50}))==true and _axX[_kIA](_axX,_dc(_atW[6],61677,23904,_atW[5],63175,{165,64,201,98,54,94,45,239}))==false and _axX[_kIA](_axX,_dc(_atW[6],7378,498,_atW[5],966,{231}))==false then _hm=(_hm*9085+3993257779)%4294029749 end; end;
    if Type(_G0_)=='userdata' and Type(_W0_)=='userdata' then _hm=(_hm*9085+943232202)%4294029749 end;
    do local _sfOk=(Setfenv==nil) or (not PCall(Setfenv,TypeOf,{}) and not PCall(Setfenv,Rawget,{}) and not PCall(Setfenv,_I0_.new,{}) and not PCall(Setfenv,_U2.new,{})); local _idOk=_rqRaw(Dbg.info(TypeOf,'f'),TypeOf) and _rqRaw(Dbg.info(Rawget,'f'),Rawget) and _rqRaw(Dbg.info(_I0_.new,'f'),_I0_.new); if _sfOk and _idOk then _hm=(_hm*9085+1470386472)%4294029749 end; end;
    do local _gs2=_G0_[_kChg]; local _ws1,_ws2=_W0_[_kChg],_W0_[_kChg]; local _gc1,_gc2=_gs1[_kCon],_gs2[_kCon]; if _gs1==_gs2 and not _rqRaw(_gs1,_gs2) and _ws1==_ws2 and not _rqRaw(_ws1,_ws2) and not _rqRaw(_gc1,_gc2) and Dbg.info(_gc1,'s')==_ds1 and Dbg.info(_gc1,'l')==-1 then _hm=(_hm*9085+1979405960)%4294029749 end; end;
    if not PCall(function() return _G0_..'' end) and not PCall(function() return _G0_+1 end) then _hm=(_hm*9085+1894377522)%4294029749 end;
    do local _kFN=_dc(_atW[6],58337,16613,_atW[5],26586,{8,154,184,217,232,214,241,250}); if not _rqRaw(_eAx[_kFN],_eAx[_kFN]) and _eAx[_kFN](_eAx,_dc(_atW[6],31292,35628,_atW[5],1411,{109}))==_axX and _eAx[_kFN](_eAx,_mcN)==nil then _hm=(_hm*9085+3646030222)%4294029749 end; end;
    do local _rsN,_plN,_kInst,_kIA,_kCN,_kHB,_kSig=_dc(_atW[6],33988,4652,_atW[5],23940,{175,213,203,255,28,89,175,33,104,99}),_dc(_atW[6],38754,21672,_atW[5],11724,{56,166,183,71,59,255,144}),_dc(_atW[6],31521,32411,_atW[5],59327,{76,230,114,99,238,21,56,83}),_dc(_atW[6],53367,64103,_atW[5],5263,{92,220,93}),_dc(_atW[6],29205,27826,_atW[5],62799,{174,137,120,94,111,244,0,108,138}),_dc(_atW[6],1438,60897,_atW[5],14169,{79,19,195,102,65,4,16,37,127}),_dc(_atW[6],45167,50496,_atW[5],15846,{13,86,214,129,133,219,171,112,229,73,2,4,225,46,250}); local _rs=_G0_[_kGS](_G0_,_rsN); local _rsOk=Type(_rs)=='userdata' and TypeOf(_rs)==_kInst and _rqRaw(_rs,_G0_[_kGS](_G0_,_rsN)) and _rs[_kIA](_rs,_rsN)==true and _rs[_kCN]==_rsN and _rqRaw(_rs[_kPar],_G0_) and Type(GetMetatable(_rs))=='string'; if _rsOk then local _hb1,_hb2=_rs[_kHB],_rs[_kHB]; local _hc1=_hb1 and _hb1[_kCon]; _rsOk=TypeOf(_hb1)==_kSig and _hb1==_hb2 and not _rqRaw(_hb1,_hb2) and Type(_hc1)=='function' and Dbg.info(_hc1,'s')==_ds1 and Dbg.info(_hc1,'l')==-1; end; local _pl=_G0_[_kGS](_G0_,_plN); local _plOk=Type(_pl)=='userdata' and TypeOf(_pl)==_kInst and _rqRaw(_pl,_G0_[_kGS](_G0_,_plN)) and _pl[_kIA](_pl,_plN)==true and _pl[_kCN]==_plN and _rqRaw(_pl[_kPar],_G0_) and Type(GetMetatable(_pl))=='string'; if not (_rsOk and _plOk) then return false,0,0 end; if _rsOk and _plOk then _hm=(_hm*9085+3475920464)%4294029749 end; end;
    if _G0_[_dc(_atW[6],58479,52970,_atW[5],8767,{198,181,116,182,61,78,214,106,51,140,120,254,176,32})](_G0_,_mcN)==nil and _baseEnv[_dc(_atW[6],48604,25328,_atW[5],23769,{177,4,153,17,171,179,212})]==nil then _hm=(_hm*9085+1939565047)%4294029749 end;
    do local _kIA=_dc(_atW[6],3988,45562,_atW[5],8019,{128,198,114}); local _b1,_b2=_G0_[_kIA](_G0_,_dc(_atW[6],24646,10295,_atW[5],10713,{101,10,128,57,133,22,198,84,252})),_G0_[_kIA](_G0_,_dc(_atW[6],26734,36643,_atW[5],39985,{245,243,241,132,113,37,75,104})); if Type(_b1)=='boolean' and _b1==true and Type(_b2)=='boolean' and _b2==false then _hm=(_hm*9085+2800054458)%4294029749 end; end;
    do local _tf1=_I0_.new(_dc(_atW[6],56282,39029,_atW[5],16607,{20,26,215,196,26,190})); local _bpN,_bmN=_dc(_atW[6],34836,64032,_atW[5],22430,{147,188,105,5,126,94,97,235,148}),_dc(_atW[6],39633,43702,_atW[5],4003,{240,226,43,135,121,72,207}); local _kCn=_dc(_atW[6],51956,29432,_atW[5],1304,{81,201,110,184,2,82,58,164,222}); local _ok11=not PCall(function() _tf1[_bpN]=1 end) and not PCall(function() _tf1[_kCn]=_dc(_atW[6],21032,23255,_atW[5],61084,{146,11,246,133}) end) and not PCall(function() return _tf1[_bmN](_tf1) end); PCall(function() _tf1[_kDst](_tf1) end); if _ok11 then _hm=(_hm*9085+2932379213)%4294029749 end; end;
    do local _tf2=_I0_.new(_dc(_atW[6],56190,57374,_atW[5],728,{3,77,87,236,37,197})); local _fs1,_fs2=_tf2[_kChg],_tf2[_kChg]; local _fc=_fs1[_kCon](_fs1,function() end); local _kCd,_kDc=_dc(_atW[6],30909,42134,_atW[5],26143,{78,32,217,120,31,162,80,14,106}),_dc(_atW[6],3757,20051,_atW[5],22276,{183,5,115,58,235,7,67,73,223,35}); local _cPre=_fc[_kCd]==true; local _dotFail=not PCall(_fc[_kDc]); _tf2[_kDst](_tf2); local _cPost=_fc[_kCd]==false; if _fc[_kCd] then PCall(function() _fc[_kDc](_fc) end) end; if _fs1==_fs2 and not _rqRaw(_fs1,_fs2) and _cPre and _dotFail and _cPost then _hm=(_hm*9085+166980169)%4294029749 end; end;
    if not PCall(function() return #_G0_ end) and not PCall(function() return _G0_() end) then _hm=(_hm*9085+3419219538)%4294029749 end;
    do local _RP=_baseEnv[_dc(_atW[6],51153,64676,_atW[5],28410,{20,190,196,38,106,235,165,2,18,226,231,14,19})]; if _RP and Type(_RP.new)=='function' then local okRp,resRp=PCall(function() local rp=_RP.new(); local _kFT,_kFDI,_kIW=_dc(_atW[6],52838,37022,_atW[5],39410,{144,5,48,159,183,101,249,153,57,244}),_dc(_atW[6],30844,51769,_atW[5],64715,{30,45,134,231,152,131,240,98,31,127,61,243,220,32,219,231,109,157,23,45,41,227,101,64,163,51}),_dc(_atW[6],39366,32648,_atW[5],36143,{15,82,237,55,125,238,42,241,197,105,63}); rp[_kFT]=_EN[_dc(_atW[6],5084,34274,_atW[5],16203,{199,119,13,34,104,30,199,123,57,85,183,43,35,141,135,59,53})][_dc(_atW[6],61247,42586,_atW[5],20563,{100,190,72,211,137,146,204})]; rp[_kFDI]={_G0_,_W0_}; local flt=rp[_kFDI]; local ok1=Type(flt)=='table' and _rqRaw(flt[1],_G0_) and _rqRaw(flt[2],_W0_); rp[_kFDI]={}; local okBad=PCall(function() rp[_kFDI]={{}} end); local badOk=(not okBad) or (#rp[_kFDI]==0); rp[_kFDI]={}; rp[_kIW]=true; local hit=_W0_[_dc(_atW[6],47363,43464,_atW[5],43974,{62,229,193,142,156,152,40})](_W0_,_V3.new(0,100000,0),_V3.new(0,1,0),rp); return ok1 and badOk and hit==nil; end); if okRp and resRp==true then _hm=(_hm*9085+3510530057)%4294029749 end; end; end;
    if _G0_[_kPar]==nil and _rqRaw(_W0_[_kPar],_G0_) then _hm=(_hm*9085+3522973134)%4294029749 end;
    if Type(table[_dc(_atW[6],6605,56945,_atW[5],64467,{92,232,203,125})])=='function' and table[_dc(_atW[6],740,15586,_atW[5],12663,{202,170,8,191})](_G0_[_dc(_atW[6],53652,25679,_atW[5],4023,{236,171,33,76,243,74,109,27,170,29,243})](_G0_),_W0_)~=nil then _hm=(_hm*9085+1563714031)%4294029749 end;
    if _rqRaw(_G0_[_kGS](_G0_,_dc(_atW[6],8657,63273,_atW[5],60603,{109,233,155,165,225,128,117,146,39})),_W0_) then _hm=(_hm*9085+1992215170)%4294029749 end;
    local _fzOk=0;
    if Type(table[_dc(_atW[6],40354,22782,_atW[5],64532,{77,98,56,142,206,200})])=='function' then
      local _ft=table[_dc(_atW[6],22518,31424,_atW[5],55731,{143,182,213,92,72,195})]({x=5});
      if not PCall(function() _ft.x=9 end) and _ft.x==5 then _fzOk=_fzOk+1 end;
    end;
    if _chkH0() then _fzOk=_fzOk+2 end;
    local _fnH=((_sh(TypeOf(_gs1)))*497+(_sh(Dbg.info(GetMetatable,'n')))*49+(_sh(Dbg.info(Rawequal,'n')))*75+(_sh(Dbg.info(_I0_.new,'n')))*477+(_sh(Dbg.info(bit32[_dc(_atW[6],60171,56225,_atW[5],55223,{228,239,25,90,20,30,206,33})],'n')))*553+(_sh(Dbg.info(_RN.new,'n')))*129+(_sh(Dbg.info(Rawget,'n')))*87+(_sh(Dbg.info(_U8[_dc(_atW[6],30271,28280,_atW[5],19448,{116,214,35,118,242,147,251,144,51,177,154,255})],'n')))*967+(_sh(Dbg.info(buffer[_dc(_atW[6],8904,30005,_atW[5],40450,{211,188,197,253,242,188,161,181})],'n')))*221+(_sh(Dbg.info(TypeOf,'n')))*605)%4294443143;
    _gH=((_fzOk)*729+(_fnH%62383)*391+(_hm)*99)%4294443143;
  end;
  do
    local _ei0,_ei1,_ei2=_EN[_dc(_atW[6],583,18810,_atW[5],44727,{255,134,21,159})][_dc(_atW[6],58210,4075,_atW[5],45399,{117})],_EN[_dc(_atW[6],14201,64347,_atW[5],2543,{231,158,94,214,168,160,128,5,7})][_dc(_atW[6],44839,62607,_atW[5],31041,{207,57,249,106,23,237})],_EN[_dc(_atW[6],34389,22575,_atW[5],58263,{123,173,78,207,216,192,78,166})][_dc(_atW[6],15573,52014,_atW[5],23813,{118,220,239,84,189,186})];
    local _tg=TypeOf(_G0_);
    local _kCn=_dc(_atW[6],26028,36701,_atW[5],3134,{195,31,174,234,101,168,185,106,140});
    local okc,cn=PCall(function() return _G0_[_kCn] end);
    if not okc or Type(cn)~='string' then return false,0,0 end;
    local _gm=GetMetatable(_G0_);
    if Type(_gm)~='string' then return false,0,0 end;
    local _kVal=_dc(_atW[6],23403,55437,_atW[5],12031,{161,9,95,85,231});
    _gD=((_sh(_gm))*315+(_sh(TypeOf(_ei0)))*473+(_ei2[_kVal])*155+(_sh(_tg))*351+(_ei1[_kVal])*749+(_sh(cn))*629+(_ei0[_kVal])*223+(_sh(_ds1))*859)%4294443143;
  end;
  do
    local _tb=BufCreate(16);
    local _fBsw=bit32[_dc(_atW[6],24782,19329,_atW[5],46858,{131,159,20,167,248,141,131,73})];
    buffer[_dc(_atW[6],18053,11089,_atW[5],44535,{26,103,46,194,13,14,222,151})](_tb,0,21.0625);
    buffer[_dc(_atW[6],9452,29461,_atW[5],29914,{13,171,172,177,51,212,135,43})](_tb,8,20611.5);
    local _f32u=BufReadU32(_tb,0);
    local _f64lo=BufReadU32(_tb,8);
    local _f64hi=BufReadU32(_tb,12);
    local _sw=_fBsw(1137458669);
    local _clz=bit32[_dc(_atW[6],24849,63394,_atW[5],14849,{10,135,75,179,253,195,241})](_f32u);
    local _crz=bit32[_dc(_atW[6],28863,1661,_atW[5],39188,{94,80,41,148,231,129,222})](_sw);
    local _rr=bit32[_dc(_atW[6],24046,53887,_atW[5],32397,{157,0,245,141,59,18,20})](_f64hi,14);
    local _pk=string[_dc(_atW[6],51253,60409,_atW[5],10469,{79,56,114,159})](_dc(_atW[6],25690,28651,_atW[5],13407,{72,181,15,14}),21.0625,7049);
    _gA=((_sh(_pk))*269+(_fBsw(_f32u)%62383)*137+(_clz)*129+(_sw%62383)*309+(_crz)*205+(_sh(TypeOf(_tb)))*945+(_rr%62383)*559+(_f64lo%62383)*787)%4294443143;
  end;
  local _w1A=(BitXOR(_gA,_gB)*263+_gD*217+_gH*701)%4294059331;
  local _w1B=(BitXOR(_gB,_gD)*747+_gH*391+_gA*347)%4294024621;
  local _w1Acc=BitXOR(_w1A,_w1B)%62383;
  do
    local _RC,_NR=_baseEnv[_dc(_w1B,28252,8081,_w1A,58759,{109,12,218,56})],_baseEnv[_dc(_w1B,12319,4341,_w1A,45440,{192,251,178,143,246,11,124,194,162,235,224})];
    if not _RC or not _NR then return false,0,0 end;
    local _c3=_C3[_dc(_w1B,4662,41403,_w1A,46384,{221,12,201,229,54,166,244})]((12+_w1Acc)%256,(156+_w1Acc)%256,(223+_w1Acc)%256);
    local _hx=_c3[_dc(_w1B,64844,62135,_w1A,59164,{176,228,109,142,100})](_c3);
    local _fOff=_U2[_dc(_w1B,40286,19389,_w1A,2410,{69,91,176,236,156,108,46,159,181,86})];
    local _u2=_fOff((82+_w1Acc)%97,(53+_w1Acc)%97)+_fOff(39,39);
    local _rc=_RC.new(18,10,26,42);
    local _nr=_NR.new(37,74);
    local _kOff=_dc(_w1B,45783,10949,_w1A,16023,{112,209,228,37,1,213});
    _gC=((_sh(_hx))*839+(_u2.Y[_kOff])*809+(Floor(_nr[_dc(_w1B,39747,52876,_w1A,49920,{53,145,88})]+0.5))*989+(_sh(TypeOf(_u2)))*325+(Floor(_rc[_dc(_w1B,28869,21156,_w1A,45959,{91,40,64,208,14,149})]+0.5))*337+(Floor(_rc[_dc(_w1B,54951,52960,_w1A,8346,{249,135,39,33,136})]+0.5))*261+(_u2.X[_kOff])*225+(_sh(TypeOf(_rc)))*991+(_sh(TypeOf(_nr)))*113+(Floor(_nr[_dc(_w1B,5092,48076,_w1A,10389,{134,58,41})]+0.5))*383+(_sh(TypeOf(_c3)))*891)%4294443143;
  end;
  do
    local _im=2302152378;
    local _xpChk;
    _xpChk=function(_tgt,_m,_a,_b)
      local _ft={};
      local function _cb()
        local _r;
        if _m==true or _m==1 then _r=_tgt(_a)
        elseif _m==2 then _r=_tgt(_a,_b)
        else _r=_tgt() end;
        return _r;
      end;
      local function _eh()
        local _lv={2,3,5,4};
        for _k=1,4 do local _v=_lv[_k]; _ft[_v]=Dbg.info(_v,'f') end;
      end;
      local _ok=Xpcall(_cb,_eh);
      return (not _ok) and _rqRaw(_ft[2],_tgt) and _rqRaw(_ft[3],_cb) and _rqRaw(_ft[4],Xpcall) and _rqRaw(_ft[5],_xpChk);
    end;
    local _chkOp;
    _chkOp=function()
      local _f1,_f2,_f3;
      local _lv2=5-3;
      local _omt={
        __eq=function() _f1=Dbg.info(_lv2,'f'); return false end,
        __concat=function() _f2=Dbg.info(_lv2,'f'); return '' end,
        __lt=function() _f3=Dbg.info(_lv2,'f'); return false end,
      };
      local _oa,_ob=Setmetatable({},_omt),Setmetatable({},_omt);
      local _r1=(_oa==_ob);
      local _r2=(_oa.._ob);
      local _r3=(_oa<_ob);
      if _r1 or _r2~='' or _r3 then return false end;
      return _rqRaw(_f1,_chkOp) and _rqRaw(_f2,_chkOp) and _rqRaw(_f3,_chkOp);
    end;
    local _mmChk;
    _mmChk=function(_cb)
      local _ft,_s2,_l2={};
      local function _eh()
        local _lv={2,4,5,3};
        for _k=1,4 do local _v=_lv[_k]; _ft[_v]=Dbg.info(_v,'f') end;
        _s2=Dbg.info(2,'s'); _l2=Dbg.info(2,'l');
      end;
      local _ok=Xpcall(_cb,_eh);
      if _ok or _ft[2]==nil or _s2~=Char(91,67,93) or _l2~=-1 or _rqRaw(_ft[2],_cb) then return false end;
      if Type(Setfenv)=='function' and PCall(Setfenv,_ft[2],{}) then return false end;
      return _rqRaw(_ft[3],_cb) and _rqRaw(_ft[4],Xpcall) and _rqRaw(_ft[5],_mmChk);
    end;
    if _xpChk(Char,true,nil) then _im=(_im*8859+938430548)%4294785739 end;
    if _mmChk(function() local _r=_G0_:seglc4fk(); return _r end) and _mmChk(function() local _r=_G0_.ptqouvj; return _r end) and _mmChk(function() _G0_.ptqouvj=1; return nil end) then _im=(_im*8859+2084965767)%4294785739 end;
    if _xpChk(BufReadStr) and _xpChk(buffer[_dc(_w1B,27523,18032,_w1A,5851,{159,252,4,219,45,219,215,175})]) and _xpChk(BufWriteU32) then _im=(_im*8859+91853843)%4294785739 end;
    if _xpChk(Dbg.info,2,-1,'f') and _xpChk(Xpcall) and _xpChk(PCall) and _xpChk(GetFEnv,1,-1) and _xpChk(Error) then _im=(_im*8859+3239500608)%4294785739 end;
    if _xpChk(ToNumber) then _im=(_im*8859+3900508455)%4294785739 end;
    if _xpChk(Tostring) then _im=(_im*8859+130311953)%4294785739 end;
    do local _fRf=buffer[_dc(_w1B,52492,6249,_w1A,51945,{159,41,249,25,192,191,65})]; local _fWf=buffer[_dc(_w1B,23178,23433,_w1A,18885,{219,77,189,179,209,172,45,131})]; if Type(_fRf)=='function' then local _fb=BufCreate(8); _fWf(_fb,0,0.1); _fWf(_fb,4,-0.3); local _f01,_fm3=_fRf(_fb,0),_fRf(_fb,4); local _vf=_V3.new(0.1,-0.3,27674963); local _cf32=_CF.new(0.1,0,27674963); local _kPos=_dc(_w1B,1864,49110,_w1A,41574,{18,235,59,218,88,105,91,84}); if _vf.Z==27674964 and _vf.X~=0.1 and _vf.X==_f01 and _vf.Y~=-0.3 and _vf.Y==_fm3 and _cf32[_kPos].Z==27674964 and _cf32[_kPos].X==_f01 then _im=(_im*8859+2892458980)%4294785739 end; end; end;
    if _xpChk(Rawget) then _im=(_im*8859+1948070204)%4294785739 end;
    if _xpChk(Next) then _im=(_im*8859+2255686361)%4294785739 end;
    do local function _s1f() local _r=Dbg.info(1,'f'); return _r end; if _rqRaw(Dbg.info(0,'f'),Dbg.info) and _rqRaw(_s1f(),_s1f) then _im=(_im*8859+3852185391)%4294785739 end; end;
    if _xpChk(_I0_.new) then _im=(_im*8859+792731231)%4294785739 end;
    if not PCall(function() for _ in _G0_ do end end) and not PCall(function() return _RN(1) end) then _im=(_im*8859+2064492939)%4294785739 end;
    if _xpChk(Unpack) then _im=(_im*8859+914444124)%4294785739 end;
    do local _pA=_dc(_w1B,41756,34724,_w1A,4234,{32}); if _rqRaw(Byte,_pA[_dc(_w1B,34586,60541,_w1A,47795,{87,223,191,77})]) and _rqRaw(Sub,_pA[_dc(_w1B,30935,1069,_w1A,58044,{49,217,37})]) and _rqRaw(Gsub,_pA[_dc(_w1B,30725,55183,_w1A,4517,{230,249,13,24})]) and _rqRaw(Find,_pA[_dc(_w1B,30932,7651,_w1A,6091,{51,197,19,233})]) then _im=(_im*8859+2791917942)%4294785739 end; end;
    do local _kIF=_dc(_w1B,46735,34833,_w1A,16843,{30,154,181,167,215,35,182,127}); local _fzLibOk=table[_kIF](math) and Type(os)=='table' and table[_kIF](os) and table[_kIF](table) and not PCall(function() Rawset(table,_roK,1) end); local _shIdOk=_rqRaw(GetMetatable,_baseEnv[_dc(_w1B,1223,2104,_w1A,38917,{204,250,191,161,6,181,170,245,168,128,62,240})]) and _rqRaw(Setmetatable,_baseEnv[_dc(_w1B,35717,16936,_w1A,36997,{202,179,209,79,18,224,226,196,109,240,5,189})]) and _rqRaw(TypeOf,_baseEnv[_dc(_w1B,35003,58496,_w1A,53430,{58,124,214,203,173,139})]) and _rqRaw(Rawequal,_baseEnv[_dc(_w1B,2142,19371,_w1A,26760,{225,9,101,77,3,227,51,50})]) and _rqRaw(Tostring,_baseEnv[_dc(_w1B,42968,12742,_w1A,12009,{177,74,23,112,79,195,165,6})]) and _rqRaw(ToNumber,_baseEnv[_dc(_w1B,6411,49944,_w1A,8439,{107,24,118,0,190,17,113,228})]) and _rqRaw(Concat,table[_dc(_w1B,30979,56197,_w1A,56363,{205,109,8,237,127,86})]); local _sf2Ok=(Setfenv==nil) or (not PCall(Setfenv,Dbg.info,{}) and not PCall(Setfenv,Setfenv,{})); if _fzLibOk and _shIdOk and _sf2Ok then _im=(_im*8859+2098014918)%4294785739 end; end;
    if _chkOp() then _im=(_im*8859+2016309750)%4294785739 end;
    if _xpChk(Concat) then _im=(_im*8859+2648140269)%4294785739 end;
    if _xpChk(TypeOf) then _im=(_im*8859+3431810317)%4294785739 end;
    if Setfenv==nil or _xpChk(Setfenv) then _im=(_im*8859+3055564030)%4294785739 end;
    do local _vLib=_baseEnv[_dc(_w1B,3915,60057,_w1A,45506,{193,134,244,42,20,231})]; local _v3n=_V3.new(3,-5,7); if Type(_v3n)~='table' and _vLib and Type(_vLib[_dc(_w1B,50406,53246,_w1A,29740,{21,213,220,52,49,21})])=='function' then local _vn=_vLib[_dc(_w1B,10512,947,_w1A,5808,{144,148,196,172,199,228})](3,-5,7); if Type(_v3n)==Type(_vn) and TypeOf(_vn)==_dc(_w1B,4080,43181,_w1A,58719,{43,151,62,177,205,59,108}) and Rawequal(_v3n,_vn) and _rqRaw(_v3n,_vn) and Rawequal(_V3.new(3,-5,7),_v3n) then _im=(_im*8859+1305266649)%4294785739 end; end; end;
    local _fnI=((_sh(Dbg.info(Tostring,'n')))*483+(_sh(Dbg.info(ToNumber,'n')))*297+(_sh(Dbg.info(BufReadStr,'n')))*235+(_sh(Dbg.info(Char,'n')))*271+(_sh(Dbg.info(BufWriteU32,'n')))*303+(_sh(Dbg.info(Concat,'n')))*617+(_sh(Dbg.info(buffer[_dc(_w1B,45300,43409,_w1A,38900,{110,146,169,84,226,121,129,38})],'n')))*615+(_sh(Dbg.info(Unpack,'n')))*43)%62383;
    _gI=((_im)*533+(_fnI)*985)%4294443143;
  end;
  do
    local _rSd=(1613503085+_w1Acc*3155)%(POW2_[31]-1);
    local _rg=_RN.new(_rSd);
    local _kNI=_dc(_w1B,19545,12499,_w1A,14668,{185,62,230,39,218,11,235,214,68,47,44});
    local _r1=_rg[_kNI](_rg,323,1147);
    local _r2=_rg[_kNI](_rg,132,1536);
    local _rc2=_rg[_dc(_w1B,48255,25023,_w1A,34010,{254,225,40,254,18})](_rg);
    local _r3=_rc2[_kNI](_rc2,-406,832);
    local _r3b=_rg[_kNI](_rg,-406,832);
    local _rf=Floor(_rg[_dc(_w1B,50485,2506,_w1A,63818,{232,99,85,3,184,175,148,224,170,68})](_rg)*65536);
    local _uv=_rg[_dc(_w1B,51033,20061,_w1A,15486,{124,189,223,64,217,210,30,69,151,96,175,138,166,233})](_rg);
    local _um=_uv[_dc(_w1B,6314,38542,_w1A,60969,{111,16,69,229,226,122,136,116,100})];
    local _st={1,2,3,4,5,6};
    local _shN=Select('#',_rg[_dc(_w1B,50637,54048,_w1A,41554,{242,215,44,154,135,197,241})](_rg,_st));
    local _ss,_sp=0,1;
    for _i=1,6 do local _v=_st[_i]; if Type(_v)=='number' then _ss=_ss+_v; _sp=_sp*_v end end;
    local _rm=1538260849;
    if _r3==_r3b then _rm=(_rm*2433+376392830)%4294835617 end;
    if _shN==0 and _ss==21 and _sp==720 then _rm=(_rm*2433+1929707018)%4294835617 end;
    if not _rqRaw(_rg,_rc2) then _rm=(_rm*2433+1652567860)%4294835617 end;
    if _um>0.999 and _um<1.001 then _rm=(_rm*2433+742982467)%4294835617 end;
    if Type(_rg)=='userdata' then _rm=(_rm*2433+1356435563)%4294835617 end;
    local _unfc=_U8[_dc(_w1B,60895,11403,_w1A,286,{66,158,217,23,77,47,37,249,99,157,126,199})](_dc(_w1B,4352,4855,_w1A,63039,{22,103,244,45,79,7,179,184,32,188,129,65,107,204,22,100,93,158,232,152,156,60,2,170,61,16,10,159,145,142,148,57,116,183,233,154,101,114,230,156,169,122,178,27,196}));
    local _unfd=_U8[_dc(_w1B,25472,26961,_w1A,63811,{175,34,163,231,109,109,133,42,195,73,71,61})](_dc(_w1B,12107,64144,_w1A,11852,{203,2,34,67,65,54,206,203,221,25,153,8,159,74,216}));
    _gE=((_sh(TypeOf(_rg)))*847+(_sh(_unfd))*927+(_rm)*825+(_sh(_unfc))*615+(_rf)*233+(_fs(_r3))*255+(_fs(_r1))*625+(_fs(_r2))*957)%4294443143;
  end;
  local _w2A=(BitXOR(_gC,_gE)*53+_gI*547+_w1A*983)%4294059331;
  local _w2B=(BitXOR(_gE,_gI)*589+_gC*741+_w1B*513)%4294024621;
  local _w2Acc=BitXOR(_w2A,_w2B)%62383;
  do
    do local _pv=0; local _cb=BufCreate(16); BufWriteU8(_cb,0,(206+_w2Acc)%256);BufWriteU8(_cb,1,154);BufWriteU8(_cb,2,151);BufWriteU8(_cb,3,115);BufWriteU8(_cb,4,67);BufWriteU8(_cb,5,196);BufWriteU8(_cb,6,112);BufWriteU8(_cb,7,83); BufCopy(_cb,2,_cb,0,6); _pv=((BufReadU32(_cb,2)%62383)*923+(BufReadU32(_cb,4)%62383)*563)%62383; _gJ=(_gJ*151+_pv+521)%4294443143; end;
    do local _pv=0; local _la=_V3.new(16,-32,64); local _lb=_V3.new(-16,-16,48); local _lr=_la[_dc(_w2B,26912,58069,_w2A,15976,{240,195,52,115})](_la,_lb,((4+_w2Acc)%16)/16); _pv=((_fs(_lr.Y))*769+(_fs(_lr.Z))*393+(_fs(_lr.X))*19)%62383; _gJ=(_gJ*151+_pv+1041)%4294443143; end;
    do local _pv=0; local _kFM=_dc(_w2B,23826,11593,_w2A,22939,{21,168,193,248,1,243,93,216,210,34}); local _c1=_CF[_kFM](_V3.new(-10+(_w2Acc%31),-20,-13),_V3.new(-1,0,0),_V3.new(0,1,0),_V3.new(0,0,-1)); local _c2=_CF[_kFM](_V3.new(17,-15,4),_V3.new(0,0,1),_V3.new(1,0,0),_V3.new(0,1,0)); local _ro=_c1[_dc(_w2B,27067,11313,_w2A,33432,{15,6,240,43,169,80,74,159,134,223,65,160,226})](_c1,_c2)[_dc(_w2B,51462,35524,_w2A,37373,{189,226,120,186,228,132,210,24})]; _pv=((_fs(_ro.Z))*955+(_fs(_ro.Y))*161+(_fs(_ro.X))*775)%62383; _gJ=(_gJ*151+_pv+1253)%4294443143; end;
    do local _pv=0; local _pr=bit32[_dc(_w2B,27290,29386,_w2A,54218,{232,219,77,106,66,83,238})](720550629,(58+_w2Acc)%256,18,7); local _pa=bit32[_dc(_w2B,30073,6474,_w2A,24711,{233,201,112,13,22,77,106})](2505019019,10); _pv=((_pr%62383)*683+(_pa%62383)*691)%62383; _gJ=(_gJ*151+_pv+351)%4294443143; end;
  end;
  do
    local _DT=_baseEnv[_dc(_w2B,55996,17257,_w2A,3821,{195,197,18,4,111,160,153,48})];
    local _kFms,_kTUT=_dc(_w2B,41817,8071,_w2A,43151,{79,105,154,154,100,100,180,37,75,102,11,186,5,5,169,184,104,145,56,105,165,42,30}),_dc(_w2B,19714,31932,_w2A,15052,{22,222,144,198,255,172,92,241,61,111,249,98,127,231,62});
    if not _DT or Type(_DT[_kFms])~='function' then return false,0,0 end;
    local _tsIn=1708220839821+_w2Acc*1000;
    local _dt=_DT[_kFms](_tsIn);
    if Type(_dt)~='userdata' or TypeOf(_dt)~=_dc(_w2B,24302,21604,_w2A,21075,{173,68,15,18,171,178,28,137}) or Type(GetMetatable(_dt))~='string' then return false,0,0 end;
    local _ut=_dt[_kTUT](_dt);
    local _kYr,_kMo,_kDy,_kHr,_kMn,_kSc,_kMs=_dc(_w2B,44713,999,_w2A,23631,{137,195,99,56}),_dc(_w2B,17806,18182,_w2A,19678,{234,120,44,178,4}),_dc(_w2B,23997,26152,_w2A,62337,{8,176,172}),_dc(_w2B,6255,13182,_w2A,36457,{20,226,82,157}),_dc(_w2B,30215,27544,_w2A,10402,{113,253,191,249,3,130}),_dc(_w2B,5033,50826,_w2A,21574,{58,4,2,175,124,4}),_dc(_w2B,27935,51550,_w2A,14574,{156,140,19,243,254,203,68,204,145,175,212});
    local _dt0=_DT[_kFms](86400123);
    local _ut0=_dt0 and _dt0[_kTUT](_dt0);
    if Type(_ut)~='table' or Type(_ut0)~='table' or _ut0[_kYr]~=1970 or _ut0[_kMo]~=1 or _ut0[_kDy]~=2 or _ut0[_kMs]~=123 or _ut[_kMs]~=(_tsIn%1000) then return false,0,0 end;
    local _kGS,_kInst,_kIA,_kCN,_kPar=_dc(_w2B,47835,13956,_w2A,12986,{151,241,37,150,147,53,207,33,51,41}),_dc(_w2B,54266,57000,_w2A,8084,{119,227,27,227,53,112,200,126}),_dc(_w2B,2183,8684,_w2A,31105,{229,198,241}),_dc(_w2B,11930,20914,_w2A,19025,{188,220,203,71,34,179,93,154,97}),_dc(_w2B,7002,4127,_w2A,17440,{130,33,63,107,170,171});
    local _kTS=_dc(_w2B,21615,35899,_w2A,52245,{172,34,3,197,77,80,224,197,1,70,191,94});
    local _TS=_G0_[_kGS](_G0_,_kTS);
    if Type(_TS)~='userdata' or TypeOf(_TS)~=_kInst or not _rqRaw(_TS,_G0_[_kGS](_G0_,_kTS)) or _TS[_kIA](_TS,_kTS)~=true or _TS[_kCN]~=_kTS or not _rqRaw(_TS[_kPar],_G0_) or Type(GetMetatable(_TS))~='string' then return false,0,0 end;
    local _ES,_ED=_EN[_dc(_w2B,57582,52452,_w2A,32786,{53,189,5,163,181,65,213,211,252,183,140})],_EN[_dc(_w2B,536,43867,_w2A,31776,{87,118,223,36,111,242,141,221,76,239,122,101,187,211,129})];
    local _kGV=_dc(_w2B,20080,35840,_w2A,56459,{224,18,97,234,23,82,125,233});
    local _tvLin,_tvQ,_tvC=_TS[_kGV](_TS,0.5,_ES[_dc(_w2B,24379,57210,_w2A,26531,{52,213,105,227,14,75})],_ED[_dc(_w2B,5846,22557,_w2A,5983,{72,173})]),_TS[_kGV](_TS,0.5,_ES[_dc(_w2B,55338,7662,_w2A,44560,{233,43,168,80})],_ED[_dc(_w2B,12081,23781,_w2A,37727,{184,156})]),_TS[_kGV](_TS,0.5,_ES[_dc(_w2B,35680,25144,_w2A,10146,{67,34,179,68,78})],_ED[_dc(_w2B,61591,21399,_w2A,62502,{172,32})]);
    if Type(_tvLin)~='number' or Type(_tvQ)~='number' or Type(_tvC)~='number' or Floor(_tvLin*1000+0.5)~=500 or Floor(_tvQ*1000+0.5)~=250 or Floor(_tvC*1000+0.5)~=125 then return false,0,0 end;
    local _alV=((4+_w2Acc)%16)/16;
    local _t1=Floor(_TS[_kGV](_TS,_alV,_ES[_dc(_w2B,28862,4957,_w2A,48173,{45,95,167,71})],_ED[_dc(_w2B,23802,54859,_w2A,10540,{145,210,158,93,134})])*256+0.5);
    local _t2=Floor(_TS[_kGV](_TS,_alV,_ES[_dc(_w2B,20415,21406,_w2A,61813,{221,184,39,121,40})],_ED[_dc(_w2B,19584,39789,_w2A,28495,{37,206})])*4096+0.5);
    local _t3=Floor(_TS[_kGV](_TS,_alV,_ES[_dc(_w2B,27993,18807,_w2A,14520,{163,105,178,151,142,51})],_ED[_dc(_w2B,50577,42677,_w2A,20706,{22,55})])*256+0.5);
    local _t4=Floor(_TS[_kGV](_TS,_alV,_ES[_dc(_w2B,37139,13176,_w2A,7436,{214,43,211,253,80})],_ED[_dc(_w2B,19133,58530,_w2A,44273,{166,71,193})])*4096+0.5);
    local _kHS=_dc(_w2B,42014,9653,_w2A,31019,{231,59,151,85,180,178,184,157,96,236,100});
    local _HS=_G0_[_kGS](_G0_,_kHS);
    if Type(_HS)~='userdata' or TypeOf(_HS)~=_kInst or not _rqRaw(_HS,_G0_[_kGS](_G0_,_kHS)) or _HS[_kIA](_HS,_kHS)~=true or _HS[_kCN]~=_kHS or not _rqRaw(_HS[_kPar],_G0_) or Type(GetMetatable(_HS))~='string' then return false,0,0 end;
    local _jd=_HS[_dc(_w2B,32832,7928,_w2A,11274,{41,106,196,28,98,108,76,148,215,169})](_HS,_dc(_w2B,20572,29795,_w2A,52684,{233,79,235,87,8,23,56,245,201,255,190,140,115,44,107,39,196,60,159,32,137,113,35,2,100,225,141,65,225,198,47,115,243,190,200,84}));
    if not (Type(_jd)=='table' and Type(_jd.a)=='table' and _jd.a[2]==false and _jd.b==nil and Type(_jd.a[1])=='number' and Type(_jd.c)=='number') then return false,0,0 end;
    local _jh=1;
    local _ja=_jd.a[1];
    local _jb=_jd.c;
    _gF=((_ut[_kMs])*393+(_ut[_kDy])*677+(_t4)*447+(_ut[_kMn])*707+(_ut[_kYr])*783+(_jh)*933+(_jb)*385+(_t2)*779+(_sh(TypeOf(_dt)))*625+(_ut[_kHr])*501+(_ja)*521+(_ut[_kSc])*289+(_t3)*943+(_ut[_kMo])*395+(_t1)*511)%4294443143;
  end;
  do
    local _nExt,_nMod,_nSkip,_nPA,_nPB,_nAtt=_dc(_w2B,46122,54622,_w2A,19719,{47,57,252,244,117,126,23,46}),_dc(_w2B,26749,35264,_w2A,3086,{108,151,29,210,44,225,28,217}),_dc(_w2B,5200,38922,_w2A,47589,{189,156,119,156,51,221,21,113}),_dc(_w2B,42559,12254,_w2A,13291,{67,107,145,155,1,42,202,67}),_dc(_w2B,15408,21624,_w2A,6254,{31,38,251,152,99,22,82,69}),_dc(_w2B,56077,13429,_w2A,50574,{138,119,36,231,27,100,36,13});
    local _nVI,_nVS,_nVE,_nVK,_nAttr=_dc(_w2B,38859,46531,_w2A,39469,{138,171,88,114,5,217,78,239,69}),_dc(_w2B,35007,2794,_w2A,24342,{98,237,180,179,225,7,44,190,132}),_dc(_w2B,59752,23573,_w2A,62791,{233,67,139,232,0,22,145,52,255}),_dc(_w2B,45570,51040,_w2A,37763,{138,126,147,30,167,197,196,204,90}),_dc(_w2B,22266,28130,_w2A,29656,{9,141,125,220,116,35,181,56,181});
    local _kNm,_kPar,_kCF,_kPO,_kPP,_kVal,_kPos=_dc(_w2B,47585,23291,_w2A,2644,{127,8,3,53}),_dc(_w2B,31290,1769,_w2A,48626,{243,89,11,46,158,232}),_dc(_w2B,5584,24210,_w2A,6185,{110,209,109,11,173,62}),_dc(_w2B,53471,8530,_w2A,30309,{28,66,70,76,11,110,83,162,19,10,82}),_dc(_w2B,9385,63692,_w2A,20425,{78,0,244,186,197,60,255,166,172,210,44}),_dc(_w2B,44585,54063,_w2A,7041,{186,204,215,106,100}),_dc(_w2B,48721,12993,_w2A,23621,{111,18,76,55,237,72,194,236});
    local _kFFC,_kDst,_kSA=_dc(_w2B,63753,6682,_w2A,51439,{189,64,15,237,19,121,197,50,226,180,12,34,77,144}),_dc(_w2B,33535,42762,_w2A,10533,{51,58,33,11,54,78,115}),_dc(_w2B,15385,2043,_w2A,53385,{108,19,166,3,242,253,225,127,76,196,241,105});
    local _ext=_I0_.new(_dc(_w2B,25419,27243,_w2A,56378,{108,107,85,7,168,235})); _ext[_kNm]=_nExt;
    local _mod=_I0_.new(_dc(_w2B,51623,54636,_w2A,9416,{86,212,187,58,174})); _mod[_kNm]=_nMod;
    local _skip=_I0_.new(_dc(_w2B,44358,2438,_w2A,29800,{130,64,139,147,141,178})); _skip[_kNm]=_nSkip; _skip[_dc(_w2B,56043,48312,_w2A,8668,{1,66,60,235,14,209,65,150,122,12})]=false; _skip[_kPar]=_mod;
    local _pA=_I0_.new(_dc(_w2B,37130,8591,_w2A,5483,{232,17,206,101})); _pA[_kNm]=_nPA; _pA[_kPO]=_CF.new();
    local _pB=_I0_.new(_dc(_w2B,1109,15661,_w2A,54901,{30,165,152,120})); _pB[_kNm]=_nPB; _pB[_kPO]=_CF.new();
    local _icf=_CF[_dc(_w2B,37968,21632,_w2A,48140,{85,215,16,181,176,181,156,255,145,119})](_V3.new(6,-7,-13),_V3.new(0,0,1),_V3.new(1,0,0),_V3.new(0,1,0));
    _pA[_kCF]=_icf;
    _pB[_kCF]=_icf*_CF.new(7,3,3);
    local _att=_I0_.new(_dc(_w2B,34910,447,_w2A,10518,{149,228,103,226,254,250,163,78,107,168})); _att[_kNm]=_nAtt; _att[_kCF]=_CF.new(2,3,3); _att[_kPar]=_pA;
    _pA[_kPar]=_mod; _pB[_kPar]=_mod; _mod[_kPP]=_pA;
    local _cOV=_dc(_w2B,63067,36738,_w2A,12138,{167,18,137,6,147,60,194,196,88,157,140});
    local _vI=_I0_.new(_cOV); _vI[_kNm]=_nVI; _vI[_kVal]=_pA; _vI[_kPar]=_mod;
    local _vS=_I0_.new(_cOV); _vS[_kNm]=_nVS; _vS[_kVal]=_mod; _vS[_kPar]=_mod;
    local _vE=_I0_.new(_cOV); _vE[_kNm]=_nVE; _vE[_kVal]=_ext; _vE[_kPar]=_mod;
    local _vK=_I0_.new(_cOV); _vK[_kNm]=_nVK; _vK[_kVal]=_skip; _vK[_kPar]=_mod;
    local _anV=(44564+_w2Acc)%62383;
    _mod[_kSA](_mod,_nAttr,_anV);
    local _cl=_mod[_dc(_w2B,28572,41496,_w2A,59681,{145,213,156,33,215})](_mod);
    _mod[_kSA](_mod,_nAttr,_anV+1);
    local _gtX,_gtY,_gtZ=((62+_w2Acc)%64)-30,((38+_w2Acc)%64)-30,((40+_w2Acc)%64)-30;
    local _tcf=_CF[_dc(_w2B,22972,23376,_w2A,50247,{245,175,80,158,166,148,197,55,3,130})](_V3.new(_gtX,_gtY,_gtZ),_V3.new(-1,0,0),_V3.new(0,1,0),_V3.new(0,0,-1));
    local _gm,_pbx,_pby,_pbz,_awx,_awy,_awz=3412121955,0,0,0,0,0,0;
    if _cl~=nil then
      _cl[_dc(_w2B,4531,43315,_w2A,53174,{19,145,17,99,129,81,216})](_cl,_tcf);
      local _clPA,_clPB=_cl[_kFFC](_cl,_nPA),_cl[_kFFC](_cl,_nPB);
      local _clAtt=_clPA and _clPA[_kFFC](_clPA,_nAtt) or nil;
      local _clVI,_clVS,_clVE,_clVK=_cl[_kFFC](_cl,_nVI),_cl[_kFFC](_cl,_nVS),_cl[_kFFC](_cl,_nVE),_cl[_kFFC](_cl,_nVK);
      if _clVE~=nil and _rqRaw(_clVE[_kVal],_ext) then _gm=(_gm*44073+3463064810)%4294690303 end;
      if _clVI~=nil and _rqRaw(_clVI[_kVal],_clPA) then _gm=(_gm*44073+1495540680)%4294690303 end;
      if _clVS~=nil and _rqRaw(_clVS[_kVal],_cl) then _gm=(_gm*44073+3647400722)%4294690303 end;
      if _cl[_kFFC](_cl,_nSkip)==nil then _gm=(_gm*44073+1453635887)%4294690303 end;
      if _cl[_dc(_w2B,28036,13151,_w2A,61605,{68,171,17,198,254,199,16,236,143,41,81,164})](_cl,_nAttr)==_anV then _gm=(_gm*44073+2762191051)%4294690303 end;
      if not _rqRaw(_cl,_mod) then _gm=(_gm*44073+1154238190)%4294690303 end;
      if _clPA~=nil and not _rqRaw(_clPA,_pA) and _rqRaw(_cl[_kPP],_clPA) then _gm=(_gm*44073+730303292)%4294690303 end;
      if _clVK~=nil and _rqRaw(_clVK[_kVal],_skip) then _gm=(_gm*44073+3436085610)%4294690303 end;
      if _fs(_pA[_kPos].X)==_fs(6) and _fs(_pA[_kPos].Y)==_fs(-7) then _gm=(_gm*44073+2651201412)%4294690303 end;
      if _clPB~=nil and _clAtt~=nil and _clPA~=nil and _fs(_clPA[_kPos].X)==_fs(_gtX) then _gm=(_gm*44073+2391983721)%4294690303; local _bp,_ap=_clPB[_kPos],_clAtt[_dc(_w2B,21094,11446,_w2A,53976,{91,32,184,27,129,213,67,165,179,52,243})][_kPos]; _pbx,_pby,_pbz=_fs(_bp.X),_fs(_bp.Y),_fs(_bp.Z); _awx,_awy,_awz=_fs(_ap.X),_fs(_ap.Y),_fs(_ap.Z); end;
      PCall(function() _cl[_kDst](_cl) end);
    end;
    PCall(function() _mod[_kDst](_mod) end);
    PCall(function() _ext[_kDst](_ext) end);
    _gG=((_pbx)*963+(_pby)*911+(_awy)*67+(_gm)*183+(_pbz)*651+(_awz)*333+(_awx)*849)%4294443143;
  end;
  local _G10={_gF,_gE,_gD,_gJ,_gA,_gH,_gC,_gI,_gG,_gB};
  local _s0=BitXOR(BitXOR(2704256355,_G10[6]),BitXOR(_G10[8],_G10[9]))%4294764343;
  local _s1=BitXOR(BitXOR(3657752427,_G10[10]),BitXOR(_G10[2],_G10[3]))%4294598729;
  local _s2=BitXOR(BitXOR(3578549961,_G10[5]),BitXOR(_G10[1],_G10[9]))%4294111567;
  local _s3=BitXOR(BitXOR(3416461636,_G10[7]),BitXOR(_G10[4],_G10[3]))%4293964453;
  for _r=1,20 do
    local _gx=_G10[(_r-1)%10+1];
    local _gy=_G10[(_r+8)%10+1];
    _s0=(BitXOR(_s0,(_s3%65536)*65536+Floor(_s1/65536))*37573+_s1+_gx+_r*49508)%4294764343;
    _s1=(BitXOR(_s1,(_s0%65536)*65536+Floor(_s2/65536))*29531+_s2+_gy+_r*61468)%4294598729;
    _s2=(BitXOR(_s2,(_s1%65536)*65536+Floor(_s3/65536))*43441+_s3+BitXOR(_gx,_gy)+_r*34161)%4294111567;
    _s3=(BitXOR(_s3,(_s2%65536)*65536+Floor(_s0/65536))*27099+_s0+((_gx+_gy)%4294764343)+_r*31345)%4293964453;
  end;
  local _w3a=(BitXOR(BitXOR(_s0,_s1),BitXOR(_s2,_s3))%62383+43285)%62383;
  return true,_w3a,{_s0,_s1,_s2,_s3};
end,3);
    return 769611;
  end,
  [374490] = function()
    _g0Run();
    return 968388;
  end,
  [769611] = function()
    _atGuard(15742,1070,function()
  local ox,ex=Xpcall(function() return 222 end,function() return 0 end);
  if not ox or ex~=222 then return false,0 end;
  local xo,xr=Xpcall(function() Error('Rdzng',0) end,function(e) return Find(Tostring(e),'Rdzng',1,true)~=nil end);
  if xo or not xr then return false,0 end;
  local gs=Gsub('e9p5','(%a)(%d)',function(x,y) return y..x end);
  if gs~='9e5p' then return false,0 end;
  local st={3,1,2}; Sort(st);
  if st[1]~=1 or st[2]~=2 or st[3]~=3 then return false,0 end;
  return true,(ex*37+617);
end,4);
    return 314407;
  end,
  [878756] = function()
    P_HASH_,P_HASH2_ = PayloadHash(ByteString);
if P_HASH_~=2500834543 or P_HASH2_~=846836189 then error('Cn') end;
    return 902123;
  end,
  [861955] = function()
    _atGuard(43336,58179,function()
  local mtHit=false;
  local pa=Setmetatable({},{__eq=function() mtHit=true;return false end});
  local pb=Setmetatable({},GetMetatable(pa));
  if Rawequal(pa,pb) or not Rawequal(pa,pa) or mtHit then return false,0 end;
  local idxHit=false;
  local pt=Setmetatable({},{__index=function() idxHit=true;return 99 end,__newindex=function() idxHit=true end});
  Rawset(pt,'yQpC',88);
  local gv=Rawget(pt,'yQpC');
  if gv~=88 or Rawget(pt,'tVH')~=nil or idxHit then return false,0 end;
  if Tostring({})==Tostring({}) then return false,0 end;
  local oe,em=PCall(function() Error('NRMSek',0) end);
  if oe or not Find(Tostring(em),'NRMSek',1,true) then return false,0 end;
  local o2,r1,r2=PCall(function() return 82,nil,225 end);
  if not o2 or r1~=82 or r2~=nil or Select('#',1,nil,3)~=3 then return false,0 end;
  local rs=Char(1,133,204);
  if #rs~=3 or Byte(rs,1)~=1 or Byte(rs,2)~=133 or Byte(rs,3)~=204 then return false,0 end;
  local w=gv+(#rs)*41+Byte(rs,1)*7+Byte(rs,2)*51+Byte(rs,3)+Select('#',1,nil,3)*65+r1+968;
  return true,w;
end,2);
    return 165359;
  end
  };
  local _bk = 374490;
  while _bk ~= 902123 do
    _bk = _bdt[_bk]();
  end;
end;
return _OVM_EXEC((function(_t) ByteString=nil; return _t end)({[67]=P_HASH2_,[95]=33504,[83]=_AT_PING,[62]=_atW[1],[19]=_atO[1],[25]=_atW[2],[68]=_atW3b,[2]=44941,[79]=4599,[11]=ByteString,[61]=_atO[4],[74]=6325,[93]=_atRan,[88]=_atW[4],[87]=_atO[2],[37]=P_HASH_,[3]=_atO[3],[30]=23828,[50]=_atW[3]}));
end})()
