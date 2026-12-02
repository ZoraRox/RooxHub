--// Protected by Zerofuscator v1.0 [https://dsc.gg/zeroimpact]

return setmetatable({}, {__call=function()
local Xpcall = xpcall;
local GetMetatable = getmetatable;
local Gsub         = string.gsub;
local _I0_ = Instance;
local Rawequal = rawequal;
local Sub          = string.sub;
local ToNumber = tonumber;
local Insert       = table.insert;
local Dbg = debug;
local Sort         = table.sort;
local Byte         = string.byte;
local CoCreate     = coroutine.create;
local LDExp        = math.ldexp or function(a,b) return a * 2 ^ b end;
local _G0_ = game;
local TypeOf = typeof;
local Setfenv = setfenv;
local _W0_ = workspace;
local Rawset = rawset;
local Find         = string.find;
local Tostring = tostring;
local Char         = string.char;
local CoYield      = coroutine.yield;
local Next = next;
local PCall = pcall;
local Floor        = math and math.floor or function(n) return n - (n % 1) end;
local Error = error;
local Rawget = rawget;
local GetFEnv      = getfenv or function() return _ENV end;
local Type = type;
local CoResume     = coroutine.resume;
local Select       = select;
local Unpack = unpack or table.unpack;
local Frexp        = math and math.frexp;
local Setmetatable = setmetatable;
local Concat       = table.concat;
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
  [7]=_G0_,
  [23]=(buffer and buffer.readstring or nil),
  [22]=(Type(table)=='table' and table.unpack or nil),
  [9]=Concat,
  [14]=ToNumber,
  [2]=(utf8 and utf8.nfcnormalize or nil),
  [4]=(Dbg and Dbg.info or nil),
  [8]=(buffer and buffer.tostring or nil),
  [17]=(buffer and buffer.writeu32 or nil),
  [12]=_I0_,
  [5]=_W0_,
  [18]=Tostring,
  [6]=(Random and Random.new or nil),
  [15]=GetMetatable,
  [20]=Unpack,
  [10]=Char,
  [19]=TypeOf,
  [1]=(_I0_ and _I0_.new or nil),
  [11]=(Vector3 and Vector3.new or nil),
  [16]=(task and task.spawn or nil),
  [3]=(Color3 and Color3.fromRGB or nil),
  [21]=Setmetatable,
  [13]=(CFrame and CFrame.fromMatrix or nil)
};
local HasB32 = Type(bit32)=='table' and bit32.rshift~=nil and bit32.band~=nil and bit32.extract~=nil and bit32.lshift~=nil and bit32.bxor~=nil;
local HasBuf = Type(buffer)=='table' and buffer.copy~=nil and buffer.readstring~=nil and buffer.fromstring~=nil and buffer.writeu32~=nil and buffer.readu32~=nil and buffer.readu8~=nil and buffer.writeu8~=nil and buffer.readu16~=nil and buffer.writeu16~=nil and buffer.tostring~=nil and buffer.create~=nil;
local B32Xor = HasB32 and bit32.bxor or nil;
local _BF_ = HasBuf and {[2]=buffer.readu8,[4]=buffer.readf64,[6]=buffer.fromstring,[18]=buffer.writeu16,[3]=buffer.readstring,[8]=buffer.create,[12]=buffer.writeu8,[17]=(Type(table)=='table' and table.create or nil),[5]=buffer.copy,[16]=buffer.readu16,[10]=buffer.readu32,[1]=buffer.writeu32} or {};
local CHR_ = {};
for _ci = 0, 255 do CHR_[_ci] = Char(_ci) end;
local POW2_ = {[0] = 1};
for _pi = 1, 32 do POW2_[_pi] = POW2_[_pi - 1] * 2 end;
local ZI_ST_TAG, _EMPTY, _UV_K = {}, {}, {};
local _UV_MT = {
  ['__in'..'dex'] = function(s, k) local v = Rawget(s, _UV_K)[k]; return v[1][v[2]]; end,
  ['__'..'newindex'] = function(s, k, x) local v = Rawget(s, _UV_K)[k]; v[1][v[2]] = x; end,
  [Char(95)..'_metatable'] = false,
};
local B85Alphabet;
local B85_LUT, B85_PBUF;
local ByteString, P_HASH_, P_HASH2_;
local _baseEnv, _atCore, _atSnap;
local _atW, _atSeal, _atW3b, _atO, _atRan = {0,0,0,0,0,0}, {}, {0,0,0,0}, {0,0,0,0}, 0;
local BitXOR, gBit, _R, _CloseUV, LZSSDecompress, Base85Decode, PayloadHash, _g0Run, _dc, _chkH0, _AT_PING, _atGuard, _OVM_EXEC;
_atGuard = function(fn,idx,_zd1)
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
    Error('wUE');
    return;
  end;
  _atRan=_atRan+1;
  if res==true then
    _atO[idx]=1;
    _atW[idx]=wit;
    if idx==3 then _atW3b=wit2 end;
  else
    Error('wUE');
  end;
end;
do local _f = function(_x, _y) return ((_x or 0) * 197 + (_y or 33975)) % 58309 end; local _v = _f(#('axx2x5'), 230); if _v < 0 then _atRan = _v end; end;
_chkH0 = function()
  if _H0_[19]==nil then return false end;
  local function _envPure(_e, _k, _exp)
    if Type(_e)~='table' then return false end;
    local _kI, _kN = '__'..'index', '__n'..'ewindex';
    local _cur, _hops, _seen = _e, 0, {};
    local _found, _locked, _hasMt = false, false, false;
    while _cur ~= nil do
      if _hops > 12 or _seen[_cur] or 'table'~=Type(_cur) then return false end;
      _seen[_cur] = true;
      if not _found and _rqRaw(Rawget(_cur, _k), _exp) then _found = true end;
      local _mt = GetMetatable(_cur);
      if _mt == nil then break end;
      _hasMt = true;
      if _G0_ ~= nil and 'string'==Type(_mt) and _mt == GetMetatable(_G0_) then
        _locked = true;
        break;
      end;
      if not (Type(_mt)=='table') or Type(Rawget(_mt, _kI))=='function' or Type(Rawget(_mt, _kN))=='function' then return false end;
      local _nxt = Rawget(_mt, _kI);
      if _nxt == nil then break end;
      if Type(_nxt)~='table' then return false end;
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
  if not _envPure(_baseEnv, 'game', _H0_[7]) or not _envPure(_baseEnv, 'pcall', PCall) then return false end;
  if not _rqRaw(_baseEnv.game,_H0_[7]) or not _rqRaw(_baseEnv.workspace,_H0_[5]) or not _rqRaw(_baseEnv.Instance,_H0_[12]) or not _rqRaw(_baseEnv.typeof,_H0_[19]) then return false end;
  if _H0_[1] and (not _baseEnv.Instance or not _rqRaw(_baseEnv.Instance.new,_H0_[1])) then return false end;
  if _H0_[11] and (not _baseEnv.Vector3 or not _rqRaw(_baseEnv.Vector3.new,_H0_[11])) then return false end;
  if _H0_[13] and (not _baseEnv.CFrame or not _rqRaw(_baseEnv.CFrame.fromMatrix,_H0_[13])) then return false end;
  if _H0_[3] and (not _baseEnv.Color3 or not _rqRaw(_baseEnv.Color3.fromRGB,_H0_[3])) then return false end;
  if _H0_[6] and (not _baseEnv.Random or not _rqRaw(_baseEnv.Random.new,_H0_[6])) then return false end;
  if _H0_[2] and (not _baseEnv.utf8 or not _rqRaw(_baseEnv.utf8.nfcnormalize,_H0_[2])) then return false end;
  if _H0_[4] and (not Dbg or not _rqRaw(Dbg.info,_H0_[4])) then return false end;
  if _H0_[16] and (not _baseEnv.task or not _rqRaw(_baseEnv.task.spawn,_H0_[16])) then return false end;
  if (_baseEnv.unpack~=nil and not _rqRaw(_baseEnv.unpack,_H0_[20])) or (_H0_[22]~=nil and (Type(table)~='table' or not _rqRaw(table.unpack,_H0_[22]))) then return false end;
  if not _rqRaw(_baseEnv.tostring,_H0_[18]) or not _rqRaw(_baseEnv.setmetatable,_H0_[21]) or not _rqRaw(_baseEnv.getmetatable,_H0_[15]) then return false end;
  if _H0_[23] and (not (Type(buffer)=='table') or not _rqRaw(buffer.readstring,_H0_[23]) or not _rqRaw(buffer.tostring,_H0_[8]) or not _rqRaw(buffer.writeu32,_H0_[17])) then return false end;
  if 'table'~=Type(table) or not _rqRaw(table.concat,_H0_[9]) or not _rqRaw(_baseEnv.tonumber,_H0_[14]) or not (Type(string)=='table') or not _rqRaw(string.char,_H0_[10]) then return false end;
  return true;
end;
LZSSDecompress = function(s)
  local expected=Byte(s,1)+(Byte(s,2)*256)+(Byte(s,3)*65536)+(Byte(s,4)*POW2_[24]);
  if expected<0 or expected>POW2_[24] then error('LmT') end
  if expected==0 then return '' end
  if HasBuf then
    local bFrom,bCreate,bRu8,bRu16,bWu8,bCopy,bRstr=_BF_[6],_BF_[8],_BF_[2],_BF_[16],_BF_[12],_BF_[5],_BF_[3];
    local inB=bFrom(s);local sLen=#s;local p=4;
    local outB=bCreate(expected);local outLen=0;
    while outLen<expected do
      if p>=sLen then error('RMk') end
      local fl=bRu8(inB,p);p=p+1;
      if fl==255 and p+8<=sLen and outLen+8<=expected then
        bCopy(outB,outLen,inB,p,8);p=p+8;outLen=outLen+8;
      else
      for _=1,8 do
        if outLen>=expected then break end
        local _fb=fl%2;fl=(fl-_fb)*0.5;
        if _fb==1 then
          if p>=sLen then error('RMk') end
          bWu8(outB,outLen,bRu8(inB,p));p=p+1;outLen=outLen+1;
        else
          if p+1>=sLen then error('RMk') end
          local _pr=bRu16(inB,p);p=p+2;
          local lo=_pr%256;local hi=(_pr-lo)*0.00390625;
          local _c0=hi%16;local distance=lo+(hi-_c0)*16+1;local count=_c0+3;
          local at=outLen-distance;if at<0 then error('rv') end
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
    local fl=Byte(s,p);if not fl then error('RMk') end;p=p+1;
    for _=1,8 do
      if outLen>=expected then break end
      if fl%2==1 then
        local v=Byte(s,p);if not v then error('RMk') end;p=p+1;
        outLen=outLen+1;out[outLen]=chr[v];
      else
        local lo,hi=Byte(s,p,p+1);if not hi then error('RMk') end;p=p+2;
        local distance=lo+Floor(hi/16)*256+1;local count=hi%16+3;
        for _k=1,count do
          local at=outLen-distance+1;if at<1 or not out[at] then error('rv') end
          outLen=outLen+1;out[outLen]=out[at];
          if outLen>=expected then break end
        end
      end
      fl=Floor(fl/2);
      
    end
  end
  return Concat(out);
end;
do local _f = function(_x, _y) return ((_x or 0) * 307 + (_y or 35556)) % 58309 end; local _v = _f(#('3hr4fe8'), 206); if _v < 0 then _atRan = _v end; end;
do local _f = function(_x, _y) return ((_x or 0) * 573 + (_y or 3593)) % 58309 end; local _v = _f(#('hq9ts'), 288); if _v < 0 then _atRan = _v end; end;
_AT_PING = function()
  local _cTag = '['..'C]';
  local BufCreate,BufFromStr,BufReadU8,BufReadU16,BufReadU32,BufWriteU8,BufWriteU16,BufWriteU32,BufReadStr,BufCopy = _BF_[8],_BF_[6],_BF_[2],_BF_[16],_BF_[10],_BF_[12],_BF_[18],_BF_[1],_BF_[3],_BF_[5];
  if not (Type(string)=='table') or Type(table)~='table' or 'table'~=Type(coroutine) then return false,0 end;
  local function _envPure(_e, _k, _exp)
    if Type(_e)~='table' then return false end;
    local _kI, _kN = '__'..'index', '__n'..'ewindex';
    local _cur, _hops, _seen = _e, 0, {};
    local _found, _locked, _hasMt = false, false, false;
    while _cur ~= nil do
      if _hops > 12 or _seen[_cur] or 'table'~=Type(_cur) then return false end;
      _seen[_cur] = true;
      if not _found and _rqRaw(Rawget(_cur, _k), _exp) then _found = true end;
      local _mt = GetMetatable(_cur);
      if _mt == nil then break end;
      _hasMt = true;
      if _G0_ ~= nil and 'string'==Type(_mt) and _mt == GetMetatable(_G0_) then
        _locked = true;
        break;
      end;
      if not (Type(_mt)=='table') or Type(Rawget(_mt, _kI))=='function' or Type(Rawget(_mt, _kN))=='function' then return false end;
      local _nxt = Rawget(_mt, _kI);
      if _nxt == nil then break end;
      if Type(_nxt)~='table' then return false end;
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
  if Type(Dbg)=='table' and not (Type(Dbg.info)~='function') then
    local _niF2;
    local _niLv = 22 - 20;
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
  if 'table'~=Type(math) or not _rqRaw(math.floor,Floor) or not _rqRaw(math.frexp,Frexp) then return false,0 end;
  if math.ldexp~=nil and not _rqRaw(math.ldexp,LDExp) then return false,0 end;
  if _baseEnv.unpack~=nil and not _rqRaw(_baseEnv.unpack,Unpack) then return false,0 end;
  if _H0_[22]~=nil and not _rqRaw(table.unpack,_H0_[22]) then return false,0 end;
  if _baseEnv.getfenv~=nil and not _rqRaw(_baseEnv.getfenv,GetFEnv) then return false,0 end;
  if _baseEnv.setfenv~=nil and not _rqRaw(_baseEnv.setfenv,Setfenv) then return false,0 end;
  if not _rqRaw(coroutine.create,CoCreate) or not _rqRaw(coroutine.resume,CoResume) or not _rqRaw(coroutine.yield,CoYield) then return false,0 end;
  if not _rqRaw(string.byte,Byte) or not _rqRaw(string.sub,Sub) or not _rqRaw(string.gsub,Gsub) or not _rqRaw(table.sort,Sort) or not _rqRaw(table.insert,Insert) then return false,0 end;
  if B32Xor and (Type(bit32)~='table' or not _rqRaw(bit32.bxor,B32Xor)) then return false,0 end;
  if HasBuf and (not (Type(buffer)=='table') or not _rqRaw(buffer.create,BufCreate) or not _rqRaw(buffer.fromstring,BufFromStr) or not _rqRaw(buffer.readu8,BufReadU8) or not _rqRaw(buffer.readu16,BufReadU16) or not _rqRaw(buffer.readu32,BufReadU32) or not _rqRaw(buffer.writeu8,BufWriteU8) or not _rqRaw(buffer.writeu16,BufWriteU16) or not _rqRaw(buffer.writeu32,BufWriteU32) or not _rqRaw(buffer.readstring,BufReadStr) or not _rqRaw(buffer.copy,BufCopy) or (_H0_[8]~=nil and not _rqRaw(buffer.tostring,_H0_[8]))) then return false,0 end;
  if 'function'==Type(Setfenv) and (PCall(Setfenv,Type,{}) or PCall(Setfenv,Rawget,{}) or PCall(Setfenv,Rawequal,{}) or PCall(Setfenv,Unpack,{}) or (_H0_[22]~=nil and PCall(Setfenv,_H0_[22],{})) or PCall(Setfenv,Tostring,{}) or PCall(Setfenv,Concat,{}) or PCall(Setfenv,ToNumber,{}) or PCall(Setfenv,Char,{}) or PCall(Setfenv,Setfenv,{}) or (not (Type(Dbg)~='table') and 'function'==Type(Dbg.info) and (PCall(Setfenv,Dbg.info,{}) or (HasBuf and (PCall(Setfenv,BufReadStr,{}) or PCall(Setfenv,BufWriteU32,{})))))) then return false,0 end;
  local cCnt=0;
  if not (Type(Dbg)~='table') then
    if 'function'==Type(Dbg.info) then
      if Dbg.info(CoCreate,'s')~=_cTag or Dbg.info(CoResume,'s')~=_cTag or Dbg.info(CoYield,'s')~=_cTag then return false,0 end;
      if B32Xor and bit32.byteswap and (Dbg.info(bit32.byteswap,'s')~=_cTag or Dbg.info(bit32.byteswap,'l')~=-1) then return false,0 end;
      if string.pack and (Dbg.info(string.pack,'s')~=_cTag or Dbg.info(string.pack,'l')~=-1) then return false,0 end;
      if B32Xor and (Dbg.info(B32Xor,'s')~=_cTag or Dbg.info(B32Xor,'l')~=-1) then return false,0 end;
      if HasBuf and buffer.readf32 and (Dbg.info(buffer.readf32,'s')~=_cTag or Dbg.info(buffer.readf32,'l')~=-1) then return false,0 end;
      if Dbg.info(Dbg.info,'s')~=_cTag or Dbg.info(Dbg.info,'l')~=-1 then return false,0 end;
      if HasBuf and buffer.writef32 and (Dbg.info(buffer.writef32,'s')~=_cTag or Dbg.info(buffer.writef32,'l')~=-1) then return false,0 end;
      if Dbg.info(Frexp,'s')~=_cTag or Dbg.info(Frexp,'l')~=-1 then return false,0 end;
      if HasBuf and (Dbg.info(BufCreate,'s')~=_cTag or Dbg.info(BufFromStr,'s')~=_cTag or Dbg.info(BufReadU8,'s')~=_cTag or Dbg.info(BufReadU16,'s')~=_cTag or Dbg.info(BufReadU32,'s')~=_cTag or Dbg.info(BufWriteU8,'s')~=_cTag or Dbg.info(BufWriteU16,'s')~=_cTag or Dbg.info(BufWriteU32,'s')~=_cTag or Dbg.info(BufReadStr,'s')~=_cTag or Dbg.info(BufCopy,'s')~=_cTag or Dbg.info(buffer.tostring,'s')~=_cTag or Dbg.info(BufReadStr,'l')~=-1 or Dbg.info(buffer.tostring,'l')~=-1 or Dbg.info(BufWriteU32,'l')~=-1) then return false,0 end;
      if _baseEnv.getfenv~=nil and (Dbg.info(GetFEnv,'s')~=_cTag or Dbg.info(GetFEnv,'l')~=-1) then return false,0 end;
      if _H0_[22]~=nil and (Dbg.info(_H0_[22],'s')~=_cTag or Dbg.info(_H0_[22],'l')~=-1) then return false,0 end;
      if Dbg.info(Floor,'s')~=_cTag or Dbg.info(Floor,'l')~=-1 then return false,0 end;
      if math.ldexp~=nil and (Dbg.info(LDExp,'s')~=_cTag or Dbg.info(LDExp,'l')~=-1) then return false,0 end;
      if _baseEnv.setfenv~=nil and (Dbg.info(Setfenv,'s')~=_cTag or Dbg.info(Setfenv,'l')~=-1) then return false,0 end;
      for i=1,#_atCore do
        local f=_atCore[i];
        if 'function'~=Type(f) or Dbg.info(f,'s')~=_cTag or Dbg.info(f,'l')~=-1 then return false,0 end;
        cCnt=cCnt+1;
      end;
    elseif not (Type(Dbg.getinfo)~='function') then
      local di=Dbg.getinfo(Dbg.getinfo,'S');
      if not di or di.what~='C' then return false,0 end;
      local df=Dbg.getinfo(Floor,'S');
      if not df or df.what~='C' then return false,0 end;
      local dfx=Dbg.getinfo(Frexp,'S');
      if not dfx or dfx.what~='C' then return false,0 end;
      if math.ldexp~=nil then local dlx=Dbg.getinfo(LDExp,'S'); if not dlx or dlx.what~='C' then return false,0 end end;
      if _baseEnv.getfenv~=nil then local dge=Dbg.getinfo(GetFEnv,'S'); if not dge or dge.what~='C' then return false,0 end end;
      if _baseEnv.setfenv~=nil then local dse=Dbg.getinfo(Setfenv,'S'); if not dse or dse.what~='C' then return false,0 end end;
      if _H0_[22]~=nil then local dtu=Dbg.getinfo(_H0_[22],'S'); if not dtu or dtu.what~='C' then return false,0 end end;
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
  return true,(sCnt*49+cCnt*37+925);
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
do local _f = function(_x, _y) return ((_x or 0) * 997 + (_y or 1883)) % 58309 end; local _v = _f(#('wjz6uf'), 27); if _v < 0 then _atRan = _v end; end;
_dc = function(kB,t,s,kA,_zd1)
  local n=#t;
  local stA=((kA or 0)*183 + 3047071207 + s*665 + _atW[1]*37)%4294821107;
  local stB=(s*8641 + 2567517056 + (kB or 0)*97 + _atW[2]*59)%4294818097;
  if not HasBuf then
  local o={};
  for i=1,n do
    local c=t[i];
    local mB=Floor(stB/64)%256; local k=BitXOR(stA%256,(mB+i*113)%256); local p=BitXOR(c,k);
    local nA=(stA*21567+c*257+p+(stB%65536)+s+i*29)%4294821107; local nB=(stB*31865+p*257+c+(stA%65536)+i*27)%4294818097; stA,stB=nA,nB;
    o[i]=Char(p);
  end;
  return Concat(o);
  end;
    local _bCr,_bWu8,_bRs=_BF_[8],_BF_[12],_BF_[3];
    local b=_bCr(n);
    for i=1,n do
      local c=t[i];
      local mB=Floor(stB/64)%256; local k=BitXOR(stA%256,(mB+i*113)%256); local p=BitXOR(c,k);
      local nA=(stA*21567+c*257+p+(stB%65536)+s+i*29)%4294821107; local nB=(stB*31865+p*257+c+(stA%65536)+i*27)%4294818097; stA,stB=nA,nB;
      _bWu8(b,i-1,p);
    end;
    return _bRs(b,0,n);
end;
Base85Decode = function(s)
  local _bR=41+44;
  if not B85_LUT then
    if not B85Alphabet then B85Alphabet='(AzEG)V-=8<{IRF&OZ$k>}'..'psBxDP#5KSQlT0Yrj2t6d%?!a'..'X9gC][hn:v7New1'..'Mq.^3H4ufU*+mcWLJbi@oy/'; end;
    B85_LUT={};
    for _bi=1,#B85Alphabet do B85_LUT[Byte(B85Alphabet,_bi)]=_bi-1 end;
    if HasBuf then
      local _tCr=_BF_[17];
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
  if HasBuf and HasB32 then
    local bFrom,bCreate,bRu32,bRu8,bWu32,bWu8,bRstr=_BF_[6],_BF_[8],_BF_[10],_BF_[2],_BF_[1],_BF_[12],_BF_[3];
    local flr=Floor;
    local _inv16=1/65536;
    local inB=bFrom(s);local outB=bCreate(outSz+4);local pb=B85_PBUF;local lut=B85_LUT;
    local o=0;
    for p=0,full-5,5 do
      local w=bRu32(inB,p);
      local _lo=w%65536;
      local p0=pb[_lo];
      local p1=pb[(w-_lo)*_inv16];
      local _d4=lut[bRu8(inB,p+4)]; local _v=p1*_bR+_d4; bWu32(outB,o,_v+p0*_bR3);
      o=o+4;
    end;
    if rem>1 then
      local v=0;
      for j=0,rem-1 do v=v*_bR+lut[bRu8(inB,full+j)] end;
      for j=0,remB-1 do bWu8(outB,o,v%256);v=flr(v/256);o=o+1; end;
    end;
    return bRstr(outB,0,outSz);
  end;
  local out={};local o=0;local lut=B85_LUT;local chr=CHR_;local flr=Floor;
  for p=1,full,5 do
    local c0,c1,c2,c3,c4=Byte(s,p,p+4);
    local v=(((lut[c0]*_bR+lut[c1])*_bR+lut[c2])*_bR+lut[c3])*_bR+lut[c4];
    local b0=v%256;v=flr(v/256);
    local b1=v%256;v=flr(v/256);
    local b2=v%256;v=flr(v/256);
    o=o+1;out[o]=chr[b0];o=o+1;out[o]=chr[b1];o=o+1;out[o]=chr[b2];o=o+1;out[o]=chr[v%256];
  end;
  if rem>1 then
    local v=0;
    for j=1,rem do v=v*_bR+lut[Byte(s,full+j)] end;
    for j=1,remB do o=o+1;out[o]=chr[v%256];v=flr(v/256); end;
  end;
  return Concat(out);
end;
PayloadHash = function(s)
  local h1,h2=154155260,180353482;local n=#s;
  local full=n-(n%4);
  if not (HasBuf and HasB32) then
  local i=1;local full16=n-(n%16);local p24=POW2_[24];
  while i<=full16 do
    local a0,b0,c0,d0,a1,b1,c1,d1,a2,b2,c2,d2,a3,b3,c3,d3=Byte(s,i,i+15);
    local w0=a0+b0*256+c0*65536+d0*p24;
    local w1=a1+b1*256+c1*65536+d1*p24;
    local w2=a2+b2*256+c2*65536+d2*p24;
    local w3=a3+b3*256+c3*65536+d3*p24;
    h1=(h1*90693+w0*63895+w1*13647+w2+70)%4293931919;
    h2=(BitXOR(h2,h1)*138383+w3*42829+w2*55903+w1+w0+36)%4293931919;
    i=i+16;
  end
  while i<=full do
    local a,b,c,d=Byte(s,i,i+3);
    local w=a+b*256+c*65536+d*p24;
    local x=BitXOR(h1,w);
    h1=(x*90693+BitXOR(h2,Floor(x/8192))+70)%4293931919;
    h2=(BitXOR(h2,(h1%65536)*42829)*138383+(w%61681)+36)%4293931919;
    i=i+4;
  end
  while i<=n do
    local c=Byte(s,i);
    h1=(BitXOR(h1,c*257)*90693+h2+47)%4293931919;
    h2=(BitXOR(h2,h1%65536)*138383+c+68)%4293931919;
    i=i+1;
  end
  local _fr=1; while _fr<=6 do
    h1=(BitXOR(h1,Floor(h2/65536)+(h2%65536)*65536)*90693+h2+166)%4293931919;
    h2=(BitXOR(h2,Floor(h1/8192))*138383+h1+93)%4293931919;
    _fr=_fr+1;
  end
  return h1,h2;
  end
    local bFrom,bRu32,bRu8=_BF_[6],_BF_[10],_BF_[2];
    local bxor,rsh=B32Xor,bit32.rshift;
    local flr=Floor;
    local b=bFrom(s);local i=0;local full16=n-(n%16);
    while i<full16 do
      local w0=bRu32(b,i);local w1=bRu32(b,i+4);local w2=bRu32(b,i+8);local w3=bRu32(b,i+12);
      h1=(h1*90693+w0*63895+w1*13647+w2+70)%4293931919;
      h2=(bxor(h2,h1)*138383+w3*42829+w2*55903+w1+w0+36)%4293931919;
      i=i+16;
    end
    while i<full do
      local w=bRu32(b,i);
      local x=bxor(h1,w);
      h1=(x*90693+bxor(h2,rsh(x,13))+70)%4293931919;
      h2=(bxor(h2,(h1%65536)*42829)*138383+(w%61681)+36)%4293931919;
      i=i+4;
    end
    while i<n do
      local c=bRu8(b,i);
      h1=(bxor(h1,c*257)*90693+h2+47)%4293931919;
      h2=(bxor(h2,h1%65536)*138383+c+68)%4293931919;
      i=i+1;
    end
    local _fr=1; while _fr<=6 do
      h1=(bxor(h1,flr(h2/65536)+(h2%65536)*65536)*90693+h2+166)%4293931919;
      h2=(bxor(h2,rsh(h1,13))*138383+h1+93)%4293931919;
      _fr=_fr+1;
    end
    return h1,h2;
end;
_R = function(...) return {...}, Select('#', ...) end;
_CloseUV = function(lv, st, lo)
    for r, u in Next, lv do
        if r >= lo then
            u[3] = st[r]; u[1] = u; u[2] = 3;
            lv[r] = nil;
        end;
    end;
end;
_OVM_EXEC = function(_pkt)
  local BufCreate,BufFromStr,BufReadU8,BufReadU16,BufReadU32,BufWriteU8,BufWriteU16,BufWriteU32,BufReadStr,BufCopy = _BF_[8],_BF_[6],_BF_[2],_BF_[16],_BF_[10],_BF_[12],_BF_[18],_BF_[1],_BF_[3],_BF_[5];
  local _bsRef, _atPingFn = _pkt[35], _pkt[45];
  local OR;
  local OT = {[6]={},[8]={},[22]={},[12]={},[15]={},[20]={},[9]={},[13]={},[27]={},[26]={},[3]={},[30]={}};
  do
    local _ph,_ph2,_w1,_w2,_w3,_w4,_w3k,_ran,_o1,_o2,_o3,_o4 = _pkt[73],_pkt[66],_pkt[9],_pkt[33],_pkt[52],_pkt[30],_pkt[56],_pkt[1],_pkt[38],_pkt[15],_pkt[7],_pkt[32];
    local _k0,_k1,_k2,_k3 = 0,0,0,0;
    if Type(_w3k) == 'table' then _k0,_k1,_k2,_k3 = _w3k[1] or 0,_w3k[2] or 0,_w3k[3] or 0,_w3k[4] or 0 end;
    OR = {[10]=_k3,[40]=_w1,[1]=0,[61]=Byte(_bsRef,45438),[15]=Byte(_bsRef,57431),[86]=0,[48]=0,[30]=Byte(_bsRef,99496),[39]=0,[56]=_ph,[70]=_o2,[17]=Byte(_bsRef,85651),[64]=_k1,[45]=_k2,[63]=Byte(_bsRef,124053),[71]=_ran,[50]=Byte(_bsRef,32477),[28]=Byte(_bsRef,106908),[18]=Byte(_bsRef,75034),[77]=Byte(_bsRef,103028),[8]=Byte(_bsRef,3597),[51]=Byte(_bsRef,77605),[81]=Byte(_bsRef,112849),[4]=Byte(_bsRef,102169),[80]=Byte(_bsRef,42337),[67]=Byte(_bsRef,97645),[29]=Byte(_bsRef,83513),[41]=_o3,[31]=_w3,[54]=_o1,[69]=_k0,[78]=_w2,[66]=_o4,[82]=_ph2,[14]=_w4};
    local _oc = Base85Decode('Eu#zIKneq(tK#7EDLxa!b3oVHl>UG$U/^$sd70yG>iED$05c!&rI]*36&T6>tDyRa3+6TcnsPQ@$$dO&ZEgT.C8=kw}P7hC+To6V^mp:L!zV01wgo9<=VNcu47oTYQAsIZ{-GV7J3vzv)]YwT]P#QG)Fd=7vm3SP>?D(03a?{%5y/R}vv@nUgF{hZ82q^C++IuTkW+}y:FpPz%1njR5h7ta82G}SPPE&6Dx6pdk=&j6n-^e<I^(Sw[E/?*2fhpS:X>mh+6lK(jn9=ovqN[LJpSYl2LSKm:Z9yFp(jW-)CUPY]#gsh)I}h3*=MN.^D*P<HYYn/$Ngh[L6@:TK(NE5.<BMEX0hB>[/5/?Eu/{HUf$7XWR6sZsAszREW8S.s#nO+t:Z&t::==+g:{X)?OUF}**ngfkPPIYYk!#8>$mWliYFrOX&[rL{TS-gJTQI#8=F?@J<G*MJY?kPaew>+SV92Y@WlG&*Uy#k:41{Q=>BJZEy}&/c$>+4:H-}oCKt-l6}>S5gn5/fmeayuw[E1TnyTFee9Y-OJYFcRAGyuv>RD>^q&mGdSON#N>xz[2*DD%p56C9u}^:TJ{@Zp>oE/?j<K*a*.Ev:9uQCuj%bj-6J/c(Z)&6/7B5@fos23-u4vww{P1R+DOzjKMG=uGN<W)oXf8M&(SfF6t-y^6:BQ@AblzO%CoG9R$Mw4Y$!@WG7ER27JX=y%iu(Jom>vYHjuW{=Ns*YWW3Q/BV1qr4^[uhwG8EF1]mgFYtC&Gifr^kH[36b^W*nvB>w5mshcRr}l:>Qd$e(.8=vk?L6*iU^OUuik!*Ip+3>o-*aI?qc^G.#w@O@mic?@D9L7)QOU+5JA/Xqb8NJ=1+xuaxDuW$0<X35%jN]1]wZI[&*3VOc!2nOiCPu>xNAgr)rA?=J.)jLDbjpKumtF9cwNN8Q})OB>5');
    local _od = Base85Decode('21u-Z6{Ex5}iQ[-.YeuxtoMnRi<SYQF<)NC)kd=3M#6yIB?uFqqJ2:lll62xVKfH$gS:{}uJv$-rmD+x5n(Zh7R63oW?rjdhBqKRn=}L{SBvzxDxJW{RK{HdbI!SSqz0kH[-#{))/*=PQvOMw]q(nRQv=a>dRfg@!cQbI9kytM+<Z}(c#QNQ#lKM.75RIONx*8:xBLitO!xE1k4!^4F&er$lkk#tV(+Bqsj5u5iGUq:gDtvL0mHT?=JP{o96*l):?dz$Icti-c#R{B:=(&UJW+wxM5Pmire:lITpe$-w&wvCek9!kWC%m)W4UH82=d=%$WC/6Kuw13KZ=yQa[n2UsJP+:#z6g^x}ze=RIpK@-/sT!H]Jqakloo5keGVmC+a%HM>WX.3L&De>-RWbA+yB(q}dNW@uw.Kfa]E(C]:yfA$=R{[86aM&y!esde-X=Or]C$#tDhPJDCH*wfo>y3+z&f3EYsAT>dRhjhMKr@-&vk8CLz$Z3[<k}#4Iab3pkb${pO)saO{DMpjv9{ORE}(5mS?b0=E?1gYe:>YlLRJrTo^f*RPPWUd7x#y27D3&N-yDzrNHQqM@X5-vOE.wZFEVGn^]mBXqnre117PX^)0G=Xz^LV$FgeAEI}@/%%8zwXUW1}$R<v%Qs@Fj{Bbn7ehVaVI<v}V!t[s#$J:iUq-kQ6%!nRC{g[ckPQ#Q3pTqXfaWo1<RVh{D^lD6TUO7(HB:*Pir#X<13FV9npih#d<GdhQWHNfk=3ucX[{.rhKb(Irx1<(7TTLQb^&#ryP^V5VaFm#Eyx*)<K$6{)o$WbpbMgO6aqGbGgx.-1Nw+9ziVf@.D5/Q1$p-fR+16N{M%Sut/&k!injLGa)!DFH=-[A{E9iThwE?@R?(y#WiVC5uH^gkc#17</vHsd0@Pvz$S:D:)+ks!nW@Ww)S>{5[ZPS@+Oh>W0^Wud7K(@:8RNs@4&+l>ORnzw2oK}heUau&G{T6*cSsxDmI0*i)oIq1ew7$+/V?u<std=hKhr@pNgEENV<loGk#Mc8<ph1zvVE**9$+R$DO0T=tZDNp@s/c4)dTh#&dT}m-+[u=KZbip44liH-0:t]]HO38!#g:*8As8E-o]lSpd}V}bY[5{B6#8SR-[LX${CgI-j.ewx*d<Cxt&ZUyuvj4b)GkCw(NB?<EKYd3f9v9X-c-mAvFr[HKIy1d$EwbQ6ehf+Xf+uWCyJ.!K]+6u(P2}Q)ZNAoYY#!3G4m+7<Z5IC3iS*}t9G!s%%M6W0$6^=J[M5*e[)CXGj<6^hj^+PS5m5yA=5J%]I=vy?geUDjt+XuSgha9R&:$W.3ZR2-MXYPrQe2JWtkTW^.A75BUw*sv*u.JE?l9W.EHthr0WtIwBVP+5KD9(8sVLxYW0=Cl^INA[buF=KY&+F9LksS1jxOMy[][cYKrn^t9WuC(o+2%]XG!l[J0sWPbDN[.?bps[#)t=:i38np)D4gy={dh?Nz4<MQc1cD&H=z79Bu2FF(bmqFk^TV8<rWvK&}tzQpJfZcd{{e[o53VW@3u-]p#N2n0AIi+CcrMjDs-<inXMX)nzAwo[(2<@A)fc-foFcC>%tL+VPELBSfU{Q91/8u0^bJA@fHjwqi^N^<5}1+U%E&a>ahx(2XnTVE{/nPLZ=sHYM/i7+UeO4j?B3H0wqGey[cLTw1=slE+{qU2zO/ur)HMf:LVBV3DW{NK&u7V?AKQ<$&f!TldWabA>V!6#8uXA<6*<r2anaCw)T=+Oc=Dv55D&dvP1B=y]vusvPZZqj*0D7dBLom<pVHf@LSlD$YoD!)beW5sWOA^Tc%=lqY8w]H.bxpHxtVIhQ7m:oei6qs=YB?v6*HjQAlJmF5IAo^by@h1f]t+){^[@X.rNHsj6(4DPbT2Vm=?l:!69m:Rp8YX8RY]5cz{MG=Whf.E1gVV2-9EAlOW&l.?yo)%pLB!Zy[v9uu=.0O-+oZ?8p51uoOE!%nM*^p#vi!uUC-rNhRlol.p@m>yI[UQLL>9Ja*YbRzmXd7%>U4[>gMtnaIy1<VVY.Ld*h]^IY5:(MH<wBF]=i+h!4mF*{6=z7]e06Ln=BbEg@:@^L9%h:&6:jMMWFSq5[jF+s+]E5FpM5Ka?^#<0>F.yLo(fJfhFmj%L@=PuZN)6?0[{GBU?36xIoK7kmPD+lgDkBO!i4p8QN]%QxBPkiC)RLgO[1HGC/*!H>aFS0(pf4Jw<##THf#60.Ce{@jl]x]lX@>x-^wvstB#k9!Le&jEhIEGTz+tH7+p/[kvp3RtCeL}LMwvxgwjlGr$%KT)b:L7p3WjKN52ud7s(6p*uBP4Sr%-)eJST<d#UWrmFG2WwDY>lZKBt4yCnBZhL-X&:KR9xOyvq+[%D-!rrSr>9*.3/{SV*fff.z4s&sV*5=HFDC}&l3[x-yZ)w-0iLf47@!o)jwiG=?:G40HF&)PE0e!(KPBbS%j9S#OW]*tULRl(SK>i)XYVIOC08P=#nwi3McLLh%<t>E7X$RSPj!QRSFN3BFkb&qAv8F^Yh9$z0It7uI}+N3UBi3mj}nv:4&h^To9o.E:exi^gF7rEtL{yVDa5l3fv)7raukPaz=F5oIWx&5*#HXQ4k.9rhH]w-NLs]McK5eQuv12frChDq%rO^}N2@Q6(z)r>VI6NsKnBgE2ZTAG9lO.PonmPKT{#2hN/y/uH!hsG}I-PGzYNiR6NgR+h4py#6{fgSpRJ3)u%j@Z56N2lo]nSq.L@q<Zr83&nKtBT&FpFZ?J/oi(&#Fdhb$c{mw[xX>T.KE@1!P6j?u?4JAzkdCG)O<st@9BN(ar[?:2P]=ZXX[HSFRu(/G%@&ae@}>^JoHzcK}5@4OYHj1{aB&I}wh1S#570KHgFLZB2sQ1Dfm=KT8I$jt1Xl4i.aV)!U-21h+4}Pe1X:=l8nCs)%Pen&eMZ{(?:CSl(g9SJuJ^UvwLAmP^-9Du30$%sf6GdTNQgrdz<MNWCLX)^Un9xvAzz[$VV?21jQVYQn<lk]OFoe>:-G8Y(I!GH?#<fN5+Um44mA%(EeoX*rYJhog=G5d2-2zE%<Jfz^}cSB{Y/#0?zTxP!Ob3w<pbo2VLoAN@[}m+eB!9uCmLUavv)(W.CSKxLxVI7nuPI[(4L=Jxc&7tLZp[42Gyk+9jgtv1ETGzJ@(*Q!@8T/0HbjlvVMOsGBU%UE^VceI&XOLQ*5lv%w5&@3&A&nwSBNEbtLA/*aYOVt0x]<JH5ZQ/!Imyt?YE03MciQ/P(iTpa7MUT1{EsjYb&pNvw#=CLn1.=WIX]{{^biGC:eG!?it#gY5&^}tdfW{vyNX=s2bmhSVlJC?SdvwxDIZ!=z%DV*(Iy<Q@W?^NVP!.siW1D9UY9pm{weirGGL*QDy<.1t$.n-jBZm7#}VP#vF-zf^Nio(a<TDoIi]0mpEVaAUr8]^Va{ad==/MvoDUAZ](/4i)1lg=KPEF4o9Mz9O*R>%Oz/Q&st@u}LhsM-iNzm6Eri.DpOibOnj&a(TY$$8f^T7>5c9oHzoDm-R*ZWBW}d^ak:FafF1Gt>S.5B:--SWl}6tv3EO({8^Cb0>+iXCYb!/8>4/GAK%WN$::0#GVihBnqL@&<4(IaCn<$qlPUc-zpfkj/9>a=DUO8?(@PDPoV)0jr!7W9qff3ZHk}I*Y]XLEo8@D4/IYWk72Gx<^$)uTuz7lUi}6i[@YiAzeh$fQC=11v@p7bIj>YyS&Wedm}LwNj!}t>vz3>[:!=J--HzGG?^N*pI0k}nLd+jRK9V0<Ro{Jia!$Cs6e!vb2TP*jXo-JtlJI$L&A7:F&GH(LcX:jH8=v[Zg$ZeUdCLE7rLu@bE/?urysZf9o-Iwa4t$2qY)aLUlx7UUI0i*D)7M/$9v+h2-mP>fPm[Nc$II}m1&Id)B)EU:5X&]8eV?>vt%:p5sX[4ez}#ht&(cd0HB8JHnvst^4zj663hhJDz!?#T9Ykew1J>Mqbv=E0FgMQPp^uHn+jg82l<M^[//fn@$+U5X)T%P3+y*ud&x0*)].z?i/K+g+/hxsM?[^7Yl=I!6(*Chu9=4F5+TQHw!G!2>Pb^(:DEc/*rF<@1&mkcO]p+PK[YkJg^icd/-FgTN(bsuT4R>A>PFR<cDrdl2jdTi<{ZNFp5t2jsQ)7$k{(9GE83JCG]7+8n>e6yKDd3<7-Pjis:W8qkZ.+j8yRKh&PLzaS.H5*4Ve!%-kT!)9L-Y6$>u3N!GMp:m4pBe>[{D.X4@nN$}2TSH%GO}%BIB[id%wFn#:8:0^zNto8^rPvFHu+I](W%LWMi6v:oULG-+l)/0G3?ftm6PC>=OKB&shP).Iem-.O@9cYV<@d:aF+l*(ze@O(5jmZy$w!%IpSwc5?Ef2W+J&V8Z%mr}n<$R/5[[{]^sGR!CCv2P}P*fMW>jW6pE7$}j].0WM2kH7t+GJSfXMs$+}d&]+cwj#XY@]V}ut)fJ#L)pD+z*TtrLQt%1n0F5%=O4c:&=FYJ]hYS9R+zD3Q!47cOJvF^)0*}xg1kNm02tBbl(z584vH=rH)J&J%c@Wg+YnnA=Ex7wZ9}T:SmUVOs{Ut1?18*%De%s@/PEf0T#eAE.+IQW!Q]3du*aHw2GEiD3ZgK>uhVc51YL@xcL(:g)0]Bl1E/)PD=Sivr4S}vGInI+f:ACG$CWtzZj:ip?9dkUgY1bMO0jvHn>0V.Sai:wnjt(W&8y05$U!iqE7s06z:n1?=8}$mM)mNY=q)Fo0ri2hT!VQ&lYjz]+6We}d{(MKIeTjhJ2dicI%1d4+$R>!2JJA.d:fPRJ3HSGVs:Nd3E1sM=JKCmeQzc[Jk%^7-6D4p7}r[tCwuHvc1A:9kIP!wgg.[GpKTS7.SKdc>wDm)eU^]hx5xc>mgc^f^MCRnVbCvKavy=Z[ymti?b0$VDKmM6>m17B&RV*{{3(tiU^$STS7?v<m@vEX%Xlay5T^lX0e-(.4/<st]^(*&<snG=[KHVHL8fUS0N()A&B*M^&t=7>S{oe)k@:O:]XZ0HIPi$zvod0!hGJM=?e{!V?zZb!5/x3{BXcTK(Y71$IMGk*m&HAkBRb>KS&g:E:yA6?UI&6lN<)C+zXQNph:i?qzF{zuEByw-BHGKm/GylYYvn^X?6%#&k>W2O{GYB(c6G}wsnU0X0W(Qe6SX=ggmMn)E3lvJev<[CXFRmh$8kL4c{+^HH]uh.xPev2f&iM.1QL8[]Xbj!61<MXCIed}?0SvoTr.v-{/msTxCg=Tk<79@:b/vh7oF}0tgWG+&2/pljjDDA3xD4aJz2Mw6k]p?foZ#@$Ugbe1QcR}-6MZD%(!T[3O9]=$jZP<dnp^9G1VieHU!iSv3TG=e2S-S419>1LN*d1:(H$L#+!%ZJVBr8h^hrg9Y+oI26qz#NFr^F6A]xp>Yxw>[6><pVk<.bSr6F<]ESuwTIC&Qp$JY-pD47O?YV!ks2g5[#nHuPaA@)z%8VjrT]]M9AfH9X9/h3bf4bF+LPa4c=!hGajMP>mX5vxuhF}EF++>#FCg9{rY]j7+k#2A1-b%mjjmX&{}qdF!6i[svq33iZd/6*6u3(f?l!K)sU=46DCkk<}!L9N7nL*uo5U7V%eJ9Em38*{iCJ3qRhcp=.@X#^MLoS-1O5hHa/a]ZOTGw!O17R1tjQ%RdJ$gTIA)1:))LptinHKZ=2%d93-gfD}Y$.vHrs1XF8K!?v{e5>OKces{v]XpPx/6xR=pQ]4UvlKm?T*H}ZZwY91h=(6]u{I^Hsehu(L3r]gE8q4^*)4R!e8tkLU(7U[ZWbT/@QWM[%ndvc*o5v=<eTj?fsl&SgKs2]Ay@qSA3hTtZh9@eM3q7L4+^reg96sAZ!Mx)B/Sn5{7Q74/u*Uu-DTbK()3m:p1zjlkcD3(*[MDElmC*<xi}kS#jAHU2OZZkp1%g[NUhNKNO8jp!tj[p=}Y:u2!wn{>pJgqd-&l*QzW1}>9^T6U@nQN=jjL8Tr>h*dNDziN1}a{G/zR.(BT[%0(mpDjD=yGl/QDScG#cxo+WE1&B}?ux-2sCi&:n]2%hO?E+^5!gxIMfa7%=c]U6Xl+fnIVARjsvh?a%E5kRDNjg6+Lk5^C7M}Sd(]v2]%&XF)TXEOx4EX}>M:}VWz/uk%<}&3xZ-)@uf5Lt*6PG11{Jc?1.t}jO@q.Nf/hfzhS?EwUT33H]<>cFYx4EZ]67jbUZkj$Ikm)c=/ymusO.cHH&Dv2$>X)OGMt&^8Y%G>VZ)y=&^.#!w$FhZbd9%E[YW)^u6or]fj6z$RsI>.?Rn?sjatxq/}!A6hNwA&@tUSIEh2tPPT19&o?NedA8O8.:e.9lBY&/Gwtgfv%p%sWXzt(QN&7YGzmU$Ac&=p6F&bQVQ+e1UHNz2l1n[(5TIlyA?H]%b)SWIax=fasWd?6Tc:-4[v=aE0$6}Ui&l4T%0x1*eF1&[feu/N98/6(51QOQ6:HHNIn)#Rxk*d6OtGDR@tVdiT=wyI-7U}e*mxnIi.D6fO.AihkZ:-p{YA-FHBwE1ce@%-im:r*3c7bONbSD*@3ak.?Ed&*3zg2g3pV*$}x5Mbq8=MCzXXr=%9]@1%o<63YR7GtRO$>rsu<=.=-2/?sLpmP:Ql2/lxy+rRu>.tN(g+4$dQ#ZD5gsB#2u7M7xl+wUq93Sx.L)W{N[DJ%%AM8H#wYXw+}7R19xu(a6@J)m^}(SByxwE][PPfZFQR@elrqB?i1D3i=]#rFs890py<^$IU8+<<K}&=Q1$3IZ[!aS]#[*Hk{{.L.Gp+upv>+twBJB*>.1]y0KuLQD%*SOpniyFld#Ffbo9CtMPnoy-:z4.-e0=wj=J8:dXeED4oZ9*ZJ$]S8i(%L09e&2=C=l)84T+a2dU!]qBPFX1cgI93lb<9m&r*bWc(jDHuK?Bwl]UFUWr%j)6keIG<Xh<XAM<6Q]SH@Id5ZskA*^H:G<RThs}gD5v+=(@2fFnV98a[-4T*DDz&RmV{$TUc.>ZP$[Vn2sr:LPm3{<X<u))nun^=B6H%/B#=>N11I?fzZa/u^VIxt8e*5j}b?PkEnUOERPA)UWZK:T*)u%=5wRc?{5l*$d1*WC1.l]tEZ/[cwLd3POc}wzs01ILUD1PIHubwB^F*W8DT:ne:X7LpY^}Y)PGn{qK+lp3{sj#Ma1CdYS}/xAKlx1YZ}94o}#{s:]Rm^!L5T&i?XB=xvt/27dCPQ5$MGYw#lHw.>EJ^1?TLJEzs{jQ*qVQRjj/#Ax*vWrQM5w?s}pCu9dvz@&8#@oXPBT&(inps]]gU)G-@-D8ANTgP9n=$UQqV<M[IB@=R-N/e%i#GUEaC14]eM5Oj0uAd=*n!0Gb@ESBG]W9j:ey<7oznwlzy-da:Dp]*CPaLz:*t8a5aciV^Oy$+K-lqN41[nh2&7Z-G9kIXSGjYJ5u}Nq}[m.x%XoccoW%6Hj&Kgu+!CPGF[<[2=5)^jsC}>=<MN.xk9d?va74h>2ttM=CXe=$kywl^+7I<:e09sQ9FVL%Ab47*6XI6UxNKpUA3H>guLvuw@hkzwgBsV{1+):g+uI#U@}Y(}%[+<n1Wbx@@q0i?C3kPxVmFkL5NTlnN<u&546RhA=Ru0})X/i&.*OR=/dPOr:jO$.$HBRZm^(ekwQqAF-p:MH#S[gJ<lOr#0!hoWpfL5Is+a!)-}?WT$kJDL>4<+B.f@VMMr7W23hMx7>lFl:WkiU:JxB=%+/^.KEB)p1]m5GRbmqC$*&dKP%YqF{T4Cq4<!WNL{+W&sQ91t^snNGzqPkz{g{f)WpS7#%i5LY=)KqyHJfL8!Z4)hZPJhM-0IrHI1!=g)f({.VaY5T$5ur!%pwT6rIGe)wZgs(HMT#*pQ3[ZalZL{@hMRm08}edX]IPaqkb5+kQanCeo99eIXxYQ]{tn}nBhj7Ze%K(=S[<]RynDA6C+nNe[=sZB^R:$hXA(1Re&[9dT8*RFWDQL7(rIDur%[9Q7pRkU6So&!h0rbWNrI0lI+E3V.@CJJ2y>ZpiRYk8L1ZCC+N^ha3{D%9cOr%OX)DJ5yrz&>kGkMc)^8D5A9@>g<As$!3)cheL<UI2YL.0>b>.:.NIE^=D&v(Im-VT*go(7{s^MDJkrNfsc-aEDcd0$UQewx9Nk!*.j)6?D%L>W:[?sb#&YqOdmcH$5*PX1vtWlF+Sf!crhp%9hPKMOZEh+pHnuw-V6C/2$NTGViV[{YsBgifD.!Wgn5]i!l#ZkOX<UzR2%uA.phVlKVA&+(w/2LqM-ZCD^wi]nein}CU!T#{k%.X9D^/X)Cr&cnrhN$V<90hCL@dE#L@$>gK@i:tmDs[*!+vkS0TrjcACpAV^EXM2Y(0.:zLV^k>#k.V4uw(dPughSl15Frd]scw2#YX&C.Crx+S{5)Fn8CP83CWe9v$6+h<Qzfgt2TUK3K=M%zE7pr!*1+p}Z*+i+fBKYrugzhC/1WXfOBbk3PBEuolc?w9-o:q!*Vf$lQYc)Md?CE26whZ:Aina0T^:fQzT<c2RF-sviCdu6q9*5#2!]D5/?Z-YA<2@QGZ/xyScA=Q=0Gw0S?i^%mq?5+(bsmnT4WjW#M@[Sd$4gU666i^GHwmX)tkAcq]N-lb&gWU*bqict8OtGys2P=MB<qU0>u@:qp^BKn=:=heoJfD25mg[Z@eNrem-7dc%dQuigDUyMZhIyO{bBigL?<hDn[<#5fP-jH7{}PI(On+HOKTZDAxsOkUTc+HNNUKn!H!q=*X>ZoCk.F$ygh<QPW}>i3m$F[GXnWqmN2Q}=>)MLe%B*VW>em3feX}LC7%$#!?N2PSwOcIX1}[Ax$OxN>@Xsk05pz#1.L>1{BdC*tI}WG:<[$(:#:+52gr5tU0HD4H1O0Ql=^mWU7<Cbp5.=QFb!qgsuf]qA]jqWNG.W>0c^h<Xoxou.SjS=$arfKvS:1fo7A{O(@gMKWD<Ee5:eJqJ39wZu2=Vo7ba*7}!c!b-[u%M1XO8uzeNDbT1AFg-/H($awT1lO.R.!j^I&b[+ax6FZMx/q{q}qGB8}ukt9{(3l53ZW.eQ{mTGY-^$caNaYnNfnCX#VkgOJtg&?lxIA5.mtlkVl:*OW@9=AyFnqCx)DVd$lwz5lC%&^XV[5cAwwAr-:hfh)%U[{L0EG[KG1YmQ?gwF.@5X.gm8cmlPZ?Ne]lrnH{J3fdzVK<uok-i#1]CegVIxk4Wrf5Tjtrx8e.q9&.)?.r]@^T*z!?ObYpB=RJsV=?hP]SS>LM4Rq$a3Wj=*n+9@o.lJ-I-jcsrg?bRTw]3fkFQU<ZHowPbYI:PFFB%((iU}FwENOlWD{]+U*@5JWB#xCk$i{)yvCd%RUmGK3O#+8rup7Qm@=62UH?mT=)p!o9kpA}CA250z6-YkhEP]gM^gTZ9umd<w9in3o:c3r}6mQo8<OztOeS[)yHq&9.k<{jeQn8CVb+)<uYK<g]E{8HX!^EE8*OW/.VNty*9*wPvz}WjTQ3/[L5a>^ZUi)dWpq@1<7&leO0Ch}rX.sAxw<z4fNIG3}F<aO=QQeRMlV{BZtZWvL*0wQ=Dx[$4ktflXF7=2g-^HL<qY3lJUcF:@t}ug7=Z<-<]CZ6d5PSmIs2z:fN64p^qTi:*T?8LnBfGVG0FsERGkE#<KgJYr#lN8UT8[}&^s+=KM@E.QI^XP)ZpescPa}1i7X=%0K?MEnB*8LaiV>Ip!qo$yV}p{t?KaOQQ$iFK&djo@}>[]r*OdA8)lOK8*quHrF/}xNRmF(S%y:5LJtO1%<B-YV4[m7J+*(S*XSG}{?J?mHRp=bYa]EsG+x4z%hlsN#pRPe#6}&@sCs-NCvfCm2Sv]3<7#eN9:QK7d^HyB1-@Zn5mzruM%ZIGIgXwb36KN)>LESs>52KNxLp+s7wJ^*j[36AIGC^s#3:L(0{hDlixJBG]OVzfp<A9D8&bk/]iDoW+)VcJGYkjo6zzH+R+**ZlHso<rG]nR5EugB{NA.CDi-mcAzkPE7ptoBN=f9wP4-].R6<SdUHpY8np:XG0I^!vhKLwhxVRCQk8]x$VJ5PyoCe?h{K[n8SsNhAkN2jeYM0*YKQ$Wu$6yrz/jzS-#zfQM5UDD$FbsxOa8>]Fd.-JohTprRRBOT(WRX]9Zj7s78a&IX.*A@E[7$BBvY[XG.S[VzaG=F.DsxW5$uavdNig6?j)=dj792F:cbvh:#^Ds$$q5pe2MoUZ4pR/VY0o+)=lmD$VTxVFCmgSCE:)cuH5>&}MX*UIfpl(30FW}%oUhZ(9=J#!%}N[tqf:x{6^o>:=0H%R}+kPwshx.sO-x%[nBZzl&B]UxtlYxbB2EaIA?VE&F9[w2@i@WOdtwJXK[*)$l:aMKj:<e=/YlD3Q{k^t[<Jy4pH=&2=m]Sr4>+>c3@Yy$@2)i{#ka<hZ2J&BvQg:F[wi}!EhFBNR0Qf<n@2y-ZuGnZYM*BpEbw6*xE0oFxbFGG+^z}fWw!]i-m(>lNbc4Zotu$-w.K9qI2<j[eZCzD?F5P$.@P$MRH6EqKG!+M+Ya0ZE#WfLBJ^H!#cWPf!t^}}]CM{Ft!IQO>UF:@#bW1)XtSF?^-BwUKI2-S3Z%.JdgPcuuOX]}o#z^)5pl.znF9.ix[HMNKMa82gdLc=mJNE?:u{7ZQ:[y>rzfZi4jU4aU41B&c46wZkq>(H9h94t:!C4onaM1UtLN^iXrzP^gtwPe8ilu2%85vIyh#vK-tstvM*-V3FPtlHq&53v9umZ/M>$P}91MVM9@dmX@&.voBrf[**jIE^s.Pk:-[9!yUX4W1JKiW2pfAJIg4<Chkw/ow%McBFG3fS6<1qYQ)Z1TM>V}AP-EPbdU3sx(bUEud@L92C9YIcbG#GS%3NH+!n!4O?&VblQPUv}yIw{EIpO-}jsVjdY/t?q!fgo[dMKaBH#*hJGNu6Ofl?q<siP>o6h8@lCz<Eds<!jk[/PZS#Jwc=-JeJ[G&ZJ>kUr?^XaMaKN{(y^DTMIaL)B5/1j2f4um%N}P+XqS@em3HXp<Inx>lKzF^f@VJ=m$M3)0Td(e>fL$]7p8]x&&LTJ(SMe}41A7H7:Fl1-a#TO[Krh!zZnH].K!yof=-gxnGlr2Qps!>hohwTtkg1NS#]YK}4P2obVtE9.t[m)Lo]RV$pE{am>f(oG^]3.CAPMiWqBI&pj0cvr@dZIu1T<$5)7mzjCmysA=izL$yr:IfM?=f!u[#0NPZ82ljXqY&@?1y<[<2Y(QL<nTTwn-DO94MDPI[.xkO-@YG<!<MEdxdUV+Lx#+dTnalf*GQF45!5x]/a8S{[4XJ$Mm>p}RCF-nd)cA}k<nz-SfD$DzGY^[r{SA=zJAka(/e3uCZ<Nr)DC5z9xdV0aHhnav}{^nL#I^sZX+3Ta<lAqzxh(^U]#F5PcO<nd(}Ov.A!1QhfV{i#9ckQ2pJV=hAOR@cY2J+5tH:%P*VKpfJe<]HZexJ8xb3/<L+o%6!fOTOsHRoq<ayX2ZJJ{RoJ:nC/3xm@^:lt*qXTnEgHsj+{shpAr&}N{HN*?M4tE-f?tDDkK34CEe.<^(o<dYP?uJ9c9eXwCti4ZEZwdXmh%5G*$nOGmW%2p:k<nfvYLc:tWGbwM#>Rx)}InaP.mPI$degwQ^=bMpDQII<v3bQ++umuawM4{yV%qnXl5j35nMs7z}}=ax[p<CXUN]^Sp9js+cw}>T$>OkT^B8!F63>r2)dBnTi!.!NcOB!fF*6Gy]>:PY6Ol!?Rzt?}Kp@f-Gt{rXRkL-ckCvKcXqHQ[cIDig7@+h5c47kg}RVJhASZor85FI99PL6EN[c(1@SU^9@l)VUf&Q.}E}TB^BX<)$IIG)Q=tg%z$lEb<Cmo(uWVo@)Xt7GRYGFi7DRA46P7q)5?X2o*tJ^px6(4#/HwDkD)r5<hv$K}Z-uvocIlkNRYU$cP&v0n3xtb0iEQ.aZ?2{]-ytcj31=E-GogWk2XgpB>qN6m$iI%zkeZwtojTg=(>#hlJt23!Od{]QOwm^YQUg?C?ML4tVp+JWP/I-aS0K$eUX<:j@h{<I0$@1odWWQXS=:8h5G@RI+bbT-m/ekxsz5BQS[c>aU:s(m6VMte>?*pa4dLfIfpSx&tWh8HTp?O^*r%$CKAJBsqvlpR^}2C{P-Tr}eBwqiik30(ePa#=Gcn*SgleAXQxq%vt.(&kDNK6ZF7uh:fZ:Gj.7xJJDJ)4ln4XD+C?q?OOm-)j67N-OPG5i^$d74rMAO>TWjSE>E@x?ytXIkWSp*t3oX]Tq>DIuX@2!p552#*cydr^VvG[n.7etnm:@&9Ax26m@OIzx:$$&Hp6hhx*aer)J+$=/rO::&Hz(HmZ{^Y2U&U)aKQ>%jea7X3rTS(^68BUfbr7l?n4C<9lK+=x?4rEtv5a<+P-s1Cb$qLZLUPKr}^f%Y4:/AJ=?Csp#8A][ge{WKTkyCQwr-zHhwF@.[k9)STal)?Vf<HFxy4?VlDPAZKx@FgQ8V&L+Fc@px47B><?r$Ib-m>Urj90I<IKp/Li3dUt:i#s[[T7uTq<BVGON7E<R<5I.[^LC?S!i0J{<QWbJceSHz&l/1>xn>EKk]mvw@b-9{1qq.Tf6y$asvMloDikLA54qpH2)ew>^wg4=hQ$*pg2z7zM:M%uNE27p#0qJ{mDCUY$2&H&ogk!5Rdo/*<344A!I}:OijT4qITT+.rFWZPB0GS{fazA>f>wK7JMbOi+H2jiSF3cm/q}+bRxa)ye2<*]$lHsUSuNFAVisa>>D{$Z![GdAphfSR0)QXr#Ws2K}Zd8.:>pivGpI@mYUulDQ[iTss<YvsJX7nNqJ!k7?]txjF9G?8&.i6UxSnl?Z]Z>R^bpfPx^3!0-&aJrcWeN(wwt4EVNYN&Ac<VcASWu>Z:v/OwRHO#.>h04C[@y9!N?#}E@K85MM1nQO4@!.}*io:G(S2R1UGF0oxHmBrk}jyhQWN&(NKHo7v$!!@T<1@SP=LO-VF&ycII0vnY</Z]zmIJy#oBD&pXDg5Q{af3F.I8Y2<0m-g.KXhk>cqdh8!?D<ROZ&t-L.vUF$CBTG1&#-DReqEVGht6c(G[J77E[!1>$oK^d$NE7)i%u.8v<{i!3:Z(+[EJxYPgg$:-d&eI(w2r$tOK5)O]TI{ODs8zcT*Xc=I{]2WqB$Z9PY}S[{QS{dGDdU7gD3DH1]h$q#OOrPM<dDrx?kQ.fXQ.J{EHAVivUNrI%Ijtdq<7nXbFW2#(rf&^WRu>+C(G^x5*EH*UKR(-+CB:Pt!4}H0ue>b]G{CD4y=0x:39aUp(oD$bFGi{.i[Q}v+pXIpU3&70o(c/O856s.ZAJ0<JPk)s}y}1[=m:V9YhS^>1ZkY&6GlJ#RYpa9ZpdqTIkIH8%!Z[T]0:}i^z3fX0em[>xq(z@B{::T39(?VwrcFSzy>IG-c{N2XQeDlag)yFi$Ja6PX&}{b4[5@<.Qh2&XG+)Yq]xYjG@fW6Ho3BNqe&$#givt]i#aSrg9dQE[#of37OuXZ(${51y}^>j*V#%KYXF)*$CvEsC2j7t2aiC8yZkl!680Immb*%G0$!0*@n#8$Muyr<MBt}4M@m<$J.^SlDPEg4P6RSc3DcnREu(hSvc?)9R63gLWRZcUe!Hd^sa(NYat3D]X0&}b8GzrIDi/gt^U&c8PA>{LeW]zTrWS46y=NRr@OkfeC^CKsfSN0y!UlCnW$:cBT2orZ.?Ga+&h&*z9v>KZ){ZXOfS+!#di=]&x=-Qg#9JN7TiuCxoajh=J/d1>uiy6RG&I%D/31-=1Q7a3J0VPGWJZ&zGC4QGh9[?UEymNe$!-@??UQ]?r8h4UpFjY@3@=FBfLa%sMWG.9rW6fyc]l0v=d<u]pJ)REaYdXn!-374IvR*Mvz>H}1)m5e}3BvpyA3V*$$cTEYMIB-m-.*ti^G#1+o<.ZUW4@%54*q]<+O+UYc5s8cZ4Wiow3^4]?LadJ6x&06}QlG/wxsc(mU145hLnHV8DM[[DMKC(Z:B.8Ut}g(XE8/@:9(Zi0ndWlI3^+z$ngzuHe}2V-UB9Aza5c}/kG!*s%CF&-leTvhRS)Sl29xiqAj2F>kSe#3ZsM6y=Vt4?QdK3XusA<b%Mm(&Dicsw2]{pL:7]Is8*B+JIC8]/A9%cr]U!w]M^Dd}AfZ#Qc<5(01..3x2a]7a3<xJ.K9bpaHX^ANWagmth*E^$SP?qusRfA[+2bIkthSyI(:kKw/0IPYhzov.T07=*n@S1>PE^<5>$<b./<d9C7v+n@h1*l[ghK0&ESQ<OrC7yQvh}+Sb#.o1Z@s}NyOTWMH<2u3*d04}0&uT76JT*rNu=n)^VLtUf}K]B4)gJ.q-$18@-O0lQOp7UGA^E439-zr^[+e1+m0a5w$k>YbJ(vg7G3({^E8atSu$HQsV?8V)lx8:grN9hobzNB:Dw0qfn{1a-X63P(!{(:s{(iM)s7{G&{NOey{!a]pdP$)yIU:}Pj$]3cQL[N@uWY74g}9mDD9}m2+{ks8*IzAEz/40r^}b{5En)J$CP-?d{%+C:[MH.57Wf3}AuWx]iN#a.xC}qQeOCd1jJnS88(q3f4g1{=Pw9H7I?]Q8JNR)J>W!81if6uBlQ-2Xao06=2#G%)lC5.7)O^z[)jB.h2/7./8s@66kdtsivwnpUlA?wiDweag&U-dIliqW<G@^lnf-bE+$Zs45@>Of}h%OsXabDKc*AqSZNieUjWOMtMTH!)iwYa>va^PR}(MWgJn?Pre+M?W5A8!-K{s8<-<u![yui@-6(+}gHgV@mXx?zzAN0YyK]m[T?Gg/O2qyJ$I&^nxk+w6Mg^^ZDK2N6a2$&JtV?Y=beNF#ZGT]3tT&:CoUYtw0BYc.q0ILsl}d6)MC^Q<<3L2j:/>7])yeVDDCgES?^FjKc-hQj1ZwUkMps*p6!9-KtdH.:67AR2Z]vdrtj&)7bX[X=k?7I&.%usSZejSl1Vck$[k$AT}/Dc{<bU&Kj!4MMtCrL$<j:1V5o%vU)8@k8KKuP1HC412[VL?:6=+EO85Ts.Oe$gpzE%C!@<h5D6Txc.0PN?*CZ@dA+B8:K[yC1/d(G!v/-4(h2K1@Jo*s%uJpPgptDs681LkgP(YX]f1PA6PVAGgsqu:Y(Glj&C*C[$blLpCAFwVAas76(8VW6dO^@DM9Y>caw<T#jk.Gi+XdeXzBAqUy#TCYGSoAQs:V2I:e$1C/KDwpfT[ztR+a66h8iAx<I^{n?Qe+WaGy@^L*d7kYaDBaYj9I{h$COExpD-bqfE&x/ma=Cu:odLka1wd:L>81kHX^p!piEm<1.<Ii6WCp0%/2IEz^<7UzV+E&V{4m(fe%X0>$.Fv>@Ue[v06zaTG)AUBD98L@xkcM3$]ZJ5vRDYJni8*vk^g1D}[H-f^2)*?twHKm49RSpQMB}&7a{oa&4F$YdU4eL+Tb7kx3YQca#-0ry7^T&H@G#JNX8@aw*4Z4P?x?TAS11c1g:rEQzaZv$yG{G4l(yM-4jK(zSA)ge&mb?#o?7kD!Iyf]p[vUQ7.f=on0JH/u@MSKqAjIt7[zEIe[As)MW!8fBv25)x6axXzc*eWb5h168tbkQ/36lAY=*fAr$1*DqvYx=xQ.W>1}Yx=wU]c1]{rNYAp*mVjz6eCqn2[H9{yme<VtYVU[3UUu>M-9ZTyA^x0U8](ZZ-B1?pL#sh)ZdgahCfsJ.?b.9SIRRtNkF+CBw)b60wEQhd*(i!*/67!Fwjlk5Kl>r7^SCJwp@F+mJBud7jP}$&z<O?.lj[vu*3UfyynAZUl1t6}jaic36j/L7QF#xVe2^9f.$9PA%^66l3biw.7}l%%cG*CZcp6i7.##5?x^U(2[GvaIA$GfXl.):XPG=@r9EWzSd}>wQ1j#9<.+Yx{97omogmKEDo}Y$8aeUQ!Dv}ztZ#x5D<*:WBAX5>GTFSt9Go+$/2{U{!R}[FXes$Mm=k=Na(K)DffY$Fm.$p#O35VC2VONdc1oArA/.z-me=e{h?K^v$Y1]Xun:+1vt@R@ZpcVN!unrcO6.XA!+/JW$0?+noobWMc]d-]#[Kk=+nbsTh5)I=][BQt/wTu0RkZ#ZYKP.b[*YB%/u#BhqW]R%2DP/ieM7MKtSv>uW-Kt@0M$8F?md>6C+>Vrv:tY0dIci+2^#AM[#t{7wnKSb![#nBe0G+zK=9qHiWGhW8/uDs?zzufgRn!&^!^ysCvyfn/m]zJpwp32oPjuR9=3D@qV?Z88TJ3U+}R)q&/5>M4&2-%(-}.#kAbC(3h3#VmOqe[LF6JJO9%DSn!7Wp]@$8M(L(8}2m^xC+^C)MyA6csq$(kk4YnU4ff1=B)ViXaxT7s+SDB7f[^fu&m12OzLq.)k/qLZ^Y0&/lJkw?jpZKAk!<aW&ie]/NDt}T$S.rHlQWXR6MO<M!CHKZMOj^2UhBFfHt5^/sJr[v8ErM5Sz}bblH9!ii*&r-G^>2ys2JmU8B6OS2FHXk&FtDl.5m:.&i^HKFb]Ug?)?#}1a@)O?X*I!qGZWG#TBaJ$FGIgi>F}*^B)>(cxG-:xp$0}jpJ.x$Pz-1^bGQel5xw?NRc*Eh#LVQ0XNv.YJfky&m:+=Kkj$Mj6B6h?z?yYe=U>>]NY-E>>ZM<3-<nGHm)4/!q1UQ5EV[*MgP!$Tfg5}Us4ZOlX(Y-2O>iqLHF^+-6.4FX?UG52LaVpO$(Yy2fkf6X[kL3}$wPZKYGAB[TYfHDYX1O6]+ifF]F2T7Q*n39(0Vhp)krxc6Dp!6dc7:-/R/*I#J>pHx?<@!J6-uU[<9/:oVoP6J)uS+=H%+V=$U04fTL?[lFU>+kvWo]7ZnF9kZ2g.zG*DI:l2mwAX7%w15Y{TR:Ywkeh1k8T:wSUw55*./3A1:XrmU8v1/Kv{N]p@LDmeOw(}L7Ux/%5ME8Gr@@9TTJQUvWds1lN:y5UIdh5{X@#[6r+%rs9Y+YxB<H!eft8L6]Jh+&p06h<{Y{]vn#jKd!2:=hF@S@9vFz&}(@ghLQWHp$MBJUcG-Rjp(ku]MJFx!cNq{&jnn<a/%yL@JiP1Hm[G?@41yn3o>J%+K4cumqVsp5Cp1JxWeGzY+rQyAxp2Sm+YR2ULxia%@.5R*5YSqLWJn-2(Wo2RZ*@xJhw9Fe%84I-uX%a0D@Pz3kjFH}X{Qu@>mb+o=2S8YNeW&7]2LYQamX#ha0SxE719A-9D9E*=adYpq4QTGVPnUWK>gb7{==Is]ure[&UT.t2z[mdF9X%l)k[[jG#>pgAIq]pd^Rqy#p{sJkq]*3jG44w-YfISAtzl*/WN$>:Xt}Y:4R%%x=u:AhsJ#BenAO#&i4kTEK1nRl!QTHiiE#QqAHgDcDxvv)x?%{[MKm#ZeN@a]Qd?b/{6]ROj&PT%J2@Cc.Y@?W*:87PM1DIPR05.sAYJq1q7UlDv[g-$J@]saxAMmZ6!ErgmXjrHKAG8)}SQ#LY8rzMvHEGb[=d+LwRKy*zU+Vifg&PvCwP%8):i6&ESNbCs&/9Uqr-I^zsDc/L8oX]tmUS#$=vvQpAJ*5fimHqMmJ<4M^E=}:>STK.X8pGR{-v#PJ7BbuBfN8RPfN2$iP:j6dDtae{#[F[R)I%x^^Lg3+d/&:ZYcGT6z5#hy+/vC-tOlvo5JjM7h8WZ#zZ}2qx1]:i3K8.N5#HYNVv$5>LK8rzxb#Q5ms?DJDfYMy@}aVw{>7J.:LdBIM+jn+$Fn<+i<.+??N^-E14eI/bN6zdUp4jDHhIWOTh4C-UQ^Bji/%>&UM}kH0XQpWe/q>j<L7*s:y$<6:z5cOHnGQ*a:Et0@[48GTp#EQ.#r)8DV4F9C2!9@s-J}SC++q0fXuTR+frXZ<0BI@V8lQZS+Jv3UaFGq/#]09rmPHq=c88&=uAYv-$<z}-PSQDIUb9TfgfTmS{g3TrpN:hg{/x]#YaXH5I7TuYO]1FV-eJpauj&Eu*&:Yo@D&Nsa1kcH-RVUs]FlFn3EKdoZjlL&QzA{ZrmOcifG)zx.fB4vIVhcFbJ2=3)st+d7rHIdTPg29%IYO&fbsp*9KS/VTcb#EesWOYW6qb}kf@jm?F1t>29Mk/YNLz/k%M7wqolV4$gfKZT.Zs*=(qSu{L+9]EkHVk9PGzxiz<fUnBD0yuO}G*Y%a[!4+<XltfRTcp{<Qg*XcQX)#7sI)c?el+IAYJF>HtI}hu{0vJ*rIG!z4l4PRWFMV=h$.pzoHFKwg}gNOt{y<:-?qZ.{o0!xrk[6ga$qbXkX<y(YfX!N[EQxAMO%mMWIe^5dp/(2*1PMW/*.#:>JhR9UHeOwb59)UTtxBCW:j4Q=P8jp.l8)#[ShV%K9LI:vS!mtmoQss9)@oJboq?$dzq9m&QL6U#1i3t85VW&!C1ZO%r6v$AAStq%/0(3Ve62&laP9a6z[cBK5R$J.l[k(oiwF&ZrT<=^0BC8c1>(rvf*81#=+zG=-SL.rEOkN/qBg!w0rgC@o&+^Dk4+q!n&E9++PJCQ-73MNP:{0W&}GRaI>zx=yv!mi?*P%=k/aERAFA-46iLRE3nRD1q8/Y0Xs#b>sR<PWVNjEI:{0t{3xC[hV!1GflZwGQVsA[ClCT(wR{n5.Lt(0G8lN*^%!-&Z4XXDU%Ndd>B/%rB&L7*dJ=taDsbu]c{I]D.g>+Fxc9YAU%8jWNIuD?E1H}Zzzl1^KtPX&vE@[C9L3v0[U$x-RM?9=[X!xH/NG*euc(hKh55Y}?/4jJfc+/UeWV9p7xP)vp].{EumdiBqpR(ozGR}QltLJzV6v@!QUMPJ}F]tpjzE2V+]q9e6f-5A%suhG>svXgtSuIn)Q2O*Zy/DWS[3EQn46iO4svIS-{4h7?BKB{I+I1.q@t(WcJn&XN-2B{r$iftWvD0.av/0A#BW-0:{0asC>oD]d.qK.&M$kmQBU:#apGhU85EC?R{scGC?DIU^5[jTnLBa.x9ugd#k7(Czdy+!a@=]fNB1hkfEObVg2AQ{Hx:EiIt<u*$FZABh}bNn4j0UkiL1(Vkp!<}e*[-H+9?bxlDkDA/+D<]8%67:7YyclUf*@rOMmX0p^Bq+ApLPYVy}JV=R*g3kTumqM>)D.90:L^WKtm)X7wCwC47lkG<)wl%mOvK{^@-=!Z]1b{1!NLh>^>F+gHT^PCM&w!<w#sp.=pe<^wZYY$is96$@IdyL{6c9gm1lNf6]-or$g&1DBN:X)C}+vB$F^hcMiVv%tk*D6PEe>jVRM6tS&&[(I%[MDia%m4<FzsODE!A/GTF]mg=?{1572XNNYM@iF*K{+oLbHe-z9r#QHesm{{VOC1p4gPoLNUx3c:9SM}46[@NDKM]YjK%(HvU.cXfHh+z92Q%-3cUS):i3IwWN:eMkweqg(&+!xrbn5Ogvi(oCMSMS-+aUI?zx[9%s}muhLNa5=@qR%-H0o<@l[K}<#f^VYGr}mkLJh:Tel#%6v%LriTW!rxK%9JY#1M2Zl-{<T^FXXa/kpD({1$UY0#SxVWV/its08ODzX-D)Z(3}nniT3+4@2N0Ci2ZS*1rBi}TDcX?&+2!8Xz@&JE<qbGuZLP7]n&3f5+.9l[IBdHvo@Q#%1^BB^W]=>m+dDK+I-AT=A9Xj$t@e0DXsN*gU]xQ!khViobS}+&f-6PV<B$iz@DNsd6q&x@]:XMR+.%9$iDZrN%{0veI6PYjJDl{v8C{U)pa)UWZxIWYuhQtjMmk)}sad{CXS*=sw1i<W.a6)H+!x:5x$jV8gxu:J[-^%&VseZn=):yz*)7EB/)]{9Jr2Bxu{2ollO2V4FtS/YKwa)0>:vW<O+Dkr>ed?:MKNYObA*uFvz]6k^alW0W0uacD.2MkAB43vwNAT?#zk%Yr4k}BwZ?5ieUP[PBT&25*A.H9BtoIev1@p:YyKf5}sJ(Ej1#i!Xj*gy1<X5fftEc:t0#MjW-w[YkvpPCydZF(MMsHdrCe/ZEU[J4h&xsiH[g$t<9=/Q(Izx:[q>vmSK%Xwff=]7ev2^h{Fr69BwkxL]dmUKoLah-Z%Tq.R<dbMd)QQU0iD-if^-=}znXHez25PBxYVL{B.BnI8/z-A4T!{IwxB.m-[#3IJHDZZwmIms(!Kfxl4T=A!D&rU==C)P8iV8?iL22>q6!n5]<2/$>F5!1eZ{[/mTqTbe2Ed7s*xEJyC?w8/m8Y@%#SW)KzZ0j=Z)7:y?+7VUjc}wTDL)TbcN6SKq+u-LY}kY8m]7cV)}YiZ9hc:T*}5!{-$pdv<cZ2k$X!}hLY-L=+K+rw1iE=Ze&A29e1Y^a2(x=sJraxV@TQM#fYd%(-cH7!DXi!<APxNBSq<j-F#S#fU$*gQmrqYw*7hO!<Dq3/@R(o7ck&5bXgV$wbsOO].OP#3KU=4VEV5QnB<8m/FM=?Jg}[H!t)9Ks*Gqo%&lTFkEVGD+bS5piE-&D6>ndC5X>L]k^9{fKE5e5:e(M&96]urKwE3MuLDt+j<<:/d!ccg&n[vA&c8H-OQ6sCuH0T}%jIheP&.4/{UeheVs^?j4TX7c=RD0&W8S/=HMo{IKx3{$4.!o-HPm.Uml!7sg.3ycHqZARF(n?5Fe-gM/Oab-qb]TW}kdt]{O?G)EX$$@AwSs9({X>ip61pTm:)8C3@p{:q>+z.6%01SnKstUH3wc1waR1$Hf$pZyArPP/H0b8R?K(0uD9&7aYdKC7L.*Drd-VHP>:i<{O53$ecbg1pn::65[wahQi8-C&G6TbjoaXdLA6SMxe<29$OBsCH8#9I?SAszgS:QEN4Qc}-E1.UmCci-Q.zdr(da61ITjGh)TqR#kQg?s8O[1%.!LoFy-ITNu?gFwe8unqQcS!@Qe29+m^qjqUu[9/bw-j5j.r%sPXtjy#X3hWv#}b+v%Y3>SsqR1Ki]:kFXo=1vC?5s3#!R7G<$Zl=weNghBDuCE2z+uj{R7$&).K}LUgqk!jSROSpZ:%:KfpAE}ee+BQn]YmjrN!RHxKX@.V3hRJ}jJlOr/]2Mm)G3uQf2oA[6?(8r^nHT8P.L4qklEdab:Q:g%s!k4+*(02A={e%:i>e$FTrvr>9V)UP?gpu5>!I3A0EWiex={0m5PQi}llJIc$iHL52<D99?n8XCkt8JG8q]b3f6v&p*C^QrVTmut.4k-zb[4[f3l91lq2A[7/ghBx&?$6OU*.m(RzUBj+Kj-vexP>kj/C=n.l?GJOHx+Rs*e<tl0y3}3tw?rIeBtqMqFU&d+$-}[UD#6qK8am!uo5h%.+LP0r(-T14NpLZRctsS3bAU9-9calBvJZ$.]ZghKlBEY?=Z&Q&}2:bP{Q>87l}[idY1WBdUYS2%&GFH#aZm/ue=Qfu9YUjSMFmA:tsGR[#]%:nNZtkoQ1.s{)kz>7>&fRAI=#7{[P^lSc56T>z^#(Pj5a>:GuG.d7)c7sjZvoEVvu/.!N0VYcNJzU=ZFKPzM[6G<OW[[=@<JHVZFav>{WrlCw9b}F6@vAs)y%W^C%bpvI&8m[[Uaf4T1dx><b*F<IQU5z%$WPgdEE!KEEu{I+k(=Okx2X3xJTUKh[(oWnUWA[@h.!nPl5c6}kRnt}oH$8pUu^(Pu:tA<q@!.?0Jf/@bZq!H/Qu3pZTBt%+o?-3T?)T^<k5r34Hh![:]Zu:FWKWf&<I+snlCFB?UKa&9?+^R{Q:RwC6W^tzruL)a6z7C}48Ei6Qe.3gd@bS@ZvjqYkr{6jsL.x?M?(ZeJ#@1.m:$R<CMb{e7wC90]+I(+Yt19Y.yN+H7ws+TS9%=<+N-Q.^ql[Tk/n7f(F0{^?x$sQ1st@o6}T*=&5r5d[Z=>1)ZCWZH0j)$D[$LVWA9d7]?x8ycw9mJ.bO.ZHmC=+UIT.KS!DTkdGhtKI+)EzP>=.=DN7KI2pt+=>aZze]PU9Tx?^FGFZdZu7Lk!Yw5xt)B)y%xa5)?gnA23O%v]&:nsD%ClAd}3on^Egs$4a0}vZsIZT)I]-:}iUu</leQ$:8uPh0%H)[UpJYc6UkWLBEp9!H=LY>v7jGTkJX!BRr]qR2zI[@rZh/rETG.K@q284}i$2hSQ}RGc<QO@w4@Q6UDYm<Lq9vGPV)1gxHW%a9=A3FstLXmqJv[@%k)!1Bvx2yl(cKk-CuY/nXX7oVryy[ijC)W17p4huJk(hOZTjW9O9mY)JRe@bEmllFLi:tK&G+Z^j/}H<?3ra<b$&Jx8gF)L1xPltW-:FQ+hnt8Z1sovo=/:m<4qMn(8LWlM@d+7t8Xpo(<g.Tk6fk.Y?(/k(dV}Zu6H/Vj:>##b9sw(4WtL%bOfMGKsMgQMb64!iY/sRc/uz6KN{bOUYyIF5D$Do$}4{EhO5zOHCBgt-95U$(D}lbrtSAFZ7y%tFs&Jq[d0q?Yi%]>+#nREN{7{uDuyV]$j=nJU!X8z-V3uqWNA9A0[9I4qua=?3oWkD19xCwO09AI#-gy<(l)yiqc9FP2x-[6J@W*0]QCOswUY&5f(?IR8E!TZ2(uTUZ3p.jl57W)Jclwk6#Yw?k68&I)^dFO&HkJ{3M.M?4M{PZx%V[eqjFNdc=FhmI*IA%6$mKEJ[}}GiPjhnZFpMt[0IK-C.jX!Q.?:hqTUqEh^oTY?tM*Qk27qor+LN:)%:@f@U?r]Up7Y22S!#[CMtT3aTiZy+!3<.1%.h[s6P38G+Ul]v(#@rz4KFCqpdK)X<}@RS&BS@5pU?QidfJ+zO[-UngWn1=ZN}G&qr?jk2n*?w+>6<l(^WcKF!/C01UB#+$ZCFDr3!a%[em}}VahmwD{ZA9!.&)NfHLo)HU<asiF}VR)&#+uc/fC85cl6HWJ7x*f/F4%CaTaxzjN4Vsaq.DAA5(C*]Z:tY95>4Nw1Ba8F)]}$w{O@68o::<HOig[U&A-]Zs26glvHXm$Q{R2.L}+DIXyj&E$ocj0sdbg0-.?NaJpMjT/FXOC43#[S5v[Au1*(4vve?t$}EAwPUdltsM>MQcY1[P2@(W%sxNSk:eu*Cb:&Y4FU:#]z%A1I*Js:MZxCMv>t$4tdNnEsQ2zUq??6b[*DI3m=?6ifv$Stx$a!lVX(g(Vr#q5IJb[xIA=l!Hz0<tLrV9*LXv$?[N6(1/^<@iE&[0c+9zfvxDn<?dyt(=pG%mFvI!Fkv1D?-g(HYQ(dFb4P-/P^(-&*M5hXQw+Y]U%{1R4T@47B[*Q=0kj96]kZnxE%vyQq9VH*<:0/O5b3G5-H<bvprmbtX./+PW7V?ylcyc1<hC@L$a(/XRsMdZu5N/9g*}x5UN{o?d8ixyIK/#u6Q?Q@*n4&sx]-WMj-o!@%eaD+GjivXCe#:baiixvGW+]f+]O^Rsjd8I1kn79]DnpY6t%=ZsCot[F%z39Dh#sC!TV3eWWv.Oi^1X[PxL]a07/vb^Gl}F@Ufk&k&Y4X%%{)E[hmWGDg-y?6lkPhapcoghzyn=x:lut1clr?Rgq=G5xPZNRiyIXyYJrny87M)fE<35rQ.hd2:s$>D^YJH{uy0o5T^lYCLNRZt!B)gfOJo3H?5hx+47SGsM44]tLuq.q^m}yTfH-@5X4k.@-wU');
    B85_PBUF = nil; B85_LUT = nil; Base85Decode = nil;
    local OB = {};
    local MODS = {[3]=4293918439,[2]=62581,[0]=POW2_[8],[1]=POW2_[29]};
    local ip = 1;
    local clen = #_oc;
    local cs0,cs1,cs2,cs3 = 1442915094,395114518,2410379698,3360449144;
    do
      local _in = {_k0,_k1,_k2,_k3,_w3,_w1,_w2,_w4,_ph,_ph2,_ran,_o1,_o2,_o3,_o4,(BitXOR(_k0,_k2)+BitXOR(_k1,_k3))%4294383941};
      for _r = 1, 19 do
        local _v = _in[((_r - 1) % 16) + 1];
        cs0 = (BitXOR(cs0,(cs3%65536)*65536+Floor(cs1/65536))*48107+cs1+_v+_r*5535)%4294383941;
        cs1 = (BitXOR(cs1,(cs0%65536)*65536+Floor(cs2/65536))*54161+cs2+BitXOR(_v,_k1)+_r*18209)%4294567987;
        cs2 = (BitXOR(cs2,(cs1%65536)*65536+Floor(cs3/65536))*18857+cs3+((_v+_k2)%4294468637)+_r*37809)%4294468637;
        cs3 = (BitXOR(cs3,(cs2%65536)*65536+Floor(cs0/65536))*40379+cs0+BitXOR(_v,_k3)+_r*45500)%4293931393;
      end;
    end;
    local function nb()
      local cb = Byte(_oc, ip);
      local k = BitXOR((cs0 + cs1 + cs2 + cs3) % 256, (((ip - 1) * 49 + 125) % 256));
      cs0 = (cs0 * 43655 + cb + (cs3 % 256) + 52555) % 4294383941;
      cs1 = (cs1 * 15577 + cb + (cs0 % 256) + 52410) % 4294567987;
      cs2 = (cs2 * 28327 + cb + (cs1 % 256) + 3904) % 4294468637;
      cs3 = (cs3 * 46667 + cb + (cs2 % 256) + 3880) % 4293931393;
      ip = ip + 1;
      return BitXOR(cb, k);
    end
    local function nu16() local a=nb(); return a + nb()*256 end
    local function nu32() local a=nb(); local b=nb(); local c=nb(); return a + b*256 + c*65536 + nb()*POW2_[24] end
    while ip <= clen do
      local op = nb();
      if op == 2 then
        local d,a = nb(),nb(); local dv = nu16(); OR[d] = Floor(OR[a] / dv);
      elseif op == 7 then
        local p,s = nb(),nb(); OR[OR[p]] = OR[s];
      elseif op == 12 then
        local r = nb(); OR[r] = nu32();
      elseif op == 5 then
        local tid = nb(); local off,cnt = nu16(),nu16(); local dst = OT[tid];
        local i = 0; while i < cnt do dst[i + 1] = OB[off + i*2 + 1] + OB[off + i*2 + 2]*256; i = i + 1; end;
      elseif op == 11 then
        local d,a,m = nb(),nb(),nb(); OR[d] = OR[a] % MODS[m];
      elseif op == 8 then
        local d,a,b,m = nb(),nb(),nb(),nb(); OR[d] = (OR[a] - OR[b]) % MODS[m];
      elseif op == 3 then
        local d,p = nb(),nb(); OR[d] = OR[OR[p]];
      elseif op == 6 then
        local tid = nb(); local off,cnt = nu16(),nu16(); local dst = OT[tid];
        local i = 1; while i <= cnt do dst[i] = OB[off + i]; i = i + 1; end;
      elseif op == 4 then
        local d,a,b,m = nb(),nb(),nb(),nb(); OR[d] = (OR[a] + OR[b]) % MODS[m];
      elseif op == 1 then
        local _soM = {77,67,63,8,80,29,4,15,18,28,17,50,51,81,61,30};
        local mLen,bMul,bAdd,ba,ms,as = OR[12],OR[76],OR[34],(OR[36]+(BitXOR(OR[69],OR[64])%62581))%62581,OR[47],(OR[60]+(OR[10]%62581))%62581;
        local x1,s1,x2,s2,bs1,bs2,dm = (OR[85]+BitXOR(OR[64]%256,OR[45]%256))%256,OR[27],(OR[11]+BitXOR(Floor(OR[45]/65536)%256,OR[10]%256))%256,OR[19],OR[37],OR[35],OR[1];
        for _u = 1, mLen do
          local i = _u - 1;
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
          ba = (ba * ms + v + e + as) % 62581;
        end
      elseif op == 10 then
        local tid,sl,dr,mm = nb(),nb(),nb(),nb();
        OT[tid][sl] = (OT[tid][sl] + OR[dr]) % MODS[mm];
      elseif op == 14 then
        local r = nb();
        local mv = OR[r];
        cs0 = (cs0 + mv * 181 + 834) % 4294383941;
        cs1 = (cs1 + mv * 45 + (cs0 % 62581) + 598) % 4294567987;
        cs2 = (cs2 + mv * 19 + (cs1 % 62581) + 444) % 4294468637;
        cs3 = (cs3 + mv * 179 + (cs2 % 62581) + 592) % 4293931393;
      elseif op == 9 then
        local tid = nb(); local off,cnt = nu16(),nu16(); local dst = OT[tid];
        local i = 0; while i < cnt do local p = off + i*4; dst[i + 1] = OB[p + 1] + OB[p + 2]*256 + OB[p + 3]*65536 + OB[p + 4]*POW2_[24]; i = i + 1; end;
      elseif op == 0 then
        local d,c,cv,s = nb(),nb(),nb(),nb(); if OR[c] == cv then OR[d] = OR[s] end;
      elseif op == 13 then
        local d,a,b,m = nb(),nb(),nb(),nb(); OR[d] = (OR[a] * OR[b]) % MODS[m];
      end
    end
  end;
  local WB_INV_,WB_BINV_,WB_KEY_,D_LUT_,M_LUT_,KP_,MIC_CODE_,MIC_OFF_,MIC_LEN_,MIC_BS_ = OT[13],OT[27],OT[20],OT[9],OT[8],OT[3],OT[26],OT[12],OT[15],OT[22];
  local RT_ = {[5]=OR[48], [7]=911712, [9]=KP_[63], [12]=689060899840 + 16903124430273, [10]=897366, [3]=980186, [1]=448879, [2]=OR[86], [13]=OR[39]};
  do
    local _wl = OR[0];
    local _ws = Sub(_bsRef, OR[33] + 1, OR[33] + _wl) .. Sub(_bsRef, OR[52] + 1, OR[52] + _wl) .. Sub(_bsRef, OR[84] + 1, OR[84] + _wl) .. Sub(_bsRef, OR[38] + 1, OR[38] + _wl);
    local _wh1, _wh2 = PayloadHash(_ws);
    local _wd = ((_wh1 - OR[24]) % 4293918439 + (_wh2 - OR[75]) % 4293918439) % 4293918439;
    if _wd ~= 0 then
      RT_[9] = (RT_[9] + _wd) % 4293918439;
      KP_[61] = (KP_[61] + _wd) % 4293918439;
      WB_KEY_[2] = (WB_KEY_[2] + _wd) % 256;
      WB_KEY_[3] = (WB_KEY_[3] + Floor(_wd / 256)) % 256;
      WB_KEY_[4] = (WB_KEY_[4] + Floor(_wd / 65536)) % 256;
      WB_KEY_[5] = (WB_KEY_[5] + (_wd % 197)) % 256;
    end;
  end;
  local _micFamStride = OR[73];
  local _bsOk, _tStr, _tBuf, _rootBytes;
  do
    local _bsLen = OR[22];
    local _segLen = OR[62];
    local _tBlkSz = POW2_[8];
    local _bOff, _bExp = OT[6], OT[30];
    _bsOk = (Type(_bsRef) == 'string' and #_bsRef == _bsLen);
    if _bsOk then
      for _k = 1, 32 do
        if Byte(_bsRef, _bOff[_k]) ~= _bExp[_k] then _bsOk = false; break end;
      end;
    end;
    local _sp, _tp = {}, {};
    local _p = 1;
    for _k = 1, 32 do
      _tp[_k] = Sub(_bsRef, _p, _p + _tBlkSz - 1);
      local _s0 = _p + _tBlkSz;
      local _s1 = _s0 + _segLen - 1;
      _sp[_k] = Sub(_bsRef, _s0, _s1);
      _p = _s1 + 1;
    end;
    if _p <= _bsLen then _sp[33] = Sub(_bsRef, _p, _bsLen) end;
    _tStr = Concat(_tp);
    _tBuf = (HasBuf and #_tStr == 8192) and BufFromStr(_tStr) or nil;
    _rootBytes = Concat(_sp);
    _bsRef = nil;
    _pkt[35] = nil;
    _pkt = nil;
  end;
  local _tCr0 = HasBuf and _BF_[17] or nil;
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
    local _r1, _r2 = PayloadHash(Sub(_rootBytes, 1, OR[2]));
    local _rd = ((_r1 - OR[20]) % 4293918439 + (_r2 - OR[3]) % 4293918439) % 4293918439;
    if _rd ~= 0 then
      RT_[9] = (RT_[9] + _rd) % 4293918439;
      KP_[61] = (KP_[61] + _rd) % 4293918439;
      WB_KEY_[6] = (WB_KEY_[6] + _rd) % 256;
      WB_KEY_[7] = (WB_KEY_[7] + Floor(_rd / 256)) % 256;
      WB_KEY_[8] = (WB_KEY_[8] + Floor(_rd / 65536)) % 256;
    end;
  end;
  -- Stage 10/12/16: Re-Entrant Boot Fold (Interleaved Tape + Polymorphic Gsub + Deterministic Sort + Xpcall)
  do
    local _hx = '8f294a31d56c0be7';
    local _hb = {};
    local _boff = KP_[71];
    local _bmul = KP_[90];
    for _i = 0, 8 do
      local _bv = _tByte((_boff + _i * 73) % 8192);
      local _hi = Floor(_bv / 16) + 1;
      local _lo = (_bv % 16) + 1;
      _hb[_i * 2 + 1] = Sub(_hx, _hi, _hi);
      _hb[_i * 2 + 2] = Sub(_hx, _lo, _lo);
    end;
    local _gAcc = 37;
    local _gStr = Gsub(Concat(_hb), '(%x'..'%'..'x%x)', function(_t3)
      local _va = Byte(_t3, 1) * 17 + Byte(_t3, 2);
      local _vb = Byte(_t3, 3);
      _gAcc = (_gAcc * _bmul + WB_INV_[((_va + _vb) % 256) + 1] + _vb) % 62581;
      return Char(65 + ((_gAcc + _vb) % 26));
    end);
    local _gHash = 17;
    for _i = 1, #_gStr do
      _gHash = (_gHash * 37 + Byte(_gStr, _i)) % 62581;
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
      _sAcc = (_sAcc * 131 + _sa[_i].v * _i) % 62581;
    end;
    local _xo, _xr = Xpcall(function()
      local function _lvl2() Error('Hp:' .. Tostring(_sAcc) .. ':' .. Tostring(_gHash), 0) end;
      _lvl2();
    end, function(_em)
      local _s = Tostring(_em);
      local _p1 = Find(_s, ':', 1, true);
      if not _p1 then return 34746 end;
      local _p2 = Find(_s, ':', _p1 + 1, true);
      if not _p2 then return 42560 end;
      local _rs = ToNumber(Sub(_s, _p1 + 1, _p2 - 1)) or 0;
      local _rg = ToNumber(Sub(_s, _p2 + 1)) or 0;
      return (_gAcc + _rs * 17 + _rg * 31) % 62581;
    end);
    local _rtDelta = ((_xo and 24601 or (Type(_xr) == 'number' and _xr or 24601)) - OR[49]) % 4293918439;
    if _rtDelta ~= 0 then
      RT_[9] = (RT_[9] + _rtDelta) % 4293918439;
      WB_KEY_[1] = (WB_KEY_[1] + _rtDelta) % 256;
    end;
  end;
  OT = nil; OR = nil;
  local _cw = 0;
  local _ctk = 0;
  local _envBad = 0;
  local _callTok = 0;
  local _pureFn = Setmetatable({}, {[Char(95)..'_mode']='k'});
  local _coFn = Setmetatable({}, {[Char(95)..'_mode']='k'});
  local _rmC, _rmCw = {}, -1;
  local ZC_, _zcCw, _zcN = Setmetatable({}, {['__m'..'ode']='k'}), -1, 0;
  local _mcProg, _mcKey, _mcCw = {}, {}, -1;
  local _stW = Setmetatable({}, {[Char(95)..'_mode']='k'});
  local _cffC, _cffCw = Setmetatable({}, {['_'..'_mode']='k'}), -1;
  local _coCw = -1;
  local _protoC = Setmetatable({}, {[Char(95)..'_mode']='k'});
  local _cl5C, _cl5Cw = Setmetatable({}, {[Char(95)..'_mode']='k'}), -1;
  local _matC, _matCw = Setmetatable({}, {[Char(95)..'_mode']='k'}), -1;
  local _hc10C, _hc10Cw, _hc10Tot = {}, -1, 0;
  local _hc11C, _hc11Cw, _hc11Tot = {}, -1, 0;
  local _hcNk = {_tCr0 and _tCr0(12288, 0) or {}, false, 0, _tArr, BufReadU8, BufReadU32, BufWriteU32, _cffC, -1, _hc11C, -1, MIC_LEN_, _mcProg, _mcKey, -1, HasBuf and BufCreate(8) or nil, Setmetatable({}, {['_'..'_mode']='k'}), Setmetatable({}, {['__mo'..'de']='k'}), Next, _H0_[15], _H0_[14]};
  local _tokC, _tokCw = Setmetatable({}, {[Char(95)..'_mode']='k'}), -1;
  local _rootEnv;
  local _robMix, _chkWit, _mx, _mkPf, _mkSt, _VMC, _ziResetKey, Z_, Z1_, Z2_, Z3_, _MVM_EXEC, _MVM_RUN, Deserialize, Wrap;
_MVM_EXEC = function(_pr,PFn,PKey,CTag,Upvalues,_zd2,_a,InstrPoint,_zd1,PAcc,_c,SKey,Env,_b,Stk,CPool)
  local _mop=_pr[1];if _mop==212 then local _mtk;if _pr[2]==1 then _mtk=_c;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,6241,PFn,PKey) end;Stk[_a]=Stk[_b][_mtk]; else _mtk=Stk[_c];Stk[_a]=Stk[_b][_mtk]; end; elseif 209==_mop then local _mp1=_pr[2];if _mp1==0 then Stk[_a]=Stk[_b]; elseif _mp1==1 then local _mv=_b;if Type(_mv)=='table' then _mv=Z_(InstrPoint,SKey,PAcc,CPool,_mv,18278,PFn,PKey) end;Stk[_a]=_mv; elseif _mp1==2 then Stk[_a]=Upvalues[_b] elseif _mp1==3 then Upvalues[_b]=Stk[_a] else Stk[_a]=(_b~=0);if _pr[3]==1 then InstrPoint=InstrPoint+1 end end; elseif _mop==205 then Stk[_a+1],Stk[_a]=_VMC(16714,20261,Stk[_a+3],_b,10397,Stk[_a+2],PKey,PFn,Stk[_a+1]%RT_[12],_c,InstrPoint); elseif 204==_mop then local _mp1,_mp2=_pr[2],_pr[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_a],Stk[_c] elseif _mp2==1 then _mlv=_a;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,28251,PFn,PKey) end;_mrv=Stk[_c] elseif _mp2==2 then _mlv=Stk[_a];_mrv=_c;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,45018,PFn,PKey) end else _mlv=_a;_mrv=_c;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,62983,PFn,PKey) end;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,41293,PFn,PKey) end end;local _mok;if _mp1==5 then _mok=(_mlv==_mrv) elseif _mp1==3 then _mok=(_mlv~=_mrv) elseif _mp1==2 then _mok=(_mlv<_mrv) elseif _mp1==0 then _mok=(_mlv<=_mrv) elseif _mp1==4 then _mok=not (_mlv<=_mrv) else _mok=not (_mlv<_mrv) end;if _mok then InstrPoint=InstrPoint+1 else InstrPoint=_b end; elseif 207==_mop then local _mp1,_mp2=_pr[2],_pr[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_b],Stk[_c] elseif _mp2==1 then _mlv=_b;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,1244,PFn,PKey) end;_mrv=Stk[_c] elseif _mp2==2 then _mlv=Stk[_b];_mrv=_c;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,35611,PFn,PKey) end else _mlv=_b;_mrv=_c;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,8390,PFn,PKey) end;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,27482,PFn,PKey) end end;if _mp1==1 then Stk[_a]=_mlv+_mrv; elseif _mp1==0 then Stk[_a]=_mlv-_mrv elseif _mp1==2 then Stk[_a]=_mlv*_mrv elseif _mp1==5 then Stk[_a]=_mlv/_mrv elseif _mp1==4 then Stk[_a]=_mlv%_mrv else Stk[_a]=_mlv^_mrv end; elseif 213==_mop then local _mp1=_pr[2];local _mtk,_mtv;if _mp1==0 then _mtk,_mtv=Stk[_b],Stk[_c] elseif _mp1==1 then _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,11280,PFn,PKey) end;_mtv=Stk[_c] elseif _mp1==2 then _mtk=Stk[_b];_mtv=_c;if Type(_mtv)=='table' then _mtv=Z_(InstrPoint,SKey,PAcc,CPool,_mtv,33208,PFn,PKey) end else _mtk=_b;_mtv=_c;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,3185,PFn,PKey) end;if Type(_mtv)=='table' then _mtv=Z_(InstrPoint,SKey,PAcc,CPool,_mtv,52088,PFn,PKey) end end;Stk[_a][_mtk]=_mtv; else if _mop<=202 then if _mop>200 then if 202==_mop then local _co=Stk[_a];local _a1=Stk[_a+1];local _a2=Stk[_a+2];local _n0=_hcNk[17][_co] or 0;local _isPure=_pureFn[_coFn[_co]];local _hitCo=false;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw==_coCw and _cw~=0 then local _cc1=_hcNk[18][_co];local _sub=_cc1 and _cc1[_a2+1];local _cv=_sub and _sub[_a1];if _cv~=nil then Stk[_a+1]=_cv;_hitCo=true;end;end;if not _hitCo then local _ok,_v=CoResume(_co,_a1,_a2);if not _ok then Error('baM') end;_hcNk[17][_co]=_n0+1;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw~=0 then if _cw~=_coCw then _hcNk[18]=Setmetatable({},{[Char(95)..'_mode']='k'});_coCw=_cw;end;local _cc1=_hcNk[18][_co];if not _cc1 then _cc1={{},{},0};_hcNk[18][_co]=_cc1;elseif _cc1[3]>=64 then _cc1[1]={};_cc1[2]={};_cc1[3]=0;end;local _sub=_cc1[_a2+1];if _sub[_a1]==nil then _cc1[3]=_cc1[3]+1;end;_sub[_a1]=_v;end;Stk[_a+1]=_v;end; elseif 201==_mop then local _mtv=Stk[_b];local _mtk;if _pr[2]==1 then _mtk=_c;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,25016,PFn,PKey) end else _mtk=Stk[_c] end;Stk[_a+1]=_mtv;Stk[_a]=_mtv[_mtk]; end; else if not (_mop~=199) then Stk[_a]=_VMC(41091,21732,nil,Stk[_c],24047,nil,CTag,nil,Stk[_b],PKey,PFn); elseif not (_mop~=200) then local _mp1,_mtv=_pr[2],Stk[_b];if _mp1==1 then Stk[_a]=(not _mtv) elseif _mp1==2 then Stk[_a]=#_mtv else Stk[_a]=-_mtv end; end; end; else if _mop<=210 then if _mop<=203 then if _mop==203 then local _mcfn=Stk[_b];local _mcco=CoCreate(_mcfn);_coFn[_mcco]=_mcfn;Stk[_a]=_mcco; end; else if 210==_mop then local _mp1=_pr[2];if _mp1==0 then if not Stk[_a] then InstrPoint=_b else InstrPoint=InstrPoint+1 end elseif _mp1==1 then if Stk[_a] then InstrPoint=_b else InstrPoint=InstrPoint+1 end elseif _mp1==2 then local _mtv=Stk[_c];if _mtv then InstrPoint=InstrPoint+1 else Stk[_a]=_mtv;InstrPoint=_b end else local _mtv=Stk[_c];if not _mtv then InstrPoint=InstrPoint+1 else Stk[_a]=_mtv;InstrPoint=_b end end; elseif 206==_mop then local _mkv=Stk[_b];for _mci=_b+1,_c do _mkv=_mkv..Stk[_mci] end;Stk[_a]=_mkv; end; end; else if _mop<=214 then if not (_mop~=211) then Stk[_a]={}; elseif not (_mop~=214) then local _mp1=_pr[2];if _mp1==0 then local _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,3738,PFn,PKey) end;Stk[_a]=Env[_mtk] elseif _mp1==1 then local _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,9108,PFn,PKey) end;Env[_mtk]=Stk[_a] else for _mni=_a,_b do Stk[_mni]=nil end end; end; else if not (_mop~=216) then Stk[_a]=_VMC(45942,23851,nil,_c,(_pr[2]==1 and 53613 or 28344),nil,PAcc,PFn,Stk[_b],PKey,SKey); elseif 215==_mop then if _c==1 then Stk[_a]=_VMC(31089,44743,nil,PKey,34081,nil,PFn,nil,Stk[_b],CTag,nil) elseif _c==2 then _VMC(62053,14667,nil,_b,63080,nil,PKey,PFn,_a,PAcc,InstrPoint) elseif _c==3 then _callTok=0 else Stk[_a]=_VMC(7116,12788,nil,CTag,51935,nil,nil,nil,PKey,PFn,nil) end; end; end; end; end; end;
  return InstrPoint;
end;
_MVM_RUN = function(Env,_en,PKey,Upvalues,CTag,PAcc,SKey,PFn,_zd1,_b,_mKeys,_ce,Stk,CPool,InstrPoint,_dt,_a,_c)
  local _ck = _en + 1;
  local _rlen = MIC_LEN_[_ck];
  if not _rlen or _rlen == 0 or not _mKeys then Error('SR') end;
  local _psl = (_rlen >= 128 and 4 or 0) + ((_en + _dt) % 4) + 1;
  local _pk = _mKeys[_psl];
  local _fam = _mKeys[9];
  if not _pk or not _fam then Error('SR') end;
  local _fck = _fam * 2048 + _ck;
  local _pr = _mcProg[_fck];
  if _pr and _mcKey[_fck] == _pk and _cw == _mcCw and _cw ~= 0 then
    if _ce then _ce[6]=_pr;_ce[7]=_a;_ce[8]=_b;_ce[9]=_c;_ce[10]=_psl;_ce[11]=_pk;_ce[12]=nil;_ce[13]=nil;_ce[14]=nil;_ce[15]=nil;_ce[16]=nil;_ce[17]=nil;_ce[18]=nil; end;
    local _mop=_pr[1];if _mop==212 then local _mtk;if _pr[2]==1 then _mtk=_c;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,6241,PFn,PKey) end;Stk[_a]=Stk[_b][_mtk]; else _mtk=Stk[_c];Stk[_a]=Stk[_b][_mtk]; end; elseif 209==_mop then local _mp1=_pr[2];if _mp1==0 then Stk[_a]=Stk[_b]; elseif _mp1==1 then local _mv=_b;if Type(_mv)=='table' then _mv=Z_(InstrPoint,SKey,PAcc,CPool,_mv,18278,PFn,PKey) end;Stk[_a]=_mv; elseif _mp1==2 then Stk[_a]=Upvalues[_b] elseif _mp1==3 then Upvalues[_b]=Stk[_a] else Stk[_a]=(_b~=0);if _pr[3]==1 then InstrPoint=InstrPoint+1 end end; elseif _mop==205 then Stk[_a+1],Stk[_a]=_VMC(16714,20261,Stk[_a+3],_b,10397,Stk[_a+2],PKey,PFn,Stk[_a+1]%RT_[12],_c,InstrPoint); elseif 204==_mop then local _mp1,_mp2=_pr[2],_pr[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_a],Stk[_c] elseif _mp2==1 then _mlv=_a;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,28251,PFn,PKey) end;_mrv=Stk[_c] elseif _mp2==2 then _mlv=Stk[_a];_mrv=_c;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,45018,PFn,PKey) end else _mlv=_a;_mrv=_c;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,62983,PFn,PKey) end;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,41293,PFn,PKey) end end;local _mok;if _mp1==5 then _mok=(_mlv==_mrv) elseif _mp1==3 then _mok=(_mlv~=_mrv) elseif _mp1==2 then _mok=(_mlv<_mrv) elseif _mp1==0 then _mok=(_mlv<=_mrv) elseif _mp1==4 then _mok=not (_mlv<=_mrv) else _mok=not (_mlv<_mrv) end;if _mok then InstrPoint=InstrPoint+1 else InstrPoint=_b end; elseif 207==_mop then local _mp1,_mp2=_pr[2],_pr[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_b],Stk[_c] elseif _mp2==1 then _mlv=_b;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,1244,PFn,PKey) end;_mrv=Stk[_c] elseif _mp2==2 then _mlv=Stk[_b];_mrv=_c;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,35611,PFn,PKey) end else _mlv=_b;_mrv=_c;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,8390,PFn,PKey) end;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,27482,PFn,PKey) end end;if _mp1==1 then Stk[_a]=_mlv+_mrv; elseif _mp1==0 then Stk[_a]=_mlv-_mrv elseif _mp1==2 then Stk[_a]=_mlv*_mrv elseif _mp1==5 then Stk[_a]=_mlv/_mrv elseif _mp1==4 then Stk[_a]=_mlv%_mrv else Stk[_a]=_mlv^_mrv end; elseif 213==_mop then local _mp1=_pr[2];local _mtk,_mtv;if _mp1==0 then _mtk,_mtv=Stk[_b],Stk[_c] elseif _mp1==1 then _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,11280,PFn,PKey) end;_mtv=Stk[_c] elseif _mp1==2 then _mtk=Stk[_b];_mtv=_c;if Type(_mtv)=='table' then _mtv=Z_(InstrPoint,SKey,PAcc,CPool,_mtv,33208,PFn,PKey) end else _mtk=_b;_mtv=_c;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,3185,PFn,PKey) end;if Type(_mtv)=='table' then _mtv=Z_(InstrPoint,SKey,PAcc,CPool,_mtv,52088,PFn,PKey) end end;Stk[_a][_mtk]=_mtv; else if _mop<=202 then if _mop>200 then if 202==_mop then local _co=Stk[_a];local _a1=Stk[_a+1];local _a2=Stk[_a+2];local _n0=_hcNk[17][_co] or 0;local _isPure=_pureFn[_coFn[_co]];local _hitCo=false;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw==_coCw and _cw~=0 then local _cc1=_hcNk[18][_co];local _sub=_cc1 and _cc1[_a2+1];local _cv=_sub and _sub[_a1];if _cv~=nil then Stk[_a+1]=_cv;_hitCo=true;end;end;if not _hitCo then local _ok,_v=CoResume(_co,_a1,_a2);if not _ok then Error('baM') end;_hcNk[17][_co]=_n0+1;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw~=0 then if _cw~=_coCw then _hcNk[18]=Setmetatable({},{[Char(95)..'_mode']='k'});_coCw=_cw;end;local _cc1=_hcNk[18][_co];if not _cc1 then _cc1={{},{},0};_hcNk[18][_co]=_cc1;elseif _cc1[3]>=64 then _cc1[1]={};_cc1[2]={};_cc1[3]=0;end;local _sub=_cc1[_a2+1];if _sub[_a1]==nil then _cc1[3]=_cc1[3]+1;end;_sub[_a1]=_v;end;Stk[_a+1]=_v;end; elseif 201==_mop then local _mtv=Stk[_b];local _mtk;if _pr[2]==1 then _mtk=_c;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,25016,PFn,PKey) end else _mtk=Stk[_c] end;Stk[_a+1]=_mtv;Stk[_a]=_mtv[_mtk]; end; else if not (_mop~=199) then Stk[_a]=_VMC(41091,21732,nil,Stk[_c],24047,nil,CTag,nil,Stk[_b],PKey,PFn); elseif not (_mop~=200) then local _mp1,_mtv=_pr[2],Stk[_b];if _mp1==1 then Stk[_a]=(not _mtv) elseif _mp1==2 then Stk[_a]=#_mtv else Stk[_a]=-_mtv end; end; end; else if _mop<=210 then if _mop<=203 then if _mop==203 then local _mcfn=Stk[_b];local _mcco=CoCreate(_mcfn);_coFn[_mcco]=_mcfn;Stk[_a]=_mcco; end; else if 210==_mop then local _mp1=_pr[2];if _mp1==0 then if not Stk[_a] then InstrPoint=_b else InstrPoint=InstrPoint+1 end elseif _mp1==1 then if Stk[_a] then InstrPoint=_b else InstrPoint=InstrPoint+1 end elseif _mp1==2 then local _mtv=Stk[_c];if _mtv then InstrPoint=InstrPoint+1 else Stk[_a]=_mtv;InstrPoint=_b end else local _mtv=Stk[_c];if not _mtv then InstrPoint=InstrPoint+1 else Stk[_a]=_mtv;InstrPoint=_b end end; elseif 206==_mop then local _mkv=Stk[_b];for _mci=_b+1,_c do _mkv=_mkv..Stk[_mci] end;Stk[_a]=_mkv; end; end; else if _mop<=214 then if not (_mop~=211) then Stk[_a]={}; elseif not (_mop~=214) then local _mp1=_pr[2];if _mp1==0 then local _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,3738,PFn,PKey) end;Stk[_a]=Env[_mtk] elseif _mp1==1 then local _mtk=_b;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,9108,PFn,PKey) end;Env[_mtk]=Stk[_a] else for _mni=_a,_b do Stk[_mni]=nil end end; end; else if not (_mop~=216) then Stk[_a]=_VMC(45942,23851,nil,_c,(_pr[2]==1 and 53613 or 28344),nil,PAcc,PFn,Stk[_b],PKey,SKey); elseif 215==_mop then if _c==1 then Stk[_a]=_VMC(31089,44743,nil,PKey,34081,nil,PFn,nil,Stk[_b],CTag,nil) elseif _c==2 then _VMC(62053,14667,nil,_b,63080,nil,PKey,PFn,_a,PAcc,InstrPoint) elseif _c==3 then _callTok=0 else Stk[_a]=_VMC(7116,12788,nil,CTag,51935,nil,nil,nil,PKey,PFn,nil) end; end; end; end; end; end;
    return InstrPoint;
  end;
  local _fBs = MIC_BS_[_fam + 1];
  if not _fBs then Error('SR') end;
  local _off = _fam * _micFamStride + MIC_OFF_[_ck];
  local _len = _rlen % 128;
  local _w = _chkWit(16676,_dt,false,_en);
  if _cw ~= _mcCw then _mcProg = {}; _mcKey = {}; _mcCw = _cw; _hcNk[13] = _mcProg; _hcNk[14] = _mcKey; _hcNk[15] = _cw; end;
  local _cw0 = _cw;
  local _mul, _add = KP_[51], KP_[65];
  local _mt = M_LUT_[_ck];
  local _bo0 = (_en * KP_[99] + _dt * 131 + _mt * 17 + _fBs * 19) % 8192;
  local _bo1 = (_bo0 + 2941 + _dt * 29 + _en * 73 + _fBs * 7) % 8192;
  local _bo2 = (_bo1 + 9301 + _mt * 41 + _en * 137 + _fBs * 11) % 8192;
  local _bo3 = (_bo2 + 20181 + _dt * 53 + _mt * 89 + _fBs * 13) % 8192;
  local _bf = (WB_INV_[_tArr[_bo0 + 1] + 1] * 279 + WB_INV_[_tArr[_bo1 + 1] + 1] * 1769 + WB_INV_[_tArr[_bo2 + 1] + 1] * 4565 + WB_INV_[_tArr[_bo3 + 1] + 1] * 13739) % 4294754393;
  local _ms = (_pk + _mt * _mul + _dt * 131 + _w * 37 + _bf + _fBs * 257 + _add) % 4294754393;
  local _j = 0;
  local _invMd = 1 / 64;
  local _m1 = (_fBs + 37) % 256;
  local _m2 = (_fBs * 3 + 71) % 256;
  local _dop, _dp1, _dp2;
  local _wk, _wi = WB_KEY_, WB_INV_;
  while _j < _len do
    local _cb = MIC_CODE_[_off + _j + 1]; if not _cb then Error('SR') end;
    local _mk = (((_ms - (_ms % 64)) * _invMd) + _wk[((_ms + _j) % 32) + 1] + _j * 19) % 256;
    local _op = BitXOR(_wi[_cb + 1], _mk);
    _ms = (_ms * _mul + _op + _cb + _add) % 4294754393; _j = _j + 1;
    if _op == 208 then
      local _cb2 = MIC_CODE_[_off + _j + 1]; if not _cb2 then Error('SR') end;
      local _mk2 = (((_ms - (_ms % 64)) * _invMd) + _wk[((_ms + _j) % 32) + 1] + _j * 19) % 256;
      local _kv = BitXOR(_wi[_cb2 + 1], _mk2);
      _ms = (_ms * _mul + _kv + _cb2 + _add) % 4294754393; _j = _j + 1;
      _ms = (_ms + _kv * 121 + 36) % 4294754393;
    elseif _op >= 199 and _op <= 216 then
      _dop = _op;
      local _cb1 = MIC_CODE_[_off + _j + 1]; if not _cb1 then Error('SR') end;
      local _mk1 = (((_ms - (_ms % 64)) * _invMd) + _wk[((_ms + _j) % 32) + 1] + _j * 19) % 256;
      local _p1 = BitXOR(_wi[_cb1 + 1], _mk1);
      _ms = (_ms * _mul + _p1 + _cb1 + _add) % 4294754393; _j = _j + 1;
      _dp1 = BitXOR(_p1, _m1);
      local _cb2 = MIC_CODE_[_off + _j + 1]; if not _cb2 then Error('SR') end;
      local _mk2 = (((_ms - (_ms % 64)) * _invMd) + _wk[((_ms + _j) % 32) + 1] + _j * 19) % 256;
      local _p2 = BitXOR(_wi[_cb2 + 1], _mk2);
      _ms = (_ms * _mul + _p2 + _cb2 + _add) % 4294754393; _j = _j + 1;
      _dp2 = BitXOR(_p2, _m2);
    else
      Error('SR');
    end;
  end;
  if _j ~= _len or not _dop then Error('SR') end;
  _pr = {_dop, _dp1, _dp2};
  if _cw == _cw0 and _cw ~= 0 then
    _mcProg[_fck] = _pr;
    _mcKey[_fck] = _pk;
    if _ce then _ce[6]=_pr;_ce[7]=_a;_ce[8]=_b;_ce[9]=_c;_ce[10]=_psl;_ce[11]=_pk;_ce[12]=nil;_ce[13]=nil;_ce[14]=nil;_ce[15]=nil;_ce[16]=nil;_ce[17]=nil;_ce[18]=nil; end;
  end;
  return _MVM_EXEC(_pr,PFn,PKey,CTag,Upvalues,38876,_a,InstrPoint,58651,PAcc,_c,SKey,Env,_b,Stk,CPool);
end;

  do local _ch = function(_u, _v) return ((_u or 0) * 889 + (_v or 4769)) % 58309 end; local _r = _ch(RT_[5] % 256, #('qyepdggw')); if _r < 0 then _cw = _r end; end;
  do local _t = {817, 321, '9rwdbghtv'}; local _s = (_t[1] * 387 + _t[2] + #_t[3]) % 58309; if _s == -1 then RT_[5] = _s end; end;

Deserialize = function(BlobSeedB,MyCid,_zd1,Subtree,BlobSeed)
    if not Byte(Subtree, 4) then error('DGM') end
    local bLen = Byte(Subtree, 1) + Byte(Subtree, 2) * 256 + Byte(Subtree, 3) * 65536 + Byte(Subtree, 4) * POW2_[24];
    if bLen < 0 or (4 + bLen) > #Subtree then error('DGM') end
    local EncBody = Sub(Subtree, 5, 4 + bLen);
    local ChildPos = 5 + bLen;
    local BodyStr = EncBody;
    if true then
        local stA = BlobSeed % 4294754393;
        local stB = (BlobSeedB or 0) % 4294767397;
        for _wr = 1, 4 do
            local _swB = (stB % 65536) * 65536 + Floor(stB / 65536);
            local _tA = (BitXOR(stA, _swB) * 55859 + stB + _wr * 31839) % 4294754393;
            local _swA = (_tA % 65536) * 65536 + Floor(_tA / 65536);
            local _tB = (BitXOR(stB, _swA) * 38525 + _tA + _wr * 46373) % 4294767397;
            stA = _tA;
            stB = _tB;
        end;
        local _mMask = (231 + (stA % 251) + (stB % 251)) % 256;
        local bMul, bAdd, bMulB, bAddB = KP_[109], KP_[88], KP_[89], KP_[93];
        if not (HasBuf and HasB32) then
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
                local k32 = (BitXOR(stA, stB) + _wk[(stA + stB + j * 3) % 32 + 1] * 65793 + s0 * _p24 + s1 * 256) % _p32;
                local pw = BitXOR(cw, k32);
                local b0 = pw % 256; local r1 = (pw - b0) * _inv8;
                local b1 = r1 % 256; local r2 = (r1 - b1) * _inv8;
                local b2 = r2 % 256; local b3 = (r2 - b2) * _inv8;
                out[j + 1] = chr[b0]; out[j + 2] = chr[b1]; out[j + 3] = chr[b2]; out[j + 4] = chr[b3];
                local nA = (stA * bMul + pw + (stB % 65536) * 257 + s0 + bAdd) % 4294754393;
                local nB = (stB * bMulB + cw + (stA % 65536) * 257 + s1 + bAddB) % 4294767397;
                stA = nA;
                stB = nB;
                j = j + 4;
            end;
            while j < bLen do
                local cb = Byte(EncBody, j + 1);
                local s0 = _bi[(stA + j) % 256 + 1];
                local s1 = _bi[(stB + s0) % 256 + 1];
                local k = (s0 + s1 + _wk[(stA + stB + j * 3) % 32 + 1] + j * bAdd) % 256;
                local p = BitXOR(_bi[cb + 1], k);
                out[j + 1] = chr[p];
                local nA = (stA * bMul + p + (stB % 65536) * 257 + s0 + bAdd) % 4294754393;
                local nB = (stB * bMulB + cb + (stA % 65536) * 257 + s1 + bAddB) % 4294767397;
                stA = nA;
                stB = nB;
                j = j + 1;
            end
            BodyStr = Concat(out);
        else
            local bFrom, bCreate, bRu32, bWu32, bRu8, bWu8, bRstr = _BF_[6], _BF_[8], _BF_[10], _BF_[1], _BF_[2], _BF_[12], _BF_[3];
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
                local k32 = (bxor(stA, stB) + _wk[(stA + stB + j * 3) % 32 + 1] * 65793 + s0 * _p24 + s1 * 256) % _p32;
                local pw = bxor(cw, k32);
                bWu32(_ob, j, pw);
                local nA = (stA * bMul + pw + (stB % 65536) * 257 + s0 + bAdd) % 4294754393;
                local nB = (stB * bMulB + cw + (stA % 65536) * 257 + s1 + bAddB) % 4294767397;
                stA = nA;
                stB = nB;
                j = j + 4;
            end;
            while j < bLen do
                local cb = bRu8(_ib, j);
                local s0 = _bi[(stA + j) % 256 + 1];
                local s1 = _bi[(stB + s0) % 256 + 1];
                local k = (s0 + s1 + _wk[(stA + stB + j * 3) % 32 + 1] + j * bAdd) % 256;
                local p = bxor(_bi[cb + 1], k);
                bWu8(_ob, j, p);
                local nA = (stA * bMul + p + (stB % 65536) * 257 + s0 + bAdd) % 4294754393;
                local nB = (stB * bMulB + cb + (stA % 65536) * 257 + s1 + bAddB) % 4294767397;
                stA = nA;
                stB = nB;
                j = j + 1;
            end
            BodyStr = bRstr(_ob, 0, bLen);
        end
        local cMode = BitXOR(Byte(BodyStr, 1), _mMask);
        if cMode == 1 then
            BodyStr = LZSSDecompress(Sub(BodyStr, 2));
        elseif cMode == 0 then
            BodyStr = Sub(BodyStr, 2);
        else
            error('DGM')
        end
    end
    local Pos = 1;
    local BodyLen = #BodyStr;
    local BodyBuf = HasBuf and _BF_[6](BodyStr) or nil;
    local _bRu8, _bRu16, _bRu32, _bWu32, _bRstr, _bRf64, _fBuf;
    if BodyBuf then _bRu8, _bRu16, _bRu32, _bWu32, _bRstr, _bRf64 = _BF_[2], _BF_[16], _BF_[10], _BF_[1], _BF_[3], _BF_[4]; _fBuf = _bRf64 and (true and _hcNk[16] or _BF_[8](8)) or nil; end;
    local _nb = {};
    local gBits32, gBits8, gBits16, gVar, gInt, gFloat, gString, gSizet;
    gVar = function()
        local b = gBits8();
        if b < 254 then return b;
        elseif b == 254 then return gBits16();
        else return gBits32(); end;
    end;
    gFloat = function(cIdx)
        local Left, Right;
        if true then
            local prof = MyCid % 4;
            local sMul = (prof == 0) and 17 or ((prof == 1) and 29 or ((prof == 2) and 43 or 59));
            local sAdd = (prof == 0) and 37 or ((prof == 1) and 71 or ((prof == 2) and 113 or 157));
            local nst = ((BlobSeed or 0) + (BlobSeedB or 0) * KP_[31] + MyCid * KP_[52] + cIdx * KP_[20] + prof * 9973) % 4294754393;
            if BodyBuf then
                if Pos + 7 > BodyLen then error('DGM') end
                local p0 = Pos - 1;
                _nb[1], _nb[2], _nb[3], _nb[4], _nb[5], _nb[6], _nb[7], _nb[8] = _bRu8(BodyBuf, p0), _bRu8(BodyBuf, p0 + 1), _bRu8(BodyBuf, p0 + 2), _bRu8(BodyBuf, p0 + 3), _bRu8(BodyBuf, p0 + 4), _bRu8(BodyBuf, p0 + 5), _bRu8(BodyBuf, p0 + 6), _bRu8(BodyBuf, p0 + 7);
                Pos = Pos + 8;
            else
                local r0, r1, r2, r3, r4, r5, r6, r7 = Byte(BodyStr, Pos, Pos + 7);
                if not r7 then error('DGM') end
                Pos = Pos + 8;
                _nb[1], _nb[2], _nb[3], _nb[4], _nb[5], _nb[6], _nb[7], _nb[8] = r0, r1, r2, r3, r4, r5, r6, r7;
            end;
            local _invNd = 1 / 1024;
            for b = 0, 7 do
                local _q = (nst - (nst % 1024)) * _invNd;
                local mk = (WB_INV_[((_q + b * sMul) % 256) + 1] + WB_KEY_[((nst + b) % 32) + 1]) % 256;
                _nb[b + 1] = BitXOR(_nb[b + 1], mk);
                nst = (nst * KP_[48] + mk + b + sAdd) % 4294754393;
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
    gBits32 = function()
        if BodyBuf then
            if Pos + 3 > BodyLen then error('DGM') end
            local v = _bRu32(BodyBuf, Pos - 1);
            Pos = Pos + 4;
            return v;
        end;
        local W, X, Y, Z = Byte(BodyStr, Pos, Pos + 3);
        if not Z then error('DGM') end
        Pos = Pos + 4;
        return (Z*POW2_[24]) + (Y*65536) + (X*256) + W;
    end;
    gBits16 = function()
        if BodyBuf then
            if Pos + 1 > BodyLen then error('DGM') end
            local v = _bRu16(BodyBuf, Pos - 1);
            Pos = Pos + 2;
            return v;
        end;
        local W, X = Byte(BodyStr, Pos, Pos + 1);
        if not X then error('DGM') end
        Pos = Pos + 2;
        return (X*256) + W;
    end;
    gInt = function(cIdx, nB)
        local v;
        if true then
            local prof = MyCid % 4;
            local sMul = (prof == 0) and 17 or ((prof == 1) and 29 or ((prof == 2) and 43 or 59));
            local sAdd = (prof == 0) and 37 or ((prof == 1) and 71 or ((prof == 2) and 113 or 157));
            local nst = ((BlobSeed or 0) + (BlobSeedB or 0) * KP_[31] + MyCid * KP_[52] + cIdx * KP_[20] + prof * 9973) % 4294754393;
            local _invNd = 1 / 1024;
            if nB == 2 then
                local r0, r1;
                if BodyBuf then
                    if Pos + 1 > BodyLen then error('DGM') end;
                    r0, r1 = _bRu8(BodyBuf, Pos - 1), _bRu8(BodyBuf, Pos);
                    Pos = Pos + 2;
                else
                    r0, r1 = Byte(BodyStr, Pos, Pos + 1);
                    if not r1 then error('DGM') end;
                    Pos = Pos + 2;
                end;
                local _q0 = (nst - (nst % 1024)) * _invNd;
                local m0 = (WB_INV_[(_q0 % 256) + 1] + WB_KEY_[(nst % 32) + 1]) % 256;
                r0 = BitXOR(r0, m0);
                nst = (nst * KP_[48] + m0 + sAdd) % 4294754393;
                local _q1 = (nst - (nst % 1024)) * _invNd;
                local m1 = (WB_INV_[((_q1 + sMul) % 256) + 1] + WB_KEY_[((nst + 1) % 32) + 1]) % 256;
                r1 = BitXOR(r1, m1);
                return r0 + r1 * 256;
            else
                local r0, r1, r2, r3;
                if BodyBuf then
                    if Pos + 3 > BodyLen then error('DGM') end;
                    local p0 = Pos - 1;
                    r0, r1, r2, r3 = _bRu8(BodyBuf, p0), _bRu8(BodyBuf, p0 + 1), _bRu8(BodyBuf, p0 + 2), _bRu8(BodyBuf, p0 + 3);
                    Pos = Pos + 4;
                else
                    r0, r1, r2, r3 = Byte(BodyStr, Pos, Pos + 3);
                    if not r3 then error('DGM') end;
                    Pos = Pos + 4;
                end;
                _nb[1], _nb[2], _nb[3], _nb[4] = r0, r1, r2, r3;
                for b = 0, 3 do
                    local _q = (nst - (nst % 1024)) * _invNd;
                    local mk = (WB_INV_[((_q + b * sMul) % 256) + 1] + WB_KEY_[((nst + b) % 32) + 1]) % 256;
                    _nb[b + 1] = BitXOR(_nb[b + 1], mk);
                    nst = (nst * KP_[48] + mk + b + sAdd) % 4294754393;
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
    gString = function(Len)
        if (not Len) then
            Len = gSizet();
            if (Len == 0) then
                return '';
            end;
        end;
        if (Pos + Len - 1) > BodyLen then error('DGM') end
        local Res = BodyBuf and _bRstr(BodyBuf, Pos - 1, Len) or Sub(BodyStr, Pos, Pos + Len - 1);
        Pos = Pos + Len;
        return Res;
    end;
    gBits8 = function()
        if BodyBuf then
            if Pos > BodyLen then error('DGM') end
            local F = _bRu8(BodyBuf, Pos - 1);
            Pos = Pos + 1;
            return F;
        end;
        local F = Byte(BodyStr, Pos);
        if not F then error('DGM') end
        Pos = Pos + 1;
        return F;
    end;
    gSizet = gVar;

    local Instrs = {};
    local Functions = {};
	local Lines = {};
    local Chunk = 
	{
		[9] = Lines,
		[16] = Functions,
		[2] = Instrs
	};
	local ConstCount = gVar()
    local Consts = {}

	if BodyBuf then
		local p0 = Pos - 1;
		local _bb, _bl = BodyBuf, BodyLen;
		for Idx = 1, ConstCount do
			if p0 >= _bl then error('DGM') end;
			local _ct = _bRu8(_bb, p0); p0 = p0 + 1;
			local Cons;
			if _ct == 5 then
				Pos = p0 + 1;
				Cons = gInt(Idx, 2);
				p0 = Pos - 1;
			elseif _ct == 1 then
				Pos = p0 + 1;
				Cons = gInt(Idx, 4);
				p0 = Pos - 1;
			elseif _ct == 8 then
				if p0 + 6 > _bl then error('DGM') end;
				local RawS = _bRstr(_bb, p0, 6); p0 = p0 + 6;
				Cons = { [5]=RawS, [1]=MyCid, [2]=Idx, [ZI_ST_TAG]=true };
			elseif _ct == 6 then
				if p0 + 7 > _bl then error('DGM') end;
				local RawS = _bRstr(_bb, p0, 7); p0 = p0 + 7;
				Cons = { [5]=RawS, [1]=MyCid, [2]=Idx, [ZI_ST_TAG]=true };
			elseif _ct == 3 then
				if p0 >= _bl then error('DGM') end;
				local _sl = _bRu8(_bb, p0); p0 = p0 + 1;
				if _sl == 254 then
					if p0 + 2 > _bl then error('DGM') end;
					_sl = _bRu16(_bb, p0); p0 = p0 + 2;
				elseif _sl == 255 then
					if p0 + 4 > _bl then error('DGM') end;
					_sl = _bRu32(_bb, p0); p0 = p0 + 4;
				end;
				if _sl == 0 then Cons = '';
				else
					if p0 + _sl > _bl then error('DGM') end;
					local RawS = _bRstr(_bb, p0, _sl); p0 = p0 + _sl;
					Cons = true and { [5]=RawS, [1]=MyCid, [2]=Idx, [ZI_ST_TAG]=true } or RawS;
				end;
			elseif _ct == 2 then
				if p0 >= _bl then error('DGM') end;
				local _sl = _bRu8(_bb, p0); p0 = p0 + 1;
				if _sl == 254 then
					if p0 + 2 > _bl then error('DGM') end;
					_sl = _bRu16(_bb, p0); p0 = p0 + 2;
				elseif _sl == 255 then
					if p0 + 4 > _bl then error('DGM') end;
					_sl = _bRu32(_bb, p0); p0 = p0 + 4;
				end;
				if p0 + _sl > _bl then error('DGM') end;
				local RawS = _sl == 0 and '' or _bRstr(_bb, p0, _sl); p0 = p0 + _sl;
				Cons = { [5]=RawS, [1]=MyCid, [2]=Idx, [ZI_ST_TAG]=2 };
			elseif _ct == 0 then
				Pos = p0 + 1;
				Cons = gFloat(Idx);
				p0 = Pos - 1;
			elseif _ct == 7 then
				if p0 >= _bl then error('DGM') end;
				Cons = (_bRu8(_bb, p0) ~= 0); p0 = p0 + 1;
			end;
			Consts[Idx] = Cons;
		end;
		Pos = p0 + 1;
	else
		for Idx=1, ConstCount do 
			local Type =gBits8();
			local Cons;
		
		if(Type==5) then Cons = gInt(Idx, 2);
		elseif(Type==3) then
			local RawS = gString();
			if true and #RawS > 0 then
				Cons = { [5]=RawS, [1]=MyCid, [2]=Idx, [ZI_ST_TAG]=true };
			else
				Cons = RawS;
			end;
		elseif(Type==6) then
			local RawS = gString(7);
			Cons = { [5]=RawS, [1]=MyCid, [2]=Idx, [ZI_ST_TAG]=true };
		elseif(Type==0) then Cons = gFloat(Idx);
		elseif(Type==2) then
			local RawS = gString();
			Cons = { [5]=RawS, [1]=MyCid, [2]=Idx, [ZI_ST_TAG]=2 };
		elseif(Type==7) then Cons = (gBits8() ~= 0);
		elseif(Type==1) then Cons = gInt(Idx, 4);
		elseif(Type==8) then
			local RawS = gString(6);
			Cons = { [5]=RawS, [1]=MyCid, [2]=Idx, [ZI_ST_TAG]=true };
		end;
			
			Consts[Idx] = Cons;
		end;
	end;
    Chunk[11] = Consts;
do
								local _icnt = gVar();
								local _opS = (KP_[30]) % 512;
								local _opSt = KP_[33];
								local _dl = _DLUT;
								if HasBuf and HasB32 then
									local bRu8, bRu16, bRu32 = _BF_[2], _BF_[16], _BF_[10];
									local bxor = B32Xor;
									local _inv16 = 1 / 65536;
									local p0 = Pos - 1;
									local _bb = BodyBuf;
									local _bl = BodyLen;
									for Idx=1,_icnt do
										if p0 >= _bl then error('DGM') end;
										local _di = _dl[bRu8(_bb, p0)]; p0 = p0 + 1;
										if _di then
											local Type, m1, m2, m3, _cm, _oh = _di[1], _di[2], _di[3], _di[4], _di[5], _di[6];
											local _en, _a, _b, _c;
											if _oh then
												if p0 >= _bl then error('DGM') end;
												local _op = _oh + bRu8(_bb, p0); p0 = p0 + 1;
												_en = bxor(bxor(_op, _opS), (Idx * _opSt) % 512);
												if m1 == 1 then
													if p0 + 2 > _bl then error('DGM') end;
													_a = Consts[bRu16(_bb, p0)]; p0 = p0 + 2;
												else
													if p0 >= _bl then error('DGM') end;
													_a = bRu8(_bb, p0); p0 = p0 + 1;
												end;
												if Type == 0 then
													if m2 == 1 then
														if p0 + 2 > _bl then error('DGM') end;
														_b = Consts[bRu16(_bb, p0)]; p0 = p0 + 2;
													else
														if p0 >= _bl then error('DGM') end;
														_b = bRu8(_bb, p0); p0 = p0 + 1;
													end;
													if m3 == 1 then
														if p0 + 2 > _bl then error('DGM') end;
														_c = Consts[bRu16(_bb, p0)]; p0 = p0 + 2;
													else
														if p0 >= _bl then error('DGM') end;
														_c = bRu8(_bb, p0); p0 = p0 + 1;
													end;
												else
													if p0 + 2 > _bl then error('DGM') end;
													_b = bRu16(_bb, p0); p0 = p0 + 2;
													if m2 == 1 then _b = Consts[_b] end;
													if Type == 3 then
														if m3 == 1 then
															if p0 + 2 > _bl then error('DGM') end;
															_c = Consts[bRu16(_bb, p0)]; p0 = p0 + 2;
														else
															if p0 >= _bl then error('DGM') end;
															_c = bRu8(_bb, p0); p0 = p0 + 1;
														end;
													end;
												end;
											else
												if p0 + 4 > _bl then error('DGM') end;
												local _oa = bRu32(_bb, p0); p0 = p0 + 4;
												local _op = _oa % 65536;
												_a = (_oa - _op) * _inv16;
												_en = bxor(bxor(_op, _opS), (Idx * _opSt) % 512);
												if (Type == 0) then
													if p0 + 4 > _bl then error('DGM') end;
													local _bc = bRu32(_bb, p0); p0 = p0 + 4;
													_b = _bc % 65536;
													_c = (_bc - _b) * _inv16;
												elseif(Type==1) then
													if p0 + 4 > _bl then error('DGM') end;
													_b = bRu32(_bb, p0); p0 = p0 + 4;
												elseif(Type==2) then
													if p0 + 4 > _bl then error('DGM') end;
													_b = bRu32(_bb, p0) - 65536; p0 = p0 + 4;
												elseif(Type==3) then
													if p0 + 6 > _bl then error('DGM') end;
													_b = bRu32(_bb, p0) - 65536;
													_c = bRu16(_bb, p0 + 4);
													p0 = p0 + 6;
												end;
												if (m1 == 1) then _a = Consts[_a] end;
												if (m2 == 1) then _b = Consts[_b] end;
												if (m3 == 1) then _c = Consts[_c] end;
											end;
											Instrs[Idx] = { [3]=_en, [1]=_a, [4]=_b, [5]=_c, [2]=_cm };
										end;
									end;
									Pos = p0 + 1;
								else
									for Idx=1,_icnt do
										local Descriptor = Byte(BodyStr, Pos); if not Descriptor then error('DGM') end; Pos = Pos + 1;
										local _di = _dl[Descriptor];
										if _di then
											local Type, m1, m2, m3, _cm, _oh = _di[1], _di[2], _di[3], _di[4], _di[5], _di[6];
											local _en, _a, _b, _c;
											if _oh then
												local _ol = Byte(BodyStr, Pos); if not _ol then error('DGM') end; Pos = Pos + 1;
												_en = BitXOR(BitXOR(_oh + _ol, _opS), (Idx * _opSt) % 512);
												if m1 == 1 then
													local x0, x1 = Byte(BodyStr, Pos, Pos + 1); if not x1 then error('DGM') end; Pos = Pos + 2;
													_a = Consts[x0 + x1 * 256];
												else
													_a = Byte(BodyStr, Pos); if not _a then error('DGM') end; Pos = Pos + 1;
												end;
												if Type == 0 then
													if m2 == 1 then
														local x0, x1 = Byte(BodyStr, Pos, Pos + 1); if not x1 then error('DGM') end; Pos = Pos + 2;
														_b = Consts[x0 + x1 * 256];
													else
														_b = Byte(BodyStr, Pos); if not _b then error('DGM') end; Pos = Pos + 1;
													end;
													if m3 == 1 then
														local x0, x1 = Byte(BodyStr, Pos, Pos + 1); if not x1 then error('DGM') end; Pos = Pos + 2;
														_c = Consts[x0 + x1 * 256];
													else
														_c = Byte(BodyStr, Pos); if not _c then error('DGM') end; Pos = Pos + 1;
													end;
												else
													local x0, x1 = Byte(BodyStr, Pos, Pos + 1); if not x1 then error('DGM') end; Pos = Pos + 2;
													_b = x0 + x1 * 256;
													if m2 == 1 then _b = Consts[_b] end;
													if Type == 3 then
														if m3 == 1 then
															local c0, c1 = Byte(BodyStr, Pos, Pos + 1); if not c1 then error('DGM') end; Pos = Pos + 2;
															_c = Consts[c0 + c1 * 256];
														else
															_c = Byte(BodyStr, Pos); if not _c then error('DGM') end; Pos = Pos + 1;
														end;
													end;
												end;
											else
												local e0, e1, a0, a1 = Byte(BodyStr, Pos, Pos + 3);
												if not a1 then error('DGM') end;
												Pos = Pos + 4;
												_en = BitXOR(BitXOR(e0 + e1 * 256, _opS), (Idx * _opSt) % 512);
												_a = a0 + a1 * 256;
												if (Type == 0) then
													local b0, b1, c0, c1 = Byte(BodyStr, Pos, Pos + 3); if not c1 then error('DGM') end; Pos = Pos + 4;
													_b = b0 + b1 * 256;
													_c = c0 + c1 * 256;
												elseif(Type==1) then
													local b0, b1, b2, b3 = Byte(BodyStr, Pos, Pos + 3); if not b3 then error('DGM') end; Pos = Pos + 4;
													_b = b0 + b1 * 256 + b2 * 65536 + b3 * POW2_[24];
												elseif(Type==2) then
													local b0, b1, b2, b3 = Byte(BodyStr, Pos, Pos + 3); if not b3 then error('DGM') end; Pos = Pos + 4;
													_b = (b0 + b1 * 256 + b2 * 65536 + b3 * POW2_[24]) - 65536;
												elseif(Type==3) then
													local b0, b1, b2, b3, c0, c1 = Byte(BodyStr, Pos, Pos + 5); if not c1 then error('DGM') end; Pos = Pos + 6;
													_b = (b0 + b1 * 256 + b2 * 65536 + b3 * POW2_[24]) - 65536;
													_c = c0 + c1 * 256;
												end;
												if (m1 == 1) then _a = Consts[_a] end;
												if (m2 == 1) then _b = Consts[_b] end;
												if (m3 == 1) then _c = Consts[_c] end;
											end;
											Instrs[Idx] = { [3]=_en, [1]=_a, [4]=_b, [5]=_c, [2]=_cm };
										end;
									end;
								end;
							end;for Idx=1,gVar() do local cLen=gVar();if (ChildPos+cLen-1)>#Subtree then error('DGM') end;Functions[Idx-1]=Sub(Subtree,ChildPos,ChildPos+cLen-1);ChildPos=ChildPos+cLen;end;do local pr=gBits8();local kr=gBits8();local cf=gBits8();if pr>0 then Chunk[3]=pr-1 end;if kr>0 then Chunk[14]=kr-1 end;if cf%2==1 then Chunk[8]=true end;if Floor(cf/2)%2==1 then Chunk[10]=true end;Chunk[7]={gBits32(),gBits32(),gBits32(),gBits32(),[9]=gBits8()};if kr>0 then Chunk[7][5]=gBits32();Chunk[7][6]=gBits32();Chunk[7][7]=gBits32();Chunk[7][8]=gBits32();end;local _pp=gBits16();if _pp>0 then local _pb,_pe,_pu,_ps,_pc2=gBits8(),gBits8(),gBits16(),gBits8(),gBits8();Chunk[6]={_pp,_pb,_pe,_pu~=65535 and _pu or nil,_ps,_pc2};end;end;Chunk[1] = gBits8();BodyBuf=nil;BodyStr=nil;if MyCid==1 then _rootBytes=nil end;return Chunk;end;
  do local _t = {407, 894, 'ee523uc2v'}; local _s = (_t[1] * 299 + _t[2] + #_t[3]) % 58309; if _s == -1 then RT_[5] = _s end; end;
  do local _ch = function(_u, _v) return ((_u or 0) * 939 + (_v or 5944)) % 58309 end; local _r = _ch(RT_[5] % 256, #('appum8s')); if _r < 0 then _cw = _r end; end;
  do
  local _kTmA, _kTmB, _kTx1, _kTx2, _kTx3, _kTx4 = KP_[116], KP_[39], KP_[104], KP_[91], KP_[77], KP_[35];
  _chkWit = function(_zd1,chB,force,chA)
    if force or _cw == 0 or (_ctk % 50176 == 0) then
      local ok, w = _atPingFn();
      if not ok or Type(w) ~= 'number' then _cw = 34746;
      elseif not _bsOk then _cw = (w + 20375) % 60679;
      else
        _cw = w;
        if not _chkH0() then _cw = (w + 33947) % 60679; end;
        if _envBad ~= 0 then _cw = (_cw + _envBad) % 60679; end;
      end;
    elseif _ctk % 256 == 0 then
      local _hc = _atW[7];
      if _hc ~= nil and (TypeOf == nil or TypeOf(_hc) ~= _atW[8] or _hc[_atW[9]] ~= true) then
        _cw = (_cw + 33947) % 60679;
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
    return (_b0 * _kTx1 + _b1 * _kTx2 + _b2 * _kTx3 + _b3 * _kTx4 + _cw * 13 + BitXOR(_a, _b)) % 60679;
  end;
  end;
  do
  local _kMx1, _kMx2 = KP_[29], KP_[44];
  local _kA0, _kA1, _kA2, _kA3, _kA4, _kA5, _kA6 = KP_[17], KP_[69], KP_[3], KP_[105], KP_[38], KP_[70], KP_[84];
  local _kB0, _kB1, _kB2, _kB3, _kB4, _kB5, _kB6 = KP_[85], KP_[60], KP_[24], KP_[49], KP_[115], KP_[37], KP_[103];
  local _loM, _hiM = POW2_[22], POW2_[22];
  local _rlM, _htM, _hs1, _hs2, _hs3 = POW2_[6], POW2_[2], POW2_[2], POW2_[10], POW2_[18];
  local _iLoM, _i256, _i65536, _iHs1, _iHs2, _iHs3 = 1 / _loM, 0.00390625, 1 / 65536, 1 / _hs1, 1 / _hs2, 1 / _hs3;
  _mx = function(_zd2,k2,k1,_zd1,acc)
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
    local ma = (s0*_kA0+s1*_kA1+s2*_kA2+s3*_kA3+s4*_kA4+(x0%60679)*_kA5+(x1%60679)*_kA6) % POW2_[29];
    local mb = (s0*_kB0+s1*_kB1+s2*_kB2+s3*_kB3+s4*_kB4+(x0%60679)*_kB5+(x1%60679)*_kB6) % POW2_[29];
    return ma, mb;
  end;
  end;
  _VMC = function(_zd1,_zd2,a8,a2,mode,a7,a4,a6,a1,a3,a5)
      if 28344 < mode then
      if 40149 < mode then
      if 53613 < mode then
      if (mode + 8011) == 61711 then
        local _p5 = _cl5C[a6];
        local _e5 = _p5 and _p5[a4];
        if _e5 and _e5[1] == a1 and _e5[2] == a2 and _e5[3] == a3 and _e5[4] == a5 and _e5[5] == a8 and _cw == _cl5Cw and _cw ~= 0 then
          return _e5[6];
        end;
        local _w = _chkWit(52827,a4,false,a3);
        if _cw ~= _cl5Cw then _cl5C = Setmetatable({}, {['__mo'..'de']='k'}); _cl5Cw = _cw; end;
        local _ma, _mb = _mx(12024,a4,a3,27172,a2);
        local _bp = (BitXOR(a1, (a3 * KP_[78] + a4 * KP_[114] + _ma * KP_[7] + KP_[73] + _w * 29) % POW2_[29]) - _mb) % POW2_[29];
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
          local _ct = ((a5 * KP_[10] + (CIdx + 1) * KP_[9] + CSalt * KP_[72] + _ma * KP_[6] + _bind * KP_[67] + _tok * KP_[59]) % 15574919) + 2;
          local _c = a6[CIdx];
          if Type(_c) == 'string' then
            local _cs = (RT_[9] + a3 * KP_[110] + (CIdx + 1) * KP_[58] + CSalt * KP_[4] + _ct * KP_[82] + _mb * KP_[108] + _bind * KP_[43] + _tok * KP_[112]) % 4294754393;
            local _csB = (KP_[102] + a3 * KP_[45] + (CIdx + 1) * KP_[76] + CSalt * KP_[5] + _ct * KP_[2] + _ma * KP_[11] + _bind * KP_[56] + _tok * KP_[19] + (RT_[2] % 4294767397)) % 4294767397;
            _c = a7(_csB,_ct,24389,_c,_cs);
          end;
          local _ck = ((a3 * KP_[34] + (CIdx + 1) * KP_[42] + CSalt * KP_[40] + _c[1] * KP_[66] + _mbx * KP_[54] + _bind * KP_[75] + _tok * KP_[64]) % 63299) + 1;
          local _pfn = _mkPf(17959,BitXOR(BitXOR(_mbx, _bind % POW2_[29]), _tok % POW2_[29]),a5,36602,a3);
          if _cw ~= 0 then
            if _cw ~= _matCw then _matC = Setmetatable({}, {['__mo'..'de']='k'}); _matCw = _cw; end;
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
      elseif BitXOR(mode, 33731) == 30123 then
        local _eLo, _eHi, _pa, _pk, _pc, _pfn = a1 or 0, a2 or 0, a3 or 0, a4 or 1, a5 or 1, a6;
        if _cw == _tokCw and _cw ~= 0 and _pfn then
          local _tb = _tokC[_pfn];
          local _te = _tb and _tb[_pc];
          if _te and _te[1] == _eLo and _te[2] == _eHi and _te[3] == _pa and _te[4] == _pk then
            _callTok = _te[5];
            return;
          end;
        end;
        local _ma, _mb = _mx(11721,_pc,_pk,17073,_pa % RT_[12]);
        local _pf = _pfn(_pc, _pk, BitXOR(_ma, _mb) % 65536);
        local _w = _chkWit(33068,_pc,false,_pk);
        local _wk = WB_KEY_[((_pk + _pc) % 32) + 1];
        local _msk = (BitXOR(_ma, _mb) + (_pf % POW2_[29]) + _pk * KP_[47] + _pc * KP_[98] + _wk * 60679 + _w * 131) % POW2_[29];
        local _tkv = BitXOR(_eLo + _eHi * 65536, _msk);
        if _cw ~= 0 and _pfn then
          if _cw ~= _tokCw then _tokC = Setmetatable({}, {['__m'..'ode']='k'}); _tokCw = _cw; end;
          local _tb = _tokC[_pfn]; if not _tb then _tb = {}; _tokC[_pfn] = _tb; end;
          _tb[_pc] = {_eLo, _eHi, _pa, _pk, _tkv};
        end;
        _callTok = _tkv;
      end;
      else
      if (mode + 2021) == 53956 then
        return _mkSt(a3,47767,a1,a2,51526);
      elseif BitXOR(mode, 26497) == 46828 then
        local _v, _slRaw, _pk, _pa, _sk = a1, a2 or 0, a3 or 0, a4 or 0, a5 or 0;
        local _ps = (a6 and a6[1] or 0) % 61553;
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
        local _skM, _pkM = _sk % 61553, _pk % 61553;
        local _w = _chkWit(47833,_fp,false,(_fp + (_sk % 65536)) % 65536);
        local _rm11 = _robMix((_fp * 13 + _pk * 7 + _ps) % 61553);
        local _rmA, _rmB = _rm11 % 61553, _rm11 % 64381;
        local _pma, _pmb = _mx(5382,_pk,(_sl + _subSl * 7) % 65536,6019,(_pa + _sk * 17 + _ps) % RT_[12]);
        local _pmx = BitXOR(_pma, _pmb) % 61553;
        local _sp = _hcNk[1];
        local _hl = _hcNk[2];
        local _sA, _sB;
        if _hl and _hl[1] == _v and _hl[2] == _pk and _hl[3] == _sk and _hl[4] == _ps and _hl[5] == _cw and _cw ~= 0 then
          _sA, _sB = _hl[6], _hl[7];
        else
          local _hA, _hB;
          if _tv == 'string' then
            local _ln = #_v;
            _hA = (_fp * 131 + _w * 257 + _ln * 977 + _pkM * 19 + _skM * 13 + _rmA * 7 + 1931) % 4190237;
            _hB = (_fp * 263 + _w * 137 + _ln * 521 + _ps * 23 + _ps * 17 + _rmB * 11 + 4099) % 4185343;
            for _i = 1, _ln do
              local _b = Byte(_v, _i);
              local _wk = WB_KEY_[((_hA + _i) % 32) + 1];
              local _sb = WB_INV_[((_b + _wk + _i * 13) % 256) + 1];
              local _sb2 = WB_INV_[((BitXOR(_b, _sb) + (_hB % 256)) % 256) + 1];
              _hA = (_hA * 131 + _sb * 257 + _b + _i * 17) % 4190237;
              _hB = (_hB * 197 + _sb2 * 193 + _sb + _i * 29) % 4185343;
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
            _hA = (_fp * 257 + _w * 193 + _ng * 7919 + _pkM * 29 + _skM * 19 + _rmA * 7 + 5381) % 4190237;
            _hB = (_fp * 173 + _w * 311 + _ex * 37 + _ps * 31 + _ps * 23 + _rmB * 11 + 8191) % 4185343;
            for _i = 1, 9 do
              local _b = _nb[_i];
              local _wk = WB_KEY_[((_hA + _i) % 32) + 1];
              local _sb = WB_INV_[((_b + _wk + _i * 23) % 256) + 1];
              local _sb2 = WB_INV_[((BitXOR(_b, _sb) + (_hB % 256)) % 256) + 1];
              _hA = (_hA * 137 + _sb * 257 + _b + _i * 31) % 4190237;
              _hB = (_hB * 199 + _sb2 * 193 + _sb + _i * 41) % 4185343;
            end;
          else
            local _bv = _v and 202 or 51;
            local _s0 = WB_INV_[((_bv + WB_KEY_[((_fp + 5) % 32) + 1]) % 256) + 1];
            local _s1 = WB_INV_[((BitXOR(_bv, _s0) + (_w % 256)) % 256) + 1];
            _hA = (_fp * 389 + _w * 131 + _s0 * 977 + _s1 * 257 + _bv * 19 + _pkM * 37 + _skM * 29 + _rmA * 7 + 1237) % 4190237;
            _hB = (_fp * 419 + _w * 173 + _s1 * 887 + _s0 * 193 + _bv * 29 + _ps * 41 + _ps * 31 + _rmB * 11 + 2341) % 4185343;
          end;
          local _spSt = (_hA + _hB * 7 + _w * 13 + _skM * 19 + _rmA * 3 + _fp * 11 + _pk * 5) % 4190237;
          do
            local _tA, _wi, _wkT, _bx = _hcNk[4], WB_INV_, WB_KEY_, BitXOR;
            local _i = 0;
            while _i < 1536 do
              local _o = _i * 8;
              local _tb0 = _tA[((_spSt + _i * 339 + _fp) % 8192) + 1];
              local _sb0 = _wi[((_tb0 + _wkT[((_i + _fp) % 32) + 1] + (_spSt % 256)) % 256) + 1];
              local _pv0 = 0;
              if _i ~= 0 then _pv0 = _sp[((_spSt + _i * 97 + 414) % _o) + 1] end;
              _spSt = (_spSt * 141 + _sb0 * 257 + _tb0 * 17 + (_pv0 % 64381) * 13 + _i * 838 + _rmB) % 4190237;
              local _w1 = (_bx(_spSt, _pv0 % 65536) * 37 + _sb0 * 131 + _i * 19 + _rmA) % 4190237;
              local _w2 = (_w1 * 73 + _spSt + _tb0 * 257 + (_pv0 % 256) * 17 + _rmB) % 4185343;
              local _w3 = (_w2 * 19 + _w1 + _sb0 * 7 + _i * 31 + _rmA) % 4190237;
              local _w4 = (_bx(_w3, _w1 % 65536) * 41 + _w2 + _tb0 * 131 + _rmB) % 4190237;
              local _w5 = (_w4 * 53 + _w3 + _sb0 * 193 + _i * 29 + _rmA) % 4185343;
              local _w6 = (_w5 * 67 + _w4 + (_pv0 % 65536) * 23 + _rmB) % 4190237;
              local _w7 = (_w6 * 29 + _w5 + _sb0 * 17 + _tb0 * 31 + _rmA) % 4190237;
              _sp[_o + 1], _sp[_o + 2], _sp[_o + 3], _sp[_o + 4] = _spSt, _w1, _w2, _w3;
              _sp[_o + 5], _sp[_o + 6], _sp[_o + 7], _sp[_o + 8] = _w4, _w5, _w6, _w7;
              _spSt = _w7;
              _i = _i + 1;
            end;
            for _r = 1, 251 do
              local _idxA = ((_hA + _hB + _r * 17) % 12288) + 1;
              local _idxB = (((_idxA - 1) + 1675 + (_hB % 3061)) % 12288) + 1;
              local _svA, _svB = _sp[_idxA], _sp[_idxB];
              local _tb = _tA[((_hA + _hB + _svA + _fp * 17 + _r * 339) % 8192) + 1];
              local _f0 = _wi[((_hA + _w + _tb + (_svA % 256) + _r * 29) % 256) + 1];
              local _f1 = _wi[((_hB + _wkT[((_fp + _pk + _r * 7) % 32) + 1] + _f0 + (_svB % 256)) % 256) + 1];
              _hA = (_bx(_hA, (_f1 * 131 + (_svA % 61553) + _r * 17) % 4190237) * 45 + _f0 * 61553 + _f1 * 257 + _tb * 131 + (_svB % 61553) * 61 + _w * 17 + _skM * 13 + _rmA + _r * 119) % 4190237;
              _hB = (_bx(_hB, (_f0 * 197 + (_svB % 61553) + _r * 29) % 4185343) * 33 + _f1 * 61553 + _f0 * 193 + _tb * 257 + (_svA % 61553) * 67 + _w * 23 + _skM * 17 + _rmB + _r * 93) % 4185343;
              _sp[_idxA] = (_svA + _hA + _f0 * 131 + _r * 838) % 4190237;
              _sp[_idxB] = (_bx(_svB, _hB % 65536) + _f1 * 257 + _tb) % 4185343;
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
        local _qA = (_sA + (_pma % 4190237) + _sl * 193 + _subSl * 131 + _pmx * 17) % 4190237;
        local _qB = (_sB + (_pmb % 4185343) + _sl * 317 + _subSl * 257 + _pmx * 29) % 4185343;
        do
          local _tA, _wi, _bx = _hcNk[4], WB_INV_, BitXOR;
          for _sq = 1, 32 do
            local _qiA = (_qA + _qB + _sq * 17 + _slM * 17) % 12288;
            local _qiB = (_qiA + 1675 + (_qB % 3061) + _slB * 29) % 12288;
            local _qvA, _qvB = _sp[_qiA + 1], _sp[_qiB + 1];
            local _qt = _tA[((_qA + _qB + _qvA + _slM * 13 + _sq * 339) % 8192) + 1];
            local _qf0 = _wi[((_qA + _qt + (_qvA % 256) + _sq * 31 + (_slM % 256)) % 256) + 1];
            local _qf1 = _wi[((_qB + _qf0 + (_qvB % 256) + _sq * 37 + ((_pmx + _sl) % 256)) % 256) + 1];
            _qA = (_bx(_qA, (_qf1 * 131 + (_qvA % 61553) + _sq * 17) % 4190237) * 45 + _qf0 * 61553 + _qf1 * 257 + (_qvB % 61553) * 61 + (_pma % 61553) * 19 + _slM * 23 + _sq * 119) % 4190237;
            _qB = (_bx(_qB, (_qf0 * 197 + (_qvB % 61553) + _sq * 29) % 4185343) * 33 + _qf1 * 61553 + _qf0 * 193 + (_qvA % 61553) * 67 + (_pmb % 61553) * 23 + _slB * 31 + _sq * 93) % 4185343;
          end;
        end;
        local _res11 = _qA * POW2_[22] + _qB;
        if _cok and _cw ~= 0 then
          if _cw ~= _hc11Cw or _hc11Tot >= 15970 then _hc11C = {}; _hc11Tot = 0; _hc11Cw = _cw; _hcNk[10] = _hc11C; _hcNk[11] = _cw; end;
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
      else
      if 33949 < mode then
      if (mode + 6378) == 40459 then
        local _fn = a1;
        local _bs0 = (a2 * KP_[83] + a3 * KP_[14] + (a4[1] % 59627) + _chkWit(8780,a3,false,a2) * 13) % 59627;
        local _hx = '84037cd6a251e9fb';
        local _hb = {};
        for _i = 0, 2 do
          local _bv = _tByte((_bs0 + _i * 197) % 8192);
          local _hi = Floor(_bv / 16) + 1;
          local _lo = (_bv % 16) + 1;
          _hb[_i * 2 + 1] = Sub(_hx, _hi, _hi);
          _hb[_i * 2 + 2] = Sub(_hx, _lo, _lo);
        end;
        local _sd = _bs0;
        Gsub(Concat(_hb), '('..'%x'..'%x)', function(_p)
          local _v = Byte(_p, 1) * 19 + Byte(_p, 2);
          _sd = (_sd * 131 + WB_INV_[((_v + _sd) % 256) + 1] + _v) % 59627;
          return '';
        end);
        return Setmetatable({}, {
          ['__m'..'etatable'] = false,
          __add = function(_, _rhs) return _fn(_sd, _rhs) end,
          __mul = function(_, _rhs) return _fn(((_rhs or 0) + 17) % 59627, _sd) end,
          __concat = function(_, _rhs) return _fn(_sd, ToNumber(Tostring(_rhs)) or #Tostring(_rhs)) end,
        });
      elseif BitXOR(mode, 57836) == 32057 then
        local _w = _chkWit(29871,a5,false,a4);
        local _cm = a1[2];
        local _oa, _ob = _mx(51888,a5,a4,36698,a3 % RT_[12]);
        local _om = (BitXOR(_oa, _ob) + WB_KEY_[((a4 + a5) % 32) + 1] * 257 + a6 + _w * 31) % 65536;
        local _fCmp = (_cm >= 32);
        local _fA = (_cm % 2) == 1;
        local _fBa = (_cm % 4) >= 2;
        local _fBs = (not _fBa) and ((_cm % 32) >= 16);
        local _fC = (_cm % 8) >= 4;
        local _mA, _mBa, _mBs, _mC;
        if a7 == 2 then
          if _fA then _mA = BitXOR(_ob % 65536, (a6 * 3) % 65536) end;
          if _fBa then _mBa = BitXOR(_oa % 65536, ((_ob - _ob % 256) * 0.00390625) % 65536);
          elseif _fBs then _mBs = (BitXOR((_oa + _ob + a6 * 13) % POW2_[29], (_oa - _oa % 32) * 0.03125) % (POW2_[18] - 1)) + 1; end;
          if _fC then _mC = BitXOR(_oa % 65536, a6) end;
        elseif a7 == 0 then
          if _fA then _mA = _oa % 65536 end;
          if _fBa then _mBa = BitXOR(((_oa - _oa % 256) * 0.00390625) % 65536, ((_ob - _ob % 16) * 0.0625) % 65536);
          elseif _fBs then _mBs = ((BitXOR(_oa, (_ob * 3) % POW2_[29]) + a6) % (POW2_[18] - 1)) + 1; end;
          if _fC then _mC = _ob % 65536 end;
        elseif a7 == 3 then
          if _fA then _mA = BitXOR(((_oa - _oa % 16) * 0.0625) % 65536, _ob % 65536) end;
          if _fBa then _mBa = BitXOR(BitXOR(_ob % 65536, ((_oa - _oa % 1024) * 0.0009765625) % 65536), a6);
          elseif _fBs then _mBs = ((BitXOR(_oa, _ob) + a6 * 19 + (_ob - _ob % 64) * 0.015625) % (POW2_[18] - 1)) + 1; end;
          if _fC then _mC = BitXOR(((_ob - _ob % 32) * 0.03125) % 65536, _oa % 65536) end;
        else
          if _fA then _mA = BitXOR(_oa % 65536, a6) end;
          if _fBa then _mBa = BitXOR(BitXOR(((_ob - _ob % 256) * 0.00390625) % 65536, ((_oa - _oa % 8) * 0.125) % 65536), a6);
          elseif _fBs then _mBs = ((BitXOR(_ob, (_oa * 5) % POW2_[29]) + a6 * 7) % (POW2_[18] - 1)) + 1; end;
          if _fC then _mC = BitXOR(_ob % 65536, (a6 * 5) % 65536) end;
        end;
        if _fCmp then
          if _fA then a2[1] = BitXOR(a1[1], _mA % 256) else a2[1] = a1[1] end;
          if _fBa then a2[4] = BitXOR(a1[4], _mBa % 256);
          elseif _fBs then a2[4] = (a1[4] - (_mBs % 65536)) % 65536;
          else a2[4] = a1[4]; end;
          if _fC then a2[5] = BitXOR(a1[5], _mC % 256) else a2[5] = a1[5] end;
        else
          if _fA then a2[1] = BitXOR(a1[1], _mA) else a2[1] = a1[1] end;
          if _fBa then a2[4] = BitXOR(a1[4], _mBa);
          elseif _fBs then a2[4] = a1[4] - _mBs;
          else a2[4] = a1[4]; end;
          if _fC then a2[5] = BitXOR(a1[5], _mC) else a2[5] = a1[5] end;
        end;
        return _om, a2;
      end;
      else
      if BitXOR(mode, 52609) == 18716 then
        if (a1 == 1 and (not Rawequal(a2, a3) or not _rqRaw(a2, a3))) or not _chkH0() then
          _envBad = 23333;
          RT_[9] = (RT_[9] + 23333) % 4294754393;
          _cw = (_cw + 23333) % 60679;
        end;
      end;
      end;
      end;
      else
      if 4614 < mode then
      if 12498 < mode then
      if (mode + 3993) == 28040 then
        local _w = _chkWit(42413,a3,false,a2);
        local _pf = a5(a4, a2, a3);
        local _xo, _st = Xpcall(function()
          local function _u2()
            Error('awF:' .. Tostring((a2 + a3 * KP_[53] + a4 * KP_[25]) % 4294754393) .. ':' .. Tostring(_w), 0);
          end;
          _u2();
        end, function(_em)
          local _s = Tostring(_em);
          local _p1 = Find(_s, ':', 1, true);
          local _p2 = _p1 and Find(_s, ':', _p1 + 1, true);
          if not _p2 then return 0 end;
          local _v1 = ToNumber(Sub(_s, _p1 + 1, _p2 - 1)) or 0;
          local _v2 = ToNumber(Sub(_s, _p2 + 1)) or 0;
          return (_v1 + (_pf % 4294754393) + _v2 * KP_[74]) % 4294754393;
        end);
        if _xo or Type(_st) ~= 'number' then _st = 0 end;
        local _n4 = #a1;
        if HasBuf then
          local _b4 = BufCreate(_n4);
          for _i = 1, _n4 do
            local _b = Byte(a1, _i);
            local _m = (Floor(_st / 512) + WB_KEY_[(_st + _i) % 32 + 1] + _i * 43) % 256;
            local _p = BitXOR(WB_INV_[_b + 1], _m);
            BufWriteU8(_b4, _i - 1, _p);
            _st = (_st * KP_[113] + _p + _b + KP_[80]) % 4294754393;
          end;
          return BufReadStr(_b4, 0, _n4);
        end;
        local _o = {};
        local _chr = CHR_;
        for _i = 1, _n4 do
          local _b = Byte(a1, _i);
          local _m = (Floor(_st / 512) + WB_KEY_[(_st + _i) % 32 + 1] + _i * 43) % 256;
          local _p = BitXOR(WB_INV_[_b + 1], _m);
          _o[_i] = _chr[_p];
          _st = (_st * KP_[113] + _p + _b + KP_[80]) % 4294754393;
        end;
        return Concat(_o);
      elseif BitXOR(mode, 34580) == 59820 then
        local _v, _sl, _pk, _pa, _sk = a1, a2 or 0, a3 or 0, a4 or 0, a5 or 0;
        local _ps = (a6 and a6[1] or 0) % 60679;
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
          _h = (_sl * 103 + _ln * 1005 + 579) % 536549989;
          local _lim = _ln < 64 and _ln or 64;
          for _i = 1, _lim do
            _h = (_h * 103 + Byte(_v, _i) + _i * 21) % 536549989;
          end;
          if _ln > 64 then
            _h = (_h * 103 + Byte(_v, _ln) + 6865) % 536549989;
          end;
        elseif _tv == 'number' then
          if _v ~= _v or _v == 1/0 or _v == -1/0 then
            _h = (_sl * 913 + 78) % 536549989;
          elseif _v == 0 then
            _h = (_sl * 239 + 799) % 536549989;
          else
            local _ng = (_v < 0) and 1 or 0;
            local _av = (_ng == 1) and -_v or _v;
            if _av < 1e-300 or _av >= 1e308 then
              _h = (_sl * 913 + 78) % 536549989;
            else
              local _m, _e = Frexp(_av);
              local _p32 = POW2_[32];
              local _sc = _m * (_p32 * POW2_[21]);
              local _lo = _sc % _p32;
              local _hi = Floor(_sc / _p32);
              local _ex = _e + 2048;
              _h = (_sl * 239 + (_lo % 60679) * 369 + (Floor(_lo / 60679) % 60679) * 473 + (_hi % 60679) * 1971 + _ex * 6195 + _ng * 130431 + 799) % 536549989;
            end;
          end;
        elseif _tv == 'boolean' then
          _h = (_sl * 253 + (_v and 81913 or 31795)) % 536549989;
        else
          _h = (_sl * 913 + 78) % 536549989;
        end;
        local _sma, _smb = _mx(11663,_pk,_sl,56062,(_pa + _sk * 13 + _ps) % RT_[12]);
        local _res10 = (_h + _chkWit(8183,(_pk + _ps) % 65536,false,(_sl + (_sk % 65536)) % 65536) * 19 + BitXOR(_sma, _smb)) % 536549989;
        if _cok and _cw ~= 0 then
          if _cw ~= _hc10Cw or _hc10Tot >= 15970 then _hc10C = {}; _hc10Tot = 0; _hc10Cw = _cw; end;
          local _m0 = _hc10C[_sl];
          if not _m0 then _m0 = {[_hcNk]=0}; _hc10C[_sl] = _m0;
          elseif not _m0[_v] and _m0[_hcNk] >= 1024 then _hc10Tot = _hc10Tot - _m0[_hcNk]; _m0 = {[_hcNk]=0}; _hc10C[_sl] = _m0; end;
          local _ex0 = _m0[_v];
          if _ex0 then _ex0[1]=_pk; _ex0[2]=_pa; _ex0[3]=_sk; _ex0[4]=_ps; _ex0[5]=_res10;
          else _m0[_hcNk] = _m0[_hcNk] + 1; _hc10Tot = _hc10Tot + 1; _m0[_v] = {_pk, _pa, _sk, _ps, _res10}; end;
        end;
        return _res10;
      end;
      else
      if 8242 < mode then
      if (mode + 2275) == 12672 then
        local _bs = a3[5];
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
        local _w = _chkWit(10022,a5,false,a4);
        if _cw ~= _cffCw or _hcNk[3] >= 2048 then _cffC = Setmetatable({}, {['__mo'..'de']='k'}); _hcNk[3] = 0; _cffCw = _cw; _hcNk[8] = _cffC; _hcNk[9] = _cw; _ce = nil; end;
        local _ma, _mb;
        if _is88 then
          local _acc88 = (a1 + _k1) % RT_[12];
          local _ma0, _mb0 = _mx(19319,a5,a4,47893,_acc88);
          local _ka0, _kb0 = _mx(27520,a4,a5,14299,_k2 % RT_[12]);
          local _xa0, _xb0 = _mx(35072,BitXOR(_mb0, _kb0) % 65536,BitXOR(_ma0, _ka0) % 65536,39206,(_acc88 + _k2) % RT_[12]);
          _ma, _mb = BitXOR(_ma0, _xa0), BitXOR(_mb0, _xb0);
        else
          _ma, _mb = _mx(64098,a5,a4,3375,a1);
        end;
        local _pf = a6(a5, _ma, _mb);
        local _wk = WB_KEY_[((a4 + a5) % 32) + 1];
        local _wi = WB_INV_[((_ma + a5) % 256) + 1];
        local _st = (BitXOR(_ma, _mb) + _wk * KP_[55] + _wi * 37 + _w * 13) % 4294754393;
        local _off = 0; local _pow = 1;
        for _j = 0, 5 do
          local _cb = Byte(_bs, _j + 1);
          local _m = (Floor(_st / 64) + WB_KEY_[(_st + _j) % 32 + 1] + _j * 55) % 256;
          local _p = BitXOR(WB_INV_[_cb + 1], _m);
          _off = _off + _p * _pow;
          _pow = _pow * 256;
          _st = (_st * 131 + _p + _cb + 17) % 4294754393;
        end;
        local _mk = (_ma * KP_[68] + _mb * KP_[81] + _wk * KP_[32] + _wi * KP_[50] + (_pf % 4294754393) + RT_[2] + RT_[5] + _w * KP_[74]) % RT_[12];
        local _sm = (BitXOR(_ma, _mb) + (_pf % POW2_[29]) + _wk * 257 + _wi * 131 + (RT_[2] % POW2_[29]) + _w * 53) % POW2_[29];
        local _rA, _rS = (_mk + _off) % RT_[12], BitXOR(a2, _sm);
        if _cw == _cffCw and _cw ~= 0 then
          if _ce then _ce[1]=a1; _ce[2]=a2; _ce[3]=a4; _ce[4]=a5; _ce[5]=a6; _ce[6]=_rA; _ce[7]=_rS; _ce[8]=_k1; _ce[9]=_k2; _ce[10]=not _is88;
          else _hcNk[3] = _hcNk[3] + 1; _cffC[a3] = {a1, a2, a4, a5, a6, _rA, _rS, _k1, _k2, not _is88}; end;
        end;
        return _rA, _rS;
      elseif BitXOR(mode, 32671) == 20301 then
        return _mx(24814,a3,a2,58004,a1);
      end;
      else
      if BitXOR(mode, 19287) == 27493 then
        local _pk, _ct, _pfn, _pi = a1 or 1, a2 or 1, a3, a4 or 0;
        local _sk = (_pi >= 4 and _pi < 8) and (a5 or 0) or 0;
        local _w = _chkWit(19575,_ct,false,_pk + _pi * 17);
        local _rm = _robMix((_pk * 19 + _ct * 7 + _pi * 131) % 60679);
        local _pf = _pfn(_ct, _pk, (_pi * 131 + 7 + _sk) % 65536);
        local _ma, _mb = _mx(39775,(_pfn[1] + _sk) % 65536,_pk,26819,(_ct + _pi * 9973 + _sk) % RT_[12]);
        local _wk = WB_KEY_[((_pk + _ct + _pi * 7) % 32) + 1];
        return ((_pf % 4294754393) + BitXOR(_ma, _mb) + _pk * KP_[18] + _ct * KP_[13] + _sk * KP_[87] + _rm * KP_[111] + _wk * 60679 + _w * KP_[74] + _pi * 280827) % 4294754393;
      end;
      end;
      end;
      else
      if (mode + 3093) == 6829 then
        return _chkWit(11272,a2,a3 == 1,a1);
      elseif BitXOR(mode, 21063) == 16449 then
        return _mkPf(20787,a1,a3,53233,a2);
      end;
      end;
      end;
  end;
  do
  local _rmCnt = 0;
  local _rmBuf = BufCreate(4);
  local _rmQ = {{180,172,183,185},{175,170,194,195},{188,184,167,193},{166,170,161,195},{180,184,175,185},{174,185,182,187},{180,182,188,190},{170,173,198,199}};
  local _rmR = {10647,13023,9547,11809,4299,9245,497,10079,9159,19835,415,63,4589,9357,8945,8767,4327,12013,429,13029,5061,8981,19765,12215};
  local _rmE = {{_dc(BitXOR(RT_[2],RT_[9]),{36,46,36,40},19334,BitXOR(RT_[5],RT_[9]),60720),_dc(BitXOR(RT_[2],RT_[9]),{208},60816,BitXOR(RT_[5],RT_[9]),16345)},{_dc(BitXOR(RT_[2],RT_[9]),{218,168,143,218,167,91,191,161,60,185,1,209,17},17671,BitXOR(RT_[5],RT_[9]),6570),_dc(BitXOR(RT_[2],RT_[9]),{164,234,245,43,78,7,90,244},46358,BitXOR(RT_[5],RT_[9]),40477)},{_dc(BitXOR(RT_[2],RT_[9]),{109,80,26,50,89,63,74,82,108,162,144,108,115},40498,BitXOR(RT_[5],RT_[9]),8277),_dc(BitXOR(RT_[2],RT_[9]),{20,25,128,159,247,199,65,219,81,242},37061,BitXOR(RT_[5],RT_[9]),48096)},{_dc(BitXOR(RT_[2],RT_[9]),{213,27,181,206,207,55,55,245},53173,BitXOR(RT_[5],RT_[9]),16924),_dc(BitXOR(RT_[2],RT_[9]),{56,167,241,180,59},28938,BitXOR(RT_[5],RT_[9]),25633)},{_dc(BitXOR(RT_[2],RT_[9]),{32,227,238,52,104,30,212,225,197},6366,BitXOR(RT_[5],RT_[9]),15409),_dc(BitXOR(RT_[2],RT_[9]),{166,136,111,36,230,14},17299,BitXOR(RT_[5],RT_[9]),55448)},{_dc(BitXOR(RT_[2],RT_[9]),{221,140,196,132,78,143,234,205},318,BitXOR(RT_[5],RT_[9]),28318),_dc(BitXOR(RT_[2],RT_[9]),{120,142,107,89,220},48650,BitXOR(RT_[5],RT_[9]),36408)},{_dc(BitXOR(RT_[2],RT_[9]),{98,71,242,42,81,191,212,167},13076,BitXOR(RT_[5],RT_[9]),25940),_dc(BitXOR(RT_[2],RT_[9]),{113,154,115,204},32810,BitXOR(RT_[5],RT_[9]),15950)},{_dc(BitXOR(RT_[2],RT_[9]),{190,142,215,69,195,96,201,194,6},46462,BitXOR(RT_[5],RT_[9]),6728),_dc(BitXOR(RT_[2],RT_[9]),{146,237,170,230},35146,BitXOR(RT_[5],RT_[9]),49240)},{_dc(BitXOR(RT_[2],RT_[9]),{13,74,34,89,248,135,13,238,255,213,181,217,26,173,4,159,166,166,52},51837,BitXOR(RT_[5],RT_[9]),53670),_dc(BitXOR(RT_[2],RT_[9]),{93,11,107,246,158},34047,BitXOR(RT_[5],RT_[9]),24382)},{_dc(BitXOR(RT_[2],RT_[9]),{8,108,10,103,0,181,76,237},11708,BitXOR(RT_[5],RT_[9]),22351),_dc(BitXOR(RT_[2],RT_[9]),{243,188,5,211,70,255},13428,BitXOR(RT_[5],RT_[9]),56335)},{_dc(BitXOR(RT_[2],RT_[9]),{223,194,93,195,70,182,184,39},23522,BitXOR(RT_[5],RT_[9]),10631),_dc(BitXOR(RT_[2],RT_[9]),{95,50,166,144,53},34744,BitXOR(RT_[5],RT_[9]),57653)},{_dc(BitXOR(RT_[2],RT_[9]),{51,190,138,41,229,218,208,231,83,90,200,213,111},12682,BitXOR(RT_[5],RT_[9]),3044),_dc(BitXOR(RT_[2],RT_[9]),{143,49,109,26,235,109,47,217,106,102,192,252},64093,BitXOR(RT_[5],RT_[9]),17085)},{_dc(BitXOR(RT_[2],RT_[9]),{129,33,214,203,93,80,166,144},22408,BitXOR(RT_[5],RT_[9]),23599),_dc(BitXOR(RT_[2],RT_[9]),{254,3,143,236,41,224,193,246},31139,BitXOR(RT_[5],RT_[9]),17435)},{_dc(BitXOR(RT_[2],RT_[9]),{99,226,203,23,145,64,199,29},64754,BitXOR(RT_[5],RT_[9]),12945),_dc(BitXOR(RT_[2],RT_[9]),{42,224,149,150},45458,BitXOR(RT_[5],RT_[9]),36956)}};
  local _rmV3, _rmCF, _rmC3, _rmEN = _baseEnv[_dc(BitXOR(RT_[2],RT_[9]),{65,143,74,105,121,3,223},57121,BitXOR(RT_[5],RT_[9]),8228)], _baseEnv[_dc(BitXOR(RT_[2],RT_[9]),{186,109,39,20,21,117},51883,BitXOR(RT_[5],RT_[9]),53935)], _baseEnv[_dc(BitXOR(RT_[2],RT_[9]),{154,156,10,35,144,175},24969,BitXOR(RT_[5],RT_[9]),695)], _baseEnv[_dc(BitXOR(RT_[2],RT_[9]),{104,150,60,135},60536,BitXOR(RT_[5],RT_[9]),9942)];
  local _fWf32, _fBsw, _fClz, _fRrt = buffer[_dc(BitXOR(RT_[2],RT_[9]),{184,65,224,121,113,75,162,255},36129,BitXOR(RT_[5],RT_[9]),63586)], bit32[_dc(BitXOR(RT_[2],RT_[9]),{70,247,139,72,203,3,136,41},51800,BitXOR(RT_[5],RT_[9]),33253)], bit32[_dc(BitXOR(RT_[2],RT_[9]),{46,185,45,62,58,155,166},42386,BitXOR(RT_[5],RT_[9]),50460)], bit32[_dc(BitXOR(RT_[2],RT_[9]),{26,149,38,56,197,177,81},21445,BitXOR(RT_[5],RT_[9]),47091)];
  local _kCr, _kDt, _kMg, _kFm, _kPw, _kFr, _kTh, _kVl = _dc(BitXOR(RT_[2],RT_[9]),{239,188,79,62,163},25797,BitXOR(RT_[5],RT_[9]),3923), _dc(BitXOR(RT_[2],RT_[9]),{47,29,160},11507,BitXOR(RT_[5],RT_[9]),10695), _dc(BitXOR(RT_[2],RT_[9]),{169,116,220,66,40,120,52,193,242},26583,BitXOR(RT_[5],RT_[9]),64714), _dc(BitXOR(RT_[2],RT_[9]),{128,185,5,242,3,150,109,6,9,62},55145,BitXOR(RT_[5],RT_[9]),51263), _dc(BitXOR(RT_[2],RT_[9]),{173,25,114,224,244,237,42,182,255,180,187,132,214,103,146,149,135},59783,BitXOR(RT_[5],RT_[9]),14970), _dc(BitXOR(RT_[2],RT_[9]),{149,212,4,249,232,172,197},54274,BitXOR(RT_[5],RT_[9]),5301), _dc(BitXOR(RT_[2],RT_[9]),{129,179,185,146,184},4428,BitXOR(RT_[5],RT_[9]),42991), _dc(BitXOR(RT_[2],RT_[9]),{120,115,10,35,235},46415,BitXOR(RT_[5],RT_[9]),48469);
  local _chkOpRt;
  _chkOpRt = function()
    if Type(Dbg) ~= 'table' or Type(Dbg.info) ~= 'function' then return true end;
    local _e1, _e2;
    local _lv2 = 23 - 21;
    local _mt = {
      __eq = function() _e1 = Dbg.info(_lv2, 'f'); return false end,
      __concat = function() _e2 = Dbg.info(_lv2, 'f'); return '' end,
    };
    local _a, _b = Setmetatable({}, _mt), Setmetatable({}, _mt);
    if (_a == _b) or ((_a .. _b) ~= '') then return false end;
    return _rqRaw(_e1, _chkOpRt) and _rqRaw(_e2, _chkOpRt);
  end;
  _robMix = function(_sd)
    local _swp = (not _chkH0()) and 18429 or 0;
    if _swp ~= 0 then
      _envBad = (_envBad + _swp) % 60679;
      _cw = (_cw + _swp) % 60679;
      _rmCw = -1;
    end;
    local _s = Floor(_sd or 0) % 61909;
    if _s < 0 then _s = _s + 61909 end;
    if _swp == 0 and _cw == _rmCw and _cw ~= 0 then
      local _hit = _rmC[_s];
      if _hit ~= nil then return _hit end;
    end;
    if _swp == 0 and not _chkOpRt() then
      _swp = 18429;
      _envBad = (_envBad + _swp) % 60679;
      _cw = (_cw + _swp) % 60679;
      _rmCw = -1;
    end;
    local _m = _s % 4;
    local _raw = 0;
    if _m == 3 then
      local _c3 = _rmC3[_kFr]((_s * 7 + 17) % 256, (_s * 11 + 14) % 256, (_s * 35 + 9) % 256);
      local _hx = _c3[_kTh](_c3);
      local _h = 37;
      for _i = 1, #_hx do _h = (_h * 181 + Byte(_hx, _i) + _i * 35) % 61909 end;
      local _ei = _rmE[(_s % 14) + 1];
      local _ev = _rmEN[_ei[1]][_ei[2]][_kVl];
      _raw = (_h * 579 + _ev * 661 + (_s % 14) * 139) % 536123099;
    elseif _m == 2 then
      local _ri = _s % 24;
      local _rc = BitXOR(_rmR[_ri + 1], 3359);
      local _rv = {};
      for _k = 1, 9 do _rv[_k] = (_rc % 3) - 1; _rc = Floor(_rc / 3); end;
      local _tx = (_s % 27) - 13;
      local _ty = (Floor(_s / 27) % 27) - 13;
      local _tz = (Floor(_s / 729) % 27) - 13;
      local _px = (_s % 19) - 9;
      local _py = (Floor(_s / 19) % 19) - 9;
      local _pz = (Floor(_s / 361) % 19) - 9;
      local _cf = _rmCF[_kFm](_rmV3.new(_tx, _ty, _tz), _rmV3.new(_rv[1], _rv[2], _rv[3]), _rmV3.new(_rv[4], _rv[5], _rv[6]), _rmV3.new(_rv[7], _rv[8], _rv[9]));
      local _pw = _cf[_kPw](_cf, _rmV3.new(_px, _py, _pz));
      local function _fs(n) local v = Floor(n + 0.5); return ((v % 61909) + 61909) % 61909; end;
      _raw = (_fs(_pw.X) * 461 + _fs(_pw.Y) * 401 + _fs(_pw.Z) * 283 + _ri * 81) % 536123099;
    elseif _m == 1 then
      local _q = _rmQ[(_s % 8) + 1];
      local _b0 = (_s % 15) - 7; if _b0 == 0 then _b0 = 2 end;
      local _b1 = (Floor(_s / 15) % 15) - 7; if _b1 == 0 then _b1 = -3 end;
      local _b2 = (Floor(_s / 225) % 15) - 7; if _b2 == 0 then _b2 = 5 end;
      local _va = _rmV3.new(_q[1] - 176, _q[2] - 176, _q[3] - 176);
      local _vb = _rmV3.new(_b0, _b1, _b2);
      local _vc = _va[_kCr](_va, _vb);
      local _vd = _va[_kDt](_va, _vb);
      local function _fs(n) local v = Floor(n + 0.5); return ((v % 61909) + 61909) % 61909; end;
      _raw = (Floor(_va[_kMg] + 0.5) * 665 + _fs(_vc.X) * 839 + _fs(_vc.Y) * 991 + _fs(_vc.Z) * 793 + _fs(_vd) * 173) % 536123099;
    else
      local _sg = (_s % 2 == 0) and 1 or -1;
      local _f = (_sg * ((_s % 251) * 2 + 3)) / 16;
      _fWf32(_rmBuf, 0, _f);
      local _bt = BufReadU32(_rmBuf, 0);
      local _sw = _fBsw(_bt);
      local _clz = _fClz(_sw);
      local _rr = _fRrt(_bt, (_s % 23) + 3);
      _raw = ((_sw % 61909) * 95 + (_rr % 61909) * 795 + _clz * 811) % 536123099;
    end;
    local _res = (_raw * 11941 + _s * 42049 + 26133 + _swp) % 536123099;
    if _swp == 0 and _cw ~= 0 then
      if _cw ~= _rmCw or _rmCnt >= 256 then _rmC = {}; _rmCnt = 0; _rmCw = _cw; end;
      if _rmC[_s] == nil then _rmCnt = _rmCnt + 1; end;
      _rmC[_s] = _res;
    end;
    return _res;
  end;
  end;

Wrap = function(_zd2,Chunk,PFn,Upvalues,_zd1,Env,CTag,PKey)
	local _wd = {};
	local _wf;

	_wf = function(...)
		local _cTok = _callTok; _callTok = 0;
		if not _wd[1] then
			if Type(Chunk) == 'function' then
				Chunk, PKey, CTag, PFn = Chunk(Upvalues, _cTok);
			end;
			_wd[1] = Chunk[2];
			_wd[2] = Chunk[16];
			_wd[3] = Chunk[1];
			_wd[5] = Chunk[3];
			_wd[6] = Chunk[11];
			_wd[7] = Chunk[14];
			if Chunk[8] then _pureFn[_wf] = true end;
			local _pm0 = Chunk[6];
			_wd[8] = _pm0;
			_wd[9] = _pm0 and _pm0[1] or 0;
		end;
		local _ctkV = Chunk[10] and _cTok or 0;
		_VMC(63203,31028,nil,Env,33949,nil,nil,nil,CTag,_rootEnv,nil);
		local Instr, Proto, Params, PathReg, KeyReg, CPool, _preMeta, _prePc = _wd[1], _wd[2], _wd[3], _wd[5], _wd[7], _wd[6], _wd[8], _wd[9];
		local _c1=_wd[10];if not _c1 or _c1[4]~=_cw or _cw==0 then local _c0=_protoC[Chunk];if _c0 and _c0[1]==PKey and _c0[2]==CTag and _c0[3]==PFn and _c0[4]==_cw and _cw~=0 then _c1=_c0;else local _mk=(Chunk[7] and {(Chunk[7][1]+_VMC(3301,25131,nil,CTag,8242,nil,0,nil,PKey,PFn,0))%4294754393,(Chunk[7][2]+_VMC(23587,45606,nil,CTag,8242,nil,1,nil,PKey,PFn,0))%4294754393,(Chunk[7][3]+_VMC(25864,49290,nil,CTag,8242,nil,2,nil,PKey,PFn,0))%4294754393,(Chunk[7][4]+_VMC(6035,64786,nil,CTag,8242,nil,3,nil,PKey,PFn,0))%4294754393,[9]=BitXOR(Chunk[7][9],_VMC(33972,12004,nil,CTag,8242,nil,8,nil,PKey,PFn,0)%256)} or nil);_c1={PKey,CTag,PFn,_cw,_mk,PFn(CTag,PKey,13)%65536,(CTag+PKey+PFn[1])%4,{},nil,nil,nil,KP_[41],KP_[106],KP_[46],KP_[100],nil,nil};if _cw~=0 then _protoC[Chunk]=_c1;end;end;_wd[10]=_c1;end;local _mK0,_pDSalt,_cProf,_ctxC,_kPS,_kDM,_kDB,_kSB=_c1[5],_c1[6],_c1[7],_c1[8],_c1[12],_c1[13],_c1[14],_c1[15];local _rt5=RT_[12];_ctk=_ctk+1;local _lt=512-(_ctk%512);if _lt==512 then _lt=1 end;local _dt,_eg;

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
			if PathReg then local _ps=PFn[1];local _ax=BitXOR(RT_[5],RT_[2]);local _pf0=PFn(CTag,PKey,_ax%65536);local _ea,_eb=_VMC(18022,3155,nil,PKey,12498,nil,nil,nil,(CTag+_ps)%RT_[12],(_ax+_ps)%65536,nil);local _rm0=_robMix((PKey*131+CTag*17+(_ps%60679))%60679);Stk[PathReg]=(_pf0+_ea+_eb*137+WB_KEY_[((PKey+CTag+_ps)%32)+1]*60679+WB_INV_[((PKey*13+CTag*7+_ps*3)%256)+1]*16473263+(RT_[2]%1040929)+_rm0*KP_[23]+_ctkV*KP_[47])%RT_[12];end;
		end;
		local _needSnap = (_prePc > 0 and _c1 and _c1[10] == nil) and true or false;
		local _needT1 = (KeyReg and _mKeys and not _mKeys[5] and Chunk[7] and Chunk[7][5]) and true or false;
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
				if _needT1 then local _skv=Stk[KeyReg];if _skv~=nil then SKey=_skv;if _c1[9]==SKey and _cw==_c1[4] and _cw~=0 and _mK0[5] then _mKeys[5],_mKeys[6],_mKeys[7],_mKeys[8]=_mK0[5],_mK0[6],_mK0[7],_mK0[8];else local _k5=(Chunk[7][5]+_VMC(55226,7709,nil,CTag,8242,nil,4,nil,PKey,PFn,SKey))%4294754393;local _k6=(Chunk[7][6]+_VMC(57885,44079,nil,CTag,8242,nil,5,nil,PKey,PFn,SKey))%4294754393;local _k7=(Chunk[7][7]+_VMC(38416,58527,nil,CTag,8242,nil,6,nil,PKey,PFn,SKey))%4294754393;local _k8=(Chunk[7][8]+_VMC(29662,62515,nil,CTag,8242,nil,7,nil,PKey,PFn,SKey))%4294754393;_mKeys[5]=_k5;_mKeys[6]=_k6;_mKeys[7]=_k7;_mKeys[8]=_k8;if _cw==_c1[4] and _cw~=0 then _mK0[5]=_k5;_mK0[6]=_k6;_mK0[7]=_k7;_mK0[8]=_k8;_c1[9]=SKey;end;end;_needT1=false;end;end;
				if _dt then _dt[3]=_dt[3]+1;if _dt[3]>512 or _cw~=_c1[4] or _cw==0 then _dt=nil;end;end;if _eg then if InstrPoint~=_eg[3] or _eg[4]>14 or _cw~=_c1[4] or _cw==0 then _eg=nil;else _eg[3]=-1;end;end;_trk=_needSnap or _needT1 or (_dt~=nil) or (_eg~=nil);
			end;
			PAcc		= PathReg and Stk[PathReg] or 0;
			_lt=_lt-1;if _lt<=0 then local _st=512-_lt;_ctk=_ctk+_st;_lt=512-(_ctk%512);if (_ctk%50176)<_st then _VMC(38666,694,nil,PKey,3736,nil,nil,nil,_ctk,1,nil) elseif _atW[7]~=nil and (TypeOf==nil or TypeOf(_atW[7])~=_atW[8] or _atW[7][_atW[9]]~=true) then _cw=(_cw+33947)%60679;end;end;
			local _hit;local _ce=_ctxC[InstrPoint];if _ce and _cw==_c1[4] and _cw~=0 and (_ce[1]==false or _ce[1]==PAcc) then local _fn=_ce[6];if _fn==4 then if _cw==_hcNk[9] and (not _ce[10] or _cw==_coCw) then Stk[PathReg]=_ce[7];InstrPoint=_ce[8]-_cw;_lt=_lt-_ce[9];_hit=true;else _ce[6]=nil;_ce[12]=nil;_ce[14]=nil;_ce[15]=nil;Enum,DT,DS,Inst=_ce[2],_ce[3],_ce[4],_ce[5];end;elseif _fn==1 then InstrPoint=_ce[7];_hit=true;elseif _fn==2 then local _fa=_ce[7];local _fs=Stk[_fa+2];local _fi=Stk[_fa]+_fs;Stk[_fa]=_fi;if (_fs>0 and _fi<=Stk[_fa+1]) or (_fs<=0 and _fi>=Stk[_fa+1]) then InstrPoint=_ce[8];Stk[_fa+3]=_fi;end;_hit=true;elseif _fn==3 then local _fa,_fb,_fc=_ce[7],_ce[8],_ce[9];local _fcb=_fa+2;local _fit=Stk[_fa];if Type(_fit)~='function' then local _fmt=_hcNk[20](_fit);if Type(_fmt)=='table' and _fmt['__it'..'er']~=nil then local _nf,_ns,_ni=_fmt[Char(95)..'_iter'](_fit);Stk[_fa],Stk[_fa+1],Stk[_fcb]=_nf,_ns,_ni;_fit=_nf;elseif Type(_fit)=='table' and (Type(_fmt)~='table' or _fmt['_'..'_call']==nil) then Stk[_fa+1]=_fit;Stk[_fcb]=nil;_fit=_hcNk[19];Stk[_fa]=_fit;end;end;if _fc==2 then local _r1,_r2=_fit(Stk[_fa+1],Stk[_fcb]);Stk[_fcb+1]=_r1;Stk[_fcb+2]=_r2;if _r1~=nil then Stk[_fcb]=_r1;InstrPoint=_fb;else InstrPoint=InstrPoint+1;end;else local _r1=_fit(Stk[_fa+1],Stk[_fcb]);Stk[_fcb+1]=_r1;if _r1~=nil then Stk[_fcb]=_r1;InstrPoint=_fb;else InstrPoint=InstrPoint+1;end;end;_hit=true;elseif _fn==6 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ce[7]] end;elseif _fn==5 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return end;elseif _fn and _mKeys and _mKeys[_ce[10]]==_ce[11] then local _ma0,_mb0,_mc0=_ce[7],_ce[8],_ce[9];local _mop=_fn[1];if _mop==204 then local _mp1,_mp2=_fn[2],_fn[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_ma0],Stk[_mc0] elseif _mp2==1 then _mlv=_ma0;if not _ce[14] then if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,38619,PFn,PKey);if _ce[1]~=false and Type(_mlv)~='table' then _ce[7]=_mlv;_ce[14]=true end else _ce[14]=true end end;_mrv=Stk[_mc0] elseif _mp2==2 then _mlv=Stk[_ma0];_mrv=_mc0;if not _ce[14] then if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,59984,PFn,PKey);if _ce[1]~=false and Type(_mrv)~='table' then _ce[9]=_mrv;_ce[14]=true end else _ce[14]=true end end else _mlv=_ma0;_mrv=_mc0;if not _ce[14] then local _ok2=true;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,26585,PFn,PKey);if _ce[1]~=false and Type(_mlv)~='table' then _ce[7]=_mlv else _ok2=false end end;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,37012,PFn,PKey);if _ce[1]~=false and Type(_mrv)~='table' then _ce[9]=_mrv else _ok2=false end end;if _ok2 then _ce[14]=true end end end;local _mok;if _mp1==5 then _mok=(_mlv==_mrv) elseif _mp1==3 then _mok=(_mlv~=_mrv) elseif _mp1==2 then _mok=(_mlv<_mrv) elseif _mp1==0 then _mok=(_mlv<=_mrv) elseif _mp1==4 then _mok=not (_mlv<=_mrv) else _mok=not (_mlv<_mrv) end;if _mok then InstrPoint=InstrPoint+1 else if _dt then if (_mp2==0 or _mp2==2) and _ma0==_dt[2]+4 and _dt[4]==nil then _dt[4]=_ma0;_dt[5]=_mlv;elseif (_mp2==0 or _mp2==2) and (_ma0==_dt[2]+2 or _ma0==_dt[2]) then local _dc=_dt[6];_dc[12]=_mb0+_cw;_dc[13]=_dt[3];_dc[16]=_dt[4];_dc[17]=_dt[5];_dt=nil;else _dt=nil;end;end;InstrPoint=_mb0 end; elseif 207==_mop then local _mp1,_mp2=_fn[2],_fn[3];local _mlv,_mrv;if _mp2==0 then _mlv,_mrv=Stk[_mb0],Stk[_mc0] elseif _mp2==1 then _mlv=_mb0;if not _ce[14] then if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,37283,PFn,PKey);if _ce[1]~=false and Type(_mlv)~='table' then _ce[8]=_mlv;_ce[14]=true end else _ce[14]=true end end;_mrv=Stk[_mc0] elseif _mp2==2 then _mlv=Stk[_mb0];_mrv=_mc0;if not _ce[14] then if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,49486,PFn,PKey);if _ce[1]~=false and Type(_mrv)~='table' then _ce[9]=_mrv;_ce[14]=true end else _ce[14]=true end end else _mlv=_mb0;_mrv=_mc0;if not _ce[14] then local _ok2=true;if Type(_mlv)=='table' then _mlv=Z_(InstrPoint,SKey,PAcc,CPool,_mlv,53312,PFn,PKey);if _ce[1]~=false and Type(_mlv)~='table' then _ce[8]=_mlv else _ok2=false end end;if Type(_mrv)=='table' then _mrv=Z_(InstrPoint,SKey,PAcc,CPool,_mrv,26069,PFn,PKey);if _ce[1]~=false and Type(_mrv)~='table' then _ce[9]=_mrv else _ok2=false end end;if _ok2 then _ce[14]=true end end end;if _mp1==1 then Stk[_ma0]=_mlv+_mrv;if _eg and _mp2==0 and PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;end; elseif _mp1==0 then Stk[_ma0]=_mlv-_mrv elseif _mp1==2 then Stk[_ma0]=_mlv*_mrv elseif _mp1==5 then Stk[_ma0]=_mlv/_mrv elseif _mp1==4 then Stk[_ma0]=_mlv%_mrv else Stk[_ma0]=_mlv^_mrv end; elseif 205==_mop then local _ca1=Stk[_ma0+1]%_rt5;local _cf1=_ce[15];if _cf1 and _cw==_hcNk[9] and _cf1[1]==_ca1 and (_cf1[10] or (_cf1[8]==Stk[_ma0+2] and _cf1[9]==Stk[_ma0+3])) then Stk[_ma0+1],Stk[_ma0]=_cf1[6],_cf1[7];local _dj=_ce[12];if _dj and (_ce[16]==nil or Stk[_ce[16]]==_ce[17]) then if _eg and _cf1[10] then local _sc=_eg[2];_sc[6]=4;_sc[7]=_cf1[6];_sc[8]=_dj;_sc[9]=_eg[4]+_ce[13];_sc[10]=_eg[5];_eg=nil;end;InstrPoint=_dj-_cw;_lt=_lt-_ce[13];elseif not _dt and not _needSnap and not _needT1 then _dt={InstrPoint,_ma0,0,nil,nil,_ce};_trk=true;end;else local _cfe=_hcNk[8][_mc0];if _cfe and _cw==_hcNk[9] and _cw~=0 and _cfe[1]==_ca1 and _cfe[2]==_mb0 and _cfe[3]==PKey and _cfe[4]==InstrPoint and _cfe[5]==PFn and (_cfe[10] or (_cfe[8]==(Type(Stk[_ma0+2])=='number' and Stk[_ma0+2] or 0) and _cfe[9]==(Type(Stk[_ma0+3])=='number' and Stk[_ma0+3] or 0))) then _ce[15]=_cfe;Stk[_ma0+1],Stk[_ma0]=_cfe[6],_cfe[7];if not _dt and not _needSnap and not _needT1 then _dt={InstrPoint,_ma0,0,nil,nil,_ce};_trk=true;end;else _dt=nil;_eg=nil;Stk[_ma0+1],Stk[_ma0]=_VMC(37545,13892,Stk[_ma0+3],_mb0,10397,Stk[_ma0+2],PKey,PFn,_ca1,_mc0,InstrPoint);end;end; elseif _mop==213 then local _mp1=_fn[2];local _mtk,_mtv;if _mp1==0 then _mtk,_mtv=Stk[_mb0],Stk[_mc0] elseif _mp1==1 then _mtk=_mb0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,12092,PFn,PKey);if _ce[1]~=false and Type(_mtk)~='table' then _ce[8]=_mtk;_ce[14]=true end else _ce[14]=true end end;_mtv=Stk[_mc0] elseif _mp1==2 then _mtk=Stk[_mb0];_mtv=_mc0;if not _ce[14] then if Type(_mtv)=='table' then _mtv=Z_(InstrPoint,SKey,PAcc,CPool,_mtv,3341,PFn,PKey);if _ce[1]~=false and Type(_mtv)~='table' then _ce[9]=_mtv;_ce[14]=true end else _ce[14]=true end end else _mtk=_mb0;_mtv=_mc0;if not _ce[14] then local _ok2=true;if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,30806,PFn,PKey);if _ce[1]~=false and Type(_mtk)~='table' then _ce[8]=_mtk else _ok2=false end end;if Type(_mtv)=='table' then _mtv=Z_(InstrPoint,SKey,PAcc,CPool,_mtv,21276,PFn,PKey);if _ce[1]~=false and Type(_mtv)~='table' then _ce[9]=_mtv else _ok2=false end end;if _ok2 then _ce[14]=true end end end;Stk[_ma0][_mtk]=_mtv; elseif _mop==212 then local _mtk;if _fn[2]==1 then _mtk=_mc0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,1857,PFn,PKey);if _ce[1]~=false and Type(_mtk)~='table' then _ce[9]=_mtk;_ce[14]=true end else _ce[14]=true end end;Stk[_ma0]=Stk[_mb0][_mtk];if _eg and PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg and _mb0>=PathReg-1 then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;end; else _mtk=Stk[_mc0];Stk[_ma0]=Stk[_mb0][_mtk];if _eg and PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg and _mb0>=PathReg-1 then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;end; end; elseif 209==_mop then local _mp1=_fn[2];if _mp1==0 then Stk[_ma0]=Stk[_mb0];if _eg and PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;end; elseif _mp1==1 then local _mv=_mb0;if not _ce[14] then if Type(_mv)=='table' then _mv=Z_(InstrPoint,SKey,PAcc,CPool,_mv,49183,PFn,PKey);if _ce[1]~=false and Type(_mv)~='table' then _ce[8]=_mv;_ce[14]=true end else _ce[14]=true end end;Stk[_ma0]=_mv;if PathReg and _ma0>=PathReg-1 and _ma0~=KeyReg then if _eg then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;elseif not _dt and not _needSnap and not _needT1 and _ce[14] and _ce[1]~=false then local _ec=_ce[18] or 0;if _ec<9 then _ec=_ec+1;_ce[18]=_ec;if _ec==5 or _ec==8 then _eg={InstrPoint,_ce,InstrPoint+1,1,false};_trk=true;end;end;end;end; elseif _mp1==2 then Stk[_ma0]=Upvalues[_mb0] elseif _mp1==3 then Upvalues[_mb0]=Stk[_ma0] else Stk[_ma0]=(_mb0~=0);if _fn[3]==1 then InstrPoint=InstrPoint+1 end end; else if _mop<=203 then if _mop>200 then if 201>=_mop then if _mop==201 then local _mtv=Stk[_mb0];local _mtk;if _fn[2]==1 then _mtk=_mc0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,52309,PFn,PKey);if _ce[1]~=false and Type(_mtk)~='table' then _ce[9]=_mtk;_ce[14]=true end else _ce[14]=true end end else _mtk=Stk[_mc0] end;Stk[_ma0+1]=_mtv;Stk[_ma0]=_mtv[_mtk]; end; else if not (_mop~=203) then local _mcfn=Stk[_mb0];local _mcco=CoCreate(_mcfn);_coFn[_mcco]=_mcfn;Stk[_ma0]=_mcco; elseif not (_mop~=202) then local _co=Stk[_ma0];local _a1=Stk[_ma0+1];local _a2=Stk[_ma0+2];local _n0=_hcNk[17][_co] or 0;local _isPure=_pureFn[_coFn[_co]];local _hitCo=false;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw==_coCw and _cw~=0 then local _cc1=_hcNk[18][_co];local _sub=_cc1 and _cc1[_a2+1];local _cv=_sub and _sub[_a1];if _cv~=nil then Stk[_ma0+1]=_cv;_hitCo=true;end;end;if not _hitCo then local _ok,_v=CoResume(_co,_a1,_a2);if not _ok then Error('baM') end;_hcNk[17][_co]=_n0+1;if _isPure and _n0>=4 and (_a2==0 or _a2==1) and _a1~=nil and _a1==_a1 and _cw~=0 then if _cw~=_coCw then _hcNk[18]=Setmetatable({},{[Char(95)..'_mode']='k'});_coCw=_cw;end;local _cc1=_hcNk[18][_co];if not _cc1 then _cc1={{},{},0};_hcNk[18][_co]=_cc1;elseif _cc1[3]>=64 then _cc1[1]={};_cc1[2]={};_cc1[3]=0;end;local _sub=_cc1[_a2+1];if _sub[_a1]==nil then _cc1[3]=_cc1[3]+1;end;_sub[_a1]=_v;end;Stk[_ma0+1]=_v;end;if _hitCo and _eg and _a2==0 and PathReg and _ma0>=PathReg-1 then _eg[3]=InstrPoint+1;_eg[4]=_eg[4]+1;_eg[5]=true;end; end; end; else if _mop==199 then Stk[_ma0]=_VMC(46453,20715,nil,Stk[_mc0],24047,nil,CTag,nil,Stk[_mb0],PKey,PFn); elseif 200==_mop then local _mp1,_mtv=_fn[2],Stk[_mb0];if _mp1==1 then Stk[_ma0]=(not _mtv) elseif _mp1==2 then Stk[_ma0]=#_mtv else Stk[_ma0]=-_mtv end; end; end; else if _mop<=211 then if _mop>206 then if 211==_mop then Stk[_ma0]={}; elseif 210==_mop then local _mp1=_fn[2];if _mp1==0 then if not Stk[_ma0] then InstrPoint=_mb0 else InstrPoint=InstrPoint+1 end elseif _mp1==1 then if Stk[_ma0] then InstrPoint=_mb0 else InstrPoint=InstrPoint+1 end elseif _mp1==2 then local _mtv=Stk[_mc0];if _mtv then InstrPoint=InstrPoint+1 else Stk[_ma0]=_mtv;InstrPoint=_mb0 end else local _mtv=Stk[_mc0];if not _mtv then InstrPoint=InstrPoint+1 else Stk[_ma0]=_mtv;InstrPoint=_mb0 end end; end; else if _mop==206 then local _mkv=Stk[_mb0];for _mci=_mb0+1,_mc0 do _mkv=_mkv..Stk[_mci] end;Stk[_ma0]=_mkv; end; end; else if _mop>214 then if _mop==215 then if _mc0==1 then Stk[_ma0]=_VMC(22773,36238,nil,PKey,34081,nil,PFn,nil,Stk[_mb0],CTag,nil) elseif _mc0==2 then _VMC(14038,17386,nil,_mb0,63080,nil,PKey,PFn,_ma0,PAcc,InstrPoint) elseif _mc0==3 then _callTok=0 else Stk[_ma0]=_VMC(28571,47849,nil,CTag,51935,nil,nil,nil,PKey,PFn,nil) end; elseif _mop==216 then local _sv0=Stk[_mb0];if _fn[2]==1 and _cw==_hcNk[11] and _cw~=0 and _sv0~=nil and _sv0==_sv0 then local _hm=_hcNk[10][_mc0];local _he=_hm and _hm[_sv0];if _he and _he[1]==PKey and _he[2]==PAcc and _he[3]==SKey and _he[4]==(PFn and PFn[1] or 0)%61553 then Stk[_ma0]=_he[5] else Stk[_ma0]=_VMC(59361,35598,nil,_mc0,53613,nil,PAcc,PFn,_sv0,PKey,SKey) end else Stk[_ma0]=_VMC(42614,50432,nil,_mc0,(_fn[2]==1 and 53613 or 28344),nil,PAcc,PFn,_sv0,PKey,SKey) end; end; else if 214==_mop then local _mp1=_fn[2];if _mp1==0 then local _mtk=_mb0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,55091,PFn,PKey);if _ce[1]~=false and Type(_mtk)~='table' then _ce[8]=_mtk;_ce[14]=true end else _ce[14]=true end end;Stk[_ma0]=Env[_mtk] elseif _mp1==1 then local _mtk=_mb0;if not _ce[14] then if Type(_mtk)=='table' then _mtk=Z_(InstrPoint,SKey,PAcc,CPool,_mtk,44497,PFn,PKey);if _ce[1]~=false and Type(_mtk)~='table' then _ce[8]=_mtk;_ce[14]=true end else _ce[14]=true end end;Env[_mtk]=Stk[_ma0] else for _mni=_ma0,_mb0 do Stk[_mni]=nil end end; end; end; end; end; end;_hit=true;else _dt=nil;_eg=nil;Enum,DT,DS,Inst=_ce[2],_ce[3],_ce[4],_ce[5];end;else _dt=nil;_eg=nil;Inst=Instr[InstrPoint];if _cw~=_c1[4] then _ctxC={};_c1[8]=_ctxC;_c1[10]=nil;_c1[9]=nil;_c1[16]=nil;_c1[17]=nil;_c1[4]=-1;_ce=nil;end;if Inst[2] then local _di0=(_ce and _ce[1]~=false and _ce[5]) or {};local _om,_di=_VMC(49968,9231,nil,_di0,40149,_cProf,PKey,_pDSalt,Inst,PAcc,InstrPoint);Enum=BitXOR(BitXOR(BitXOR(Inst[3],PKey),_om),(InstrPoint*_kPS)%65536)%512;DT=D_LUT_[Enum+1];if not DT then error('SR') end;DS=(DT+WB_KEY_[(DT%32)+1]*_kDM+WB_INV_[(DT%256)+1]*17+_kDB)%60679;Inst=_di;if _cw==_c1[4] and _cw~=0 then if _ce then _ce[1]=PAcc;_ce[2]=Enum;_ce[3]=DT;_ce[4]=DS;_ce[5]=_di;_ce[6]=nil;_ce[12]=nil;_ce[13]=nil;_ce[14]=nil;_ce[15]=nil;_ce[16]=nil;_ce[17]=nil;_ce[18]=nil;else _ce={PAcc,Enum,DT,DS,_di};_ctxC[InstrPoint]=_ce;end;else _ce=nil;end;else Enum=BitXOR(BitXOR(Inst[3],PKey),(InstrPoint*_kPS)%65536)%512;DT=D_LUT_[Enum+1];if not DT then error('SR') end;DS=(DT+WB_KEY_[(DT%32)+1]*_kDM+WB_INV_[(DT%256)+1]*17+_kDB)%60679;if _cw==_c1[4] and _cw~=0 then _ce={false,Enum,DT,DS,Inst};_ctxC[InstrPoint]=_ce;else _ce=nil;end;end;end;if not _hit then local _mHit=false;local _ma0,_mb0,_mc0;
			local _dsh=(DS+_kSB)%6;if DS>66432 then Stk[Inst[1]]=nil; else if _dsh==2 or _dsh==4 then if _dsh==2 then if DS>31913 then if (DS+225)>44690 then if not (DS>49385) then if DS<=45947 then if not (45353>=DS) then _ma0,_mb0,_mc0=(BitXOR(Inst[1],168)),(BitXOR((Inst[5]-151)%256,167)),((Inst[4]-17)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],117)),(BitXOR((Inst[4]-60)%256,153)),((Inst[1]-69)%256);_mHit=true; end;  else if (DS+133)>49218 then if DS>49211 then Stk[Inst[1]]=BitXOR((Inst[4]-224)%65536,21); else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-76)%256,116)),Inst[4],Inst[1];_mHit=true; end;  else if DS>47681 then local A = ((Inst[5]-42330)%65536)
local Limit = ((Inst[4]-33523)%65536)
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else _ma0,_mb0,_mc0=((Inst[1]-174)%256),Inst[5],((Inst[4]-93)%256);_mHit=true; end;  end;  end;  else if not (DS>57761) then if (DS+74)<=49699 then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-111)%256,58)),(BitXOR(Inst[4],166)),Inst[5];_mHit=true; else if (DT+DS)==86516 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-180)%256,156)),((Inst[5]-84)%256),(BitXOR((Inst[1]-121)%256,63));_mHit=true; else if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A=(BitXOR(Inst[1],51964));do return Stk[A](Unpack(Stk,A+1,(BitXOR(Inst[4],43562)))) end; end;  end;  else if 57803>=DS then Stk[Inst[1]]=BitXOR((Inst[4]-145)%65536,238); else if BitXOR(DS,59706)==2613 then local A = (BitXOR((Inst[4]-170)%256,118))
Stk[A] = Stk[A](Stk[A + 1])  else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-199)%256,155)),Inst[4],Inst[5];_mHit=true; end;  end;  end;  end;  else if DS>37091 then if (DS+331)<=40818 then if 39395>=DS then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-206)%256,125)),(BitXOR((Inst[5]-15)%256,117)),Inst[4];_mHit=true; else if not (39431>=DS) then local _A=BitXOR(Inst[1],210);Stk[_A+1],Stk[_A]=_VMC(20808,16247,nil,Inst[4],10397,nil,PKey,PFn,(Stk[_A+1]+93)%RT_[12],Inst[5],InstrPoint); else _ma0,_mb0,_mc0=((Inst[1]-24)%256),(BitXOR(Inst[5],215)),((Inst[4]-13)%256);_mHit=true; end;  end;  else if 41837>=DS then _ma0,_mb0,_mc0=(BitXOR(Inst[1],173)),(BitXOR((Inst[4]-240)%256,222)),((Inst[5]-108)%256);_mHit=true; else if (DS+270)~=44735 then local A=BitXOR(Inst[1],15);Stk[A]=Stk[A](Unpack(Stk,A+1,Top)); else _ma0,_mb0,_mc0=((Inst[4]-102)%256),((Inst[5]-133)%256),Inst[1];_mHit=true; end;  end;  end;  else if (DS+109)<=32346 then Stk[BitXOR(Inst[1],49)]=Stk[BitXOR(Inst[4],129)]; else if DS<=33173 then if BitXOR(DT,45451)==38706 then local A = (BitXOR(Inst[1],32366))
local Limit = (BitXOR(Inst[4],53924))
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else local A = Inst[1]
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; end;  else if DS>35561 then _ma0,_mb0,_mc0=((Inst[1]-172)%256),Inst[4],(BitXOR((Inst[5]-22)%256,202));_mHit=true; else _ma0,_mb0,_mc0=((Inst[4]-237)%256),(BitXOR((Inst[5]-84)%256,28)),Inst[1];_mHit=true; end;  end;  end;  end;  end;  else if (DS+334)<=19827 then if (DS+331)>9510 then if (DS+135)<=12272 then if 11555<DS then if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A = Inst[1];
if _ov then local _aN=Top-A+1;local _ab={};for _ai=1,_aN do local _si=A+_ai-1;if _si>=_cb then _ab[_ai]=_ov[_si] else _ab[_ai]=Stk[_si] end end;_ov=nil;do return Unpack(_ab, 1, _aN) end;end;
do return Unpack(Stk, A, Top) end; else local A = (BitXOR((Inst[5]-43259)%65536,17356))
Stk[A](Stk[A + 1]) end;  else if DS<=16325 then if DS>12317 then _ma0,_mb0,_mc0=((Inst[1]-24985)%65536),(BitXOR(Inst[5],31198)),(BitXOR(Inst[4],48644));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],129)),((Inst[1]-53)%256),(BitXOR((Inst[5]-229)%256,189));_mHit=true; end;  else if not (17789>=DS) then local _uc=(BitXOR((Inst[5]-13)%256,177));local _np=_VMC(58913,57125,_uc,PAcc,53700,Deserialize,InstrPoint,Proto,Inst[4],PKey,CTag);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[41])%65536)%512)==26 then local _r=Mvm[4];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[4]] or {Upvalues,Mvm[4]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[(BitXOR((Inst[1]-27)%256,249))]=Wrap(49311,_np,nil,NewUvals,48464,Env,0,0); else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-197)%256,11)),(BitXOR(Inst[5],138)),(BitXOR(Inst[1],131));_mHit=true; end;  end;  end;  else if DS>1961 then if BitXOR(DS,21723)==23184 then _ma0,_mb0,_mc0=((Inst[5]-193)%256),Inst[4],Inst[1];_mHit=true; else Stk[Inst[1]][Stk[Inst[4]]]=Stk[BitXOR(Inst[5],250)]; end;  else if 413<DS then local A = (BitXOR((Inst[1]-2)%256,243))
Stk[A] = Stk[A](Stk[A + 1])  else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-9)%256,235)),((Inst[5]-173)%256),Inst[1];_mHit=true; end;  end;  end;  else if 22661>=DS then if not (DS>20633) then if (DS+54)~=20687 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-56)%256,216)),Inst[4],(BitXOR(Inst[1],94));_mHit=true; else local A = Inst[1]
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
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; end;  else if DS>20867 then if (DS+96)~=22757 then local A = ((Inst[5]-30910)%65536)
Stk[A](Unpack(Stk, A + 1, ((Inst[1]-17834)%65536))) else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-187)%256,219)),Inst[4],(BitXOR(Inst[1],149));_mHit=true; end;  else _ma0,_mb0,_mc0=(BitXOR(Inst[1],243)),Inst[4],Inst[5];_mHit=true; end;  end;  else if (DS+360)<=28337 then if 25259>=DS then _ma0,_mb0,_mc0=(BitXOR(Inst[1],58834)),(BitXOR((Inst[4]-18675)%65536,24237)),((Inst[5]-24360)%65536);_mHit=true; else if (DS+78)~=28055 then local A=Inst[1];local B=Stk[Inst[4]];Stk[A+1]=B;Stk[A]=B[Z3_(21870,InstrPoint,SKey,PFn,CPool,Inst[5],PKey,PAcc)]; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-8092)%65536,63135)),((Inst[5]-31918)%65536),((Inst[1]-14468)%65536);_mHit=true; end;  end;  else if (DS+264)<=30311 then if BitXOR(DS,17435)==10918 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-93)%256,4)),(BitXOR((Inst[1]-90)%256,104)),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[1],128)),Inst[4],(BitXOR(Inst[5],195));_mHit=true; end;  else if BitXOR(DT,1527)==4981 then _ma0,_mb0,_mc0=((Inst[1]-84)%256),Inst[4],Inst[5];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],1)),(BitXOR(Inst[4],83)),Inst[1];_mHit=true; end;  end;  end;  end;  end;  end;  else if 26209>=DS then if (DS+397)<=7166 then if DS<=3745 then if DS<=2851 then if BitXOR(DT,34485)==9962 then _ma0,_mb0,_mc0=(BitXOR(Inst[5],169)),((Inst[1]-206)%256),((Inst[4]-110)%256);_mHit=true; else local A = (BitXOR((Inst[4]-63248)%65536,59948))
local Limit = (BitXOR(Inst[5],18628))
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; end;  else if BitXOR(DT,16743)==64932 then Stk[BitXOR(Inst[1],44)]=Stk[BitXOR(Inst[4],171)]; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],130)),Inst[4],Inst[1];_mHit=true; end;  end;  else if 4573>=DS then if 4117>=DS then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-175)%256,200)),(BitXOR((Inst[5]-11)%256,55)),(BitXOR((Inst[1]-206)%256,20));_mHit=true; else if BitXOR(DS,3767)==8182 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A = (BitXOR(Inst[5],56146));
if _ov then local _aN=Top-A+1;local _ab={};for _ai=1,_aN do local _si=A+_ai-1;if _si>=_cb then _ab[_ai]=_ov[_si] else _ab[_ai]=Stk[_si] end end;_ov=nil;do return Unpack(_ab, 1, _aN) end;end;
do return Unpack(Stk, A, Top) end; else Stk[(Inst[1]-83)%65536]=Env[Z_(InstrPoint,SKey,PAcc,CPool,Inst[4],4070,PFn,PKey)]; end;  end;  else if (DS+370)<=6803 then if BitXOR(DT,36606)==9293 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A=((Inst[5]-63616)%65536);do return Stk[A](Unpack(Stk,A+1,(BitXOR((Inst[4]-8762)%65536,42596)))) end; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],70)),(BitXOR(Inst[1],164)),((Inst[4]-191)%256);_mHit=true; end;  else if not (6547>=DS) then local _a=(BitXOR(Inst[4],7));local _r1,_r2=CoYield(Stk[_a]);Stk[_a]=_r1;Stk[_a+1]=_r2; else local _ra = (BitXOR((Inst[5]-56510)%65536,46752));if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 end;  end;  end;  end;  else if DS<=14077 then if 11293>=DS then if DS<=7921 then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-192)%256,215)),(BitXOR(Inst[5],190)),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-43)%256),((Inst[5]-71)%256),(BitXOR(Inst[4],177));_mHit=true; end;  else if (DS+344)<=12597 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],14484)),((Inst[5]-3747)%65536),(BitXOR(Inst[4],9021));_mHit=true; else if (DT+DS)==65286 then _ma0,_mb0,_mc0=((Inst[1]-231)%256),Inst[4],Inst[5];_mHit=true; else Stk[Inst[1]][Stk[Inst[4]]]=Stk[BitXOR(Inst[5],192)]; end;  end;  end;  else if not (DS>14899) then if not (14401>=DS) then local A = (BitXOR(Inst[1],78))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR((Inst[5]-38)%256,253))))  else local A=Inst[1];local B=Stk[Inst[4]];Stk[A+1]=B;Stk[A]=B[Z_(InstrPoint,SKey,PAcc,CPool,Inst[5],6493,PFn,PKey)]; end;  else if (DS+220)>21809 then if DS<=23935 then if (DS+66)~=24001 then _ma0,_mb0,_mc0=((Inst[5]-37)%256),Inst[4],Inst[1];_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-93)%256),(BitXOR((Inst[4]-157)%256,84)),(BitXOR((Inst[5]-46)%256,138));_mHit=true; end;  else if BitXOR(DS,21959)==12582 then local _uc=(BitXOR((Inst[5]-253)%256,42));local _np=_VMC(10569,22419,_uc,PAcc,53700,Deserialize,InstrPoint,Proto,Inst[4],PKey,CTag);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[41])%65536)%512)==26 then local _r=Mvm[4];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[4]] or {Upvalues,Mvm[4]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[(BitXOR(Inst[1],148))]=Wrap(30641,_np,nil,NewUvals,1884,Env,0,0); else _ma0,_mb0,_mc0=(BitXOR(Inst[5],40)),Inst[4],Inst[1];_mHit=true; end;  end;  else local A=Inst[1];local B=Stk[Inst[4]];Stk[A+1]=B;Stk[A]=B[Z1_(PFn,SKey,PKey,InstrPoint,Inst[5],22363,CPool,PAcc)]; end;  end;  end;  end;  else if DS>35869 then if (DS+18)<=48571 then if not (DS>40723) then if (DS+163)~=40886 then Stk[Inst[1]][Stk[Inst[4]]]=Stk[BitXOR(Inst[5],242)]; else InstrPoint=InstrPoint+1;local _si=Instr[InstrPoint];Stk[BitXOR(_si[1],81)]=Stk[_si[4]]-Z2_(SKey,InstrPoint,CPool,_si[5],PKey,11998,PAcc,PFn); end;  else if (DS+222)>44851 then if (DS+162)~=48715 then _ma0,_mb0,_mc0=((Inst[4]-126)%256),((Inst[1]-154)%256),(BitXOR(Inst[5],55));_mHit=true; else local A = (BitXOR((Inst[4]-79)%256,186))
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; end;  else _ma0,_mb0,_mc0=((Inst[4]-133)%256),(BitXOR(Inst[1],192)),Inst[5];_mHit=true; end;  end;  else if not (DS>51019) then if 49309>=DS then _ma0,_mb0,_mc0=((Inst[4]-161)%256),(BitXOR((Inst[1]-252)%256,229)),((Inst[5]-207)%256);_mHit=true; else if (DT+DS)==74932 then _ma0,_mb0,_mc0=(BitXOR(Inst[5],173)),Inst[4],Inst[1];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],62)),Inst[4],Inst[1];_mHit=true; end;  end;  else if DS>54355 then if DS>57121 then if DS>59503 then local _uc=(BitXOR(Inst[1],215));local _np=_VMC(5325,55337,_uc,PAcc,53700,Deserialize,InstrPoint,Proto,Inst[4],PKey,CTag);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[41])%65536)%512)==26 then local _r=Mvm[4];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[4]] or {Upvalues,Mvm[4]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[((Inst[5]-221)%256)]=Wrap(3841,_np,nil,NewUvals,16614,Env,0,0); else _ma0,_mb0,_mc0=((Inst[1]-195)%256),(BitXOR((Inst[5]-143)%256,86)),Inst[4];_mHit=true; end;  else if (DT+DS)==91097 then if Lupvals then _CloseUV(Lupvals,Stk,Inst[1]) end; else _ma0,_mb0,_mc0=(BitXOR(Inst[1],41)),(BitXOR(Inst[5],96)),Inst[4];_mHit=true; end;  end;  else _ma0,_mb0,_mc0=((Inst[5]-10)%256),Inst[4],Inst[1];_mHit=true; end;  end;  end;  else if DS>29857 then if DS>31171 then if DS<=33769 then if BitXOR(DT,64149)==49513 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-232)%256,2)),((Inst[4]-65)%256),((Inst[1]-60)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],155)),(BitXOR(Inst[5],136)),(BitXOR((Inst[1]-22)%256,216));_mHit=true; end;  else if DS>34741 then _ma0,_mb0,_mc0=(BitXOR(Inst[5],132)),(BitXOR(Inst[4],178)),Inst[1];_mHit=true; else _ma0,_mb0,_mc0=((Inst[5]-30)%256),(BitXOR(Inst[4],101)),(BitXOR((Inst[1]-127)%256,187));_mHit=true; end;  end;  else local A=Inst[1];local B=Stk[Inst[4]];Stk[A+1]=B;Stk[A]=B[Z2_(SKey,InstrPoint,CPool,Inst[5],PKey,46585,PAcc,PFn)]; end;  else if (DS+132)>26461 then if not (DS>29305) then if not (27409>=DS) then local A = (BitXOR(Inst[1],152))
Stk[A] = Stk[A]() else Stk[Inst[1]]=BitXOR((Inst[4]-247)%65536,177); end;  else if BitXOR(DT,1116)==7653 then local _a=((Inst[4]-184)%256);local _r1,_r2=CoYield(Stk[_a]);Stk[_a]=_r1;Stk[_a+1]=_r2; else Stk[(Inst[1]-241)%65536]=Env[Z2_(SKey,InstrPoint,CPool,Inst[4],PKey,6471,PAcc,PFn)]; end;  end;  else local A = ((Inst[1]-36169)%65536)
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[5],42031)))))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; end;  end;  end;  end;  end  else if _dsh==3 then if DS<=31956 then if DS>12930 then if 24834>=DS then if (DS+47)<=15005 then if DS>13686 then InstrPoint=InstrPoint+1;local _si=Instr[InstrPoint];Stk[BitXOR(_si[1],173)]=Stk[_si[4]]-Z1_(PFn,SKey,PKey,InstrPoint,_si[5],10334,CPool,PAcc); else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-58)%256,229)),((Inst[4]-213)%256),(BitXOR(Inst[1],96));_mHit=true; end;  else if DS>18102 then if BitXOR(DT,34729)==24016 then local A=BitXOR(Inst[1],74);Stk[A]=Stk[A](Unpack(Stk,A+1,Top)); else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-49)%256,225)),((Inst[4]-185)%256),(BitXOR((Inst[1]-246)%256,137));_mHit=true; end;  else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-242)%256,247)),Inst[1],(BitXOR((Inst[4]-121)%256,197));_mHit=true; end;  end;  else if DS<=30468 then if not (DS>29382) then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-218)%256,72)),(BitXOR(Inst[1],251)),(BitXOR(Inst[4],216));_mHit=true; else if not (30150>=DS) then local A = (BitXOR((Inst[1]-17)%256,90))
Stk[A] = Stk[A](Stk[A + 1])  else _ma0,_mb0,_mc0=(BitXOR(Inst[4],68)),(BitXOR((Inst[5]-85)%256,1)),(BitXOR((Inst[1]-234)%256,184));_mHit=true; end;  end;  else if (DS+111)<=31827 then if DS<=31482 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-114)%256,181)),Inst[4],(BitXOR((Inst[1]-8)%256,147));_mHit=true; else local A = ((Inst[1]-36862)%65536)
local Limit = (BitXOR(Inst[4],10986))
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; end;  else if BitXOR(DT,1267)==8977 then _ma0,_mb0,_mc0=((Inst[5]-205)%256),(BitXOR((Inst[4]-134)%256,108)),(BitXOR(Inst[1],133));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],21)),Inst[5],Inst[1];_mHit=true; end;  end;  end;  end;  else if 3162>=DS then if not (DS>2826) then if 2484<DS then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-116)%256,150)),((Inst[4]-193)%256),((Inst[1]-32)%256);_mHit=true; else local _uc=(BitXOR((Inst[5]-92)%256,45));local _np=_VMC(8875,32049,_uc,PAcc,53700,Deserialize,InstrPoint,Proto,Inst[4],PKey,CTag);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[41])%65536)%512)==26 then local _r=Mvm[4];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[4]] or {Upvalues,Mvm[4]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[((Inst[1]-129)%256)]=Wrap(35501,_np,nil,NewUvals,45967,Env,0,0); end;  else if DS<=2970 then if Lupvals then _CloseUV(Lupvals,Stk,((Inst[1]-111)%256)) end; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-11)%256,150)),Inst[4],(BitXOR(Inst[5],89));_mHit=true; end;  end;  else if (DS+130)<=4870 then if (DS+302)<=4010 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],194)),((Inst[4]-84)%256),Inst[5];_mHit=true; else if DS<=3726 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-95)%256,62)),(BitXOR((Inst[1]-125)%256,43)),Inst[5];_mHit=true; else if _ce then _ce[6]=5;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return end; end;  end;  else if DS>7236 then if not (10308>=DS) then local A = Inst[1];local Index = Stk[A];local Limit = Stk[A + 1];local Step = Stk[A + 2];
if Type(Index) ~= 'number' then Index = _hcNk[21](Index);Stk[A] = Index;end;
if Type(Limit) ~= 'number' then Limit = _hcNk[21](Limit);Stk[A + 1] = Limit;end;
if Type(Step) ~= 'number' then Step = _hcNk[21](Step);Stk[A + 2] = Step;end;
if (Step > 0) then 	if (Index > Limit) then
		InstrPoint = Inst[4];
	else
		Stk[A+3] = Index;
	end
elseif (Index < Limit) then
	InstrPoint = Inst[4];
else
	Stk[A+3] = Index;
end
 else local _ra = (BitXOR(Inst[4],51055));if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 end;  else if (DS+264)~=7500 then _ma0,_mb0,_mc0=((Inst[4]-7)%256),((Inst[5]-5)%256),(BitXOR((Inst[1]-30)%256,227));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],86)),(BitXOR(Inst[5],191)),Inst[1];_mHit=true; end;  end;  end;  end;  end;  else if not (DS>45276) then if 37632>=DS then if not (DS>32892) then if DS>32874 then Stk[(Inst[1]-18)%65536]=Env[Z3_(40551,InstrPoint,SKey,PFn,CPool,Inst[4],PKey,PAcc)]; else local A = (BitXOR(Inst[1],2436))
Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[5],30027)))) end;  else if DS>35430 then if 37344<DS then local _a=Inst[1];local _r1,_r2=CoYield(Stk[_a]);Stk[_a]=_r1;Stk[_a+1]=_r2; else _ma0,_mb0,_mc0=((Inst[1]-207)%256),Inst[4],Inst[5];_mHit=true; end;  else if DS>33612 then _ma0,_mb0,_mc0=(BitXOR(Inst[5],24)),(BitXOR((Inst[1]-117)%256,148)),((Inst[4]-132)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-145)%256,27)),Inst[4],Inst[5];_mHit=true; end;  end;  end;  else if DS>39672 then if not (DS>43014) then if not (41676>=DS) then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-14)%256,171)),(BitXOR((Inst[5]-102)%256,60)),(BitXOR((Inst[1]-247)%256,241));_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-159)%256),((Inst[4]-149)%256),((Inst[5]-86)%256);_mHit=true; end;  else if not (44340>=DS) then local _uc=(BitXOR((Inst[1]-73)%256,34));local _np=_VMC(2619,7869,_uc,PAcc,53700,Deserialize,InstrPoint,Proto,Inst[4],PKey,CTag);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[41])%65536)%512)==26 then local _r=Mvm[4];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[4]] or {Upvalues,Mvm[4]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[(BitXOR((Inst[5]-64)%256,23))]=Wrap(10318,_np,nil,NewUvals,60612,Env,0,0); else _ma0,_mb0,_mc0=(BitXOR(Inst[5],145)),(BitXOR((Inst[1]-73)%256,193)),Inst[4];_mHit=true; end;  end;  else if not (39150>=DS) then _ma0,_mb0,_mc0=(BitXOR(Inst[5],106)),(BitXOR(Inst[4],164)),Inst[1];_mHit=true; else local A = Inst[1];
local T = Stk[A];
local Off = (Inst[5] - 1) * 50 - A;
for Idx = A + 1, Inst[4] do
	T[Off + Idx] = Stk[Idx];
end; end;  end;  end;  else if DS>54048 then if not (DS>55014) then if BitXOR(DS,17204)==37062 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],14)),(BitXOR((Inst[5]-35)%256,174)),((Inst[4]-104)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],49)),(BitXOR(Inst[5],193)),Inst[1];_mHit=true; end;  else if (DS+259)<=59125 then if (DS+344)~=59210 then local A = (BitXOR((Inst[4]-218)%256,99))
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-123)%256,145)),(BitXOR(Inst[5],25)),((Inst[4]-154)%256);_mHit=true; end;  else if 59004>=DS then _ma0,_mb0,_mc0=(BitXOR(Inst[1],84)),Inst[5],(BitXOR((Inst[4]-206)%256,70));_mHit=true; else if not (59556>=DS) then _ma0,_mb0,_mc0=(BitXOR(Inst[1],74)),Inst[5],(BitXOR(Inst[4],179));_mHit=true; else Stk[BitXOR(Inst[1],112)]=Stk[BitXOR(Inst[4],65)]; end;  end;  end;  end;  else if 49758>=DS then if BitXOR(DS,2413)==47141 then _ma0,_mb0,_mc0=((Inst[5]-249)%256),Inst[4],Inst[1];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],231)),(BitXOR(Inst[4],113)),((Inst[1]-129)%256);_mHit=true; end;  else if (DS+187)>52075 then if 52062>=DS then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-196)%256,88)),(BitXOR((Inst[5]-171)%256,167)),Inst[4];_mHit=true; else if (DS+206)~=54254 then local A = Inst[1]
local Limit = Inst[5]
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else local _ra = Inst[1];if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 end;  end;  else if DS>50364 then _ma0,_mb0,_mc0=((Inst[1]-23)%256),Inst[4],Inst[5];_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-136)%256),Inst[4],(BitXOR(Inst[5],253));_mHit=true; end;  end;  end;  end;  end;  end;  else if _dsh==5 then if (DS+296)>22492 then if (DS+226)<=44244 then if DS<=38066 then if not (DS>30380) then if BitXOR(DT,25765)==25099 then local A = (BitXOR((Inst[1]-58876)%65536,53150))
local Limit = ((Inst[5]-54623)%65536)
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-5482)%65536,27554)),((Inst[4]-43519)%65536),((Inst[1]-43818)%65536);_mHit=true; end;  else if BitXOR(DS,630)==35072 then local A = (BitXOR((Inst[1]-42426)%65536,17130))
local Limit = ((Inst[5]-64378)%65536)
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],213)),((Inst[5]-38)%256),((Inst[1]-63)%256);_mHit=true; end;  end;  else if (DS+345)>40709 then if 41138>=DS then _ma0,_mb0,_mc0=((Inst[4]-137)%256),(BitXOR(Inst[1],144)),((Inst[5]-101)%256);_mHit=true; else if (DT+DS)==63458 then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-107)%256,51)),((Inst[5]-203)%256),(BitXOR((Inst[4]-225)%256,4));_mHit=true; else local A = (BitXOR((Inst[1]-208)%256,238));local B = Inst[4];if _ce then _ce[6]=2;_ce[7]=A;_ce[8]=B;end;local Step = Stk[A + 2];local Index = Stk[A] + Step;Stk[A] = Index;if (Step > 0) then 	if (Index <= Stk[A+1]) then
		InstrPoint = B;
		Stk[A+3] = Index;
	end
elseif (Index >= Stk[A+1]) then
	InstrPoint = B;
	Stk[A+3] = Index;
end
 end;  end;  else if (DT+DS)==60998 then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-85)%256,247)),Inst[4],((Inst[5]-234)%256);_mHit=true; else local A = (BitXOR(Inst[4],4))
Stk[A] = Stk[A]() end;  end;  end;  else if (DS+149)>53911 then if 54602>=DS then if (DS+440)~=55042 then _ma0,_mb0,_mc0=((Inst[5]-41)%256),Inst[4],((Inst[1]-235)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],168)),(BitXOR((Inst[1]-145)%256,100)),Inst[4];_mHit=true; end;  else if (DS+159)<=54827 then _ma0,_mb0,_mc0=((Inst[1]-57)%256),Inst[4],((Inst[5]-14)%256);_mHit=true; else if DS<=58694 then if DS>55274 then _ma0,_mb0,_mc0=((Inst[4]-206)%256),(BitXOR(Inst[1],134)),(BitXOR(Inst[5],60));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[1],175)),(BitXOR((Inst[5]-92)%256,138)),(BitXOR(Inst[4],215));_mHit=true; end;  else if BitXOR(DT,9767)==23309 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A = ((Inst[5]-53074)%65536);
if _ov then local _aN=Top-A+1;local _ab={};for _ai=1,_aN do local _si=A+_ai-1;if _si>=_cb then _ab[_ai]=_ov[_si] else _ab[_ai]=Stk[_si] end end;_ov=nil;do return Unpack(_ab, 1, _aN) end;end;
do return Unpack(Stk, A, Top) end; else local _np=_VMC(39040,49424,0,PAcc,53700,Deserialize,InstrPoint,Proto,BitXOR(Inst[4],195),PKey,CTag);Stk[BitXOR(Inst[1],191)]=Wrap(3471,_np,nil,nil,13315,Env,0,0); end;  end;  end;  end;  else if (DS+33)>51395 then if not (53036>=DS) then local A = Inst[1]
Stk[A](Unpack(Stk, A + 1, Inst[4])) else local A = ((Inst[5]-4672)%65536)
local Limit = ((Inst[1]-34977)%65536)
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[4],31272))));
else
	local Results = { Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[4],31272)))) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; end;  else if DS<=47432 then local A = (BitXOR((Inst[5]-42)%256,172))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR((Inst[4]-91)%256,121))))  else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-43629)%65536,62697)),(BitXOR((Inst[1]-244)%65536,48119)),((Inst[4]-33057)%65536);_mHit=true; end;  end;  end;  end;  else if (DS+166)>10722 then if DS>14402 then if not (DS>17390) then if (DS+181)>16593 then if BitXOR(DT,45504)==31237 then local A = Inst[1];
local T = Stk[A];
local Off = (Inst[5] - 1) * 50 - A;
if _ov then
	for Idx = A + 1, Top do
		if Idx >= _cb then T[Off + Idx] = _ov[Idx] else T[Off + Idx] = Stk[Idx] end;
	end;
	_ov = nil;
else
	for Idx = A + 1, Top do
		T[Off + Idx] = Stk[Idx];
	end;
end; else local A = Inst[1]
Stk[A] = Stk[A](Unpack(Stk, A + 1, Inst[4]))  end;  else _ma0,_mb0,_mc0=((Inst[1]-4)%256),(BitXOR((Inst[4]-118)%256,47)),((Inst[5]-92)%256);_mHit=true; end;  else if (DS+222)>20774 then if DS<=20996 then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-150)%256,53)),((Inst[1]-152)%256),(BitXOR((Inst[5]-204)%256,19));_mHit=true; else local A = (BitXOR(Inst[1],234))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR((Inst[5]-46)%256,54))))  end;  else local A = Inst[1];
local B = Inst[4];
local C = Inst[5];
if _ce and (C == 2 or C == 1) then _ce[6]=3;_ce[7]=A;_ce[8]=B;_ce[9]=C;end;
local CB = A + 2;
local _it = Stk[A];
if Type(_it) ~= 'function' then
	local _mt = _hcNk[20](_it);
	if Type(_mt) == 'table' and _mt[Char(95)..'_iter'] ~= nil then
		local _nf, _ns, _ni = _mt[Char(95)..'_iter'](_it);
		Stk[A], Stk[A + 1], Stk[CB] = _nf, _ns, _ni;
		_it = _nf;
	elseif Type(_it) == 'table' and (Type(_mt) ~= 'table' or _mt['__cal'..'l'] == nil) then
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
end; end;  end;  else if (DS+132)>11144 then if not (DS>11780) then if 11540<DS then _ma0,_mb0,_mc0=(BitXOR(Inst[5],94)),(BitXOR((Inst[4]-204)%256,228)),Inst[1];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],203)),((Inst[1]-169)%256),Inst[4];_mHit=true; end;  else if DS>13790 then Stk[BitXOR(Inst[1],171)]=Stk[BitXOR(Inst[4],62)]; else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-41)%256,73)),(BitXOR((Inst[1]-62)%256,149)),Inst[4];_mHit=true; end;  end;  else _ma0,_mb0,_mc0=((Inst[1]-148)%256),(BitXOR((Inst[4]-201)%256,184)),Inst[5];_mHit=true; end;  end;  else if DS<=3548 then if not (DS>614) then local A = ((Inst[4]-126)%256)
Stk[A] = Stk[A](Stk[A + 1])  else if DS>2324 then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-229)%256,151)),Inst[4],Inst[5];_mHit=true; else local A = (BitXOR(Inst[4],155))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[5],155))))  end;  end;  else if 6518>=DS then if (DS+214)<=3960 then local _np=_VMC(33880,25441,0,PAcc,53700,Deserialize,InstrPoint,Proto,BitXOR(Inst[4],93),PKey,CTag);Stk[BitXOR(Inst[1],42)]=Wrap(30516,_np,nil,nil,37978,Env,0,0); else if BitXOR(DS,47505)==41429 then local _A=BitXOR(Inst[1],41);Stk[_A+1],Stk[_A]=_VMC(19300,16197,nil,Inst[4],10397,nil,PKey,PFn,(Stk[_A+1]+182)%RT_[12],Inst[5],InstrPoint); else Stk[Inst[1]][Stk[Inst[4]]]=Stk[BitXOR(Inst[5],197)]; end;  end;  else if 6836>=DS then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-250)%256,224)),((Inst[4]-39)%256),Inst[1];_mHit=true; else if not (6854>=DS) then _ma0,_mb0,_mc0=(BitXOR((Inst[1]-227)%256,96)),Inst[4],Inst[5];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-219)%256,240)),Inst[5],Inst[1];_mHit=true; end;  end;  end;  end;  end;  end;  else if _dsh==1 then if 23398>=DS then if (DS+177)>8197 then if DS>14488 then if (DS+18)<=18322 then if (DT+DS)==72305 then _ma0,_mb0,_mc0=(BitXOR(Inst[5],77)),Inst[4],Inst[1];_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-61052)%65536),(BitXOR((Inst[5]-11692)%65536,63734)),((Inst[4]-30231)%65536);_mHit=true; end;  else if DS<=21622 then if 18946<DS then _ma0,_mb0,_mc0=((Inst[1]-41)%256),Inst[4],Inst[5];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-33)%256,65)),((Inst[4]-187)%256),(BitXOR((Inst[5]-232)%256,254));_mHit=true; end;  else if not (23002>=DS) then _ma0,_mb0,_mc0=(BitXOR(Inst[1],165)),(BitXOR((Inst[4]-153)%256,234)),((Inst[5]-90)%256);_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-51)%256),((Inst[5]-214)%256),Inst[4];_mHit=true; end;  end;  end;  else if not (DS>10420) then if 8458<DS then local A=Inst[1];local B=Stk[Inst[4]];Stk[A+1]=B;Stk[A]=B[Z1_(PFn,SKey,PKey,InstrPoint,Inst[5],3371,CPool,PAcc)]; else local _A=BitXOR(Inst[1],55);Stk[_A+1],Stk[_A]=_VMC(31924,56348,nil,Inst[4],10397,nil,PKey,PFn,(Stk[_A+1]+202)%RT_[12],Inst[5],InstrPoint); end;  else if (DS+297)>12931 then if DS<=13522 then local A=BitXOR(Inst[1],113);Stk[A]=Stk[A](Unpack(Stk,A+1,Top)); else local A = (BitXOR(Inst[4],109))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[1],252))))  end;  else if BitXOR(DS,61337)==49847 then local _np=_VMC(17832,17116,0,PAcc,53700,Deserialize,InstrPoint,Proto,BitXOR(Inst[4],237),PKey,CTag);Stk[BitXOR(Inst[1],25)]=Wrap(2227,_np,nil,nil,44366,Env,0,0); else _ma0,_mb0,_mc0=((Inst[4]-137)%256),Inst[1],(BitXOR((Inst[5]-75)%256,105));_mHit=true; end;  end;  end;  end;  else if DS>2362 then if DS>5560 then if DS<=6106 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-139)%256,216)),(BitXOR((Inst[4]-48)%256,3)),Inst[1];_mHit=true; else if BitXOR(DS,10867)==12295 then _ma0,_mb0,_mc0=(BitXOR(Inst[5],7)),Inst[4],((Inst[1]-248)%256);_mHit=true; else _ma0,_mb0,_mc0=((Inst[5]-215)%256),Inst[4],((Inst[1]-114)%256);_mHit=true; end;  end;  else if 2782>=DS then local A = ((Inst[4]-49116)%65536)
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
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; else if (DS+198)~=5758 then local _ra = (BitXOR(Inst[4],36860));if _ce then _ce[6]=6;_ce[7]=_ra;end;if Lupvals then _CloseUV(Lupvals,Stk,0) end;do return Stk[_ra] end
 else Stk[Inst[1]]=BitXOR((Inst[4]-45)%65536,209); end;  end;  end;  else if 532>=DS then _ma0,_mb0,_mc0=(BitXOR(Inst[5],108)),(BitXOR((Inst[1]-167)%256,40)),Inst[4];_mHit=true; else if BitXOR(DS,34574)==34286 then local A = ((Inst[4]-64802)%65536)
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, ((Inst[5]-14575)%65536))))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-10857)%65536,16209)),(BitXOR(Inst[4],3072)),(BitXOR((Inst[1]-18469)%65536,20650));_mHit=true; end;  end;  end;  end;  else if not (DS>36652) then if (DS+329)<=29685 then if (DS+397)<=25391 then if DS<=23494 then local A = ((Inst[5]-45438)%65536)
Stk[A](Stk[A + 1]) else local A = (BitXOR(Inst[5],42889))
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
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; end;  else if not (DS>25582) then _ma0,_mb0,_mc0=((Inst[1]-11)%256),((Inst[5]-38)%256),((Inst[4]-60)%256);_mHit=true; else if BitXOR(DS,59560)==34470 then _ma0,_mb0,_mc0=((Inst[1]-74)%256),((Inst[5]-93)%256),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=((Inst[1]-149)%256),((Inst[5]-143)%256),Inst[4];_mHit=true; end;  end;  end;  else if not (DS>32158) then if 29560<DS then _ma0,_mb0,_mc0=(BitXOR(Inst[1],8)),Inst[4],(BitXOR((Inst[5]-234)%256,217));_mHit=true; else local A = (BitXOR(Inst[5],46778))
local Limit = (BitXOR((Inst[1]-1787)%65536,49552))
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Stk[A + 1]);
else
	local Results = { Stk[A](Stk[A + 1]) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; end;  else if (DS+117)>34927 then if not (35500>=DS) then _ma0,_mb0,_mc0=((Inst[1]-40)%256),((Inst[5]-230)%256),Inst[4];_mHit=true; else local A = Inst[1]
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, Inst[4])))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; end;  else if 33376<DS then Stk[Inst[1]][Stk[Inst[4]]]=Stk[BitXOR(Inst[5],218)]; else _ma0,_mb0,_mc0=((Inst[5]-197)%256),(BitXOR((Inst[1]-135)%256,188)),((Inst[4]-51)%256);_mHit=true; end;  end;  end;  end;  else if (DS+364)>50882 then if DS<=57430 then if 54058>=DS then local A = Inst[1]
local Limit = Inst[5]
if Limit == A + 1 then
	Stk[A], Stk[A + 1] = Stk[A](Unpack(Stk, A + 1, Inst[4]));
else
	local Results = { Stk[A](Unpack(Stk, A + 1, Inst[4])) };
	local Edx = 0;
	for Idx = A, Limit do 
		Edx = Edx + 1;
		Stk[Idx] = Results[Edx];
	end;
end; else if BitXOR(DS,22393)==33781 then _ma0,_mb0,_mc0=((Inst[4]-201)%256),((Inst[1]-190)%256),((Inst[5]-229)%256);_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],35)),(BitXOR(Inst[5],71)),(BitXOR(Inst[1],205));_mHit=true; end;  end;  else if 58852>=DS then if DS>58402 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-183)%256,95)),((Inst[1]-83)%256),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],3)),(BitXOR(Inst[1],182)),(BitXOR((Inst[4]-82)%256,102));_mHit=true; end;  else if BitXOR(DS,37367)==30725 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-221)%256,120)),((Inst[1]-146)%256),Inst[4];_mHit=true; else local A = (BitXOR((Inst[4]-48608)%65536,30682));
local T = Stk[A];
local Off = (((Inst[5]-5427)%65536) - 1) * 50 - A;
for Idx = A + 1, (BitXOR(Inst[1],53967)) do
	T[Off + Idx] = Stk[Idx];
end; end;  end;  end;  else if (DS+188)<=43356 then if not (38728>=DS) then local A = Inst[1]
Stk[A](Stk[A + 1]) else local A = (BitXOR(Inst[1],46))
if _ov then
	local _aN = Top - A; local _ab = {};
	for _ai = 1, _aN do local _si = A + _ai; if _si >= _cb then _ab[_ai] = _ov[_si] else _ab[_ai] = Stk[_si] end end;
	_ov = nil;
	Stk[A] = Stk[A](Unpack(_ab, 1, _aN));
else
	Stk[A] = Stk[A](Unpack(Stk, A + 1, Top));
end; end;  else if (DS+80)>44646 then if BitXOR(DT,30094)==7830 then local A = (BitXOR(Inst[5],55566));
local T = Stk[A];
local Off = ((BitXOR(Inst[4],57910)) - 1) * 50 - A;
for Idx = A + 1, (BitXOR(Inst[1],60458)) do
	T[Off + Idx] = Stk[Idx];
end; else local A = Inst[1];local B = Inst[4];if _ce then _ce[6]=2;_ce[7]=A;_ce[8]=B;end;local Step = Stk[A + 2];local Index = Stk[A] + Step;Stk[A] = Index;if (Step > 0) then 	if (Index <= Stk[A+1]) then
		InstrPoint = B;
		Stk[A+3] = Index;
	end
elseif (Index >= Stk[A+1]) then
	InstrPoint = B;
	Stk[A+3] = Index;
end
 end;  else if BitXOR(DS,16424)==60264 then _ma0,_mb0,_mc0=Inst[1],Inst[4],Inst[5];_mHit=true; else local A = (BitXOR(Inst[1],19))
Stk[A] = Stk[A](Stk[A + 1])  end;  end;  end;  end;  end;  end;  else if (DS+127)<=29764 then if DS<=15663 then if 9081>=DS then if (DS+285)>5562 then if DS>6363 then if not (6831>=DS) then Stk[(Inst[1]-101)%65536]=Env[Z1_(PFn,SKey,PKey,InstrPoint,Inst[4],32076,CPool,PAcc)]; else _ma0,_mb0,_mc0=(BitXOR(Inst[5],237)),(BitXOR(Inst[1],17)),Inst[4];_mHit=true; end;  else local A = (BitXOR((Inst[1]-229)%256,162));
local B = Inst[4];
local C = (BitXOR((Inst[5]-220)%256,80));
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
end; end;  else if DS>3519 then local A = (BitXOR((Inst[1]-240)%256,136));local Index = Stk[A];local Limit = Stk[A + 1];local Step = Stk[A + 2];
if Type(Index) ~= 'number' then Index = _hcNk[21](Index);Stk[A] = Index;end;
if Type(Limit) ~= 'number' then Limit = _hcNk[21](Limit);Stk[A + 1] = Limit;end;
if Type(Step) ~= 'number' then Step = _hcNk[21](Step);Stk[A + 2] = Step;end;
if (Step > 0) then 	if (Index > Limit) then
		InstrPoint = Inst[4];
	else
		Stk[A+3] = Index;
	end
elseif (Index < Limit) then
	InstrPoint = Inst[4];
else
	Stk[A+3] = Index;
end
 else Stk[BitXOR(Inst[1],34)]=Stk[BitXOR(Inst[4],67)]; end;  end;  else if (DS+72)<=13005 then if (DS+134)<=9635 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],44)),Inst[4],Inst[5];_mHit=true; else if 12201<DS then local A=BitXOR(Inst[1],193);Stk[A]=Stk[A](Unpack(Stk,A+1,Top)); else InstrPoint=InstrPoint+1;local _si=Instr[InstrPoint];Stk[BitXOR(_si[1],170)]=Stk[_si[4]]-Z3_(24763,InstrPoint,SKey,PFn,CPool,_si[5],PKey,PAcc); end;  end;  else if 13635>=DS then if not (13023>=DS) then _ma0,_mb0,_mc0=(BitXOR((Inst[4]-19233)%65536,8061)),(BitXOR((Inst[1]-12654)%65536,22650)),(BitXOR(Inst[5],42287));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[4],173)),(BitXOR(Inst[5],187)),Inst[1];_mHit=true; end;  else if DS>14583 then _ma0,_mb0,_mc0=(BitXOR(Inst[1],113)),Inst[4],(BitXOR(Inst[5],227));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR(Inst[1],39)),Inst[5],(BitXOR((Inst[4]-237)%256,162));_mHit=true; end;  end;  end;  end;  else if 19749>=DS then if 18735>=DS then if not (DS>16293) then local _uc=(BitXOR((Inst[1]-65)%256,2));local _np=_VMC(33081,56993,_uc,PAcc,53700,Deserialize,InstrPoint,Proto,Inst[4],PKey,CTag);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[41])%65536)%512)==26 then local _r=Mvm[4];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[4]] or {Upvalues,Mvm[4]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[(BitXOR((Inst[5]-155)%256,141))]=Wrap(29225,_np,nil,NewUvals,46763,Env,0,0); else if DS>18633 then _ma0,_mb0,_mc0=(BitXOR(Inst[5],60)),((Inst[1]-211)%256),(BitXOR(Inst[4],207));_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-150)%256,157)),Inst[4],Inst[5];_mHit=true; end;  end;  else if DS>19221 then if DS>19233 then local _jb=Inst[4];if _ce then _ce[6]=1;_ce[7]=_jb;end;InstrPoint=_jb; else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-47)%256,107)),(BitXOR(Inst[1],192)),(BitXOR((Inst[4]-116)%256,131));_mHit=true; end;  else local A = Inst[1]
Stk[A] = Stk[A]() end;  end;  else if 24063>=DS then if DS<=22407 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-17)%256,95)),(BitXOR(Inst[1],238)),Inst[4];_mHit=true; else _ma0,_mb0,_mc0=((Inst[5]-17)%256),((Inst[4]-48)%256),((Inst[1]-148)%256);_mHit=true; end;  else if 25479>=DS then if BitXOR(DS,443)==24084 then local _np=_VMC(34828,33333,0,PAcc,53700,Deserialize,InstrPoint,Proto,BitXOR(Inst[4],226),PKey,CTag);Stk[BitXOR(Inst[1],84)]=Wrap(52961,_np,nil,nil,54775,Env,0,0); else local A = (BitXOR(Inst[5],16147))
Stk[A](Stk[A + 1]) end;  else if not (28329>=DS) then _ma0,_mb0,_mc0=(BitXOR(Inst[5],168)),(BitXOR((Inst[1]-254)%256,86)),(BitXOR((Inst[4]-132)%256,148));_mHit=true; else local _uc=Inst[5];local _np=_VMC(27671,1220,_uc,PAcc,53700,Deserialize,InstrPoint,Proto,Inst[4],PKey,CTag);local Indexes={};local _pu;for Idx=1,_uc do InstrPoint=InstrPoint+1;local Mvm=Instr[InstrPoint];if (BitXOR(BitXOR(Mvm[3],PKey),(InstrPoint*KP_[41])%65536)%512)==26 then local _r=Mvm[4];if not Lupvals then Lupvals={} end;local _u=Lupvals[_r];if not _u then _u={Stk,_r};Lupvals[_r]=_u;end;Indexes[Idx-1]=_u;else if not _pu then _pu=Upvalues and Rawget(Upvalues,_UV_K) end;Indexes[Idx-1]=_pu and _pu[Mvm[4]] or {Upvalues,Mvm[4]};end;end;local NewUvals=Setmetatable({[_UV_K]=Indexes},_UV_MT);Stk[Inst[1]]=Wrap(46647,_np,nil,NewUvals,23589,Env,0,0); end;  end;  end;  end;  end;  else if not (DS>44865) then if DS>35595 then if not (DS>36693) then if (DS+374)<=36323 then _ma0,_mb0,_mc0=((Inst[1]-239)%256),Inst[4],Inst[5];_mHit=true; else if BitXOR(DS,41643)==11312 then local A = ((Inst[1]-66)%256)
Stk[A] = Stk[A](Stk[A + 1])  else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-132)%256,247)),Inst[4],Inst[5];_mHit=true; end;  end;  else if 37425>=DS then local A = (BitXOR(Inst[5],202))
Stk[A] = Stk[A](Unpack(Stk, A + 1, (BitXOR((Inst[4]-115)%256,59))))  else if not (DS>41115) then if 40599<DS then local A = (BitXOR(Inst[1],187))
Stk[A] = Stk[A](Stk[A + 1])  else _ma0,_mb0,_mc0=((Inst[1]-46)%256),(BitXOR(Inst[4],43)),Inst[5];_mHit=true; end;  else if BitXOR(DT,12225)==17750 then if Lupvals then _CloseUV(Lupvals,Stk,(BitXOR(Inst[5],22))) end; else _ma0,_mb0,_mc0=(BitXOR((Inst[5]-34)%256,96)),Inst[4],((Inst[1]-225)%256);_mHit=true; end;  end;  end;  end;  else if not (DS>33459) then _ma0,_mb0,_mc0=((Inst[1]-156)%256),Inst[5],((Inst[4]-100)%256);_mHit=true; else if not (DS>34599) then if (DT+DS)==45537 then local A = Inst[1]
Stk[A] = Stk[A](Stk[A + 1])  else _ma0,_mb0,_mc0=((Inst[5]-188)%256),(BitXOR(Inst[1],38)),(BitXOR(Inst[4],72));_mHit=true; end;  else if BitXOR(DT,59970)==56188 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-167)%256,81)),((Inst[4]-136)%256),Inst[1];_mHit=true; else _ma0,_mb0,_mc0=(BitXOR((Inst[1]-136)%256,64)),Inst[4],Inst[5];_mHit=true; end;  end;  end;  end;  else if DS<=52131 then if (DS+131)<=47708 then if (DS+155)~=47732 then Stk[(Inst[1]-90)%65536]=Env[Z_(InstrPoint,SKey,PAcc,CPool,Inst[4],43061,PFn,PKey)]; else _ma0,_mb0,_mc0=(BitXOR((Inst[4]-24446)%65536,27266)),((Inst[1]-38265)%65536),(BitXOR((Inst[5]-47106)%65536,27298));_mHit=true; end;  else if 48501>=DS then _ma0,_mb0,_mc0=((Inst[4]-66)%256),((Inst[1]-49)%256),Inst[5];_mHit=true; else if 49101>=DS then if DS>48969 then _ma0,_mb0,_mc0=(BitXOR((Inst[5]-124)%256,251)),(BitXOR((Inst[4]-221)%256,106)),Inst[1];_mHit=true; else _ma0,_mb0,_mc0=((Inst[4]-39)%256),(BitXOR(Inst[5],211)),((Inst[1]-119)%256);_mHit=true; end;  else if DS>49467 then _ma0,_mb0,_mc0=(BitXOR(Inst[4],201)),Inst[5],Inst[1];_mHit=true; else local _A=BitXOR(Inst[1],23);Stk[_A+1],Stk[_A]=_VMC(61876,25783,nil,Inst[4],10397,nil,PKey,PFn,(Stk[_A+1]+138)%RT_[12],Inst[5],InstrPoint); end;  end;  end;  end;  else if DS>53253 then if DS>55245 then if DS>55833 then if not (57453>=DS) then _ma0,_mb0,_mc0=((Inst[1]-107)%256),Inst[4],(BitXOR(Inst[5],180));_mHit=true; else local A = ((Inst[5]-64619)%65536)
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, ((Inst[1]-56197)%65536))))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; end;  else _ma0,_mb0,_mc0=(BitXOR(Inst[5],132)),Inst[1],Inst[4];_mHit=true; end;  else if 54021<DS then _ma0,_mb0,_mc0=((Inst[1]-217)%256),((Inst[5]-86)%256),(BitXOR((Inst[4]-166)%256,61));_mHit=true; else InstrPoint=InstrPoint+1;local _si=Instr[InstrPoint];Stk[BitXOR(_si[1],43)]=Stk[_si[4]]-Z_(InstrPoint,SKey,PAcc,CPool,_si[5],6165,PFn,PKey); end;  end;  else if BitXOR(DT,44516)==9599 then if Lupvals then _CloseUV(Lupvals,Stk,0) end;local A=Inst[1];do return Stk[A](Unpack(Stk,A+1,Inst[4])) end; else local A = ((Inst[5]-53291)%65536)
local Results, Limit = _R(Stk[A](Unpack(Stk, A + 1, (BitXOR(Inst[1],7003)))))
Top = Limit + A - 1
if _cb and Top>=_cb then _ov={};local Edx=0;for Idx=A,Top do Edx=Edx+1;if Idx<_cb then Stk[Idx]=Results[Edx] else _ov[Idx]=Results[Edx] end;end;else _ov=nil;local Edx=0;for Idx=A,Top do Edx=Edx+1;Stk[Idx]=Results[Edx];end;end; end;  end;  end;  end;  end;  end  end  end  end  end; 
			if _mHit then local _ck=Enum+1;local _rl=_hcNk[12][_ck];if _ce and _rl and _rl>0 and _mKeys and _cw==_hcNk[15] and _cw~=0 then local _psl=(_rl>=128 and 4 or 0)+((Enum+DT)%4)+1;local _mpk=_mKeys[_psl];local _mf=_mKeys[9];local _fck=(_mpk and _mf) and (_mf*2048+_ck) or nil;local _fn=_fck and _hcNk[13][_fck] or nil;if _fn and _hcNk[14][_fck]==_mpk then _ce[6]=_fn;_ce[7]=_ma0;_ce[8]=_mb0;_ce[9]=_mc0;_ce[10]=_psl;_ce[11]=_mpk;_ce[12]=nil;_ce[13]=nil;_ce[14]=nil;_ce[15]=nil;_ce[16]=nil;_ce[17]=nil;_ce[18]=nil;InstrPoint=_MVM_EXEC(_fn,PFn,PKey,CTag,Upvalues,49097,_ma0,InstrPoint,26094,PAcc,_mc0,SKey,Env,_mb0,Stk,CPool); else InstrPoint=_MVM_RUN(Env,Enum,PKey,Upvalues,CTag,PAcc,SKey,PFn,54848,_mb0,_mKeys,_ce,Stk,CPool,InstrPoint,DT,_ma0,_mc0); end;else InstrPoint=_MVM_RUN(Env,Enum,PKey,Upvalues,CTag,PAcc,SKey,PFn,54848,_mb0,_mKeys,_ce,Stk,CPool,InstrPoint,DT,_ma0,_mc0); end;end;end;if PathReg and not _trk and _cw==_c1[4] and _cw==_hcNk[9] and _cw~=0 then local _nx=_ctxC[InstrPoint+1];local _hp=0;while _nx and _nx[6]==4 and _nx[1]==Stk[PathReg] and (not _nx[10] or _cw==_coCw) and _hp<4 do Stk[PathReg]=_nx[7];InstrPoint=_nx[8]-_cw;_lt=_lt-_nx[9]-1;_nx=_ctxC[InstrPoint+1];_hp=_hp+1;end;end;
			InstrPoint	= InstrPoint + 1;
		end;
    end;
	return _wf;
end;	


  _mkSt = function(pfn,_zd1,pk,ct,_zd2)
    local sl = {};
    local fl = (pk * KP_[1] + ct * KP_[26] + (pfn[1] % 59627) + _chkWit(34222,ct,false,pk) * KP_[74]) % 59627;
    local _obj = Setmetatable({}, {
      ['__newind'..'ex'] = function(self, k, v)
        sl[k] = v;
        fl = (fl * KP_[94] + k * 131 + (v % 59627)) % 59627;
        _stW[self] = (_stW[self] or 0) + 1;
      end,
      [Char(95)..'_index'] = function(_, k)
        if k == 5 then return fl end;
        return ((sl[k] or 0) + BitXOR(fl, (k * KP_[92]) % 59627)) % 59627;
      end,
      ['__met'..'atable'] = false
    });
    _stW[_obj] = 0;
    return _obj;
  end;
  _mkPf = function(_zd2,sig,ct,_zd1,pk)
    local s0 = sig or 0;
    local p0 = pk or 1;
    local c0 = ct or 1;
    return Setmetatable({}, {
      __call = function(_, a, b, c)
        local a0 = a or 0;
        local x = (a0 + s0 + p0 * KP_[107]) % RT_[12];
        local ma, mb = _mx(60510,((c or 0) % 65536) + (s0 % 65536),((b or 0) % 65536) + (c0 % 65536),1864,x);
        return (BitXOR(ma, mb) + ((s0 * KP_[95]) % 4294754393) + WB_KEY_[((a0 + s0 + p0) % 32) + 1] * 60679) % RT_[12];
      end,
      ['_'..'_index'] = function(_, k)
        if k == 1 then return s0 end;
        return BitXOR(s0, (k * KP_[28]) % POW2_[29]);
      end,
      ['__m'..'etatable'] = false
    });
  end;
_ziResetKey = function()
  WB_KEY_[1]=(WB_KEY_[1]+97)%256;
  WB_INV_[20]=(WB_INV_[20]+53)%256;
end;
do
local _zBuf, _zCap, out = HasBuf and BufCreate(512) or nil, 512, {};
Z_ = function(pc,sk,acc,cpool,v,_zd1,pfn,pk)
  if Type(v)~='table' then return v end;
  local _zt = v[ZI_ST_TAG];
  if not _zt then return v end;
  local ua = (acc or 0) % RT_[12];
  local bpc = pc or 0;
  local _sk0 = sk or 0;
  if _cw == _zcCw and _cw ~= 0 then
    local _zb = ZC_[v];
    local c = _zb and _zb[bpc];
    if c ~= nil and c[2] == pk and c[3] == ua and c[4] == _sk0 and c[5] == pfn then return c[1] end;
  end;
  local cid = v[1];
  local idx = v[2];
  local _w = _VMC(29309,20156,nil,idx,3736,nil,nil,nil,cid,nil,nil);
  local ps0 = pfn[1];
  local pfz = pfn(cid, idx, (pk or 1) + bpc);
  local ma, mb = _VMC(53342,21785,nil,BitXOR(cid, bpc),12498,nil,nil,nil,ua,BitXOR(idx, ps0 % 65536),nil);
  local uaLo = ua % POW2_[22];
  local uaHi = Floor(ua / POW2_[22]);
  local stA = (idx * KP_[22] + cid * KP_[97] + RT_[9] + uaLo * 60679 + (pfz % 4294499593) + _w * KP_[74] + ma * KP_[8] + _sk0 * KP_[96] + (pk or 1) * KP_[21]) % 4294499593;
  local stB = (uaHi * 60679 + mb * KP_[15] + (ps0 % 60679) * 997 + (Floor(pfz / 4096) % 4294957157) + idx * KP_[117] + _w * 257 + (RT_[2] % 4294957157) + (pk or 1) * KP_[62] + cid * KP_[36] + (BitXOR(_sk0, cid) % 4294957157) * 131 + KP_[102]) % 4294957157;
  local _wr = 1;
  while _wr <= 2 do
    local _tA = (BitXOR(stA, (stB % 65536) * 65536 + Floor(stB / 65536)) * 60631 + stB + _wr * 23879) % 4294499593;
    local _tB = (BitXOR(stB, (_tA % 65536) * 65536 + Floor(_tA / 65536)) * 19219 + _tA + _wr * 16093) % 4294957157;
    stA, stB = _tA, _tB;
    _wr = _wr + 1;
  end;
  local wbMul, wbAdd, wbMulB, wbAddB = KP_[16], KP_[86], KP_[79], KP_[12];
  local _wkZ, _wiZ, _bxZ, _byZ, _flZ = WB_KEY_, WB_INV_, BitXOR, Byte, Floor;
  local oLen = 0;
  local cur = v;
  local hop = 0;
  while cur do
    hop = hop + 1;
    if hop > 27 then error('XZZ') end;
    local s = cur[5];
    local flen = #s;
    if flen == 0 then break end;
    if flen < 15 then error('XZZ') end;
    local ph, l0, l1, l2, nx0, nx1 = 0, 0, 0, 0, 0, 0;
    local chk0, chk1, chk2, chk3, chk4, chk5, chk6, chk7 = 0, 0, 0, 0, 0, 0, 0, 0;
    local startOff, payEnd, macOff = 6, 6, flen - 8;
    local finA, finB = stA, stB;
    local tLen = 0;
    local sum0, sum1 = 0, 0;
    local lim = flen;
    local j = 0;
    repeat
      if j == macOff then finA, finB = stA, stB end;
      local cb = _byZ(s, j + 1);
      local k = (_flZ(stA / 1024) + _flZ(stB / 64) + _wkZ[(stA + stB + j * 5) % 32 + 1] + j * wbAdd) % 256;
      local p = (_wiZ[cb + 1] - k) % 256;
      local nA = (stA * wbMul + _bxZ(stB % 65536, p * 257 + k) + p + wbAdd) % 4294499593;
      local nB = (stB * wbMulB + _bxZ(stA % 65536, cb * 257 + (j * 131) % 65536) + k + wbAddB) % 4294957157;
      stA, stB = nA, nB;
      if j < 6 then
        if j == 1 then nx1 = p elseif j == 2 then l2 = p elseif j == 0 then l1 = p elseif j == 5 then ph = Floor(p / 16) elseif j == 3 then nx0 = p elseif j == 4 then l0 = p end;
        if j == 5 then
          tLen = l0 + l1 * 256 + l2 * 65536;
          startOff = 6 + ph;
          payEnd = startOff + tLen;
          if payEnd > macOff then error('XZZ') end;
        end;
      elseif j >= macOff then
        local mj = j - macOff;
        if mj == 1 then chk0 = p elseif mj == 2 then chk7 = p elseif mj == 0 then chk5 = p elseif mj == 5 then chk2 = p elseif mj == 3 then chk6 = p elseif mj == 7 then chk3 = p elseif mj == 4 then chk1 = p elseif mj == 6 then chk4 = p end;
      else
        local bi = j - 6;
        if j >= startOff and j < payEnd then
          oLen = oLen + 1;
          out[oLen] = (HasBuf or _zt == 2) and p or CHR_[p];
        end;
        sum0 = (sum0 * 3491 + p * (bi + 1) + 616) % 4294583719;
        sum1 = (sum1 * 1645 + p * ((bi * 9 + 25) % 64157) + 832) % 4294142813;
      end;
      j = j + 1;
    until j >= lim;
    local expA = (sum0 + l0 * 13 + l1 * 27 + nx0 * 7 + flen * 33 + (ma % 4294583719) + (finA % 4294583719)) % 4294583719;
    local expB = (sum1 + l2 * 25 + ph * 33 + nx1 * 13 + flen * 31 + (mb % 4294142813) + (finB % 4294142813)) % 4294142813;
    local gotA = chk0 + chk1 * 256 + chk2 * 65536 + chk3 * POW2_[24];
    local gotB = chk4 + chk5 * 256 + chk6 * 65536 + chk7 * POW2_[24];
    if gotA ~= expA or gotB ~= expB then error('XZZ') end;
    local nextIdx = nx0 + nx1 * 256;
    if nextIdx > 0 then
      cur = cpool and cpool[nextIdx];
      if not (Type(cur)=='table') or not cur[ZI_ST_TAG] then error('XZZ') end;
    else
      cur = nil;
    end;
  end;
  local res;
  if _zt == 2 then
    if oLen ~= 8 then error('XZZ') end;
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
    if _cw ~= _zcCw or _zcN >= 2394 then ZC_ = Setmetatable({}, {['__mod'..'e']='k'}); _zcCw = _cw; _zcN = 0; end;
    local _zb = ZC_[v];
    if not _zb then _zb = {}; ZC_[v] = _zb; end;
    if _zb[bpc] == nil then _zcN = _zcN + 1; end;
    _zb[bpc] = {res, pk, ua, _sk0, pfn};
  end;
  return res;
end;
end;
Z1_ = function(pfn,sk,pk,pc,v,_zd1,cpool,acc) return Z_(pc,sk,acc,cpool,v,12820,pfn,pk) end;
Z2_ = function(sk,pc,cpool,v,pk,_zd1,acc,pfn) return Z_(pc,sk,acc,cpool,v,54003,pfn,pk) end;
Z3_ = function(_zd1,pc,sk,pfn,cpool,v,pk,acc) return Z_(pc,sk,acc,cpool,v,27155,pfn,pk) end;
_rootEnv = _baseEnv;
if _G0_~=nil then
  local _kGS,_kRS,_kHB,_kCN,_kDC,_kCd=_dc(BitXOR(RT_[2],RT_[9]),{156,146,162,41,226,8,130,190,235,99},55800,BitXOR(RT_[5],RT_[9]),28711),_dc(BitXOR(RT_[2],RT_[9]),{22,106,58,10,46,58,112,249,178,191},25539,BitXOR(RT_[5],RT_[9]),26514),_dc(BitXOR(RT_[2],RT_[9]),{47,249,237,35,61,198,196,70,167},4582,BitXOR(RT_[5],RT_[9]),17036),_dc(BitXOR(RT_[2],RT_[9]),{112,129,51,244,109,219,169},27157,BitXOR(RT_[5],RT_[9]),39689),_dc(BitXOR(RT_[2],RT_[9]),{156,38,31,75,127,219,228,148,134,29},6321,BitXOR(RT_[5],RT_[9]),13500),_dc(BitXOR(RT_[2],RT_[9]),{183,6,147,34,253,83,120,186,34},421,BitXOR(RT_[5],RT_[9]),50062);
  local _kIA,_kCNm,_kInst,_kSig,_kConn=_dc(BitXOR(RT_[2],RT_[9]),{31,234,26},20335,BitXOR(RT_[5],RT_[9]),14973),_dc(BitXOR(RT_[2],RT_[9]),{231,80,115,177,218,248,234,207,206},64358,BitXOR(RT_[5],RT_[9]),35615),_dc(BitXOR(RT_[2],RT_[9]),{244,184,145,239,235,206,222,145},6000,BitXOR(RT_[5],RT_[9]),37136),_dc(BitXOR(RT_[2],RT_[9]),{190,48,58,98,96,138,138,231,34,67,11,175,29,140,34},40177,BitXOR(RT_[5],RT_[9]),2341),_dc(BitXOR(RT_[2],RT_[9]),{176,60,132,214,199,145,77,149,192,250,117,129,91,68,37,82,201,250,136},54234,BitXOR(RT_[5],RT_[9]),23096);
  local _hbDead=function()
    RT_[5]=(RT_[5]+253592)%4294754393;
    RT_[2]=(RT_[2]+31507)%4294754393;
    _cw=(_cw+34084)%60679;
    _cffCw=-1;
    _cffC=Setmetatable({},{['__mo'..'de']='k'});
    _hcNk[2]=false;
    _hcNk[3]=0;
    _hcNk[8]=_cffC;
    _hcNk[9]=-1;
    _coCw=-1;
    _cl5Cw=-1;
    _matCw=-1;
    _matC=Setmetatable({},{['__mo'..'de']='k'});
    _zcCw=-1;
    ZC_=Setmetatable({},{['__mod'..'e']='k'});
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
    _tokC=Setmetatable({},{[Char(95)..'_mode']='k'});
    _protoC=Setmetatable({},{['__mod'..'e']='k'});
    _ziResetKey();
  end;
  local okRs,rs=PCall(function() return _G0_[_kGS](_G0_,_kRS) end);
  local _hbSig=(okRs and Type(rs)=='userdata' and TypeOf~=nil and TypeOf(rs)==_kInst and rs[_kIA](rs,_kRS)==true and rs[_kCNm]==_kRS) and rs[_kHB] or nil;
  if not _hbSig or TypeOf(_hbSig)~=_kSig then
    _hbDead();
    Error('baM');
  end;
  local hbc;
  local _hbf=0;
  local okCon,_c0=PCall(function()
    return _hbSig[_kCN](_hbSig,function()
      _hbf=_hbf+1;
      if _hbf~=1 and _hbf%113~=0 then return end;
      if not _AT_PING() or (TypeOf~=nil and not _chkH0()) or not hbc or TypeOf(hbc)~=_kConn or hbc[_kCd]~=true then
        _hbDead();
        if hbc then PCall(function() hbc[_kDC](hbc) end) end;
      end;
    end);
  end);
  if not okCon or not _c0 or TypeOf(_c0)~=_kConn or _c0[_kCd]~=true then
    _hbDead();
    Error('baM');
  end;
  hbc=_c0;
  _atW[7]=hbc;
  _atW[8]=_kConn;
  _atW[9]=_kCd;
end;
return Wrap(4421,Deserialize(((KP_[102] + (KP_[61]) * KP_[45] + (RT_[2] % 4294767397)) % 4294767397),1,41390,_rootBytes,((RT_[9] + (KP_[61]) * KP_[110]) % 4294754393)),_VMC(46762,35860,nil,KP_[61],4614,nil,nil,nil,BitXOR(KP_[101],BitXOR(RT_[5],RT_[2])%POW2_[29]),1,nil),{},47299,_rootEnv,1,KP_[61])();
end;

_g0Run = function()
do
  local function _g0Die() local _z=nil; return _z-1 end;
  local _cTag = '['..'C]';
  local BufCreate,BufReadU32,BufReadStr,BufWriteU32 = _BF_[8],_BF_[10],_BF_[3],_BF_[1];
  if not HasB32 or not HasBuf or TypeOf==nil or Type(TypeOf)~='function' then _g0Die() end;
  if 'table'~=Type(table) or 'function'~=Type(table.isfrozen) or Type(Dbg)~='table' or Type(Dbg.info)~='function' then _g0Die() end;
  if _G0_==nil or _W0_==nil or _I0_==nil or 'function'~=Type(_I0_.new) then _g0Die() end;
  if 'userdata'~=Type(_G0_) or 'userdata'~=Type(_W0_) or Type(GetMetatable(_G0_))~='string' then _g0Die() end;
  if Type(os)~='table' or not table.isfrozen(os) or Type(buffer)~='table' or not table.isfrozen(buffer) or Type(utf8)~='table' or not table.isfrozen(utf8) or Type(string)~='table' or not table.isfrozen(string) or Type(bit32)~='table' or not table.isfrozen(bit32) or Type(math)~='table' or not table.isfrozen(math) or Type(table)~='table' or not table.isfrozen(table) then _g0Die() end;
  if 'function'~=Type(utf8.nfcnormalize) or 'function'~=Type(utf8.nfdnormalize) then _g0Die() end;
  if 'function'~=Type(buffer.readf32) or 'function'~=Type(buffer.writef32) or Vector3==nil or 'function'~=Type(Vector3.new) then _g0Die() end;
  if 'function'~=Type(bit32.byteswap) or 'function'~=Type(bit32.rrotate) then _g0Die() end;
  local _gb=BufCreate(8); buffer.writef32(_gb,0,0.2); buffer.writef32(_gb,4,-0.6);
  local _gv=Vector3.new(0.2,-0.6,25617103);
  if _gv.Z~=25617104 or _gv.X==0.2 or _gv.X~=buffer.readf32(_gb,0) or _gv.Y==-0.6 or _gv.Y~=buffer.readf32(_gb,4) then _g0Die() end;
  local _v3=Vector3.new(-8,14,-15);
  if Type(_v3)=='table' or vector==nil or 'function'~=Type(vector.create) or not Rawequal(_v3,vector.create(-8,14,-15)) or TypeOf(_v3)~=TypeOf(vector.create(-8,14,-15)) then _g0Die() end;
  local _c65=Char(75);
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
      local _lv={2,5,3,4};
      for _k=1,4 do local _v=_lv[_k]; _ft[_v]=Dbg.info(_v,'f') end;
    end;
    local _ok=Xpcall(_cb,_eh);
    return (not _ok) and _rqRaw(_ft[2],_fn) and _rqRaw(_ft[3],_cb) and _rqRaw(_ft[4],Xpcall) and _rqRaw(_ft[5],_g0xp);
  end;
  if not _g0xp(Xpcall,0) or not _g0xp(PCall,0) or not _g0xp(Dbg.info,2,-1,'f') or not _g0xp(GetFEnv,1,-1) or not _g0xp(Error,0) then _g0Die() end;
  do
    local _preF = {Tostring,Unpack,Concat,ToNumber,Char,Rawget,Rawset,Setmetatable,GetMetatable,BufReadStr,BufWriteU32};
    if _H0_[22]~=nil then _preF[#_preF+1]=_H0_[22] end;
    local _useSf = 'function'==Type(Setfenv);
    for _pi=1,#_preF do
      local _pf=_preF[_pi];
      if Type(_pf)~='function' or Dbg.info(_pf,'s')~=_cTag or Dbg.info(_pf,'l')~=-1 or (_useSf and PCall(Setfenv,_pf,{})) then _g0Die() end;
    end;
  end;
  do
    local _e0 = GetFEnv();
    local _kI, _kN = '__inde'..'x', Char(95)..'_newindex';
    if 'table'~=Type(_e0) then _g0Die() end;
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
      if 'table'~=Type(_mt) or Type(Rawget(_mt,_kI))=='function' or Type(Rawget(_mt,_kN))=='function' then _g0Die() end;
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
    local _niLv = 22 - 20;
    local function _niCb() local _nk; _e0[_nk] = 1 end;
    local _niOk = Xpcall(_niCb, function() _niF2 = Dbg.info(_niLv,'f') end);
    if _niOk or not _rqRaw(_niF2, _niCb) then _g0Die() end;
  end;
  local _g0mm;
  _g0mm=function(_cb)
    local _ft,_s2,_l2={};
    local function _eh()
      local _lv={5,3,4,2};
      for _k=1,4 do local _v=_lv[_k]; _ft[_v]=Dbg.info(_v,'f') end;
      _s2=Dbg.info(2,'s'); _l2=Dbg.info(2,'l');
    end;
    local _ok=Xpcall(_cb,_eh);
    if _ok or _ft[2]==nil or _s2~=_cTag or _l2~=-1 or _rqRaw(_ft[2],_cb) then return false end;
    if Type(Setfenv)=='function' and PCall(Setfenv,_ft[2],{}) then return false end;
    return _rqRaw(_ft[3],_cb) and _rqRaw(_ft[4],Xpcall) and _rqRaw(_ft[5],_g0mm);
  end;
  if not _g0mm(function() local _r=_G0_.x6ebdj6; return _r end) or not _g0mm(function() local _r=_G0_:z2lqycdqrr(); return _r end) or not _g0mm(function() _G0_.x6ebdj6=1; return nil end) or not _g0xp(_I0_.new,0) then _g0Die() end;
  do
    local function _g0h(_s)
      if Type(_s)~='string' then return 0 end;
      local _h=37;
      local _i=1; while _i<=#_s do _h=(_h*181+Byte(_s,_i)+_i*35)%61909; _i=_i+1 end;
      return _h;
    end;
    local _u0,_u1=BufReadU32(_gb,0),BufReadU32(_gb,4);
    local _sw0=bit32.byteswap(_u0);
    local _rr1=bit32.rrotate(_u1,10);
    local _g0u=utf8.nfcnormalize(Char(225,132,143,225,133,162,225,134,191,225,132,144,225,133,174,225,132,144,225,133,166,225,134,183));
    local _hU=_g0h(_g0u);
    _atW[5]=(2150240007+BitXOR(_u0,_rr1)*37539+(_gv.Z%4294821107)*50919+_hU*8297+_g0h(GetMetatable(_G0_))*39325+_g0h(Dbg.info(Dbg.info,'n'))*36871+_g0h(Dbg.info(PCall,'n'))*50513)%4294821107;
    _atW[6]=(1173165846+BitXOR(_u1,_sw0)*39869+(_sw0%61909)*32461+_hU*26359+_g0h(TypeOf(_v3))*15159+_g0h(Dbg.info(Xpcall,'n'))*39703+(_rr1%61909)*16203)%4294818097;
  end;
end;
end;
do
  local _bs = 456268;
  while _bs ~= 491861 do
  if _bs == 56729 then
    _atGuard(function()
  local ox,ex=Xpcall(function() return 236 end,function() return 0 end);
  if not ox or ex~=236 then return false,0 end;
  local xo,xr=Xpcall(function() Error('sVvw',0) end,function(e) return Find(Tostring(e),'sVvw',1,true)~=nil end);
  if xo or not xr then return false,0 end;
  local gs=Gsub('f4j1','(%a)(%d)',function(x,y) return y..x end);
  if gs~='4f1j' then return false,0 end;
  local st={3,1,2}; Sort(st);
  if st[1]~=1 or st[2]~=2 or st[3]~=3 then return false,0 end;
  return true,(ex*43+428);
end,4,51440);
    _bs = 182123;
  elseif _bs == 859434 then
    _baseEnv = GetFEnv();
_atCore = {Sort,Tostring,Char,GetMetatable,CoCreate,Rawget,Rawequal,Byte,Find,Insert,ToNumber,Unpack,Sub,Setmetatable,CoResume,Rawset,Select,Next,Gsub,Type,Error,Concat,Xpcall,PCall,CoYield};
_atSnap = {{_baseEnv,'rawget',Rawget},{_baseEnv,'rawset',Rawset},{_baseEnv,'next',Next},{string,'byte',Byte},{_baseEnv,'type',Type},{_baseEnv,'tostring',Tostring},{_baseEnv,'rawequal',Rawequal},{coroutine,'create',CoCreate},{_baseEnv,'getmetatable',GetMetatable},{string,'sub',Sub},{_baseEnv,'setmetatable',Setmetatable},{_baseEnv,'error',Error},{_baseEnv,'xpcall',Xpcall},{coroutine,'yield',CoYield},{string,'find',Find},{_baseEnv,'tonumber',ToNumber},{table,'sort',Sort},{string,'gsub',Gsub},{_baseEnv,'pcall',PCall},{coroutine,'resume',CoResume},{_baseEnv,'select',Select},{table,'insert',Insert},{table,'concat',Concat},{string,'char',Char}};
    _bs = 598116;
  elseif _bs == 587914 then
    if _atRan ~= 4 then Error('wUE'); end;
    _bs = 733825;
  elseif _bs == 182123 then
    _atGuard(function()
  local mtHit=false;
  local pa=Setmetatable({},{__eq=function() mtHit=true;return false end});
  local pb=Setmetatable({},GetMetatable(pa));
  if Rawequal(pa,pb) or not Rawequal(pa,pa) or mtHit then return false,0 end;
  local idxHit=false;
  local pt=Setmetatable({},{__index=function() idxHit=true;return 99 end,__newindex=function() idxHit=true end});
  Rawset(pt,'p7',202);
  local gv=Rawget(pt,'p7');
  if gv~=202 or Rawget(pt,'kN3')~=nil or idxHit then return false,0 end;
  if Tostring({})==Tostring({}) then return false,0 end;
  local oe,em=PCall(function() Error('cy59Dt',0) end);
  if oe or not Find(Tostring(em),'cy59Dt',1,true) then return false,0 end;
  local o2,r1,r2=PCall(function() return 178,nil,104 end);
  if not o2 or r1~=178 or r2~=nil or Select('#',1,nil,3)~=3 then return false,0 end;
  local rs=Char(8,180,209);
  if #rs~=3 or Byte(rs,1)~=8 or Byte(rs,2)~=180 or Byte(rs,3)~=209 then return false,0 end;
  local w=gv+(#rs)*43+Byte(rs,1)*7+Byte(rs,2)*23+Byte(rs,3)+Select('#',1,nil,3)*63+r1+496;
  return true,w;
end,2,7132);
    _bs = 786633;
  elseif _bs == 786633 then
    _atGuard(function()
  if not HasB32 or not HasBuf then return false,0,0 end;
  local BufCreate,BufReadU32,BufWriteU8,BufWriteU32,BufReadStr,BufCopy=_BF_[8],_BF_[10],_BF_[12],_BF_[1],_BF_[3],_BF_[5];
  if TypeOf==nil or Type(TypeOf)~='function' then return false,0,0 end;
  local _kIF=_dc(_atW[6],{136,143,131,77,26,90,249,85},2539,_atW[5],47430);
  if Type(table)~='table' or Type(table[_kIF])~='function' then return false,0,0 end;
  if Type(Dbg)~='table' or Type(Dbg.info)~='function' then return false,0,0 end;
  if _G0_==nil or _W0_==nil or _I0_==nil or Type(_I0_.new)~='function' then return false,0,0 end;
  local _ds1=Dbg.info(TypeOf,'s');
  local _fBsw0,_fWf0,_fPk0=bit32[_dc(_atW[6],{181,136,71,2,246,120,10,90},18011,_atW[5],37506)],buffer[_dc(_atW[6],{157,222,244,225,86,24,183,75},45350,_atW[5],46588)],string[_dc(_atW[6],{142,83,16,121},29758,_atW[5],43488)];
  if Dbg.info(TypeOf,'l')~=-1 or Dbg.info(table[_kIF],'l')~=-1 or Dbg.info(_fBsw0,'l')~=-1 or Dbg.info(_fWf0,'l')~=-1 or Dbg.info(_fPk0,'l')~=-1 then return false,0,0 end;
  if _ds1~=Dbg.info(table[_kIF],'s') or _ds1~=Dbg.info(_fBsw0,'s') or _ds1~=Dbg.info(_fWf0,'s') or _ds1~=Dbg.info(_fPk0,'s') then return false,0,0 end;
  if not table[_kIF](string) or not table[_kIF](bit32) or not table[_kIF](buffer) then return false,0,0 end;
  local _roK=_dc(_atW[6],{8,33,233,102,161,248,127,73},14674,_atW[5],19306);
  if PCall(function() Rawset(string,_roK,1) end) or PCall(function() string[_roK]=1 end) then return false,0,0 end;
  local function _sh(s)
    if Type(s)~='string' then return 0 end;
    local h=37;
    local i=1; while i<=#s do h=(h*181+Byte(s,i)+i*35)%61909; i=i+1 end;
    return h;
  end;
  local function _fs(n)
    local v=Floor(n+0.5);
    return ((v%61909)+61909)%61909;
  end;
  local _V3,_CF,_EN,_U2,_C3=_baseEnv[_dc(_atW[6],{216,157,60,172,191,209,156},59557,_atW[5],42931)],_baseEnv[_dc(_atW[6],{48,118,13,62,197,122},62818,_atW[5],45944)],_baseEnv[_dc(_atW[6],{105,20,58,25},43210,_atW[5],42854)],_baseEnv[_dc(_atW[6],{129,177,219,52,102},35228,_atW[5],42201)],_baseEnv[_dc(_atW[6],{206,215,69,149,131,42},4057,_atW[5],62805)];
  if not _V3 or not _CF or not _EN or not _U2 or not _C3 then return false,0,0 end;
  local _RN,_U8=_baseEnv[_dc(_atW[6],{230,101,74,252,34,73},32543,_atW[5],15793)],_baseEnv[_dc(_atW[6],{147,35,158,128},40520,_atW[5],14057)];
  local _fNfc,_fNfd=_U8 and _U8[_dc(_atW[6],{122,154,235,247,6,33,143,139,30,51,104,48},14143,_atW[5],2404)],_U8 and _U8[_dc(_atW[6],{172,77,150,165,255,115,93,251,232,98,197,88},41298,_atW[5],54047)];
  if not _RN or not _U8 or Type(_RN.new)~='function' or Type(_fNfc)~='function' or Type(_fNfd)~='function' then return false,0,0 end;
  if not table[_kIF](_U8) then return false,0,0 end;
  if Dbg.info(_RN.new,'s')~=_ds1 or Dbg.info(_RN.new,'l')~=-1 or Dbg.info(_fNfc,'s')~=_ds1 or Dbg.info(_fNfc,'l')~=-1 or Dbg.info(_fNfd,'s')~=_ds1 or Dbg.info(_fNfd,'l')~=-1 then return false,0,0 end;
  local _gA,_gB,_gC,_gD,_gE,_gF,_gG,_gH,_gI,_gJ=0,0,0,0,0,0,0,0,0,0;
  do
    local _vNew=_V3[_dc(_atW[6],{230,162,82},7872,_atW[5],7055)];
    local _v1=_vNew(1,6,18);
    local _v2=_vNew(-2,8,-4);
    local _vc=_v1[_dc(_atW[6],{13,114,13,190,79},43034,_atW[5],60114)](_v1,_v2);
    local _vd=_v1[_dc(_atW[6],{48,233,246},53039,_atW[5],7171)](_v1,_v2);
    local _cf=_CF[_dc(_atW[6],{211,49,159,141,180,25,193,241,101,88},1778,_atW[5],58573)](_vNew(-15,-29,22),_vNew(1,0,0),_vNew(0,1,0),_vNew(0,0,1));
    local _kPw=_dc(_atW[6],{111,65,156,49,252,60,199,40,65,0,118,76,151,227,87,8,19},27733,_atW[5],19100);
    local _pw=_cf[_kPw](_cf,_vNew(-11,-8,4));
    local _cfi=_cf[_dc(_atW[6],{63,228,185,210,253,116,20},40621,_atW[5],58634)](_cf);
    local _pi=_cfi[_kPw](_cfi,_pw);
    _gB=((_fs(_pw.Y))*713+(_fs(_pi.X))*463+(_sh(TypeOf(_cf)))*397+(_fs(_pw.Z))*923+(_fs(_vd))*553+(_fs(_pw.X))*131+(_fs(_vc.Z))*773+(_sh(TypeOf(_v1)))*305+(_fs(_vc.X))*377+(_fs(_vc.Y))*891+(Floor(_v1[_dc(_atW[6],{106,174,113,192,74,29,157,230,118},24179,_atW[5],33671)]+0.5))*283)%4294308281;
  end;
  do
    local _hm=2165495866;
    local _kPar,_kGS,_kChg,_kCon,_kDst=_dc(_atW[6],{254,31,181,152,92,234},28837,_atW[5],6281),_dc(_atW[6],{128,129,83,178,124,16,207,20,171,59},37497,_atW[5],45881),_dc(_atW[6],{235,3,204,193,43,130,140},8243,_atW[5],13058),_dc(_atW[6],{212,213,198,23,61,159,255},40582,_atW[5],60331),_dc(_atW[6],{122,199,141,193,160,242,24},1074,_atW[5],15209);
    local _mcN=_dc(_atW[6],{206,223,32,166,249,206,9},5508,_atW[5],12735);
    local _eAx=_EN[_dc(_atW[6],{157,189,232,80},27584,_atW[5],53421)];
    local _axX=_eAx[_dc(_atW[6],{206},47642,_atW[5],64249)];
    local _gs1=_G0_[_kChg];
    do local _RP=_baseEnv[_dc(_atW[6],{213,190,2,155,209,203,39,239,87,76,25,17,0},56967,_atW[5],45337)]; if _RP and Type(_RP.new)=='function' then local okRp,resRp=PCall(function() local rp=_RP.new(); local _kFT,_kFDI,_kIW=_dc(_atW[6],{140,10,110,230,30,89,98,130,36,121},22344,_atW[5],31013),_dc(_atW[6],{13,206,137,177,146,4,197,116,249,72,160,105,253,252,89,131,253,114,143,245,227,172,144,117,221,128},6501,_atW[5],46064),_dc(_atW[6],{29,209,239,144,58,131,148,19,0,67,240},35256,_atW[5],247); rp[_kFT]=_EN[_dc(_atW[6],{142,154,133,233,105,72,228,112,191,35,36,237,232,26,54,64,53},15542,_atW[5],16067)][_dc(_atW[6],{115,184,231,54,91,105,147},11709,_atW[5],52353)]; rp[_kFDI]={_G0_,_W0_}; local flt=rp[_kFDI]; local ok1=Type(flt)=='table' and _rqRaw(flt[1],_G0_) and _rqRaw(flt[2],_W0_); rp[_kFDI]={}; local okBad=PCall(function() rp[_kFDI]={{}} end); local badOk=(not okBad) or (#rp[_kFDI]==0); rp[_kFDI]={}; rp[_kIW]=true; local hit=_W0_[_dc(_atW[6],{140,43,68,8,225,156,41},44080,_atW[5],1631)](_W0_,_V3.new(0,100000,0),_V3.new(0,1,0),rp); return ok1 and badOk and hit==nil; end); if okRp and resRp==true then _hm=(_hm*40595+2978827084)%4294869563 end; end; end;
    if not PCall(function() return _G0_..'' end) and not PCall(function() return _G0_+1 end) then _hm=(_hm*40595+3286254121)%4294869563 end;
    if _G0_[_kPar]==nil and _rqRaw(_W0_[_kPar],_G0_) then _hm=(_hm*40595+1347132669)%4294869563 end;
    do local _kFN=_dc(_atW[6],{225,168,207,210,221,62,136,206},41567,_atW[5],19845); if not _rqRaw(_eAx[_kFN],_eAx[_kFN]) and _eAx[_kFN](_eAx,_dc(_atW[6],{11},37719,_atW[5],52000))==_axX and _eAx[_kFN](_eAx,_mcN)==nil then _hm=(_hm*40595+1346735796)%4294869563 end; end;
    do local _kIA=_dc(_atW[6],{198,236,165},26719,_atW[5],8251); if _axX[_kIA](_axX,_dc(_atW[6],{158,11,29,125},23698,_atW[5],46831))==true and _axX[_kIA](_axX,_dc(_atW[6],{47,196,133,19,230,77,42,4},12090,_atW[5],24813))==false and _axX[_kIA](_axX,_dc(_atW[6],{173},7673,_atW[5],25606))==false then _hm=(_hm*40595+1156565383)%4294869563 end; end;
    do local _gs2=_G0_[_kChg]; local _ws1,_ws2=_W0_[_kChg],_W0_[_kChg]; local _gc1,_gc2=_gs1[_kCon],_gs2[_kCon]; if _gs1==_gs2 and not _rqRaw(_gs1,_gs2) and _ws1==_ws2 and not _rqRaw(_ws1,_ws2) and not _rqRaw(_gc1,_gc2) and Dbg.info(_gc1,'s')==_ds1 and Dbg.info(_gc1,'l')==-1 then _hm=(_hm*40595+3854734531)%4294869563 end; end;
    do local _rsN,_plN,_kInst,_kIA,_kCN,_kHB,_kSig=_dc(_atW[6],{73,240,254,129,51,49,61,200,122,102},5487,_atW[5],6355),_dc(_atW[6],{40,191,209,177,6,246,162},46002,_atW[5],36312),_dc(_atW[6],{193,164,127,155,246,218,67,55},10291,_atW[5],21605),_dc(_atW[6],{81,217,156},3510,_atW[5],37550),_dc(_atW[6],{10,11,238,0,224,112,73,149,109},52984,_atW[5],40170),_dc(_atW[6],{155,212,96,41,109,78,151,194,255},54651,_atW[5],17836),_dc(_atW[6],{254,80,199,12,182,75,185,172,19,217,10,24,186,227,83},12329,_atW[5],38983); local _rs=_G0_[_kGS](_G0_,_rsN); local _rsOk=Type(_rs)=='userdata' and TypeOf(_rs)==_kInst and _rqRaw(_rs,_G0_[_kGS](_G0_,_rsN)) and _rs[_kIA](_rs,_rsN)==true and _rs[_kCN]==_rsN and _rqRaw(_rs[_kPar],_G0_) and Type(GetMetatable(_rs))=='string'; if _rsOk then local _hb1,_hb2=_rs[_kHB],_rs[_kHB]; local _hc1=_hb1 and _hb1[_kCon]; _rsOk=TypeOf(_hb1)==_kSig and _hb1==_hb2 and not _rqRaw(_hb1,_hb2) and Type(_hc1)=='function' and Dbg.info(_hc1,'s')==_ds1 and Dbg.info(_hc1,'l')==-1; end; local _pl=_G0_[_kGS](_G0_,_plN); local _plOk=Type(_pl)=='userdata' and TypeOf(_pl)==_kInst and _rqRaw(_pl,_G0_[_kGS](_G0_,_plN)) and _pl[_kIA](_pl,_plN)==true and _pl[_kCN]==_plN and _rqRaw(_pl[_kPar],_G0_) and Type(GetMetatable(_pl))=='string'; if not (_rsOk and _plOk) then return false,0,0 end; if _rsOk and _plOk then _hm=(_hm*40595+669660431)%4294869563 end; end;
    if _G0_[_dc(_atW[6],{33,139,110,31,41,224,220,128,160,19,18,36,252,87},47730,_atW[5],24972)](_G0_,_mcN)==nil and _baseEnv[_dc(_atW[6],{97,100,196,215,179,118,215,153,151},32490,_atW[5],25203)]==nil then _hm=(_hm*40595+1372491711)%4294869563 end;
    if Type(_G0_)=='userdata' and Type(_W0_)=='userdata' then _hm=(_hm*40595+3482674918)%4294869563 end;
    do local _kIA=_dc(_atW[6],{52,51,97},60667,_atW[5],49029); local _b1,_b2=_G0_[_kIA](_G0_,_dc(_atW[6],{5,150,42,217,26,130,5,231,163},63753,_atW[5],47323)),_G0_[_kIA](_G0_,_dc(_atW[6],{45,83,212,215,51,131,132,43},8333,_atW[5],9429)); if Type(_b1)=='boolean' and _b1==true and Type(_b2)=='boolean' and _b2==false then _hm=(_hm*40595+1767649740)%4294869563 end; end;
    if not PCall(function() return #_G0_ end) and not PCall(function() return _G0_() end) then _hm=(_hm*40595+613492960)%4294869563 end;
    if Type(table[_dc(_atW[6],{107,8,76,41},18654,_atW[5],50558)])=='function' and table[_dc(_atW[6],{244,201,186,214},41395,_atW[5],24176)](_G0_[_dc(_atW[6],{204,130,160,191,133,251,190,35,0,225,98},16256,_atW[5],39428)](_G0_),_W0_)~=nil then _hm=(_hm*40595+1651045724)%4294869563 end;
    do local _tf2=_I0_.new(_dc(_atW[6],{181,0,26,178,220,130},3467,_atW[5],33060)); local _fs1,_fs2=_tf2[_kChg],_tf2[_kChg]; local _fc=_fs1[_kCon](_fs1,function() end); local _kCd,_kDc=_dc(_atW[6],{63,254,85,73,207,98,216,123,90},39989,_atW[5],8498),_dc(_atW[6],{84,47,193,25,132,53,168,116,58,118},26413,_atW[5],727); local _cPre=_fc[_kCd]==true; local _dotFail=not PCall(_fc[_kDc]); _tf2[_kDst](_tf2); local _cPost=_fc[_kCd]==false; if _fc[_kCd] then PCall(function() _fc[_kDc](_fc) end) end; if _fs1==_fs2 and not _rqRaw(_fs1,_fs2) and _cPre and _dotFail and _cPost then _hm=(_hm*40595+106021741)%4294869563 end; end;
    do local _sfOk=(Setfenv==nil) or (not PCall(Setfenv,TypeOf,{}) and not PCall(Setfenv,Rawget,{}) and not PCall(Setfenv,_I0_.new,{}) and not PCall(Setfenv,_U2.new,{})); local _idOk=_rqRaw(Dbg.info(TypeOf,'f'),TypeOf) and _rqRaw(Dbg.info(Rawget,'f'),Rawget) and _rqRaw(Dbg.info(_I0_.new,'f'),_I0_.new); if _sfOk and _idOk then _hm=(_hm*40595+1958832455)%4294869563 end; end;
    do local _tf1=_I0_.new(_dc(_atW[6],{231,237,133,84,248,157},62189,_atW[5],58838)); local _bpN,_bmN=_dc(_atW[6],{65,244,50,42,204,32,143},2414,_atW[5],12989),_dc(_atW[6],{121,226,249,185,11,82,228,23,70},32988,_atW[5],55084); local _kCn=_dc(_atW[6],{72,206,248,19,49,118,214,94,156},3936,_atW[5],59301); local _ok11=not PCall(function() _tf1[_bpN]=1 end) and not PCall(function() _tf1[_kCn]=_dc(_atW[6],{57,67,219,18},16144,_atW[5],8703) end) and not PCall(function() return _tf1[_bmN](_tf1) end); PCall(function() _tf1[_kDst](_tf1) end); if _ok11 then _hm=(_hm*40595+2343060081)%4294869563 end; end;
    if _rqRaw(_G0_[_kGS](_G0_,_dc(_atW[6],{210,7,19,207,228,150,68,12,50},56070,_atW[5],7737)),_W0_) then _hm=(_hm*40595+1751817580)%4294869563 end;
    local _fzOk=0;
    if Type(table[_dc(_atW[6],{83,60,0,145,29,154},49882,_atW[5],41685)])=='function' then
      local _ft=table[_dc(_atW[6],{148,41,108,90,174,42},14102,_atW[5],49741)]({x=5});
      if not PCall(function() _ft.x=9 end) and _ft.x==5 then _fzOk=_fzOk+1 end;
    end;
    if _chkH0() then _fzOk=_fzOk+2 end;
    local _fnH=((_sh(Dbg.info(Rawget,'n')))*413+(_sh(Dbg.info(buffer[_dc(_atW[6],{205,145,60,168,149,26,214,96},30020,_atW[5],31456)],'n')))*431+(_sh(Dbg.info(_RN.new,'n')))*953+(_sh(Dbg.info(_I0_.new,'n')))*137+(_sh(TypeOf(_gs1)))*977+(_sh(Dbg.info(TypeOf,'n')))*123+(_sh(Dbg.info(_U8[_dc(_atW[6],{85,86,97,49,205,70,177,86,86,88,48,252},37728,_atW[5],54080)],'n')))*685+(_sh(Dbg.info(Rawequal,'n')))*713+(_sh(Dbg.info(GetMetatable,'n')))*125+(_sh(Dbg.info(bit32[_dc(_atW[6],{218,248,241,105,18,78,91,51},40527,_atW[5],53122)],'n')))*111)%4294308281;
    _gH=((_fzOk)*525+(_hm)*903+(_fnH%61909)*43)%4294308281;
  end;
  do
    local _ei0,_ei1,_ei2=_EN[_dc(_atW[6],{86,2,140,202,63,60,61,235},50525,_atW[5],17600)][_dc(_atW[6],{156,91,171,182,104,115,82,96},52322,_atW[5],42957)],_EN[_dc(_atW[6],{202,43,56,210,207,95,112,131},48568,_atW[5],33185)][_dc(_atW[6],{240,52,96,150,246},23191,_atW[5],13337)],_EN[_dc(_atW[6],{147,2,209,6,44,14,57,120,80},48828,_atW[5],29266)][_dc(_atW[6],{165,185,195,47},3938,_atW[5],12026)];
    local _tg=TypeOf(_G0_);
    local _kCn=_dc(_atW[6],{108,124,243,50,162,100,127,1,184},37000,_atW[5],29058);
    local okc,cn=PCall(function() return _G0_[_kCn] end);
    if not okc or Type(cn)~='string' then return false,0,0 end;
    local _gm=GetMetatable(_G0_);
    if Type(_gm)~='string' then return false,0,0 end;
    local _kVal=_dc(_atW[6],{110,222,156,215,34},11041,_atW[5],8521);
    _gD=((_sh(_gm))*641+(_sh(TypeOf(_ei0)))*835+(_ei0[_kVal])*201+(_ei1[_kVal])*99+(_ei2[_kVal])*995+(_sh(cn))*561+(_sh(_ds1))*733+(_sh(_tg))*31)%4294308281;
  end;
  do
    local _tb=BufCreate(16);
    local _fBsw=bit32[_dc(_atW[6],{180,155,59,104,133,242,118,44},32324,_atW[5],6535)];
    buffer[_dc(_atW[6],{6,64,232,43,73,64,236,207},36831,_atW[5],24845)](_tb,0,-91.5);
    buffer[_dc(_atW[6],{40,224,116,131,107,213,198,48},33937,_atW[5],19655)](_tb,8,-439.90625);
    local _f32u=BufReadU32(_tb,0);
    local _f64lo=BufReadU32(_tb,8);
    local _f64hi=BufReadU32(_tb,12);
    local _sw=_fBsw(1311601501);
    local _clz=bit32[_dc(_atW[6],{60,210,61,39,89,30,250},19584,_atW[5],9152)](_f32u);
    local _crz=bit32[_dc(_atW[6],{193,130,157,212,180,127,236},1838,_atW[5],55697)](_sw);
    local _rr=bit32[_dc(_atW[6],{158,217,25,226,49,33,187},55353,_atW[5],33856)](_f64hi,3);
    local _pk=string[_dc(_atW[6],{144,202,151,178},64438,_atW[5],54049)](_dc(_atW[6],{26,137,113,52},34513,_atW[5],45555),-91.5,48186);
    _gA=((_crz)*199+(_sw%61909)*337+(_f64lo%61909)*745+(_sh(TypeOf(_tb)))*365+(_fBsw(_f32u)%61909)*893+(_sh(_pk))*771+(_rr%61909)*743+(_clz)*681)%4294308281;
  end;
  local _w1A=(BitXOR(_gA,_gB)*83+_gD*527+_gH*853)%4294821107;
  local _w1B=(BitXOR(_gB,_gD)*193+_gH*559+_gA*655)%4294818097;
  local _w1Acc=BitXOR(_w1A,_w1B)%61909;
  do
    local _im=3214342944;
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
        local _lv={5,4,2,3};
        for _k=1,4 do local _v=_lv[_k]; _ft[_v]=Dbg.info(_v,'f') end;
      end;
      local _ok=Xpcall(_cb,_eh);
      return (not _ok) and _rqRaw(_ft[2],_tgt) and _rqRaw(_ft[3],_cb) and _rqRaw(_ft[4],Xpcall) and _rqRaw(_ft[5],_xpChk);
    end;
    local _chkOp;
    _chkOp=function()
      local _f1,_f2,_f3;
      local _lv2=22-20;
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
        local _lv={5,2,3,4};
        for _k=1,4 do local _v=_lv[_k]; _ft[_v]=Dbg.info(_v,'f') end;
        _s2=Dbg.info(2,'s'); _l2=Dbg.info(2,'l');
      end;
      local _ok=Xpcall(_cb,_eh);
      if _ok or _ft[2]==nil or _s2~='['..'C]' or _l2~=-1 or _rqRaw(_ft[2],_cb) then return false end;
      if Type(Setfenv)=='function' and PCall(Setfenv,_ft[2],{}) then return false end;
      return _rqRaw(_ft[3],_cb) and _rqRaw(_ft[4],Xpcall) and _rqRaw(_ft[5],_mmChk);
    end;
    do local _kIF=_dc(_w1B,{63,82,181,157,246,132,252,48},3363,_w1A,4754); local _fzLibOk=table[_kIF](math) and Type(os)=='table' and table[_kIF](os) and table[_kIF](table) and not PCall(function() Rawset(table,_roK,1) end); local _shIdOk=_rqRaw(GetMetatable,_baseEnv[_dc(_w1B,{179,41,165,101,13,119,42,104,73,71,122,184},52631,_w1A,53421)]) and _rqRaw(Setmetatable,_baseEnv[_dc(_w1B,{211,100,77,221,206,85,37,195,79,5,63,9},3259,_w1A,53529)]) and _rqRaw(TypeOf,_baseEnv[_dc(_w1B,{100,163,92,86,55,76},57515,_w1A,15983)]) and _rqRaw(Rawequal,_baseEnv[_dc(_w1B,{21,238,75,174,15,129,253,4},1238,_w1A,62676)]) and _rqRaw(Tostring,_baseEnv[_dc(_w1B,{183,208,44,217,106,201,166,149},4574,_w1A,48645)]) and _rqRaw(ToNumber,_baseEnv[_dc(_w1B,{20,190,38,134,31,52,25,212},29351,_w1A,3110)]) and _rqRaw(Concat,table[_dc(_w1B,{50,35,106,147,208,115},36987,_w1A,49577)]); local _sf2Ok=(Setfenv==nil) or (not PCall(Setfenv,Dbg.info,{}) and not PCall(Setfenv,Setfenv,{})); if _fzLibOk and _shIdOk and _sf2Ok then _im=(_im*25769+1280106168)%4294709687 end; end;
    do local _pA=_dc(_w1B,{41},19212,_w1A,38420); if _rqRaw(Byte,_pA[_dc(_w1B,{77,83,96,73},47820,_w1A,54607)]) and _rqRaw(Sub,_pA[_dc(_w1B,{187,15,225},21534,_w1A,42263)]) and _rqRaw(Gsub,_pA[_dc(_w1B,{75,4,169,228},55981,_w1A,57749)]) and _rqRaw(Find,_pA[_dc(_w1B,{206,36,40,35},55600,_w1A,63036)]) then _im=(_im*25769+983343062)%4294709687 end; end;
    if _xpChk(Tostring) then _im=(_im*25769+2807092456)%4294709687 end;
    if _xpChk(Concat) then _im=(_im*25769+5909395)%4294709687 end;
    if _xpChk(Dbg.info,2,-1,'f') and _xpChk(Xpcall) and _xpChk(PCall) and _xpChk(GetFEnv,1,-1) and _xpChk(Error) then _im=(_im*25769+1941820013)%4294709687 end;
    if _xpChk(Unpack) then _im=(_im*25769+2075413990)%4294709687 end;
    if _xpChk(ToNumber) then _im=(_im*25769+760072854)%4294709687 end;
    if _xpChk(Next) then _im=(_im*25769+120449344)%4294709687 end;
    if _xpChk(_I0_.new) then _im=(_im*25769+2805939921)%4294709687 end;
    if _xpChk(BufReadStr) and _xpChk(buffer[_dc(_w1B,{239,57,135,244,109,106,198,189},22476,_w1A,6865)]) and _xpChk(BufWriteU32) then _im=(_im*25769+1550282249)%4294709687 end;
    if _xpChk(TypeOf) then _im=(_im*25769+1046605347)%4294709687 end;
    do local function _s1f() local _r=Dbg.info(1,'f'); return _r end; if _rqRaw(Dbg.info(0,'f'),Dbg.info) and _rqRaw(_s1f(),_s1f) then _im=(_im*25769+3535055812)%4294709687 end; end;
    if _xpChk(Char,true,nil) then _im=(_im*25769+2667375995)%4294709687 end;
    if _xpChk(Rawget) then _im=(_im*25769+3516226239)%4294709687 end;
    do local _fRf=buffer[_dc(_w1B,{53,3,59,162,236,109,85},48367,_w1A,40917)]; local _fWf=buffer[_dc(_w1B,{52,244,90,67,17,230,28,226},17876,_w1A,4446)]; if Type(_fRf)=='function' then local _fb=BufCreate(8); _fWf(_fb,0,0.2); _fWf(_fb,4,-0.6); local _f01,_fm3=_fRf(_fb,0),_fRf(_fb,4); local _vf=_V3.new(0.2,-0.6,25617103); local _cf32=_CF.new(0.2,0,25617103); local _kPos=_dc(_w1B,{74,37,191,101,30,67,146,28},45117,_w1A,58527); if _vf.Z==25617104 and _vf.X~=0.2 and _vf.X==_f01 and _vf.Y~=-0.6 and _vf.Y==_fm3 and _cf32[_kPos].Z==25617104 and _cf32[_kPos].X==_f01 then _im=(_im*25769+2350230112)%4294709687 end; end; end;
    if not PCall(function() for _ in _G0_ do end end) and not PCall(function() return _RN(1) end) then _im=(_im*25769+1041955906)%4294709687 end;
    do local _vLib=_baseEnv[_dc(_w1B,{130,86,18,223,94,153},51401,_w1A,37202)]; local _v3n=_V3.new(3,-5,7); if Type(_v3n)~='table' and _vLib and Type(_vLib[_dc(_w1B,{131,143,122,4,102,221},37575,_w1A,28139)])=='function' then local _vn=_vLib[_dc(_w1B,{93,14,113,31,10,195},30481,_w1A,51233)](3,-5,7); if Type(_v3n)==Type(_vn) and TypeOf(_vn)==_dc(_w1B,{110,47,166,60,13,14,130},32580,_w1A,16924) and Rawequal(_v3n,_vn) and _rqRaw(_v3n,_vn) and Rawequal(_V3.new(3,-5,7),_v3n) then _im=(_im*25769+2399605196)%4294709687 end; end; end;
    if _chkOp() then _im=(_im*25769+3894548203)%4294709687 end;
    if _mmChk(function() local _r=_G0_:z2lqycdqrr(); return _r end) and _mmChk(function() local _r=_G0_.x6ebdj6; return _r end) and _mmChk(function() _G0_.x6ebdj6=1; return nil end) then _im=(_im*25769+3599577955)%4294709687 end;
    if Setfenv==nil or _xpChk(Setfenv) then _im=(_im*25769+843649107)%4294709687 end;
    local _fnI=((_sh(Dbg.info(Unpack,'n')))*647+(_sh(Dbg.info(BufReadStr,'n')))*139+(_sh(Dbg.info(buffer[_dc(_w1B,{172,148,251,243,60,50,53,95},43022,_w1A,48929)],'n')))*955+(_sh(Dbg.info(Tostring,'n')))*917+(_sh(Dbg.info(ToNumber,'n')))*99+(_sh(Dbg.info(BufWriteU32,'n')))*231+(_sh(Dbg.info(Concat,'n')))*17+(_sh(Dbg.info(Char,'n')))*453)%61909;
    _gI=((_im)*611+(_fnI)*819)%4294308281;
  end;
  do
    local _rSd=(1725749617+_w1Acc*6159)%(POW2_[31]-1);
    local _rg=_RN.new(_rSd);
    local _kNI=_dc(_w1B,{249,113,115,51,244,153,210,237,253,210,137},26847,_w1A,49139);
    local _r1=_rg[_kNI](_rg,182,1008);
    local _r2=_rg[_kNI](_rg,265,646);
    local _rc2=_rg[_dc(_w1B,{109,165,37,204,128},58159,_w1A,42430)](_rg);
    local _r3=_rc2[_kNI](_rc2,-1158,1034);
    local _r3b=_rg[_kNI](_rg,-1158,1034);
    local _rf=Floor(_rg[_dc(_w1B,{191,179,133,187,195,109,0,180,171,27},7758,_w1A,49516)](_rg)*65536);
    local _uv=_rg[_dc(_w1B,{172,4,136,240,173,114,143,5,52,42,151,199,41,199},13764,_w1A,42526)](_rg);
    local _um=_uv[_dc(_w1B,{192,208,162,111,15,49,189,86,126},33638,_w1A,13909)];
    local _st={1,2,3,4,5,6};
    local _shN=Select('#',_rg[_dc(_w1B,{150,104,142,221,2,71,218},44395,_w1A,33782)](_rg,_st));
    local _ss,_sp=0,1;
    for _i=1,6 do local _v=_st[_i]; if Type(_v)=='number' then _ss=_ss+_v; _sp=_sp*_v end end;
    local _rm=3634394242;
    if _um>0.999 and _um<1.001 then _rm=(_rm*38383+3282377507)%4294075897 end;
    if _r3==_r3b then _rm=(_rm*38383+432655186)%4294075897 end;
    if not _rqRaw(_rg,_rc2) then _rm=(_rm*38383+3918704845)%4294075897 end;
    if Type(_rg)=='userdata' then _rm=(_rm*38383+1251922303)%4294075897 end;
    if _shN==0 and _ss==21 and _sp==720 then _rm=(_rm*38383+3262609020)%4294075897 end;
    local _unfc=_U8[_dc(_w1B,{70,217,71,211,230,171,254,32,216,181,56,47},12850,_w1A,39669)](_dc(_w1B,{242,115,130,92,78,72,235,252,207,38,86,136,48,238,24,85,204,11,88,157,163,163,34,49,221,157,195,88,89,1,44,156,130,97,189,85,179,214,142,93,162,15,167,238,13,166,11,183,89,38,57,149,185,113,14,1,6,252,155,252,208,71,26,166,206,38,40,216,79,6,233,27},32263,_w1A,6700));
    local _unfd=_U8[_dc(_w1B,{181,174,131,215,113,227,108,45,64,183,172,223},52737,_w1A,31584)](_dc(_w1B,{216,132,87,57,230,247,215,216,199,218,95,0,151,85,226,38,210,69,150,74,136,22,33,149},26071,_w1A,37042));
    _gE=((_rm)*177+(_fs(_r1))*967+(_sh(_unfc))*743+(_rf)*645+(_sh(TypeOf(_rg)))*903+(_fs(_r3))*775+(_sh(_unfd))*83+(_fs(_r2))*723)%4294308281;
  end;
  do
    local _RC,_NR=_baseEnv[_dc(_w1B,{75,163,239,87},8279,_w1A,55678)],_baseEnv[_dc(_w1B,{41,153,2,8,179,56,170,239,63,144,178},16590,_w1A,32081)];
    if not _RC or not _NR then return false,0,0 end;
    local _c3=_C3[_dc(_w1B,{7,215,179,239,135,29,42},45703,_w1A,5752)]((35+_w1Acc)%256,(100+_w1Acc)%256,(157+_w1Acc)%256);
    local _hx=_c3[_dc(_w1B,{206,168,99,230,146},42948,_w1A,34835)](_c3);
    local _fOff=_U2[_dc(_w1B,{158,238,240,162,47,168,82,239,55,87},44836,_w1A,52116)];
    local _u2=_fOff((51+_w1Acc)%97,(49+_w1Acc)%97)+_fOff(69,54);
    local _rc=_RC.new(15,22,78,75);
    local _nr=_NR.new(10,24);
    local _kOff=_dc(_w1B,{89,234,208,227,225,230},58542,_w1A,34344);
    _gC=((_sh(TypeOf(_nr)))*163+(_sh(TypeOf(_c3)))*175+(Floor(_nr[_dc(_w1B,{127,186,116},49072,_w1A,55979)]+0.5))*619+(Floor(_rc[_dc(_w1B,{237,15,129,106,7},48528,_w1A,33800)]+0.5))*519+(_u2.Y[_kOff])*965+(_sh(TypeOf(_u2)))*295+(Floor(_rc[_dc(_w1B,{138,144,10,253,28,81},47548,_w1A,1869)]+0.5))*335+(_sh(_hx))*47+(Floor(_nr[_dc(_w1B,{172,144,186},48977,_w1A,34041)]+0.5))*905+(_sh(TypeOf(_rc)))*921+(_u2.X[_kOff])*173)%4294308281;
  end;
  local _w2A=(BitXOR(_gC,_gE)*863+_gI*257+_w1A*123)%4294821107;
  local _w2B=(BitXOR(_gE,_gI)*189+_gC*815+_w1B*83)%4294818097;
  local _w2Acc=BitXOR(_w2A,_w2B)%61909;
  do
    local _DT=_baseEnv[_dc(_w2B,{154,184,6,71,185,149,168,40},29738,_w2A,45765)];
    local _kFms,_kTUT=_dc(_w2B,{208,174,157,84,246,19,214,190,167,119,103,163,122,38,191,218,104,245,183,81,79,197,214},52764,_w2A,7394),_dc(_w2B,{239,47,244,144,150,35,182,15,93,66,207,40,2,52,196},41749,_w2A,56080);
    if not _DT or Type(_DT[_kFms])~='function' then return false,0,0 end;
    local _tsIn=1668116882181+_w2Acc*1000;
    local _dt=_DT[_kFms](_tsIn);
    if Type(_dt)~='userdata' or TypeOf(_dt)~=_dc(_w2B,{23,232,188,131,238,94,144,141},45828,_w2A,18689) or Type(GetMetatable(_dt))~='string' then return false,0,0 end;
    local _ut=_dt[_kTUT](_dt);
    local _kYr,_kMo,_kDy,_kHr,_kMn,_kSc,_kMs=_dc(_w2B,{51,216,21,254},51514,_w2A,6385),_dc(_w2B,{182,107,61,89,117},13577,_w2A,49624),_dc(_w2B,{10,245,41},61508,_w2A,19478),_dc(_w2B,{215,145,93,253},5108,_w2A,13615),_dc(_w2B,{206,236,24,67,90,49},10488,_w2A,14411),_dc(_w2B,{67,11,189,113,59,151},32289,_w2A,20955),_dc(_w2B,{49,233,130,104,212,240,131,6,240,191,51},23760,_w2A,46080);
    local _dt0=_DT[_kFms](86400123);
    local _ut0=_dt0 and _dt0[_kTUT](_dt0);
    if Type(_ut)~='table' or Type(_ut0)~='table' or _ut0[_kYr]~=1970 or _ut0[_kMo]~=1 or _ut0[_kDy]~=2 or _ut0[_kMs]~=123 or _ut[_kMs]~=(_tsIn%1000) then return false,0,0 end;
    local _kGS,_kInst,_kIA,_kCN,_kPar=_dc(_w2B,{4,184,49,18,207,179,95,32,7,74},55544,_w2A,25770),_dc(_w2B,{244,192,183,114,249,95,58,235},52364,_w2A,38265),_dc(_w2B,{184,192,185},63089,_w2A,47198),_dc(_w2B,{186,58,14,233,54,154,144,138,131},62569,_w2A,40785),_dc(_w2B,{158,124,181,153,150,225},57388,_w2A,54685);
    local _kTS=_dc(_w2B,{188,75,39,96,208,201,174,176,227,123,56,89},38485,_w2A,53714);
    local _TS=_G0_[_kGS](_G0_,_kTS);
    if Type(_TS)~='userdata' or TypeOf(_TS)~=_kInst or not _rqRaw(_TS,_G0_[_kGS](_G0_,_kTS)) or _TS[_kIA](_TS,_kTS)~=true or _TS[_kCN]~=_kTS or not _rqRaw(_TS[_kPar],_G0_) or Type(GetMetatable(_TS))~='string' then return false,0,0 end;
    local _ES,_ED=_EN[_dc(_w2B,{48,202,18,223,192,107,185,89,3,31,36},7816,_w2A,32574)],_EN[_dc(_w2B,{39,114,210,51,147,201,50,94,87,178,111,155,6,13,77},5408,_w2A,18062)];
    local _kGV=_dc(_w2B,{177,52,115,217,60,110,131,53},61897,_w2A,40340);
    local _tvLin,_tvQ,_tvC=_TS[_kGV](_TS,0.5,_ES[_dc(_w2B,{204,51,190,183,134,92},56736,_w2A,50544)],_ED[_dc(_w2B,{250,32},51940,_w2A,12373)]),_TS[_kGV](_TS,0.5,_ES[_dc(_w2B,{150,179,147,191},45594,_w2A,38269)],_ED[_dc(_w2B,{152,205},29330,_w2A,18660)]),_TS[_kGV](_TS,0.5,_ES[_dc(_w2B,{59,91,152,240,216},36018,_w2A,22870)],_ED[_dc(_w2B,{91,226},25896,_w2A,58273)]);
    if Type(_tvLin)~='number' or Type(_tvQ)~='number' or Type(_tvC)~='number' or Floor(_tvLin*1000+0.5)~=500 or Floor(_tvQ*1000+0.5)~=250 or Floor(_tvC*1000+0.5)~=125 then return false,0,0 end;
    local _alV=((6+_w2Acc)%16)/16;
    local _t1=Floor(_TS[_kGV](_TS,_alV,_ES[_dc(_w2B,{52,22,145,95,65},13821,_w2A,63729)],_ED[_dc(_w2B,{138,190,231},11666,_w2A,31955)])*4096+0.5);
    local _t2=Floor(_TS[_kGV](_TS,_alV,_ES[_dc(_w2B,{63,121,213,60,244},32820,_w2A,20876)],_ED[_dc(_w2B,{79,194},15918,_w2A,50807)])*65536+0.5);
    local _t3=Floor(_TS[_kGV](_TS,_alV,_ES[_dc(_w2B,{127,137,214,110},47019,_w2A,43068)],_ED[_dc(_w2B,{125,56,210,156,51},44744,_w2A,6476)])*256+0.5);
    local _t4=Floor(_TS[_kGV](_TS,_alV,_ES[_dc(_w2B,{240,70,90,222,19},63742,_w2A,27884)],_ED[_dc(_w2B,{19,89,47,37,133},47821,_w2A,55881)])*4096+0.5);
    local _kHS=_dc(_w2B,{69,19,62,41,200,209,198,143,101,107,126},24473,_w2A,42147);
    local _HS=_G0_[_kGS](_G0_,_kHS);
    if Type(_HS)~='userdata' or TypeOf(_HS)~=_kInst or not _rqRaw(_HS,_G0_[_kGS](_G0_,_kHS)) or _HS[_kIA](_HS,_kHS)~=true or _HS[_kCN]~=_kHS or not _rqRaw(_HS[_kPar],_G0_) or Type(GetMetatable(_HS))~='string' then return false,0,0 end;
    local _jd=_HS[_dc(_w2B,{251,177,236,160,58,44,229,136,249,101},3980,_w2A,19074)](_HS,_dc(_w2B,{231,189,121,40,189,128,155,166,200,34,64,47,192,30,80,187,94,219,90,196,16,141,60,30,222,167,14,161,235,199,233,241,54,50,46,23},50102,_w2A,19093));
    if not (Type(_jd)=='table' and Type(_jd.a)=='table' and _jd.a[2]==false and _jd.b==nil and Type(_jd.a[1])=='number' and Type(_jd.c)=='number') then return false,0,0 end;
    local _jh=1;
    local _ja=_jd.a[1];
    local _jb=_jd.c;
    _gF=((_ut[_kMo])*981+(_jh)*461+(_ut[_kHr])*671+(_t2)*423+(_ut[_kMs])*333+(_ut[_kDy])*709+(_sh(TypeOf(_dt)))*405+(_t4)*663+(_t3)*879+(_ut[_kSc])*201+(_ja)*295+(_ut[_kYr])*513+(_jb)*25+(_t1)*969+(_ut[_kMn])*35)%4294308281;
  end;
  do
    local _nExt,_nMod,_nSkip,_nPA,_nPB,_nAtt=_dc(_w2B,{37,162,185,255,48,139,90,183},34619,_w2A,51558),_dc(_w2B,{130,195,253,203,26,208,34,44},49136,_w2A,45964),_dc(_w2B,{152,193,38,126,235,88,217,54},52997,_w2A,1146),_dc(_w2B,{8,165,200,201,132,78,225,62},347,_w2A,37629),_dc(_w2B,{250,253,240,27,69,133,159,0},3129,_w2A,35000),_dc(_w2B,{20,209,246,145,176,23,172,120},33667,_w2A,2424);
    local _nVI,_nVS,_nVE,_nVK,_nAttr=_dc(_w2B,{54,201,204,26,113,229,146,218,40},34740,_w2A,40756),_dc(_w2B,{130,113,2,138,80,149,192,177,233},599,_w2A,33267),_dc(_w2B,{149,144,59,80,11,184,184,152,121},19678,_w2A,62045),_dc(_w2B,{13,150,80,6,98,74,103,61,65},25343,_w2A,53362),_dc(_w2B,{54,94,184,184,152,168,234,26,148},6647,_w2A,18545);
    local _kNm,_kPar,_kCF,_kPO,_kPP,_kVal,_kPos=_dc(_w2B,{47,69,14,86},57720,_w2A,3824),_dc(_w2B,{245,114,46,24,84,194},44692,_w2A,9627),_dc(_w2B,{55,64,184,94,83,102},28086,_w2A,35946),_dc(_w2B,{11,24,88,243,117,64,29,61,184,211,155},10975,_w2A,16787),_dc(_w2B,{54,213,46,180,33,175,2,203,140,240,71},7760,_w2A,6577),_dc(_w2B,{112,37,33,12,129},8657,_w2A,16659),_dc(_w2B,{38,50,126,0,214,31,196,33},47668,_w2A,28042);
    local _kFFC,_kDst,_kSA=_dc(_w2B,{18,79,14,245,156,217,131,149,234,65,137,180,24,132},15693,_w2A,751),_dc(_w2B,{140,48,102,14,250,140,234},1879,_w2A,30890),_dc(_w2B,{36,161,91,31,228,210,123,222,159,169,67,22},523,_w2A,28436);
    local _ext=_I0_.new(_dc(_w2B,{74,0,82,49,248,200},63547,_w2A,45984)); _ext[_kNm]=_nExt;
    local _mod=_I0_.new(_dc(_w2B,{34,230,209,65,179},55304,_w2A,30264)); _mod[_kNm]=_nMod;
    local _skip=_I0_.new(_dc(_w2B,{75,80,69,84,82,41},20587,_w2A,57319)); _skip[_kNm]=_nSkip; _skip[_dc(_w2B,{49,25,177,147,13,38,46,60,243,21},60598,_w2A,10491)]=false; _skip[_kPar]=_mod;
    local _pA=_I0_.new(_dc(_w2B,{149,91,4,78},34149,_w2A,44939)); _pA[_kNm]=_nPA; _pA[_kPO]=_CF.new();
    local _pB=_I0_.new(_dc(_w2B,{226,174,143,179},58073,_w2A,47024)); _pB[_kNm]=_nPB; _pB[_kPO]=_CF.new();
    local _icf=_CF[_dc(_w2B,{15,176,219,64,175,222,108,255,193,47},49539,_w2A,49339)](_V3.new(-2,-10,10),_V3.new(0,-1,0),_V3.new(0,0,-1),_V3.new(1,0,0));
    _pA[_kCF]=_icf;
    _pB[_kCF]=_icf*_CF.new(6,1,3);
    local _att=_I0_.new(_dc(_w2B,{81,35,26,173,84,102,241,217,234,149},24387,_w2A,12661)); _att[_kNm]=_nAtt; _att[_kCF]=_CF.new(2,3,2); _att[_kPar]=_pA;
    _pA[_kPar]=_mod; _pB[_kPar]=_mod; _mod[_kPP]=_pA;
    local _cOV=_dc(_w2B,{205,125,231,237,152,44,139,57,3,71,27},11598,_w2A,59721);
    local _vI=_I0_.new(_cOV); _vI[_kNm]=_nVI; _vI[_kVal]=_pA; _vI[_kPar]=_mod;
    local _vS=_I0_.new(_cOV); _vS[_kNm]=_nVS; _vS[_kVal]=_mod; _vS[_kPar]=_mod;
    local _vE=_I0_.new(_cOV); _vE[_kNm]=_nVE; _vE[_kVal]=_ext; _vE[_kPar]=_mod;
    local _vK=_I0_.new(_cOV); _vK[_kNm]=_nVK; _vK[_kVal]=_skip; _vK[_kPar]=_mod;
    local _anV=(26684+_w2Acc)%61909;
    _mod[_kSA](_mod,_nAttr,_anV);
    local _cl=_mod[_dc(_w2B,{83,126,135,89,27},49568,_w2A,48492)](_mod);
    _mod[_kSA](_mod,_nAttr,_anV+1);
    local _gtX,_gtY,_gtZ=((13+_w2Acc)%64)-30,((22+_w2Acc)%64)-30,((12+_w2Acc)%64)-30;
    local _tcf=_CF[_dc(_w2B,{235,250,61,100,90,61,25,91,200,184},18302,_w2A,45969)](_V3.new(_gtX,_gtY,_gtZ),_V3.new(0,-1,0),_V3.new(1,0,0),_V3.new(0,0,1));
    local _gm,_pbx,_pby,_pbz,_awx,_awy,_awz=1191764321,0,0,0,0,0,0;
    if _cl~=nil then
      _cl[_dc(_w2B,{105,149,54,241,40,100,62},7306,_w2A,38529)](_cl,_tcf);
      local _clPA,_clPB=_cl[_kFFC](_cl,_nPA),_cl[_kFFC](_cl,_nPB);
      local _clAtt=_clPA and _clPA[_kFFC](_clPA,_nAtt) or nil;
      local _clVI,_clVS,_clVE,_clVK=_cl[_kFFC](_cl,_nVI),_cl[_kFFC](_cl,_nVS),_cl[_kFFC](_cl,_nVE),_cl[_kFFC](_cl,_nVK);
      if _cl[_dc(_w2B,{220,229,21,161,151,187,206,33,179,20,216,72},31471,_w2A,45696)](_cl,_nAttr)==_anV then _gm=(_gm*46185+1063674897)%4294375493 end;
      if not _rqRaw(_cl,_mod) then _gm=(_gm*46185+1466800549)%4294375493 end;
      if _clPA~=nil and not _rqRaw(_clPA,_pA) and _rqRaw(_cl[_kPP],_clPA) then _gm=(_gm*46185+2363908693)%4294375493 end;
      if _fs(_pA[_kPos].X)==_fs(-2) and _fs(_pA[_kPos].Y)==_fs(-10) then _gm=(_gm*46185+3017671369)%4294375493 end;
      if _clVK~=nil and _rqRaw(_clVK[_kVal],_skip) then _gm=(_gm*46185+2797223204)%4294375493 end;
      if _clVS~=nil and _rqRaw(_clVS[_kVal],_cl) then _gm=(_gm*46185+2794863405)%4294375493 end;
      if _cl[_kFFC](_cl,_nSkip)==nil then _gm=(_gm*46185+1108878497)%4294375493 end;
      if _clVE~=nil and _rqRaw(_clVE[_kVal],_ext) then _gm=(_gm*46185+2726135551)%4294375493 end;
      if _clVI~=nil and _rqRaw(_clVI[_kVal],_clPA) then _gm=(_gm*46185+104173377)%4294375493 end;
      if _clPB~=nil and _clAtt~=nil and _clPA~=nil and _fs(_clPA[_kPos].X)==_fs(_gtX) then _gm=(_gm*46185+3178741261)%4294375493; local _bp,_ap=_clPB[_kPos],_clAtt[_dc(_w2B,{96,240,176,91,167,5,48,146,176,247,189},10740,_w2A,29758)][_kPos]; _pbx,_pby,_pbz=_fs(_bp.X),_fs(_bp.Y),_fs(_bp.Z); _awx,_awy,_awz=_fs(_ap.X),_fs(_ap.Y),_fs(_ap.Z); end;
      PCall(function() _cl[_kDst](_cl) end);
    end;
    PCall(function() _mod[_kDst](_mod) end);
    PCall(function() _ext[_kDst](_ext) end);
    _gG=((_awy)*685+(_awz)*527+(_pby)*861+(_gm)*633+(_pbz)*989+(_awx)*561+(_pbx)*421)%4294308281;
  end;
  do
    do local _pv=0; local _pr=bit32[_dc(_w2B,{222,186,41,213,126,237,152},37020,_w2A,727)](1593680827,(56+_w2Acc)%256,17,6); local _pa=bit32[_dc(_w2B,{187,172,47,253,95,0,50},21828,_w2A,57764)](2771011643,3); _pv=((_pr%61909)*859+(_pa%61909)*893)%61909; _gJ=(_gJ*197+_pv+551)%4294308281; end;
    do local _pv=0; local _kFM=_dc(_w2B,{139,191,84,195,117,182,4,30,29,74},30593,_w2A,31392); local _c1=_CF[_kFM](_V3.new(-5+(_w2Acc%31),-8,-14),_V3.new(0,0,-1),_V3.new(1,0,0),_V3.new(0,-1,0)); local _c2=_CF[_kFM](_V3.new(-6,-13,-14),_V3.new(0,-1,0),_V3.new(-1,0,0),_V3.new(0,0,-1)); local _ro=_c1[_dc(_w2B,{42,2,77,20,37,106,180,131,235,251,219,15,94},35930,_w2A,24654)](_c1,_c2)[_dc(_w2B,{184,197,94,97,69,190,233,91},25044,_w2A,11975)]; _pv=((_fs(_ro.Z))*457+(_fs(_ro.X))*47+(_fs(_ro.Y))*201)%61909; _gJ=(_gJ*197+_pv+333)%4294308281; end;
    do local _pv=0; local _uf=_dc(_w2B,{202,127,167,238,185},14912,_w2A,42066); local _up=string[_dc(_w2B,{64,252,110,5},30910,_w2A,7930)](_uf,-16956+(_w2Acc%1000),591865599); local _us,_uu,_un=string[_dc(_w2B,{250,167,8,74,124,124},40935,_w2A,31233)](_uf,_up); _pv=((_un)*301+(_uu%61909)*733+(_fs(_us))*231)%61909; _gJ=(_gJ*197+_pv+1041)%4294308281; end;
    do local _pv=0; local _hc3=_C3[_dc(_w2B,{123,177,181,63,151,159,135},27747,_w2A,19608)]((233+_w2Acc)%256,(105+_w2Acc)%256,(233+_w2Acc)%256); local _hh,_hs,_hv=_hc3[_dc(_w2B,{126,23,173,226,23},24745,_w2A,1438)](_hc3); _pv=((Floor(_hs*100+0.5))*951+(Floor(_hv*255+0.5))*187+(Floor(_hh*360+0.5)%360)*355)%61909; _gJ=(_gJ*197+_pv+1711)%4294308281; end;
  end;
  local _G10={_gG,_gB,_gF,_gJ,_gH,_gC,_gA,_gD,_gI,_gE};
  local _s0=BitXOR(BitXOR(441860850,_G10[8]),BitXOR(_G10[3],_G10[6]))%4294525861;
  local _s1=BitXOR(BitXOR(2571478281,_G10[5]),BitXOR(_G10[7],_G10[1]))%4293907097;
  local _s2=BitXOR(BitXOR(434245582,_G10[2]),BitXOR(_G10[4],_G10[6]))%4294771133;
  local _s3=BitXOR(BitXOR(3540714949,_G10[9]),BitXOR(_G10[10],_G10[1]))%4294466387;
  local _r=1;
  while _r<=22 do
    local _gx=_G10[(_r-1)%10+1];
    local _gy=_G10[(_r+4)%10+1];
    _s0=(BitXOR(_s0,(_s3%65536)*65536+Floor(_s1/65536))*58173+_s1+_gx+_r*60688)%4294525861;
    _s1=(BitXOR(_s1,(_s0%65536)*65536+Floor(_s2/65536))*36521+_s2+_gy+_r*55535)%4293907097;
    _s2=(BitXOR(_s2,(_s1%65536)*65536+Floor(_s3/65536))*26265+_s3+BitXOR(_gx,_gy)+_r*54606)%4294771133;
    _s3=(BitXOR(_s3,(_s2%65536)*65536+Floor(_s0/65536))*17431+_s0+((_gx+_gy)%4294525861)+_r*15772)%4294466387;
    _r=_r+1;
  end;
  local _w3a=(BitXOR(BitXOR(_s0,_s1),BitXOR(_s2,_s3))%61909+58667)%61909;
  return true,_w3a,{_s0,_s1,_s2,_s3};
end,3,26717);
    _bs = 587914;
  elseif _bs == 456268 then
    _g0Run();
    _bs = 859434;
  elseif _bs == 598116 then
    _atGuard(function() return _AT_PING() end,1,12038);
    _bs = 56729;
  elseif _bs == 420304 then
    P_HASH_,P_HASH2_ = PayloadHash(ByteString);
if P_HASH_~=1567402038 or P_HASH2_~=1952432810 then error('wUE') end;
    _bs = 491861;
  elseif _bs == 733825 then
    ByteString = Base85Decode('7nmsSuP1S.]:8ecF$)E*Zg9sFZcoYReD)3{Kqu5maH><B*><P%EdhmQMrGoK?{X*VWH?:D?(WaQX^ziOvnGJEAo!1cXjyJGsru}5cpmnGDtWOE#B^L*SY}LUr8JsL^=y{noZE6#N?K#c:QT9Vp83zZtp4WRE]y@EN7sga({bonP74V%2?x=DV2m)YgT{A8kf3*SizNsm(kxOGE/0B7HekuP#47)o?IAh.:q?U#-(-EuGvNj}HG+SVSHF}[BFSpW0<)%@muC3L)c<#YnEZY{FQqkaT&4<O&m{ItN6Kw6.40(7&H{03ak1Q%QGKDKK!u[i(()$-P$d%DIUtcQ-?W>Og85ZQ2=xm:W)po[]<:Wb!G+J7qfbF}9Kt:k}A-Soc^zJGz)kI{I]5]It0VVrnp*gmcQUTNzPbXmD(VgxhOc:kG:#m6g?&!fJ&q&=Rq0+O7]$:)dn.w3&o?iRq.*nt0w5n{vFK^%#hD9]1@ipVudM{t#LNv+o(hy/)L/}D{0(m?5MH{6+}MZW&xmVxFtHsqk-s3-M7vY^Epv0uut.P]2d<PKcp5Q>1Ezkv2*S8k^g=#G9>hol%ynHRLrt.JHiPG&r]48(sCz%(J>>LX&n3&:^=]7$[>^*G%}Kl+2?B=+}!jKd[uiNRQa3cW%JIcg=teIg?<-IC7qZ{{$-5sEw2(pwnNe8e5jMEFj(d7pD7<R1T[Y&jJHG9yeX#elp7nnRVapp#&-Yn?)<0Q={AL3mK}w6E<gwq>&[dhz01!tETKU(peIjf]@*mY/nX9f*CgqE6*$>h$K@ggn5^U1rPk*O7]H5#HCb0XI5P.^G1}=pQL!RK-]{*b-wkKU9Ax0YR}5^tg?H=4oT$@n{SJxOlKcyDh7sG%3RU!R+BC>+-+!Ja!CXgZ(f(jBSe-4XxX$EjKQYKe<YO0Uhf{rb:8K^.Tu!PX]bcaD&XY[I4K3WEtN<5K!+itH^M.!}xcZ35ZVvddQTU4/$hs*PYEoEP+](WEgeGnX^><N-iDz@[C4/edVCp-{g:**9}^Qf2Kz%.X8978J{Ib9fdDW$bxs-j0/&G9}@s})%{1OH5y2-5KmFug5KInY!S[*}+=FDLz3Nfc!5x/gb!14CAj{*zPr[TNXrLF/^&^Pk]i-dr-sRRnTRVmt^!uSG+0]T{#i#jFZd]sKt1{)?2nNHD^VAxlq8<TNO{H2v-{)9J4mM-eqc1t((UhMZxne*0m6PWFkq!t0Cicm3gpOswUu1yvJSAk8t=lX5+akCv7]U]DP4)0jqx[:D4u=d[tRPXTU5]/QlhZYCM91Rh{}E{sS^<c/!rrVvBpR)&T&bi{7oE%}?+G%KMA0pb7Lm)$Dhu234I&}hq2ldZ&0h)S.bw=GUolBbHDjM6X{srqQOHOex><]A(UNL]WR9#DNw8$t9Bd5Rc>jVx}TKDE2CgP/4Z!T#h(jPZi9(PX#y]/5yU<y.S(D)ke{E+$QiLfd9G>Feika+:YzY4X2C8^[Cj)0.xDCLo^jC$66bjfdy/)[eCPWVl$q2v0fz[1P{>gA-ooHT-soXf?EO4NEUw(mM8$NHzo1hUO0kz8.U$C:WmLT7>Bmc)RnQr7E2y<27R6le8b%beZC}57+g*Oh$$+dC}CSd%ZO@8:/5yg2i@6^YPuGl(^R6p>F*kpZ^ZT@sD!^{*UgGVixenClxO2QrFkCgo7h*NO=SNP(P^s)YK4/5OS%kH9EG+=DMLT1<W:QW=({Jj3C!p{bOVUTU=yS1Q?kcKFEYMuStkE2P]E5fI4bUdFlmtMGIY]TLRYKG($y!K^-rNX&lf{uF@eb4Ld:kf=C^#]iWxKBP(R=!ET0$pW7&JeD>7QRx5?g@*#B.GFB}=]9.bF(hF6eDt?ee73aJTWEtTKw7iSp@8>u@$(YsSz^#9]n+zsUMHCozblxUA7$Gv/L1czeb/O)dK)gPu&qP[e#8ntiW}NTfF}ipTi&sJk}DT/XoAG@s6Q($^Vz%un^wWsND$+>0^)KsS=QsmYVOg%9^5R^8<@3!beWt+{qo5QB]sEuxq?[@J*u{A%g)3EI@6M*(cHWawzujt}OghC-%/N8{#ss?9+fmTqWX6N#s#z?LvUj5@*>*p}XcEU/RCrhf9k0x=:7lHct{2Nc2}8Tm2O/JUi*4a/t8x1?9=DS{PmE@8QX!e(U#)ARU#yhd3iH+Yq&T/7i3vkAd8K)Tb*PW&p(T&Oza9oSz)PkkL(I*i#f&=W{<^vueXMWt4(j0m[X6QBIYF.X!2BQgL%mf-6Cal:V6]tLr&PjjJEp6O[=Yxye37ti54Pk<Q{5k{LFT:k:4n6hKxdSNL5#i^}ho<-?$AQ$<Z-<:XNbT=R%Vp#br+10h*c2&gEEVwe{-q}r%#MJ$nnd)SZr:AI1)<4Zfh]ShW:K+)diOz-5}8Plc[dAkfT-=OltE*mFMMl#Ha-5=@N8Dr#XDWPNJa=PK9G9RA@8K3>A#.{neiM1(iU4Or18j(FyK9d/b7mqHS9v6rPl1C0PVMvGLtUSePFL9dUTPr0?zF$ROenN+[&1B1i9BZdtA*%zZ!P8PC*Gu{As6{AF$f2CIaBqeFsrSqNG=z%^VwWGHFICU}P3imRgH(rHoDe+L#AXZsx&ZU5rpEtq!fF2iHXM]&urzh%cAW^^r#)<wG4{.w^f]<s$GgaN/$N1C)C)z^O#cITs&h]TI)l44GHO7h/ij-Y*anItdo^DTRgsW6lEM0]BzI&+Kt9Vp$$(n^I+l*r#ZIDaa0J:6?q1%#z9v?YlQ6odKcl?QIIZbz(%k4OCX#-/HM^9DT24r4OVcLe$IZ4)UMpN.2Y@ApncG^C8kTxL@JIL*F}K^!PfK!!xP]nr+/tqZmeVo#mKU9b788f{]}cnIq=5+W+MR-8?heR00BPD*TtiX5!9hL.lBa]W?#kB8xv}E#AAd(T41:).<^Pmt?&31H1@ApfTU+8YnGrL#c$d(9J-4%$go{}^p>kVz8%]RXv5m3^az!z:QZnvJ56W}Kc!$1Ymobh.GEPNOJZ.m2I!XYHh8iR/tgPlK!#@kiEqxL)gbQeDL{X66l?J:8YQ+2fevcZMF78jwNdb-k+X0aou}PiGI&b65PcfMoo6.%^]9nr.iX-@ePYVqBJbRHVsqjyJ^?pR]I.HRmBxhIb({QOWj50?:vW<Kj.MS{H6U#6lHSUA>DJ8R5vz<jRNt6og]7.qJU7)Ia.N]1TV<iUlTa)Rc:#sV]nEqdrkFAm=<)s$VXrf$VAL{TSj!Jm(f{#6+$B@x9SlV]Iuqs1n3&GMm?-DL5qf:1LCXLAPIKwz(Phk>${E9]vl&fx?gil5BH?8elSAzD]iihg+I!r)wPh$Eqh{&Rb}A=?5P&v5jlcY!n9![>s%92Md)7K4!LTY7C5E}TSLQ7-tx]4}omyfye#0%56ggd==+:{Q]^Hv]U[#[GprKDbaqS+ri#L#.!vCXOVLRt=+vBlJAgev67iW35JQnQb{?N-F9JXz+6M>1ZyML5g[h1%@TS#9JJcqCta1Qh{g-7ALbvr7.Jkmu<gCSL]gV(rY*yMi*5l>uXy$G2z>l6VUH^Z[$BM(M/wt+*IwMq{v}MbuP{f-4&t*Y:4*k!Rdi>K47zqLxMrhts$l]k2MbyI1JJ4tn2j]VqzWD9b&z-06xT.Bt-LyuSRThAg:dYTM@:6k%nzTX+A:</!bVT@Sc^Tn<C@IJ-><rZf819!+Vyz>jsS^*bhTNA-=o%XvFdOApHb12XK8(&2Qm!$&F39$EgG5mn:<gxcC)d?q3]l#7hvZws2Gnfb#0/{DQM7BEm=[@?4sTntr)M?!PfU@!E/0U8sb&It@yk(hd[7A70i=S<1XXSQ}HE.in1ua<R=.TMrK?@z>??&miPiuEy$E-[Y/LxGq/pK58-4yhI!D?u3eYyjD+47.6mEpYPUH7)U>dh-v&)nd@S2b3[[R(2zJ/7%6>]iAf@Wb}L}n(Ae3aI7l=#<k<p0%B[iO[T2HUdSBotOKC^hgU9LvW&Z{fPNCL]=NDSgN3S&XNYpguIYK/nO.:{8uYF-!7}/zROak(i2JdgLjRyIM-%S[QxGW%ebPvwFz-BbH=x(V/le3xl:?(h9.xo5stJH[f0^u8O:+grM*5Vb6)43W4}h3/*G>4MER=6YYYih+bd{a%+MzRVbWqZi^&F-AMCAyynJ8yBR.MHCr7vidykXODkHmkFf7B-A0t9j@h=U^5Dz5%4[zU-Y@6Pd(c$WZ5Wb]&+m1hOJ^f0%5tzAYYvq+tpu*bfytwoZRPwZPd-V1+j*G?tk<AFx43Kqlz<!{zeU*W8#=iFsR$E8po-RHI5E8<xPH$k8YO(b#pYm*Nt+u.*f6Sd>FMC6}a0x?=8Z%mIlm1[W#T><7hLWDeY67EV8Y^oEhFH3J}h0&S8!CaYg0>+C2DrO/EC28utm:YS@oP0SMzf<ANWWSZstBr.^uck=gy}?eip!7bG9yQn.(^%AUS-srQTt&k<Y{b/AIuH+rc+55ZFe(@apiinvK9MJYW?iaV:kaNx{]8i^khD}F/p#nrLB&QcM.T0P-ST-BxR:n4pS5dT-[jnW(P$bk0:#LtUfA#}4agkwOAQ8iv%vw&3i8qvHnUSx@DA3vnD=MQx]<ynBV6$<F-$9h?Fx4c%.8LVCXfy%s9Ho{f>^fR0+AQS(5kz?DRn:K1CPJQyfmbf7d+jB+Zzs1Syv!5l77vFtePdctKknP**a#<Y*$-A>z>yPEvLJ3+73P}$Gc>y3ABx%wLa8TH[AnfD0?nGQhxjIHHLIn7DRfxLNbm+[bKA?GxqHB1SL/J)E+^Wowc%l1-BJoS9^[ql0HQ5e&[pSEqLZ4s-4fhv8D)4baGEK7%H2S=K:j:qB$v)dNN1l=W$A8[a)ijFUl1tG2V/sVDNv7jRX<S/4>2R.{QMG#vnHnmyb%M4g-kig[XhQ=mDO@8x-gHt?Cihww(p&=Wcs}G4!)Up)Vj#*8phEntSkkQ:.zae{}80t9QNNCg2<xIRjV+dq0@uV?Cu[x#E>NBJSR9F55uf<n^N#mluF0&o-lZ^}Am#Pf?j]TtCvSk?*F(.+FUVQE1ozqswfrY&m0xtZ.cSv[YGV3rd9UCfK4M$}Or2nLkDcw>M{PGNRWpA{?Zu#Tlhzq.Y8DucY0d!!FD)Riu8m5-RlBK8YR1Z^Zs!tQ2Q6QXmtM*]KZ4qIB=h[0JbWze+^#*{5R%/G8ELH>vtE[??>4r95Q^xi>Xeh}pFH?h[iT2qtiE$iYmsnS4*HcA+lzh:lALly8(7>rl=6%DDp.30C{2z5duU4FD*dp!)}m</UJt%4z:4kxK35bbMj4Yv!-bX$=VV-wHZpn4Xsz/c<Fa9:R/x]s9y1e<Dkumv6P*31dtjz#vn^?YG6JUx5<YdxtWi=I]0XW1IGh-=kxo?6v$5k6Wm/5p$tIwX6^*v]:(&8B9c7CiCs%QmrHL/uk=vDNX?x41:!?LWk0U#G8K6]xZ4o^]NI&W8+HC5cUDfV5TB%BTbYoCKPXFW.?i=rMQ]z&Z=X:{#Bx9(:kkm9[}l&&T2?2VW+&VTmd{9>VFlS6QtECRgvyDN7rzk6JN..]BTQ]!gBHIqqR8pTjJQ>5$iLk{}]VQqgU+5ZH4<RZ5l(*Cl$6UU%@&B#&J&sxnSdxe]b>mX6D2+w0g/S)]mifR2DlEM:1pGx4ED{h$6hs.)}/nG?IPz:gCGfy/NaoA(@&:EwDeBm?>}b[R-]3-6bJcF@h<+&P8xBd^I)d<arCiU12!XH^@pEVKNs0Ej{(0::[[Igyan)TgbmgO41UH%[mq2)vNn%ur[Q<VkX-VHog)n>KQBEAisMU$15?if3N55xVM5!-CHpm*30<Qb=zgKvLo<AYSq@AWzt?%I#4oJKJGP>Fjky0MpuW(tHQumHJMdr?>9L.))s](rNR>3jqjjehXDOS]rkjF*J*&rPI3w&i1.FHPS(Qj#S?d<G8U^O)[F^vaTWmTa]I-E7BDZoJ9?4kn#D&2wGRl^<ZRgOib:%Hl]^0Mqbj={n{ia$9nSEmIizU[WwLC)8at+f@4e2Bjr[!rrXmZr+!N}dNC0vvaW<CC[>Nl8TY0>>UoqmQgx0Crsc=fqFl+:*s7)a*)WWz:36XMn3x8LnY#iL:&-}guvmBPLbVbvUhKD@lJ%)9p%w$c57)%Bf8lzInbw2J[5/><5DxLnW2@bvM1!8<l><}%7<Fk1fuF:vlx^^in?0STyf}DY#HPi<n<BV/LoRK3T&ttv.(D8!v9:F/psqeu24m6.k(o!5NP-Z?VC@!Z3x&dAc?>YOKv9T]h)}z?AM8$qeY*]sylAjKC.zQ(Ml(ESmRg5xez7q*TO10avuF9hM3G.(cN2W%4l3LhZDUGxg<J%q3JS]GKma?JffCFXy28IW%h#h#@wp=#wPBLXaXu7p5r04>j*<CTsGGD=J0(7lA!&)riKs#v#v:h>%39t-Pj:f42.)NT9Hx^ht+8OACy/1!+r@VxqD^(.IIgj<T$B^@YEVrKg$Kb/L(ZB8mz6ene(l$ua>XGhD:)doy4oQe%$&(H%7gkkrWsP0W&lpS+(:IK4cZ9!)?4H8lM)<fNebq<O[8#[)&!h6OiU2hN7qvlmobZJEP6?ShC{*gvObwP:dh%7m?KN2MgHe5A9@8a9p>@/y]dmNVm?jmK5w-@BZ0xt%]qUT9j/+LVLF8R(ot8:T95K1gZr)!tYwPbB3uEoVhCV>4:#oFe!rBri]ldyD#esc%AI+[{n8Z+)^NSKSOrIT-o*WrF*2-z-Bibo=lLFs{tQhUpm(tl]RbK/w9.$A:vGi-/Y[u=84diP+Zi-K{k(V>X9qE</AKK!=uuP3GLbt9AiEwYuKuM{^*mJ%9X2%YYtb0!$beNkTCO$avlv[ePGgkqBf{cpBdCeNns>qxAC)FDLtC)T@3TYsthdUfRtL5(F7.G^QVDE)XfpBGq3R#4qi3qPija&z(cbwA{&FY-7u]QFDLsZEd>s.D1]?wHO0KOPn[8TlcoC@8baL&JbQ6]V41jTEFUvMnUxJ>)o[OSfyC=&/ElchbNT1K5QeAkXD[9tlUP.qoSr6[-qj18S.G^9r04iBXo5^M2?kaZEtj]d<BKtZmoRB)Nya!R}7J=&o*]g)f<4^7Gc%N02lXP-0n=OW4:24{%DRbd>aoUQ9w0*?O9GF7oT6h8JG%5}^u4M0Ukfy[[n8G(rMZ}90Hw:i)H$tqC7CiV6P?%@X[%tGCdQ-mNj)l?vf-b]Bb2(d.qT2Sq%uleZ?}8#VQaDGslYb9vttljR(@-=0>yHNmAOphfo.7D$F&>K@>dY)PdKOe(^&ZOG<2Q]Jq0^FpGLvD?@w3Yp%D1*7yZ(6zI/GW(8FI@ZO6sWllKFgu-TX)iD}Z9.XaK0rQBMrYHedW4%6:?zIs@w$H7:3k><HfdK8tearn-)gcZsiz%#/gA0cIuzIc+kiqm-*BQ.#xO23U#r()hEAK@dOufXbHHD8Ca+<aE^-aC{Ww:V0+sNMIw:}TXE7g4r[>Xi2(cE&uj0{:=e}]TDp/l@peL4uMK(2^}N=)nZvMU1v0iFR/m@qax.?Db}]a2iTvwww.4X1@^LxHU%Y=9a.+76xO@BV^r@N>v9]vZ!g@abQ5K^y{/>D}PC&awvgFvktO.9Q.ze<T7kV=h<SY+47{U:Zq1dLruXNs@c@cQIv5g/3{QG4M{.Y?$lSrrz[^)*$@&Uu>F3evbAQ+ggC$KR}qHg6F>Q<v?ZPo}[+ZGt1iF}:Q+u*S*G+U/]:l+9Dzc[#G8b.mEadMGhKDg]P%h8$gzu={o79aLrk$fYhwu4Btp.${$4SEy^TIwnWl?qMF:WUm{G$L-PWnlv}-k?%t4hb=rXxW&]M)04S-bl6@)DU.S7-x6J-<Ljas5&#)gXv4C*8+$cGmr:Hzt}-jsN@#0[)Il$(m8L5/=Wi+2?TXX@p+k:kUiU1<8]uOY}:9ZcWIms^W(#)s<D7cqEBtyj>-jOPp@doHr:>AxcBUSc$SX6LYuUOmoN6.z+43=8ZT%8JrN-s&e(>G&e)}JraB!GQJ+tH9BZ>[p?H+jl>b5lh=ccPtg.s)HC:umUdXuvD6*=>n?!y#h)r{h4J42efKj^w.@L7ow^2FC.nzlSYb^X3:Mk!)OQ?<.$&4f03za%m*@t!p$/-P?.^G:p<C*Oa^MhT!okg-./6Yp7gjzKM*858b@Xvd-yA4C^FwPVZb!Y#5[l2OIL{]rERZ>}sf#GMSBc9eiMLriNa&-z2umB5Tpnb]P2.1@l@/d-trkD-g.1fSz!GLn/>z{Pe<to(L5H@OfyYc<Xh}#dqAEu6Jut%Pr-Ltm*HYSBl/7pEHiV.IQ/2htsRy0PM?mH:0FzBi}zy&4eC?$*cDAdc:?n>6]{?U!U}w%l#4QHgqX{Zt<qulYVY4Dgv<Kz%>&p-*uYT!U6L:=lz=>u{8DPRVQR:RH056q@?=]hi*GLD1fG[J$kmZBt36/Od!mPl@K!M<Hkhb@QYUX!]yGpUBL=8h.sZ8o<1jrQ(t3SI]]X-FvNr%Qmi-!9e:&>Oo7)*?4EdW>*=&A]1fiv7FK9nrKI}[haVbG(I8BwM!n8?Ka)1g7]Sw?N%H6}#Dy%45+sEgvqv!F2Yfk[M]zkW)lXp/OMtwN(LSAii{*LL?c8sIxU#U5Op3cQq-jk[jZ9cJXsX)m>OkWhtA?!qk&22VG>T)/mIc4ZzSA7Ws:@)%M0^*k3?MT!RAuUGdu>7yVR4A^CoKm8DkowvS8<zu<d@@!VzBS6%>wsU{PBO[lGv$:e<wx{4ctyN&e0ZhL!JYeYU03iATc4s0Zm7oR}8f#IalI(zf9p9M/c:$H9Gz1&GzIv2V<9SQQY9c#7![qKMq2xDi6?/K6ieO3boYaJ9lD}#AK(o=mPguQQ6mSF[$oP6lZPPI(d)#*PKn>iJi9Qz/&i^9A+#B3<E{Pin89()xTDE*/@1XVfKy!!^%w?(0?(R)9X22CAM<cu6N!NM!>saLCUBb$>HAH+z[26OUv*J0/<=(+.z[h@hRp8tSmpfF@z4fXHc:@.*?x6Sz?.GET!*FelfxCU0@@8eSrhzxP{.<1jcVQ#^Pm{@I{Mt2YiBq5=1]A:>f%F<60PaAOKmedVRUJvED[og1-U5vRRl*sa5>+8316:k0BSZw{p+i@@YyeClhxgxy)fg9/ug7JO46>6vwiqHcRf[M$d/Wc*n@XTs8178L17veT(n%uS#wrfpiabC>1-Ggna*ujt)14pjSl^q9siB*P&hO*xb1-P/V}YLI3JLJUqm8:1jM=Rxr:>0@STnYJelHVYntQ.p0Myr-i7hmwyDjtvZZO.zxog$q#7]xp8}7BuD>0mQ%+5(WjB)M8HEf..0muZdiOMb]/Z<CM-HD5sh.}@)5XnALFY%Xzq2BMQ+jwbc!DN^zP]Z*s?Nyshv4AJ/?4{b^5Z*rG>g>#yIQG#e&9KOva3jIja?jv!-s[w[E::A0rM]:mEpLZjQsP+xzphD-b%4vD^9yt@DiJKSE-9um@s}0}!*mO^Zp7xepm8DQK3c<qSw5Y:{cX]-o7=I&Idz@%sRyHJw0?xn&2mVUW-ax7/}x)tPy1xTpka}S-28:H=p4z*!upMwWhH<F0*t6%IMLYAmV#Pe=-ku89MK#A9*-)h@N1F[b=9^gD@JC.^=INJSlKuI:qlWhsOYdz)Ta((4Uu15^3BxXSaM%d32vL!^&8zUS^d<&Q%tPeQ8jNJ>nS]z=/X8-)V2@m+<?>qM.F2$cD0&<B{LCfDUdEt:[ybC)w%?&Fr^KRDoP8DbtHkG(XjcHC5M$a[.0XWDYYs]08L{*%arRH@NaHG!XzeZWM6:1R2#q)L?bwXYIq-m9p<l8CUr@peFtw.os73.>bD4zQFR<3@P2:LK/*p]VD%FUUO978uTgIA4]oEPrp-9?K6i1%EpchH[lx!B9}N3tKSvzBV]G05>flpx}UJGXQ%@9ON.29W1OcxJCoUG-3P[K[hBRE-Za!Bay&NTW68wZg.1@&uo.q*%BxTVJ2r0Om$C}k>eZYZ/%QS3E*xg3+7.AaE$7JV.EWIWvd9y(Lio/lDd2L-Y*oQ3?uieajV/A3?BkR?+]a9.1*pJq1M0E->=7s)v3FelNq/7f*YwCk:-lX[ZeZzOyRYt2z}4ii+vd.B)-cd4!n5CZDk4{<KbxTXwI7nPVQlL.eK<h5R-DkD0R0Oh7%bGd[F@%T0AqK=>?qBMVu>axt0}{LR4pi]Ep/>(:aj9N{DIwAz+M&$ohb*61.r-h99@Spf(]HT%$x?h?n15a=M@:a{/^!)o@7*H&8Z0ZQ*GE^2icgqC9Kc91yaes6&4>tbI[!ln4hC1]sSPBlG7!uI>V)NQEdQ<xSVK9?zVI&SBj&W/OWR#KgaKnzqrZAWWTpnmu2:IM@1qGZ9*Kf0F=AN3yJf.&=BFgdTyZQPe>=VeC!x<IXyWZKDrhFeN)=kP:m34%}5$Wg5=a7N#Tt<i2Nb4>fMs3DZ/40Ek1XgHGgD(zO<Jl[dm^Z^t6mM.e&^v.Oo(Sy>4he#d+L+<#^D:px{A3BRx]&SnN#>uUz5[$r}?Y?muG?+nKy6+r74F}^pR:WQ*u}&HbMMeak$iV8<*e!ODvPcB@wnfU}nbX/9%jW#A03r*TN7MTBbr3jgGqMGt^)ko@y<r>$lRFQU2M/uHJpg$d#R7K@<HSt4VqLl3F81Lk6#v&.kj{l3%s29{zWZ9:r.Py}4S-b9j4*d-jCkoWUS/rzh&76Yv:7htrwY+PPne2T24^T@y.nfrJ7i4(7Z9O0MueY-<={2.L:+:)eb<+N<1>l{x}0!HK9/F/9*t-(@h6r$Nk}W^tW!V0CZfEeqOo(C{)+uKw8lq@&8c](%1ZR]X86uo<W*L]-lJs{Mi!O+MP5A}p21G@1v&xFLPK#v0I&zAMpV0V$X6r-Y.94[eI^G3MPs*<LnaOZ^clf3FS5iPGCs*=JkuMG)qMdlr&5VRzzYnngc@S]sgz5Mj}SMXUE8eYrW3:Hyr?lg.Vqt#gZULpG&H=Ofq<Y+5&]dO6d7my]rb-pKf@K8&5X{@S{=V?oNuWxRNa%&8(f?FlkRP$@n(08LlN?8tv#Vv{4Yo+GV4G%Iw2T9WW9Hcx{>8?$b%C25q>0ewHWZhU(d.s%b[E-$cv&ih]kOI+f@P*(qZ$IEPG&V?elHUwmj%3h)l){N?fvyw)R4XeBX8zT-MQaF^KzlXvOzS8riSRQ*k>J)UYkm)BGJ4XTqBHb3wWTM1bmZwHFr!Kc@{DC=cFXOio^28:%#J3ISkdr:F}YQvTUf*aOq#qXpZ*PnEA4wvq&PoH)$N(n!735v>dKqhDD}/@qG#y>SE?)]f:[azNm&A]ntCEErDHqCvmvr6z2G2FSL1[[FGN$!PiF80VmdPI[*9spWp2/W9kH8#C<Wj6DKf77sIHa96r-RWLY7*ENEw2I}{tt0FlrV3aa7dFnf<-w]}qQ<<SZe73ss{G8nZWh:>ZQ=&HN*ZpJN%c4uZX1zwjKZA%U0P8q:zX[575-76S%too]>eIDxJG(G1#[*>KMls<nIN5TQ{E<mr9S=1z5v]uJ<HIDfg5xp@@cLYZk.<5N5Kxng>%$FZ&4C/2Z7XhHAJX)lmc{.R$Wzqol9CFeoC3H#bx)atyNnf+e10li/T=Op<G7ImbZ@zF$U@1lcJFroLW8#*yGfHDfQ<TM&1y[RE*U<rN-bqIcFhQs>sPs9v@/zdSv@g!eKUXvhsI(lq1fT?lW#vnjtB-U{qWo]$=IUy6*v$n@3QXe@3XgI(IDKDlY@WtF(?bvPd#5?^WxMnrn:T(PrP{aOag]v27mqNy*W/rP-bZqkn/qLW8oC.J+?#4=3uh/zQF<mQ$N}3/ff/A1$&qX4(iX#RGLqOE+:IltBI6Tnx<2cfTRcQ(Y#W1d]g&5O-we?Q(4kOmlOuaV4ciHEBFa6YtAK[@[:>4pQMA#s1Y:%IBHSzk68BdVdLSAyeBmDfkNKB=H%jVH^CWY?@N?1jBIZ&ZcL^<{j>A)hkD$9{k/YnUU1@](LLyjWs?6{QH]-8HI+pvY:LheODIT@GKESarW??e<l<pn^+qosW<}=KfS=]BJkoHpR3bv7{C7j&W>Er3bMDVlBW0>E3.MaYAU)PA)fHOwop/vvxPf=:ZAJWSs!^5hPDdK+9ELA>11X=.B3B2VO)lJdfo&CS<caFR@sk[bS^Kv>>2K4Wq75gCo.$]:mr!/dmIk0lU}UaR&1)b^Vv0g{h2429rwa10qb+8zFJ-]:CLdfVlOblCuWyBfgz<RwqYJOO&4<(N}VB[Shw-0E={>p#I6}[D!B${Cvc>5+uCZQ4l>]^[AH-rE0*3e!pt}c.>iAD).fUf#?Y$Uv2!p$xO7RN1Sj*xezhb>j{0L:@@6Q$U7^6B/#ibWa#5EQlBX.kFz&)t9:Y7Te2sN!x[7MXDk5l@Ay9nU.!*e]0TZyB7+DR7zJWFaUhGI<st1}1:rqm?J<8!m{pphn]N?ggU3wX&D>UDO7SOo-d}Q$R}LX}0z>5Hj-h<wPSUpJlBp3&q>ELz$fM8{GeKB=d4-R*I*[@TqP[F/0Bq.heK>m3^<pVh^Au%4]^HX)cA{QG=2>z>Lb-V<Ewh@qHs-]hRA:GbXSeqs-zmhmy*M3Bi9smPCM8O.6JuQ(*WawG^lDHy%PGQWtu%zf]&A>>ulu8OF2iL#&O6cio/N?X8c8OdyUaKExEqe^HdSdXlZs*-Z**l!ty0fMs&pJOpk3xuz.dg(22/F<Q:*66Lc(5+mS9e*dq:qA3owO$bmLq3<DKUTKGmk%HYONkT5<!lkfYUd}?csnWmTh-$dE.kk^EIqTWX0wQAj9wF6L(/TqVz%g/Y3iKE%KlmRi61QrA6gfYmYwmVV>weKB@xzw4<XM.x+c+/xtIK?3Q#SM}BzjtX=ng&vR#y@{PG&ZMQDdEPgNHFW[6GkgMrab/tICMR8q7x)z&1/+Vl+HaJ-d3ng$pjJvft$xJ!]cwpL={SK$5StlVL>dWO7wn^B[R3f]w:5*6S415[YSmzcT)I$riACZa4F5%M-7I][M-q&7-bPzy$2p.?.>NAegRb8YU*M?=}6GV:pLHCgLX(]^JF0]R}Z0fi4tp?LfR&$6LF/dfnt1sLL3E=WqOLD^eOZH9%<fP}GNDRw7-Uq46Xpv6jwSu01tq{]ND{zv-f{>b/VwB+(.FUKeU()!-0Yq*h$7BreDWJ4hBl9GMJWV<tUwLB&de)K0tv-Vkl)2I**<p$Czb7v%pInDRdQ--Q#A-@D(-b]bgxiE[DQYhL5OGV<{qL)M1^YvgN4as8mww50MC9>I1UZ$72vqrp4($h/hXvou>rJxp}675Pw<d#yM760MbS!tOwyoVu:t:}EY#bPZLZ@F1fb+[YhmgRtBWj=Re1H{X-#xC5fsFZ?SQibHq{*eKl>dsy0T>lF-fr4nMiwG4(O[dfN9t<yE1DLj%LW.k4kKcxw:]+c>O?yh2I{AzQ.CqpG@<Ek<<%RE)a[)ay64Q&GFukQM0mL}o4#R45gQUYdwcSQeCl64HWljThtzaNdyFRm4#hkV)j{oRGn:9Gj-t{n-&v%o$mGD8y:1xZR/0]DtR:m<WOYR?dlh9B6+jaT+.*Ftmo:Fhj$p{KQ=w%S1J.1hE4B#%ZkC+v.Cc8+}@#AmJl>I8}#G=H#cm5.C??U&8ic4yu&ZkedBF:U0&dR#IT-Nrc&ILO2Q->x+$8kG8}V4T[-MI-6MH-aqPZyk2o<tQjhHK&Eg{p3SRCm@St2!tLEefF/TnJEPl(Drk<IC+jHV5A@ECmIg[Vl1>shMN78u2r}/#V]sZMZ4C)AtHD?MYq?y3A*r4Hl:-UM.b@6FUq!2FDoe[2LUB>0{oL!?^wSfsVI^.4HC-HXH5ETTsBsVGQbSobsFyEKYzx$8]Rxea/FtmYFavH>FNmlJ$:Fn6Xv#gS$0o:#=fK>C}1GSrTBa%m/HCPSIa]oaez0*4#k2K:7C/AT{F]tA4d*B7oZ2#HpuvcbKiTJ(hxOrjVWj&f+=Y}^b*[7M)<!IdoKzADxv::hz7Fy+uM=p+6%vC+lC:xcU#e)-c9OjR3pUNJE0Z*+C[2WhVVC)#6ZNFvOk4]U%#-]PK}aMY=nTY}F5?3qMfl7JQ-2A.xKqbp?!%+3X{/LL$6uOgww+Ox^%O5<iQ*WBY7Nw:LncxSUVMF?sI&YRa%(!Hr@oTWGrI^vtEqFe$PT-a}yj0:/G>^=yZG?EroIF>T0RwNyZ%OK!K1eKPytJbnVqBRXLj7IGTuJ>T4$i7&{ON!Oj+>1C4USs<x=dnG<xxseyw&Q%Q<B)H!#2FW!0cg%-XD[li]p4]:X}6S+10gG/Tv=Mj!.7v:-*H#.#mQ71V5hO6fOFy/ETzk/Gk0#iFs00hWpwYikixs#l1@wj-53#[aK4-:!R=)[>V>2)W=iU1a56E-tbT%OqjAw-2$]o(ugc+KvNk5cBqIdmtQ83a]gs3-g@s<O0zRfjkwawIuV0$pnc:jO:01@zn(Q:5Lm)ehW<]Ta4v&FOW)p&dML%%8^FGUF3ckKQ7SQM>ju{*[oPqP@/!7yVm^1GyrA=wLK=B0=E=D]@GX2]BIf{^IiKPBOSaN+*{DzlrES^#Phg)Q&3?cKfAjE%tU%O^zKof:vWshqiXnB2%Fkk8z?^goh3^x-Mba(a[ohvrAj*O+tSHNOKhJgWxlICR]ePgwfKf0cBz?Y7hSWa}?b7-R:[Fl!=B()<e=Jx.PC}xe>)[q)}kNJ+&uT3>EH37@O6V$zG[3KpSuhH>Duge{9a(4BfjlTdAkTuPMh$l?ZLX!u?><>6ij]1IEMfuH*]ORzS-g3{iW2*$i4=O:AQXT[:#m9yIr$1uDLvw5B)ZC]O<&jk)e.RH7n&b]EK.@SDO=I#CIw5{@9sw]SKZ=3fwY$fa<O9N-mlgKb(n{TSK9KK+RQ}JVu:4ZHhGpuu#1AMEBB-R)4ps-.rNSxT-.GtpVIQo+XzhL7w(28EoTSgixdOZM72et!6CQVZ^teT(1]q0$O<<1-4S^D(^xziU)W+z&2tb>Kv{^GXYz[sk!FgR@gJkw+t={y6eax5&ARDg4J(=)!}fk)2gGRwojiMT=c1q^aOZ<6a1lF0mw4<M+L%C9LI(qxoSu)Ia>MnuFHatBX[@iA@#k@mSXMHhvPhaD5.b<0OQ6LC4b#I^u@)h35*N^g-RJj6RHPHM%AEl-UYZXnczGDa8QuSFZ{>a)FsGSrCiy+E+%l*X=%]ISU7SVun^9$J?PoUNj#*l(U$o>#}#O}=9}qw@$pTBm1o0RMgKfJ9xZ8]i{!%p-v^g{4d$]lF@pmineD]6]B7.ux)VN.)G6t={eb]w3@f15Ez83U@CAlPSb:IWc19dV]{:kSM0u]#t%)vz!1EmYz}LHvRsI2<k9BI]I[st%]IPpR0>KW3s!9htYH8PN]kWTll$(1>BTAotAJKD{.claP6PM}m-CHcMvqjFC#5&=UigRx9w]jvV]vi1}Wqy>Lc}j0WzrD=z!W%wao%PeIaZvk2#by8hjsuxa?EIYsuF$aL*5!8ep@z>*l9KosPoLrpWwiq$@7&SBXQjWe$&)cf(p=H8--!]kv#e33TI4ld/Qa{^]fNcVsWJG<C=gd#vR-dGp0Of?GdeM-R0&XFz<QY+Wfl<@yQ1qF]()=6zw/>OMFg<@jR/r>qI2yd7e0zx}#Qx.vA#z8*WBDWMTn.gCSe!#F2l1I@L:ihv!BL85*$7IYc&JM%U$@v]t5aN8fxdWyrjT=^$qr@e/LD@qp0qFc@+c?D!*P}S1}pzE6NJib:#x[E}K{8c{7pI5XzkOSKFO-9=yjmY:DMZSv*G2qPuy}sdJGn9rf.(SAr5tsXbMFE<]jWW8.cQ5(]Dm9+l5C-fKs{zEt9})/YM0wJm$}^=hfij[!KlJZQMO!!-i+gYLzhoAXn^e=ESk}0q)n9a:rVA/tZ9LYZDZ[7uilKr[R{k!4oPkEX%9[MFiB&K9.9%H3y-+7&fRl0mJzZVY5un>X:fpgwhf>Y}:3D&IO6%MaE{^vU26v.TMFt0=Q06ijv{jx8&=1jn.[]i0&V<.e2D*-HHdf&.?ZsQo5&z(Jq(na8a2U9E0j5EaEEgJmwA-78b#}ya-pDndYD-Y94v2k<=@Xp^R%zKFkrKzz!I=Do[%]/?vODHZ4d[6juAalR@6hWy+!qD8aVtu6}aBn3]30ZEP:f-5@6k-qZ8BkQH()p6tF)Q(2ISLPlZakN}I8nWygC(=vqzU2*x}($747.!WIklreh5>7{rXNe&Ik:[GmSG@}&$i&qCg&e(c8#.+ry&HONdTlU:MjB*CTeu#!KEq@>K:u3X^KrJ+D9g9u^-vVjoq.?2epWc$q@*6uDY%cl#R)3KC*i69Om]G6V675%$i%QD4hjkG:uxPhxeEVU*5K=kZmw?<hbuy4vLlaIL}N2Qc9*27Bn8ws3r%!nzpy=jZz0P.$a)6Z5k&<n!3uJB>aDiZhs:HcsA<YfjniXaPub>mR3aT-]IbNJ]#[o5J0QbRE)9LL6j*q*Q^e5lg2D@Hi!zb9k[*Cbe.ZG3$(I^mV7f9j]b!qn[k{TeAm3#M^wdgISINQR.o}]u71?au9XSRW/RcJLw<4:W/.1Ci+9*8W5$y)+>A:bJA{RoUjD=v?g=q:q=4jTAR>o8EH^#4eK6nfM9ZE.pbExHL1P6=L[FZBmnv6cP)mi.0x1m%I-z:dW8)5L&8detGCcgvwN-gSFpk][xM>2HSRP@L[n7R+D$Rg<uIT)+GoZ{B$shJrIvn(9{^=.Ur-@HP-uN6GDKusI4l.apS#Oa@gyYq-vT/3zd9fe]<7]XCb@r5PAF5ar!0A}1bM)4D)K9/V[^tKUzfy)@rnZWL2Bm.K$huvWkl@kKVT{nXNB&yfS4zR&&nV$-%^K#wUjxwk+j[(UsP3G=lkIU=UmsBbY{WW^J#BiN1mZg6F!i-#KD(G>+7pE1j<1PT@27r&.pM!Hq*)2AG*DkC<G/wp6mrSOF:SoQmv3d}T&KC2V]%b@(Q-[SrEqKg.45OmO283]SJDhR-k(Gx(6l/?sm5RiJ:<9jl-vUZ?gu(pVKZT^(%<t8HdHCT6]gMSU+M!Z>HnV?[B%xPYd5WJ).$5TT:+W?UNG&lsQ*Zh#NhDqs6<M4)7)lCMWgnzcc4XD!8*?ROH}t(XE*!)5+^nZ+LnU4ZnDTt&e{L{zDYuB6NZR{4]Ftnl1dCxh}ixpk+bqsMEBz+H-0Nz*3tU{NO}+Bv?zQeTea]qFpAYlc-yK&zFT&q%]3o.]6[]i1btpM+M^bpkfiBImm}(o6#A{zl=W=D)sS8#FK&Qi90N?.I1UjuIS@:$dfTKedKM&}EABMK?cPL=F>t>v[>]f:-B0/U{a6tm[nOLu56mu#p)@!zM*>px{lgjsvdD$lZ@LS3am8JdjoL(p%8y*ARs[HXI!1(6H94*H180x0XST{)ZtXn@B/z1FFrO?(Lx3wT@0MnxKVm1qf{kRfWB*z^(Q3u=)^()cIhQn[9bYfx^j@v6MSLz}tq:Z}*^}}Y*F14R#]f4D8?tVL&3Nd[aaSJ2PJx!Zj&72e8x#Zt2.E4d%#FGe^c:pCEXzmgh8XKa(lrymXRysW[z{T{=-y@Jm]N$I83gwiw&b0SYe25y@V&P2*qg}TG{wn37X39{nZWQvZFQVfF%WDILBr?l^cPVrHmd}RK6.mufO-OCI?aK5:.]v3@0M.SRxpqSKr}b4KRbHZwVN@:>r3$q-p7Cd!$d/%Lkg3V.Z+NIZCgH0j-LpAFL8bM?6QDbLtIT1=$JJ&Ss>pj)TIQ%nA#VM93kv:4f<E$Jv!5T!J6EF$4]7s84NiR}h/Ot)GGL958Cp9sE3ZKcTgAYSTs5}msRHkQ:cIl33(-md:nTcm^oEAxGBxw3&F4K-So}d)<a7f{E4(8=$mUNb!Yh<C]uWwp)?]x!zTx$+b*Qm2qIkANQ#*[O74%&-^Bs-9Xg2N+H9)aHo!>hAUEQl&e9GeoG679fzXit.$84[VZt/IOKn>T0XF*/vJDIHp#Nb(msrCbr*)$dcEx]]rNAL2(Bc]-h8376[KZ.$(k(GHp{5kiQ4n%iXW26fX?rdjJUu!+iGgG>joP6gF^Wc!l}E{6b:-NQ3pkM8h8laf}vmeA.]2LomV4ow)rSxLt[vmQcR{OVm9EH$05m$9]}b&Hm>Sd!tv?QGig)FQVrc4gHy4EFr4YlFU)kSn[a!jM}:y8BCWAk)&x#9rRRV=(FR%*z.AOieeLO.*MRi@6O5Z(x#BBzhqO31JMZ#d{xQdBQ95xqekf{!3DCgDZI&TNRa5hrP2yI&{$yBD8.Ut!XT(3^rdg.OD(wnPFVEvVO]Lli2>l:Uj>e2GPeTAmo*}m9=UR[?]na6IF]lKv{UK($id4=D<CrnH.zV+!gG$q1rz91!t:yW%L}S*$WpKp7bK--M[KZ)iOcZVFeZ/-A7Mec3LR&&3Eua&1AgB$Zw(:C!nVBdQGM2E@P]dw=%nkcOrkFwLeK^YPBKj@#etht)BY)qC]jsQ3YuJLCsV#]Oee&o)7ALr}Q+bzL4vZ)s#pVLMMn}Y?Iw)xz3uleQwE}MfRWhumd$K)0s3zL$naR3(^7EY@TB[*ulegKn^6+@EfZS*t5cgb*>l:zEn[9j&Ut.o+jUBg:]YN:^rFeE9B$&ks=<$6VUUa6wbNJ(#gcYlTf7-97%E-9G)^R@k.f$jokP7WRj-I=yu]B=6p:g@&dVkv$gEH@k[A[3EtwJBOcNe!yP68y].<1PU%t4b4[2Vlh:hA(}P$YDd9&+v2G+63[Cp!xwaMQK.o:)$ZJE*2k@H{/N5<@YjUD5tjv503gzwB-sVC*a!){re0G9$sTvt]FQh+U48#U-(S?SlAuMdMl<epE}uxppYX38w3^?fC*L972xp3X0LF3xlor^vq+g[hJ:o(!J(mx:%Nd!Uj)#9@lV7+}pZnqm>v66mnqcEp5fjQ@Ye:mf[D=d5oUWr7S-Y@GY^RuI6BrWSeIR}[A*4?keRBh?Dpjt^RV-VLZ#c-FVU]d?FJw0qviQpm@J!FAM@*g018UD2XgmKaJzo8Hk9Xh.H=NAZ4!@dRc}9ChSMGRX*Z}pDHR[X&8uVWY?7HH[h]C@F@f2B}J}yjl$8Huhm=9VEdwc)US@QW-&>dq[qL4}O{teX!utv^{lwAgf:E4mxA2xpPTSUV>i?x/+*DPDQkCP#m&QXZ(b+(D0xo&(>:+3=Y>CA4^$yqfOW:g-Aa<y.-XLMNS%MDa)bZ)sn^i(2Z{dD>%^ZAMFg$hVw!)Di.vXcb&Ad[^?NW:K$Q64p@u4deaeFDfNhq$&i@*n@h-w<Zl8?A*YitvzIZ-a33VB6lZ@=?>O!vZbtuc86?E?-f}m)spHP=NSsj8]/n8$ZfMZ<JM@.@g1Gw45IvkSGhAN=UagM@ZVQ(yq?Qrx}AMR6rfQ$NJ[W10uyY<F%oRzWUlYLtox+fz+GbV%{D3:p<9ULKo#[cAO2^ccNsda[:nh>$2u!yaJu}1)XZE?tm0h{upk{wNq}46G/9EMTVe-k1O(3K3}}3%1OX)Iq9J@z6n8<ScOse753&2:%3y58e&FWePm+4VUH]0vtc9f4Rkc14iWV!PKQlpyP{h2=uuD=J@W&fP&kkGQ+DQvdeTipdWC?TeC1.Wl{>M)ePLV?tYUP2wv2V3i*H-[r9BY9#W<M>y5(F{L#@jxyqY/i=3ERBJ()-ledjgivsAn{RdDwvs/=YA2=C<0]bd0pTXyViJC=yrqoOD.}Rf}1zVW=Q]<n8rLjQCDly<e$6OYW0WZC4xDW529lH?hj!Pi6(X)P@Fy]oW%E35TC#J7&qq30=9>2r%hsO7P$tH*@v4H)gr?K4eM6:h+1Gq8@v4dgiP:JRfQt4GEd3yOyeqGT:06kLu)l*)0)yhUQc7@X5L&Fofzi&8]mw&+j:U=xGI*30]T0l2]v/ghhDDSaa+x*^EEa)/C>D8ASN$N3$]eWaXuNYPC+/5$(R(7Ge569G/8jXa=.Ey/j?QQ6&VXf$0v2{:FNGQS>ZqC=E6AIni8S)XP}FjgSLiD?2u=9gff%vuRu9qbwh@oL5=.SG]^r*vDJC}vXM=u#AQ8xs70uhJ$gfe7wu<[{.RWnq#e)<cO6T5]=Rm(mLj({zJB:qak:!0y!jI7(abD!(%B+(X->2LUbZ5Stlg*PPDJ?b)!<l0.Gr:ebEpQkaQ2!vy/xy1x=?AaNU0H^&)a)+d}jqagTJj>^-6M&uZ>X$a]@jZF]tA7t(hy5%321.aRewe$ab.ov377if$Duk/TAf18.G9za1VhH:I@Hd&R<rSLPAa0>6*iVO#loc)%vrVq=-]zzt<[OJQsf9b36DUk2d4!4}QE?1Nr8ZU#bknHpi}Xh7T?4-d}KPPYU^x+a]vpGMzkv@3zpR[UQPb8s)H97T3h0v0f&ys$S$?j>w]?<iEJ}q0<TKooao:2&8GC/-Bz5/gAq1^q#>(qU%MaRc#7Jew1[.QA2(V-Ab):Z)>umk3<#U1[}?D=!b#JI}I))x4tO@7FIs!I<CBI5XBUq]-f=bc@Cowj>VA&r9bd@)i0cL<lvHN?}i4k2$?Pig!ZcS8?qh9!%K(H*SxIbn%u[h@BN.zxcD}Mn?7%w5(ax@:tC<B)*jF]fND(YJ/6>)UX[/Iw@g$D}F(w2>?w/&!cJk63}lr(+n9o9uuc%C<6A8kr?>vrVm1+E5><!*N@<TfLT0x:CO=lT[2d0U]!Q3$Lw8^^&uELFA#R>p{MdaMX)CX-v:+U%+1:D)@)P7m}@[6zUG(*GtV$rk7$WKbDp#^<P^UMvm#*430yU1xHRVMWh/G?nL8vLCJzj^KbGAINAAPK/CTZVH4&F[I5)MzeJ43]uSS+?rJ1Qq#*S07bF5Y=q1k>ocKuLH&ybA8K-s}OOdMfNmX%V(oFkd<LE8>+wfmYm-*M!2{lBmg7l#7!tiH2knd0zW=KqIMcAGpEkfPmAIs#):Y<CQ-=Z!?7:W3=MV#NceKE&D?hQzh*NOL[eeqJ^A[F9RCVQ68Z?$v$$->OJ!-Eg![Muv1-dSfscOjqK/*tU[>E#$%zqed<]f}&KdssLq*)@^h^bX^?kolUL/8Wo8]e^}=-m*xSBR9gZF)Z=GI<5=XGG]J)w@h:)AjtPE?<c+d3XH)2FD+u!9z}Li>eEv-lzE5<Tj:>G/T:RUqP1-2B%DMCvab}7PG{#pes:]m{a$Q%)U)aU>96CKOEe&I{[>hT#xq$$oTv*RGXBBbz*LP!-7r?z[F-meg!fanj@+2N[pkFeG{:btm}Cj!$5xbMf8!pe-hAar7+N$?agljam?#CW(zqv.&B^kXwG.c2fNkTIbx@?<nL{&OUE.>G5^$5W3kFng6geSf[t/r=I5R&CcYuB@6+89T@$#%K#GcMWJg9!fXYuTMGlr%7j9%)3Kb!=e^zVAJ2Kj}V^-S!Lm>i}9Rika+:]1p{V]C:h8.LSE%BcjE!8/+KSlAQO29lG-?Zg.F!whm>]b*+el+tMr50e=Q<Az?R6GL2-@8gBH6Xl5TT]K=nSbOEv0^KhE{cwx*h2dF5s/cck&rLLP{G<nXPHwOGANgfxb@k7Fo+Zg?@YZTbi04ob@kdFZ2O(FL0kUxidv97?{mkV%Pi6NkrE=TL}Yat@)[6j)#0tmM%3D8eqA1o$S57eF.0XVAz-BDGifzj%{d/ao$3n7js&vLl.G7ZERuD.QV#i#$paQdX7qrEt[7Q0Y(W6ac@9+)2GIS{-Ki0:6(WYnjaAd#>rAMG<J@wG#8FFvxRH!ReLh9{!o{K{Gk?UlU#X[EagXg$jh65uGn896+Ah!E1k.X^}qS9%0r%cpguSkB#7GK^UdTGzJ4jmyP9lB#7MWUA#xmH0PZrkzLIxSZmxu18lu%!Hm^%7=5jpV=*H5WAq1)M*kYphJS$3bqe<W(Kzgo$}r3rUw7}Gj3CbthWe)8t6QWBZ5FJ:vC6TL3H7yo#6Jk8O#?stYl[oSOJqj/-(QEod]T?S)h#zBiICFcZGm#rRi$mjtAs]6]}=]:ZbIAI8SdWZtnUj$&iD:{/nYm:i!#ZtzsDlJB69IFnIku5>%6TpZ2iBG1M>K.u)qf]!m<4kY?uK&@H792*O2P)4=(X5Gu%3yP8*gQssum)<-hJPAdFLlx@d)@I}Nig(J4X#Evx#STrNIcN{L$!bV%(KA!3Mg-!.OgvQ9&wLXRI8f88P^ofqSORQ1igPwI2o=3#N^dzXW$2u.(]dIZc{QfA:W4-N3.EcpsD&wxgi]vz(m94fW.H8G^7a+L/F{V0NiY^F+:POh=na&}2996Jol7XjIh7yI%9j#hv{yy!kpo9J7S^8O{(#:X34USIuCbHi}-bJ54a$Zqs!K^Mwz)C3.?ephFp:8V&Y[tr1cs.#2oh7qrB7J:IS4R3a=ts=L0PAN/[TA%N<Ih6peK.BQx+*S4V(y1<B*UFMUjAU]ApCa4miZWTP92cba/@099:5*ATk-0L9:S}/J<v[]CdKk{s>xwq}[ce!}J%iLbZg!(aq^]jEkklBMS3Su/!Fq*eCmOlA!o4^^7GV04C8sYV=Rh/6#Q[vucLx)X]x]!qyb1MPk}}A({zLcH<bUFJ{yt?-d]R3)=R<?{5x@w@{2e>4IC3![:S^IZHiwoqvbzk{(=#?m<*v6]6aTINy=ZbH^N$9xuDcB}pH>K@!ssvwska6{KVEyUw%2.:%6)eH8iX+1IItnc<>7k<5#^TfDAKhVw5!@q79nIUJdORvASY!ybe1ut:18k=fyZ-a3j.jjII8nVOC6rauMXrC2N4WW^!NHH8XNr+-uCjfF0rb{Nlel[UudLsTr-&b?1{c21SBsvZPf*>nQ(N6ONatvbgv:CSj$ihO&e9A+7Uf7wz@mZa1l.B5v$iC1)l&wA$mb/hg8Wu=A(JxDfFezCp?0szi{3&HRHZy#CCX3lw@L4!UinTapq?<VP0*-%}$Fx.vKj8@S>m!5T9#D*AR0{s5UoJYZde>{XhIS/(z[o{A5wjVR6M@#7ssr8!eTpoteg-PTTgYqN1ePsS&1us^h<lp.B:$6%e24tjLOQt+U^w1.f{}V&)*]d>!L}:>RIdp?p^1Twnk?p>gz@jZ*Oj92mj*#%c5UJ*Y!)s.}H5^.zzNM1Tz)FO:J[=2V=>GRKmYJkj5}cGHI2zkas2uyo8a/PB[*X1pq.Gh.8Db3!=nfvI#$oB)o<t]iMC1T#087+nASx=!xXK+(.yzNN=31xje5(*K2p[%E+H!oO@V![372OBxu0ZM+#wt)P2=yYXzCq<ItAn[2q3OkpFw.5UzS<8*i:=9225RW2x9qJXRgX6W4ny(YxfU15BTDM}5y[ai.&-YEr7jzbO*91EQ:1Ah.[v:W{B#=&o[L0H)+S*:by&&}(dB2pYpg(X2RTgI=BRWPil&bBk*kS#F:o5z>yt?C7[QW)lb5/<<yCkeeeDXxZfK&wQaOG!^CbKKd$9cRA:imY?.4er<fF)nOT[45A@E5mo}u]iHiZE3]1)tI5$VTczj@XMx*ly-!ifQ=ab?uA?M8UXNtP&S2eEMgGG^h52ei>-@7pX+L0Jdv=0r{2wwJYTg4HW=dDCX(MWXQ@vw)dZM>5jdfcS>dUZFSv^6dAj)BNfN!HCV57X]9V@0w>CtXsxs>i+5e3fY-FRyNEP(93@Uc)lKdl?*PVL@kPJKGG]9L<g541TP/7TTSG(q-sTc&g>Ex^&L}O-Dkd!STPCb<^Oj$7R3&cFCh?8a*c*my3(=dJ[v4VH6d-rkEA{LdJR*@-Ac=Nr?{P8(ti5rgE0KP8MUEv0P<CJ(fQg7Le?I]h0fs2UFNLu7EW)=>W<}H*Fs.)zpGo6K<4A8DlH&!<@UfUlG}m1Xc&q?SBhiI.j8l{LG&.F(9K*UuKuJ]{?7}RrIjD=6m65OU&#E*E2=UseXiuODnaA$ES#)b+!ED)UGl$wWHtc#B1MmC<RBGgMuhQH7&l@zMCJGmfAjRwzvbqVevVrZReU(p^O1Np/LzadY#u?epsne98d%{5C:LrA0n8%BT0WxJrF0bI{J&jFvV.t{m-}Q(PSBFOA}21>k).D9.CAbV9EWkYGl)@D[hzi4[]VAc(4#RdsWtu$DfG*E{LJljS:AXpLd)rf6Mn4Ln=Kw)sFzt4+N(unk%(ETDvwe<tpF5E12G04#mZ/Z-z6Ez=kM^[&U+%r=].]&H6HE6H&GW9$XLq&xpgrQlbTo.D}z!f}ZpF0u(/[tCja:bY/{oFGx>%%AH]Y[]XHU*bwGvSku3*Q&.d>t3mGlJVm[QS8+w.>-.^WPA1*hwyyqwQ01&=xCGxnc976yJ@!{S1}VpWLkFK(G(HZ@uz0KcuZiZTW4dE+lO0}NFq:5]4XO(Ta-ZL<7Lbt++N057l]ZLsL+<-WYEXz?na[rEKgD^={B86MLlGIt@z*.w7A&u8H57R6?wo4dQPccZm)$lAV/K]J-BSoTq8y<:W%}+R^}YKvZdI&XX.S(TU)c%:z)lXLqK1l{9<vf=Y{{/NvqeXMwnI(9=J-^i4eoUDqoA0C*RFyMxXwwNHSaF2J(N1cPtkC(!xHAqQI}f-ZQXC>Jl+WVMBwy8)$V7-(ujZ{C2Wt:.Jsn<-s{rO?^R%qG{&JRiZEoN{9IUWx<1S$^}T:uAd98YF[Gx}Kk#S*Zi=@aYQ=H!:QPBv5=qR]ItwSv%yS0T.7bg.F@8/#W!SnJGGa(Dv57i&%sIE^gM3!Mp*[Vm+7-!J:{aXBfMuo6K(?B[@MO[.Xb*F]>mh{%jJl9(Tgl&iAR7sJ}n[!qsG^h2jQLZa*.Xi+GzH!v6eqc3xx#.jA(Q4A^]ljG[/1de7dn>)hUqg(g^pw5lNnNjxLU+If6G{-VT&R6B6zNHez=}9%Yz<Wbr?KNgxz-Zj/5voSgoR{a=j40bAy)=):0sYrTJQ/Q3/4}[l2(wDxE{$Wm}xkwLSOgjWidijd8mk.Rhw#NJ>d[avOW0m-YRTk+8cHZ}Aj!<Ow78At%81>@ZO9k}K$t2Qq0RfMKA5tnn.0^!C67woP9PF+h03:n$XOZRT?^EdUlxHSKneJu3YO.AcQamc&?EiwAsV:OT1EVS(j#gNF)wjNpvuKyjf5KD%#=mxHF0$J/:DhKds=%>Kvwt-q2jG&o@Mr1k(/+BAFR=^HL0#^TmS0smum]qpGS**kmTTafP?gixTT!vpCAgn4Rx=D5[YXahc[0%:?LZ$iv7pDsbz7j/@n%imOSp?qXZUU9/d7SNw/H*N%hq[-1E36tscsjmQGaz#s048ZgC-T&6JE.Z7>zT8L5A5LAhF7Y!h]F!g*<lBe?rF)EgxV$9l22]1[f&ZRolKC5mvTeqv6wgE5#!EHGHIEk:L*PJ(<IR$g!Sz+6$4>-QrbC{?PaSrC8)5nh:$RoDzF&:LavcKm}iV26^zRQ0(Z4UuKBe#S#1Tad3BfGTRy[EJ.0(02f2R!$=P?51Xk6.J*Sw}{k&+#TMi%vcsnR[X7Umd}ujsCz&$9=@>q%Y#x36unxp(A=]u%tO?np++m@FqmoOAkEsySUOm]:5HA.kFBT{*X)!U2p^I$lNhkICn!NDUJao&)4b$H}y5dn#{OTEoFC}yQdzb2a-w9*4Yr8>Zmlr<*w%n&gc9RsL2ESNgrJ.3g#88bOh]J{rWkz@7<o8?qf{k>X$I]YCI2RsZw.]4^uFO=tQ.!#lkmM%<26cf9U]A#zCe3{gH]PRM{wxdcRwbakpJ6(6igJ7FF1AWlQQ7[lCEA0+8eLek<mGFpc2YS3n%Sc-avkO3JOc(1{px.iLkrmoaDr(-9#i7msn$JKl6Kueim<Is=7+n+Wtc&t:3C][zaLyLb@V=[[{kc:NBR&y<K8KAVA3xRCBOLczQN?Yun8tah$9l?U60tmgA{.3il:Z58)cY:Sf=sq5?@O&Hq&44S#}fQ$[R6$d0)vd&mcbj&o%e}DpW76W3>Hoau4X3l]6D9xa<PA/CWiPxWv>ahK=$NsnC7hLcS<SJm2Icf54[SV0p-8t7&[h&bj!77)j817{0<L&n}8c34Y]{Mh}j]]hBLOIS$xYxj<eYzy+9R/.zqYIY5=F1)Fevwy:<1Ec!$#8JvX%VVp}l-a1/BlEKK.Eh{-I1r<w4d7[}oCqL8X&@.hge8MT{eg%1m=/=)@foLm>?ji?cS!%uk=.B9$l0d*464rp3[cl7NTCAS14*H%sW$sFoPdI7c>7S6oUgA4Gs5rOB0h^i0C0F1oxHU:i{h5@99uSOOvcgD@%ZRtvx@W>5Y2(j{w/Spe1yO.[WlM2pi8ssXAfC!wDS}XBGs3NG%A=-X-zbMeofK5)#cA/FdH>>^HCdPAfS{bfg2W2*8oJjkS)-gB.5=Jw>h]):@iU7iJU0lT3aDHarpJo9HHm4vaDVE%Q6QA.LuY=:Xa0+1^:)MeMrEOSzp=NPXzR5Y(%+xiNijUx+]C@s>x!Jdut>pIT$6I^oyHj4AZ0$R7R?[63a!FO=*nIEIzkw2H8}j({]KwjA+]mol}=1<){MBr@F68iIgJ7jrb:y&zc^$i$^QfHBu#*V!!+Bn:y3=^9nzr]X}ng[=^??Kdfqoc?wmRKTbA@[b/(-Jc6vP>A.]3Ar31H#xI^1g7a%vAY@&H^E-n%#-H%Y^^X?!(JQSq+zoi3C2RTpDXEJ)+wR7aNgf]Xy1BUmmee8T&sHt.p//2O/)Gibgj5W88d:!Wk?d#]e?uu(D:7XWR!i=2DJh}rXrl>XJ}Kh*ixOJi7VCDMwXLaINdrl!&e=Gp>Wrt)UW}*n#7]AP}l?&d-w=OMR{J[9jKy%kV:c$^Un{$=D$=G4#Wa^$wb3#ya<C93hOxzVRJvwPrfa}$op9AGhYd5KTd%YDxT#8F*%{IPcuB{Jwcjp&oLK:tEl^p![)h*gs?gGncG6$-7jV1:Vc=%)0a!5ss5Ng*8Q:DQXq7UC+]P<3{k({oi=:O4M/fGTh72L]B-kGUS0cL>=>f#J:T452YI[V])Ag.6@rg{=xWf}U)@y{-wI8KF}mAs!lDqEs^az9e==C0/xI<XR:qQjjQ-OBH@UcR43Xo^]Ok!jmdWPKcwgk[gu{joAA9kDkj#feG5[JJ[4fK@6d/dGcfy<e@W5TLSpgSYIra]K{c)IL<z$sgXA![(4zNend:1IQs%*JP:VN6+]/tS@(0([)9iu0l1zuiR{u#P)0c41wdllj%!!Hgq@Mq/+ElL}vk:T<5oz2ss#cy4n?qnAUt)%k6Im/XurH+)}-hQn29mR*VKW6Zntf]*6yM}m:C*!s3=alJ78xPTQ1<Bj+lz5rGbcVcnR5=EO0-xxM8RzS(nc/G7uHmz-Y}@McT#sdTr-Y2G3O+.3RLy&%2AVkMDURZ=^&kMSFJBK!}*wXLkJ6>Jj[J?qZtw?EL(:mm@$!$jOU@uiPdsv[kqYG%&#j(s%VBu%j-W$47vcBBY:j*EvrhxrJ2GkMZNZ%=N+K/QTe:)=>6lX1/e9M^}YcC{Mwk??<Y0s>eJ6y3p=1r(#c38axr^Eq&}{Bs6Hm9]n!G0T-]f@)2/i[r5:!L+9=h7vpkE6lA-U)(R0e&%RyZeOle9B9)1$!tMjX%1/Bcb?:eCG1OHI9tumP)#I(ukny19QQ]3z9HbIdp-ri*AQoa12]&c##2{9^XSmE8>K6S?Xc!z&X#/4M5+^%v$je:?oqmT&@sLvmF#2a*vpXBzY8GU0oxnQs]$9W8sFYaR9A%m$42bCV!?Q)OD>v!F$r*!y*>[#+h[eD8tce0#(Pu/033#W^lsUjb9gi0EZVNKb*6MUEvl{Ox2a(q6*][tF6nG68!(Gx5ielwt{g9yc033njmQ}Wlh*/Q95L7FuEul2^oTj9eyOv=e79C!slc0C-qcrevu7Ftc4<dkP-Vs+iXp6?hz5zJ5n){^YLMM3@]$@{]dSv%oR:[9zJBrJ8z-w5L2YLLYzz2c(AQGwsjr9ZPWmF!U6KZ}[3Ob]Tdg=+jzFiRrD!1!mZjB!!SPmV#GhH{UQl*=?1fT/mwfoM*^lcreEz)]g>4lO7e!3r=*hhoiqK=gE#^hDkf.XwhYPS0+2:j[YcLKJDgfc2bM.e@5/{cvSzITkuQHy(M4[Uar$&(m{$jICW*x3OzARGx=!Cl46jJ0[8BQo>]>i^5?SJYF/Ea!Fdx(/NEGPG&lNJ=M+j}euKBJTEr.?70jIEJylnS:x^H1A:NK}LyA2m.Hr351%obLd4q3eXqAO5WQQO%>.:L%ik{:i$B?SK6(/2L*}UggZ)e!l:A}%x!E1pJ3>ndjSNj%uaYB2U?lX>bC}>{so&Rg<2?gO2gIsFu%fyI^pb%pwt3}&LO%*T+eHvpf</f{w/=E@0b4y[$g)*LzvoGLlybf46IkIoCp1}oMDH2]5VcW/QZI+LXT%095Mt.(pjcDCp=q)?CKv<[=24^(XR.+E&6?@?6zu1WLX=.bKgI)Gman*YENGq&9E[WB9smFWQ3OJx$f=T6i5{^=I/o5?FRx5@#n]JehC^]*&uV@>{lOXz0)x-.1pm.5vQldWl2gfKt=k+i8haX^!#)kF{W*P<3Ed]nXIis:ESrVnzH/UV9g1%v{o4nGXqAc]t7saWiUD7[nE*V#lJ7>lN$w7RXduQ[O[bQ[tt2AXx4V4BQyj@)gKi6{=7O}zuqf462*&J<1bP%h]jJEfW0pP4*M/m9P4ST#(>yRC$DfDF9NiXyHTmn4---}9]zRMD>l5ynFdP1+1!*}{*N5wO*5LO$#!Esr18OJ+W<&Qm:cKJ-4!/kC2k9(rUb%WD.qGSe-WTztM8b>YtzH}dREl.VT41@fQ9B*+*8[P[zQU^CJd)OuZ52@=6qKg=caj[0FKtb(2b#]-8HkTYe*aqJVptCkrC.h%}(aI(6bu4rg:u/9G4$4>tS%{K13CXUcl9I&se41bxSEx5SVzj&Z/9UmGSx+]Le+uk}^7d3IZr:/^@8xB)?kYIG.DHDJ]y$bK8ZhoX6K2*dAI<7FA%QOjRq%q7t@Tai@nk>Pqr3S$!1wJ%KuX$-O>2JLUp5c(cbZC8)XibzSkVY1JTA5iZ%phZKHW5w*3B-S>iAiGg8UuKff0XndL&aED7X}j4i&.rj0sQV5a%=}vjP<lZ#-HvO(dl#LQ.]pxWvW@Wn8}u9^{E<O:FO6{XW0^wCWO:q#z+TmWj{@p^/7mt{$CBq03EJ@tawP/xtZ7y{L@wRl+V$(p<t!]&JF(n71sD&767T<b5{aROVSz6LnMjA@rRcnz%1.XCUaO!%=>(Eoh^Zru#fJ{Q2ZFyMUjcV8Rl.zL]@AuEQ#8kDZW^6T$JuplX)YNtZHR03&9J08FN4f+uOQf!f!Rkj^Hq69HzXC/prM-AuK0*[jzKcy^SlNW7G*tOdbgm2)CcCr/FruxU[#n}AJF0St$=nC$2U2#YuGO[X]g2-?!Ik]lz:#<Er1Mn/Q--y/%$v-FYq<99a76{HSO#2-?%sFo8II(@N-&sV$Rk3?4sC3.EoAVa1l(vNphl/91Mz]W6}[mrpZsoVLpmd8v#j:pl[q[Bm[DWY13ESxeJvzGRZAQj0E}xtlTQnM<Ws6j<n<)B#q$?gaqi-On@HwERO*6!D{fm*Iz{!mc*3?-&j!3h!6GX^{PeD4>:5J</]9FH:<ayd#2xNKo>g^))1I#-Mkd}Cq*I6CixA/pyKe}hWKmV>#N{2&d.xYLp{Ml76i+Wm]k}g75U/P1$hueD+=>szDCvgUO%lZglQCEA[Ooaw{wrZ6t.ibth:g!2OG2Dp/{qK1wS%w!D58(j5088C[MT{2da*<6CI0!1%lPx]VdD*X(%JoJ&&9*^oP?WTpUt7eY<<AuPeI)kX}69Ow@:^TpmwVh=vuT}t{b^[nHnjqq!:}Y)F[*e#o}kPDC&f)F5/=2Csls*%IrcM<43apB3^U!{<NhU<CJ/7yeT.l4)hleMpdHd/NxJ{buztHI1!%uO3K+VltXiLpTMW0{vYyvGe8=e).>Rh<n.9Lnh/BoGK9=7QkY)^(gR}NP{lNQKXo#aJ1T>CgI8(D{=pnHl2s*M9bYnB8x-./9KZ}l/CY{&qJRKJ8OK.etZ?puuJ%{QgC2*qvdLO))?fU#)s$4A32e%g.c@A(Bm8f=N%RWncpCjvV7a#oxjbNB[e-?OsE=W0UXmS]LIBmdS1JBgeX&FY)3QBFDjk6uqx3^7QnT/F46l=OFz7-A-b?RpA1CStFU8Dyw8sB%M7+1W0J@1ku<tyBz*CbpY#oGk0+^?W+jIe}:RTVWZKf^$CnE6sJi7:Zvt(W2B(s#{Ugb/bheFPbz47I-<HyT+z3Mmmzp-MgW$uw1wstP%=%A2Z-xi/dB4{SA?}z(BI$Xg/q9.x9:8KT{1>xHIFfgcXsC!-vg#g.MUwS%Iu}8Nglz2*]z9@#Di#ygJeeb.9{%&oTgbk>oSmg%tJ>%J.XAnW6k0R$f9QB!gMDS*I[mL[dT}*+pEn?}(^&/FWMO}Y(WX>@4r3qltZsU9PCmXg[Y=7R)ook4&l=Qopg&ZQuzvv-ZSxg6g<PJ4qbGK%%I*AVVO9[=hVPaHg(2L?c1!DHuV2M-$nJ[+2).9)jpu+<15!s^]M>NIXXXE7466-:y[TT<N<NMfZu56X]#O@N4*RQ/AfWe!51J*J$m4[>=qN^z-]P4=Fc2FL(B+]fUD$Ez^o-d86&.#%VPHu#mThqrt+%}g!XcBoDHr0*x8#A3Cp[H+Y!^?$vc+z*u^bxt({kE9S74VkU^.SpAflchG{gIirK$vO=cGJh9H#8ntS^N):i2=+vb:J9H=q/(lH%Z$=9OOAk(Q}kfHX3Tkh43+>KXCiz.%<Kt/YGKCo+UWBPlm}gB<-h)iAXrdQg%g7gf=2OTe<iuyTQB8cuRvU<e{3aO%ZTtv9tmLVST9.02zexhQe{Sog$3q[BCUpyKN=&zJ6a#2Lv]4eIonD5?Bl%]^27W<Vj!G>cfdDDsK)8tmihEas]2Eyl8qM{S>F.8logl5o=#g[d^ji$2.<2/<>wrR8dPs{Du/qFp-fkENtxRE]xSzMv)tR]rupvs{aeA&XoEfy!O2e)fy:NOe[]A$a++2cAE[@&As1Y}I[pbe^l=]m:^qtivy6Iv^t)dWXJ1j!SE+4:Y59y3a9u2}7Be3DMpMz!X1mw<R?**lbeX3VB:hj4&(}wj9P>M}Au]nXkncOaa}0HhUshqXFu+TWpX!jfd<@Smcgc0&224.eTWSn$!qB+??cwM7BSmM2a%$F!@faHddK{B$U#a<3ADT@OsZE^qT$j^*Z4Bps1X!k7f[=AoE5%A[C*Oh[4[gOOx1a9H#9^{IhQ6(<3}q>0SUXeH]Bn9t<iLgwg9eEtU:y:PCyfR2z2l&?AY$iWSh1s?YKVK}EAJ:AD{<wQ<jeO@bA{JLNX&S6!@Ha%{ntf?-$yz4fm2RSz-jwj^a([j(B27C^Ga/b:zKUMpbD9Q?AB@?K$u}ISrQ46$P$jHKz<^M$d#eAV2xW-h-/hRHhN>In>^pxIVT90K8+f<Ad}vSmt/zjxR-mmA>H21PQ$]3JH@d(dgS4F^hcsH.^oRONgi)qe]=!nio)abUB:Pf^}cHEpt1L<*BJyQe!B:R5C{%#Ms=r<iXTtBwJe2{92MUZADbr]-1/58@iVD$D<<szKdRQ2I/tJg9Eo{eV&Zi7Nx&!r@2L1IM#?FoKs+%OT[GNB#Ie%c5{#IbOt(iZ{2N>vP}&-1m2ojlh936$la}Va@VM#IiO$Dm4k-TbOroo.uDP0]lDQAs#z%%!1@!:/@0lMUR]3YZiN18PI=cgYr^?=<IvfX8SaBtWWtPNhuFfu(+=(l0VYdM}czy*nQ2BLhW:n6Y@etJ4I^lUqBLv.AXG4.jnKXD0THq4$dNVnNub4^eQb*-U#Rk$<&j{]g4(EmNhof:vw@D^uqXF>Ps513XvsdU+M1N(Ue4iUiRU)oTl!?9^ZqX(iFpTg7bGfjxF3w<e8q=&aznU-1py}fJB&{RB7v15pgWr99wr1]TUry#K7n(rjk?hh3bPcD33R/84NLcX}48Pe40lUwe*75)c2M*9Ek.U%!ivfuewdS<4.P)AaSY%yBHx9!ft+4cgE7Ab8xhq7)sn4rtYB7DsGrejcF$mmKWs*%I?=H6x0Na8H7un-bzt9MHY6jvAl(6n0H^G$RGeKh!@DsF3z>jUoB1z}(&YK6M!Bkw{QTsC}AAj(tQev=]^W{)KwgIO0v!Qe?w[gM^?}HGp3w@mgDh%i-eGU72&u7kdRWnDh3/A744uy<T.gTzMJEq0F^:*Xx[V4@3VdwPku9sk^xz0u1]00T4NhCh42-c%}G#UnuzG22Q408btnCa-M&biFoMcZ2C0nq$BlG^1c:5zL]O.>H*FIY>zLqW}H}9zTJXRKvagH1I2r9(O#l:+6Gtv]cN9nots[yyV+4.bd2tHqDG[7rXO#2<(^{dR}A.Oe+Z$EW36)xvOO<pYf9}%M]Uj)5n3Z]&uLxmOxB*2eGbm{VVO&q2&Ft7h/aKGl%ix/KC7YoB]k+7!/zdY:96rAd:]FP{]t6}}9!$aok+U}1:#-9Q6WGOpe4m?O-uO39mVwY-s+}0Ytq*xbWd.l%#8gK{=5#xtbV&rxs:6gU&5mxMWH<YP5bm*9<v[k8rVd-q}(Bg5}>8@0GsIp12s7Vwn^*N5?503RFv2y>$bhH?Mw}!eqv}yALrRK}20Eh0ne#9Md9VmYri%d6Jmk>?R$xpmK*T$f%1(?3Y.>HGF^bPyZO[NZiZOjA<fzSRh4ksJ3:?Fz^ub<)X4)ks5ilFui3EmazC.nr:t<!/wU[?6FvAOj?qcV(*WBjKyR}>2lF^&*<tvE:Oc{>ovSMn3Yxiye({j4*WX{ocpR@VADKJi(GG!My?NtBeuL{SMAaUX9SdXiRo]uuLYQTSG>*m0jtWUsevvA^nrcFZ%X6m#O[Lh-pU*$TyDWLxO7N&Cx%$]Qu4SqFKP]$qVi9uiH32w.6hu{fXLB:Y6ulJOu[Ka5tfqe#AF(1){LuR3#q!8J5-<H0vpSOo@U0!J6^ZM$OkY3N&/K9&P:/Ga}otXEba4-MIt))Gt6SgDu+9Th#&Jg{x[#@NzkBERMI!(1KDuFvUKMQNMLWSspOaF-kvr-Bc3?aMAh<!UEQLShxU}-cZ:oWvV/:k&8A8-o$uDvY}&TWjl0uGLGwF+vx{-DM#ah+(<<*4nvB3)AoC6=lazaHU/Cwr)sJ@D3wIkIk^:qW^Cm$>U%?d<OBt3jr&b=.[Ex0Do@$jIwLCg!V+1i)Tj+iJ9HBk-DzHKuX>Ha<@n4}a5K7T9l!N+ctU]:>SR3aZS[bLrtxQJ:.=8/%ECiRj?QQjr565U7?.?&&2y(Pn9jbntI-NMIp/M7?J02+a2L5$*re[WAAtGyB^iprFUlY-izF:WdcCsH5P=Lp6m[M+<fvq{t?B<g0fEgs:G)CraEN3cma}{yA&9U:$8Lx@:W6Kk$q$KG^CnU1a[{.Fb7in6n=/W$QLP#eTn]y-J:0+l[0TpFgb-?t)Z5(U7ni6/H&rnrq#Y#tVo&p@dg{NZW2+PC:eAODx^*X><fZc#?P%V/ZfL6:ga9n+l?SbJbRLogK<Wa9h&MsQDx!)(V$jSa:XBk)IMT9xREb6D8&Mw9S0*CYA&9c=YSfBLeo?7}Gl{d(h2zb>l#&V%->Jf}]6bj+FkW+q9sM@+C2L]^:BS@oB:YYw%pe/jrL}%O8M+&T%$8613AL1x(+Z3q6%s/Bs0@MK+JMrt4#>7lc/7@^hfT2yE{P)r6/foMv5voekXx(F@G/x2wP(CxP}i:1>8D+wYY#JF}@hTDW&NW.L2RKN=inr?W>0ht*^4w{]^5.5&E3zGp0t&a:0naHzt18}a00sf68yEzW*J8%deUX>$uAg9Z)6-$.wK[Oa$9S.q{b2rd@^}6^Q@6t)LB[k^T#rPM<?1!.jD+cHIFgScYG5fg+8rPKkjoSGSc34#@])Lj$BTas43r*C}*HLuX7?s^KD0WAVpl&AF!1o&}KDslqV4zqdJS!8Pbe(i)KKi5x5)2X&QebuA%7DNY=l8(1YB{k}TR9R0OzEHt3?BwpfD+ToiwNMb}.5EARhRRHxlV+)km#BpOiXfft*J@^*:z])^]of/0KGCylYK5l>:KW8%buY6M+B*T@v5ia1#dvt8{)<4]dfSFqK9m^EM5*WK1)X7apRvQ:H8-C)+X-1j^$Ht9?@K^22QC^>.e3p.6W=}&}lfp2iG{8O>iJ]j/AG3u6aa+1AME!AN)>4ZF+UxGQFlZ-t4nlqxlsEd:1PJHa?T75EnL33kVlLN.<AKRiAq&zI+Cn*X)PMJhoGKX^G[aF#]BK5fPG5Xu-#T}N4IF{aiwyN?9LMve!eka@q><LVaqeR^LiM[!D%R.Kb@YQJ22Ux3s.f.FMqjQw2TlNy!0zCylJ[ip02=94K(C#Gb!i!e?n:BIV++:KB>.&=SKOEW]0@I&6@b#$D[%qB#c40yzB%(kbxjG*rSd:GkGp5r?Sf-mer:NKV$y)?Y!1ud?^Teftj+OCwPeE!9dED5U6]KK}J*xvu>*$>dK$P(L7zGnctqic=]!HjIz%S001F2GAjC28Yp#EbYA/V2%=*TOpGa4nb+22f2BdS}=TiKH{P]^i}8rXl9)z?wDEi5U!qZ)!2:{zBC=e7G^F:ibC6-wDEcEb!hW-]Ebtzi3%p6f^J2&Q(h6#@gI8}5Q>4t0mNf^r.kdcDK2P-C7)HP[fzzue8Ibw60}5PYmMgGKLuVzcw33^b{^Z?pv)1}:5.RbMT@.9Wft-{:JpnMZ}nmBou*>Uw{6Gh8beT&%ow%MM}@mPwo=IQ:>/:ENbTZY.@ySCl(i5f5s+}^*xF$.:31wY)Ogh[oOzrKP/XJ-y()Zbm=9CF:*GwB}iB#qhh5-h*96#?+N%#.GlX-2feDH4fj.=g<j.ZHbfN37RJGGj3<OQQJ)nffhMBDMGj*.GxZ55chs9O+7X+ncO:-8IKrALA3$a!wC^$j}+==u2%XWHd2{Jz?PcR4/Tuui+D*(0si)lACEVTB-5]Q7WaS*5x-F&8}.]#3%Nu[u&9HsZr<IVjYQI^)SG{[9r$Ih47Oz@%*S@(j*ZHIUJ3?SJ2lZHH15zm4sP.E8#lW1<.panIyYqN=PnGGq:=Pf@)xV0=GRHLQ<s#dLRA%zPK)&JNc}i5CzsyP8I>VPA0z1hsQq6[7y:P}T3hY^m8sfxJ/IlrpO}(uTYQ5!icIhiVWFQmSh=N0gF!Im:utup93vgP}b{Zpjxjy^x@dncG{%++n*0-HB8Vr<NR2h!M[xli&(tEb$zEI]Cuag*DY[RouKoYG9A#qX)x1q}.^-4RC9ug@xGigs*n!Wi%z%XjVX+UO:]RBH.YeL&G/-W=ODO93PUfwC$j+1W@E52?2ABNI.pv=w@V625#2<LVWV@+32Qrh3!C!KvIv!^091i<r^]u!-8Iq9D&rO<L)iUAU<f1i!+Gsol9Q=^#-F}90z=x#H9]9Ox42Gue5?.AKQDAH%=kB8P76H^B#!FKSgl00dmHW$!F+/GwwI3XNCydpu.d2aDau.&QRYpf0?HIv&f*8nrF2tjp%jSjN)z=>1(3!-7erou:kw.eAG[4yejgd[]D+AhGMO}fo}unV>zX.qm^#N{93^!Sr.r>}wJY-vif$J)^8z40Jqj8]c!aq5T!2X$9>GA<3qEi8ke^M7U(2*C})9YgI8nP/@#3RmxL51FnuD{v-scqjn01Gj3Nz:&sS.w:nQW0<n]kH{pKT/<p@G^oDEE{{NeL/+O<f%q?$sdD(.%E@:D$<U3ui]sd]-o!&#xX!fWuAL<<2d7C=*uCiaBY&*FN9B#d@x^Mk%n:m=/qBxM:JRPPfGVhY$xTN)ZdUKxL<BMb}sVZL?62<W(8wE5Wsd)CK0s-xr1:1l/7EcOKu)Ha[oUP:0$3h1>cgEjN>CF!n^@Z04pP5+@dMr6YaIsVQdfp9XQhNcLi]rJO:)rM+xsP:&NI1WjXEd}&nfVMjs#}fBr!@]y&2Su?PuswRn.q4:&iWfanU}Tq!qUtsvJWRqj$ZtLDq+:C:mvJhU6b^hSQBe-Q+78oFyRkYLdeY#i?gRU:AB0h9*pQ&kt@Kd*6#B5e0@AA(S6QrX?F0mVMx<k1^K7c=R-C$TRvGURcoR<^kcxR31fJauwA[-xTaUvQ5pejg*r]e9#Cm^zN$D=]9zv/UHV}F-v{5=FxnE+%4D*%-?2NG3lz35)8@%By{4+/=Neq2ytDi<!4z1Gqmc6PpI9NR/q>{w&2zB%GGb=SXy6RF@t*0:lU![cTsRVGa1k90X$mf<=^n#e(/fk0NFcY{HgB]s<.1PgbNPS<Z)Jt8>c+TDxyV6G.7&+Jy>x-tk.!Dg)CsA9S)3s/90ji0Dt*YZ}!$nchXdBPva3m>%7AYV1Bp4!y75Zr{%ACD-YI84!u3NoAO5rxLjt4Ptt45gHh}JEBg]@YW8P.e:ahm>o-COYcPA&.*Xif%[/z%Lq<.23joI1JbwQ])mDjK2&!]?gk!8M>xmtS/K)xs}9K$X#}-N>)EH[r#bh8>G6v9}<h9!$1C))qF=!*8n8&#ii^.hC>2my!]@Gd#TK(n#1IU-}<xBx=Z6Q+wPvE.zHNU8>g4j*iJ[*8kY9R/h->#=$<0kKvWPe&h3<WpYecEGs+}u{>updGLZH51fZ0MeiqIa-0xLY5BaA?isS94e))[@4p0Zm=3l2$t2^t[Q}h-/qosK^<DlJ9eMdo7WdOqB.uT96^NI5Id-130OYmZMr[XhQY*c5$:jLCIT0e.*UP>7M<OJ^dP}3<8tCfcb*BN9c8u1oC8H$[%])P$!5Vn<$07rZH##XMoaSkZDcC0va70bq0AVydv2[?N5$]*Vk+c34N^e-%lQ!/Ww$hu)}ze)1o8LzS%)BcU#%cvEe(LyVdI+s@jo9r-$)[BW*k^]J-70Z6zTc2n-(-*qU0xhe*5SHjP<[.@hqs95whWsPYAeeNLMjD{:(7[o}TTV&CDwO!IRm&Ki*t.X[q[/}83EbQ(!(:]{/d:.]/]a]pXK8DhQvea[?Jf^^wi<ILA95DtJIFK80G-}K$r$BFEqo}9V{#Sn^]3lXTs%8b.x%+}#YCJHnUD?-zk7vjl<clB)h20Jle}G/JFHA.Eg@!n/htVACiQf/BumP38b<1{8MEqi{s<u>feI}B?Tw.N-EV=O+}u]A<LBEh9s5J2[0XsFI0qley(R(OU}h*wzGA8n*fqp4#:v<!:}:SP?H@Kbnt7wN1xx14UrWI.iO!T5=J[V3W4TsTeBkma-lQiSC>Vps&f>#asNkx/-cA.9KL3+tOrhF#+a[Zt7m8XFG2hA[PTcXUUv6B-/HxS1uC*T-v5kz*A=90x<S2cZSJIc@jvE7(uU^W^g*Na!L0tQcWXYk=iDjNg^eGrwUmxJ0>Hz&FKDUWw#hqEP*$#I#KJ!@B9W=]JbW/e2S{F@Gc3m<xj8EWL5x%?xFNby8N@bjAoah-cGjj$JF}m$N-$+&f]luzx3aWlFiY:TEYLnF9#<8dV{R#S.<4*UJ<dFC7quJs{WJNZbf+=Vvzq).mZr<tYa!0n!v%hF+R9F@mg25:9^^9/SSTwpSw?w*:3i<4g/LxpmRe{(giOS@/b*NUKs:Q<d0Mvkx[Vta%8l4x9CawWpxEbgV8Ihr1*M@uGbj/6[JS6c$sYRujA5w(<e1+si!R*5^@08QjH.Osz$GMy.PJJGwc=q}?EbETt&XMI4}1D&L&28K<uGa*tL6lBPlT(ygMVM2r*SFde}[imcYj$^TFgaPsrJq-auF.o!}=C&)GxXg(45:4j0kb}PAnQ^Bpl27Z=RqCFP2K=}*9&NlZgwFaY#!>PY?iz9kILwNc.C(dvT1<0]iccd+d/[pvDf{[y]m93N}C=U>akFm5R<e7NF#/mA0rv:EPY:E1Mr9.W.[QzEP9im1WqPn%(izovfT9MQV?zR?$fwx5I0b$0E7jPH4e2<$ZRff6ulE-^Q>AsQLIR[v8=V@6Le[:27oiaP(wAahO)M<tR)p&FcBo7d1iq&W13]dyFe7YvbY<QzJZ<bHat[WILm87qU[bJ]K-H$e@7UY0=$OV{@OTD%4X@mqY)]}.Cj27C3!*+e{n*x>d337%j(yW^Wf:Am.5(od.=$ZvT!#Cmn%AAO(<)mI1sWOrm)J!P5najICBgPb<0Ydnj}wk1%K]<252EE:(22/5RRGJqWqhY{suAtS]}?W1FtkV}djrx^xg{$niTgyT03AKLl+}dRxzGhrOLB@(g1r{j8jQyk%Ub*/.R0u^xsc<tJk4<^pi8:V98n55)39??-.sHDb+OhtO^=wciLjB4^5aJ%7<4-^D@a^NCMiYU5<rBqg^JV@#czU8xKoJ^d9o]L1!n9Y}4*[$5MB?MxkFU!apgOn3S<2#qwN2iDbiaj}phVjcG$.s{{4J*L^)bS.Eo&fXseZ&}jSx=m!5/ChfT4X}qkI3T]eWRh%PqOc>T[RA-HrgpwsWSOsiGIMe+pB8#gRl)jbdpkRSm%SbDvYDMls+?GhR2!^1GQ4CS*mTD]lL&zfqfMhNBbGx1gMwR!#1+BH#c7r7j%9@<:o^/XrgSdxt<6FJ$C&f]?fKqOf$ICA45}bvOt:QRWJ*TYrvS5$Qlq$oMyT.I!)k6q6%JN0W@kVgmOkfx}BfHn-=Ba(jR*kX?&-#)05*#!CbE4zEF-yLaeXkg7!>8:Hm}?o*puDivg)kT0@R(^%#0a?c<}9OEbj4mXD9Aqt8x%x<x+-Pbe52t=+Rdnc)ZvLrJd3{(}X=o1o9O&KpLRB>LBl@fH($p]qsg)q!oR(]0O22H4u9?L58mBdZfq:pmbifi9]I.XgMRUV6W+<)pisr.eE)04JCcOD/=rk+FMra]uP=A[8i$n**tMibwXHMgAD2cNFk$nQ1%N^.ZP75u>x1N:=W<I1fsZ-&z@TI&sU[6ZF]p+QZu5L4.&lO)kHE]<gAcN/U[R]qo2ZU2P7QHQznjj27$l]IW*}Of7iM8O8NVt^=:%9qgwgVFt4GPDj9iWI:4yP/.h)&iJqrptjBjzf%38Le.Ig1<R7b(:]21h16w>GeZ@15Eqv(D#wu.<3HvYPM@PDC!6iowYL^([q@[4g?[CQ.$mHNyWVK[2x:SS+3R+ibO7M-U7T.c(@niOxQw7i/KdT!/vn%x^$^3rlX]x-OelDdWR+wSx82cr-R{E2@T{Q^$4pg[):M}W*}LFVei[WU^kxp05u(Qj.R[Yat.o5g1X9-4KR63QoCwxmrtNW#oml15x9MfCQ2EllilGC#]-gldL<F9n[ju)KOKZ=5HAu44Oc&H?ljTbceOvE*HzqrSKi-*=e2i8K>ijKd[YA[+hYF8A4OO*S.&Co(9XV%br9?R[fPU($mU!JiJ:a8XSZlkx<(1^cE%4SJ:x93zJE%3/aqG{@(<<l[tM.HNJ<%N[gktEJoJawTG^N8BiLUGaEFqwF0t$S)+f?t5]X/fzQM9HuAYU3MX4A:S8}!1#FT8s}XE:VPC>^F+KJ<41Arn:u0znIUJ^O4<Ejpgfeg^AEf9R9YV!jHMUiLx+m2^B1UrC-0fW]9c4qZWj8%{DVQS]qmKFqK3E)FOYc9]!TUD]$HJ:(t4MRhiC1b#.2!KpI#]9I!6eBhr)p)@!X!wLXnO<($f7ESb(*jCT<cs<:k)kbdB>]e68T!qJ+W5z[^e/tHnVxr:OH]{:adhK=16I{>f#m2jw.c9[E02UgJh?Fnwk?yd+.OTaaB)1XxTIA1^b{?.rqZ95V:l9^zKQ[n!i!uD=j^hqR<iQWQW80xd20ZGXm6Rb36e.+Q&vIrna.s[Nru#*[{vkxD/m!h{:{A5W+XN&!S[iAXjEzifzqjedhvW}@VlwT6kKWcZGstL[F7B>>J/T:BNeszG]z[HRvSOxcv.mEgc7O6p:0X)(bfykUwXrt4Y.(H#]r.qb6AC[{%K@WwP?v^F[o0.[Ouz{qgb?ppRdR$tf1%xq5h8vFpEQ:axN[q).y$FSOV=CWa)Bi/m/0(rW=)56(k*cD5wq%Q03$7*UzKVN]Gms2HfK%-+GhU2f[$$w(ho=WU(vDg[^TS<35fNp8x726?3UXOO>AvXkh&L+<kEvE70N&z2f7wR>QXmjbAb{))BJn7<Ft9Z4(XaOXs+QWkx$dB{9WS>-0aY&pYhNmPawjFs?$bnwr1b96F>%qaxMXk=J$p:gL<gPUCyqI17VX:!eq$ImCD5/(eQU/Y(/T1):vv7JV(qm(qiV{guDSQQ:S}.+sSkszB1)4S6)lq.lEV:QuHS:&PU8V#Q39C7][wGfJh$Iq$QSI13{V%4-yGn(nilZW2R.-)wixepGHvEVezU^a68j3u67jni6KacV%tKN%PatZ4@&th#f+C&UCVpIn$82?H6t*Z#S5YBGA-9eytQ!.GNHjtT*1rd6$n<dhK<I&?*q-]N-!IC<A%sVR(^P6U>yi7Dj%Q6Q1mnEoh6#tA3-q{Ga.a*{g8]ZzRbVE}W#kbX{FPW9Me?sh$+1GSn<[Z7C[BJza.wE<fzh-+^93hxR)UN:exux(AUIYki3Wi$L?n$Q9a-%4wyUwOVP[Y>XW4uSKn!JfQLhnSIV.dUBh@m:9Dc!:#()o70o?wSG<V6B[L.HfQz2yM0ns(Rqn^nQzufWoV*cme38gM(V#I[gKMi=HCA0cetdmKjgM6vH/+3CyWG9+s:395aj+#GgU+dt?y/+M5bQA^0KqA[osG*{.ActqvvQ1GYYIz9.}nBNYBPjEI9@e3q]mKb8?<$41+d&Z?ltWtA&Z(EZ(MHFtb:H4iDT01FPqF5$goK7NpV]t?Qo%=pmCx-6?74(hMyXS53-AL1:f!26]KY+6!x3c}EA$KAuOvu[(7ni#d0iF*jBjth-t})ki[XpCwMd}:*pKWkAoi>UkS?i%JT}hi}q0GPp22BestJ1*1r26Qu?MW3q7v^>3{Gr?m#3=[b(JR<%NT}QslPShzjmC9zb?t?EO!Tzz=9I{81Q%#@D$hBP}6=Qcd8cN{?.P9p@Yai(l?v6[3uOo?GFBH8k-EZIsbYX.HMHQ=$UZFdxhUBi}*}Cc0sB2j&O$=rWl#llrS(U^<^TPgY%#A3OsPTNt(Js3}t:3L-hjlbu$9PVKACt+/hi(SFUo?(Z&rod@ia](A32LTm72LkV.xBxTPURecaDfl&&tu[DS?FyP#BDXr@&3HPf8ktF@?Q-qdN{=w%@Q$aF28*W)qb%x?=n]tafJ%}Q0X@en07DbVkY6mzotZJR4+4}a{ZAu{e[ZZJx69yG5-njN.#s<lkC:VIk*$.tf}1x)zB^Dn89456P=.<UprclQ]@LWUs7#.GSn[?EJjSVZ<<}(zz+[k*W5:P8S)r+gDb-G8ilqvYrsTJewFFsfPcHH%+SaorE8x8:+d!c4WsP<upcpPS2^GLd(^{:uT.ypxQ?G>e!ophZ&.T}bbLtJzn[SfYL)@r]I?!%ik7Q0+PWbgly[ZJu>ufAQ5RYnu[U?+P<*DaIB^sco)8SzD:.lzh>2Q.rbhe8$MX0%mNA+<GIOy(l2Wh<H=?*CRi^9({O<v5]55uWck/GT7K+@jBeA02ty%GUpsrQql^cEV[?ivXb(bvfMq!TOsf9GtKSa%71qm&:0/:m4#.&/eUO0t&pi?IyD&1G/:Gd.RNPm/G+^Qr&hU2LE%2qWNr$8yKTaI!G=P8M&0Vme-^%Pl(zZHS$]QZm5w5Im+32#OQp$>((XgaCZLpl)mS6Pg.tR4Nze[OFYh{[7geRHPv2QKmUlzGvQ(I[D4U[4ONN^BHqM?]H)*1+<$NajlFidN+<@7St^c-JFoMz@4u2/A-YQIM+Qa^{GH!zea-(oGqO(C0-S3:ozTZ#jYMnJAKG%Nb8)&CBrSE&Y*TTQha)#$f:Mm&IDyIwN/X$s5>!ikLVF*UH+Q=@iYsHYv/vN<5s0uNAn3x6bjroFunmt>cVapQF/##%A9YX}:4ratW@OCU3^DW@@nQ7mbAKe[!D0W#9w>439dX}6s]?VN0ELUQc!JxLr+V=G-!@2@GsDVz)apKJ)QYt#Aq?Pw/R7mGGPuO?/3J*E6En5NJD#IdS+=UKU#XY2+/#TDpNaWoF}e:vvZ%^Ih0tp/qfZ#6+9Q(WAkCRg^B[Ezi92V>Dr@4Ywbs-FRD(FCeqD6g.wPEK?41.fL*zP7Y=WreG-H4(s&TM[2weUz0^TjA}@MLkyEKU8kh#8N4M6K&qk+U2VGaT!Q{UHx#xG0cXtNdUulgmAL<q<ymL(v4q8mbEs?YLHl{t#di<p:m$jB.18X.V!/k1ItGU$+]y+0lsshX>@m6=TK-JS-F8>)SB-g]IdMc$[VJr:+?2JY}ZG>u:jWWFib/>nzQFp+&KG)(mE-(os^TMf{*r)8mo-K7wowf(Uad@:LVqv-MiJ$SGEv{7x>]XxqJ[.u>Bxbi0#TZ*CDfusvDNStWa?mfXz{+3(e#GKmqj4>taUs<4zLo9m40)rjhzFZc!CQr$eG)wj>c1VzY=OlEdbLiGTkp+2?1tT}A<u]QFpP8:ZvDNg?PZ^J#AEXD8u0W#B-r=>FUmVlO2Uj7@).Cz4SlBlX-z1hxDmk]VgZYN/u@bLKn3t1#n!kca@HK-4=hVB.j[#BaubR.8Y)^2?pKE{grs(KBE5RUC}8lY[SH{8Cf=40ul2rQ@[(^{=8&fL%eO92uHAA0Hic+.fhKFn?iYDUh13b1XLJ0h@<pN!<T>yZm7.5AephQv<0Lp=xC7dVMJegKF9Y%9qTcFtb=(16rVfS.iat(-tq$Vsj0LIN*?%Bg<zHPWze0?hl?)22n$IURgF.*Hl4<JZng6Lfv?AI*FL&yug)nHMNQ9v0Zx.j@}%qQAbqlnh>?6<BFs?bw-c8<5/M2s[cjTqNFZ1j5{..z]boroU<JjK9]<$9gUK8ppxYvOcBxB(?n9o]I/zAi^LzwE6T89K7Too>3H71>{9]=Hs#td]&JbC@vyKP3ThSC#W?Qnua!jxM4^^ovXO/G>7:MmB1p!xXgGWm.jT4#x7s]0lFYSNtjj^wNtZh^:b)AZRTm.<%GAu51R4srzOU*2l+^SlqFHBJ*309szkt]*&mDtYe1[:qi(ZhH(v>S)2(2Z$Fr5Yhd2E*jvd0mew-N)1L!6B1c*bb.2E(Ik1Xon>M57MB]T}!pse7RS#t8hYqE8}xVt1Ca1L+JkQ]yNd3]G6/+Gv{nEHfe!LKAgu#pd.<BG0QIx)p1c=[*{ZVUQ5OcX(J}8DwE9Cq4{VFcZObG^C@o[msXMFI82CrP4EZg16$tR@BAA<@lSn2h>G-Ii<(Is#)=ps>xF#}Ru}VTn$}U#&vEW*9<^CmaCC#^kpeCXULs(6ZE2AD=D4&PM0IzesgiBv@>ZHU!t(.SIdUIQf(Ji%+A1!ch+^St<N=u*gyB6>69{z>oIC#zeCeI2I7#!#@4I{zwVV*m@{GJdR&iq&pqv11-slx}[5l*[p[e/jg!*R.:wi(KnK(9JtXrO5@^P-4wOiid1aAn/87W]>9?Q0>Dl{Ot.kR5o<TZPtBNLNV7f:Hb%%/i?zYtu8:Oo)a}}>Kub=1<#gl=MtNS8@+oIb+Bh-0:WIxGK7g>.?vm{eC0+&wG0%Gt&Fk<^@081WwP^hHJ#7XUuaSw}<uZNQdfKHcCT${LN-@uSbLQV6{TGJL-Xp$t{G{qvfZZibEng./c<-jm?R7*DsI=^W+{8Yty(#D$=h.(0BX*G9k<f##A.=SCnSuob==U^Ch]e2F9AYCkqufqdp!e$/]kq1KyCWSNtRsoMq(DoG7Bsy)oeNgKB36MK)YtMBKLIm].K$f6E]EoJX)lrnP>OOy7y9O=nHcebH?j3i=.85l=NX+:I]!R}J{ax=@)HRj5sI{O<FThCvq6:2WX?DRxFmapYvvrm:%36mJ6tmnCew3[5!&vA:{WV7VZWBe0aqOOq:#t3UkHUaTVoO.3]LGq.&p5Jn4sPd^NZ/x7Z87J}r){BxDQ@^#aY1gg$v](T}z?2KGjdGcas=uIA6Gurxf@Jn4::)ujXjMDnuAG{scKO(!e]5lV:=T]bYUCmeL#UNZZs=5zIWUpb<?MQ/3ZOl]2OCQ8XH.jZe(sri+hJPg}s^rn7+[k8*VaY$)1q#szK{!1%:q@z:mrjP-m?.B98WvjecbOp$cMl-zvvF3z}4m4UhKe%<<p4.59+<$%2%.If<xgz5x^6}VAM(s@VnLxxk1zkdYBkW0d8ckLA-ZQX9)mi#x<hm[x4@z(#UL<}eJwMnU]<{2<zPW>}^[{J93ooqdta}UO}):qHl9*IeeYTtz)}9NT{5GIS>K]!}]sK?7)boTj.-C9Ql7-9AKd7]GpDgREdMU5?s7Q9arD$nhRa6qF1Q5)PQ#yXl^nUO>.i!v&%jOGmJ7O@F&#>Ce#]!+{u?(6nnX)Rz-g(taGpfb=l{@Rg=R4?Dn9L^=*ryU*$gK5sZ!0V5]JdRZ^Lj9[>XcPo?lDhhePSSOONL=COD{7qF*naf+A{HveU*?eco0brgVCmdzE@K{0s/#r-tg218KX6920V6+e)C]2{?mN[0Pc$mp-RS{H8?<S?hq2mmOtGwHc{-}ChdPPMz^4x-g{Ne!3v4Suv2wyFGnh8aT$kN:^p?/eHEfIV{<z2Kd?FH93++6*c!J+*7G{^o6XFdN4qJjT+]gVL*YHn.y!bzy&-6Hb-ELT]H]TOHl}#@&ZYDA<3u>oW73T[:er:zkQ@?)2=]^4Cc99pAM@E[E*b12U}Sn@CZ9u.0B%C{503^b7}E>T?#Hvhw-gVG2)pARL9yIwlyn8ipZz)vlb2jrZ{xpW>Dp:F+C@WGubJ4X&v&WJ=uDbt5LJnAQIW!gk1VZ@.PbB=Tz!]n!IpMSlw]6I8UNO*8qgF}q3xMXA>B2QFmaXYLUKgBS/%w4E2BK:@p/?>*2)IG/Gjj3U6Zxl/pR1znF?pX%oPI{obaw=U>a)uVY.1fQAMaD<l+)>xo^iS/IrFnH8<Oq1>:3t}fM$pZ/bSis/G9+mW!J$d-Tx8K6h<Svpz-8YsCEvVC/jZ8GmeXh^<WAni9F/:Jh&9s#c=oGG){:MGI6OFa}{uaj=MB&XuDt^XEw]k6[Xv<$NX$5w4cCZO<qd3P]X:blR%]tZBELz#H</[VD[WZSq]rc<+Z]j]R#!AaAko[d3BL3pFmmD.$I![w}[c{8Hnj]qw$5xlBUTyXj+.Av34YxnCh?jZOcAyc5SD/[j5l-1rZ1/Y)atvvi^EWA=>k(:)L)]o{.M9]^SqU+c4l*=!9tc2X?zIb&Scch>ZWXXmTpqB&-0l.77Rj[^tQq9-jaN)NhV(e?wTuSqQBA^K}}LknX%(19xl)yQRrDT^4aALj}DWc*4[<FlJhXC{>G58tGwpLbL9dE9.H3Wa&z!PcM8IFr@L9+&WH[S5^LmtS>aPTz4LI$0V9LZvcE{94PeL]]0xAaF@>?2L1@nrVrin>c@@X15gQ1?H<*%&lMlTf<q-LT:gI:<%TQ}Ol!-g7XYR&nr1Q>/RXzqj<{2Yd}POir5bC=4Q]V)rZ<6VZv$O0AR.n?KtUp#gmgzQPqh-%@)[O47HZE*[=VK[G7wzTv^fJi.d726d5>C/mKC2&h[32172Gy(Nv>RL>i>BclC#ZJ1nHi2HjE]<4zOH<=U7IYN&$wdm/rGi&NcjONv-ug6FPez(Z+NH!(nkBiAZRn$r1FFcuMg$pV1T:hx>uq3Vs(l0E4Y8X25tG)stN#e.<&.LQpU7#kq*4gnQr:n%q?o<Td09@%#b&@Q}eT>sYzm@@(SGy8bfNT[*3%+sJGU#cNcv1Gcv9Ypml%A6M&zPIdx8>Er)hrP=pQXU=w!^Az}qegsyn<#?iF6[i[{Sgf4O<7v>Nm*ij7Gh}NGFBqvB9/uaxihrE1{Z36*ovk>di%}PVO6N[UOkMA)*NtW)rZpk)9noOe1l&m-z{hIC&Fcv]@?dIH<sRo7J54u7lF7pMntZRZM6$Op?oqHoGKNUl=*-vyv)6uC)f!b!b4d3>YaWJ./?Fo0>ygAcX.{3[z}4U)cE(KeT&$fa#yiNSj36->0uTMacj#Sro[:m4XR*yUdGSe2[.xT1:bb?UH/n#<<%+1?cDR%nf7[*]n0eCcoAEFc%&r=DJM[{j9&vI5KQW^B>.{kg1wHV9]Q-)1&#RRv8hi.KTN{HXKS><F5]F12*}COkdVw[LD[27[D+A(dq).l}dYH&Dn9Q[5ZGRn-U*m5Ufhu7WmfnL&RD8kEUd1uG6QHJFJU1Hqvar#%y#9Yqb0P>!!#:HNU!cR+n0D=?y5YUq=nH)Dcz$BMQ%n+G9]J5.buE)oQj:I&qgavktkY)(-iY4]mUL}0@r?S]s<^-Lg9.>z6?DfCRcTyLSg6pDicpN?a>C-S]du%]RihW}y:)RQi1Jtz+2n8O)V=r{tAc5r8<1ovJ)VIJMKM$!lCBHiE=V0N}Yw{FbM=ueFUe(!!Y3/p3@3s.V4!0}@9gROgtk^D^!IkMeGHP#GH=S<NUZ7rq.7DHui%?u2u2fp&{CW^yy6%OK$:7usK+X/@h{<?sEwv2b$*Qlk*zvhxUGb%S6Qap$?nkVqYm)4Py%+BqLV(RcseY[?K#$X)rN9$:Fl<!d-Yb$WyKD}CUec])CLKh)>Dp3C<auN:9jK-SRID.i{<mU-jQWVt%H@Mo}:*ONY4@>qcWCu)=*mZSM{lx){gkSGsE^duBbS5&*uCe!kh.ef3qM[C4#r>tkU48[4B@GFL?JxRpcW]GZhxJagEj-3h^z68=p&F(H##rr><H#+K=95ft%aHON}K9-C.Ey4O1q{dg3yIf:&P9PV:0VK&eHzJ&PzC/XV+F{TFT*G<WLRx-ikEk!9M@f-h!7*aW6}}2X6R=22]Pa.ZZWwDLSJ.jzy%8!dLzZfaLm+CJK[N$09Crs%CcW&2s{PI(BWRlUD<1z3P6&])I6B*pxh*87T1qY&fn)+b]^*HsfTIC[<SFki]i(#:p%Zd&v$EtvP2oOFY}2Zb-hKMJJ^d>{yctZ$-1fXqCN{]966HPizN7AlS}gY^D^=6v=r$JnLe!YTO9p7ZZ)Hf$3*3fLOE5n4u!I:VBhe4ZBigLGP4X}kCk9%NqiG[c9NBqD%eC!PF2>Bj1J]z*QZjc*L+%SlXh6n]>tkeh:4$SeG-u%f-XDApa9Fax9MNW(OcAXC&5o.=*!<T(3srr1w.b5dHnWDE.<eH6$Y4Gi69RPL^i<}6yv}N2p!m}r*U$58bW2:)y)A^@=L.B]sL/g%H-Y5Zynl%mPBYVq{gmnP)WdH!Uybvh=x91[NFp<HymYm@@uextQs5E%%hYjM8+[1-nDin%-?mqvI7V:75dgCNSIdzbD25:SCdZ=$C7==>++2L{8P)vK5Uuw4GfY^JWXR2n16<9{ew}%:$?{+cI}3/EX&gt.6F!{*EpJXa)J)wQM&8QOa[Eoe<(B{QS9-cVr9:)x#7Hk>E+1y8&yp}k-p<aOwIvOc9aFw]FQVy[{eP[HWT[wkad+uQ$h#X9&/T<T<[TpF}./PFb8SS^VANjNk.)s+c9LVQY@=]9W8p{f[*sRDnbp%i@bI2^EM2xw^)/:Vm$E4{AKyz<57VEZVXCzTUPqA57NwG>[6:0a^RKq#FMI!Ilm2)5DGWp{QJZ0nv>153$Onjmizcs=wVi)3zI99p=LU*=Ye?m?LuGsg&:oXxOmIzY-4d53/fTx+?^}EMp4@W>v2M?QJOtn9yWOZ)@1ig]eZ1ltds-FoI+LLEik[$&3C8Rq}&F&I$$DEG&/Hex!)T[:NGMFu@D6k*]1i=W-dj<DX&x&$!XvyHho3W&-=312g8*IVRxf-pEBFcl117q:D:/puEC}hvm92&(2#q=qjZnz(Ly(X]S)]2rgwyX3I9^UA>GK:U)DDeMbMAWN]v40pXsYWSf)3ZRmN>&AD{i()KeiUnbkLPDCXj%AjaPNC(XxtcjTT}d5/.e5!JNA3S=xSXeqln7%t6hA/Xf@D4w.^3fY<TRswsl6MH9N-dC#ocY&OR%dESTTO%V/Zf:)&TGM.[}gMfh%[U5y8ttYdAetw@@)H>]wDP}5kUegDf2uWpktVEAaiSiPsWR1{#^O8Hm-Z$ox1%b>1fbFAEAF4u16t!ab%h}g@)K(bvhQnY(C2-^Thl:Xjrhrx!#r2=YG4A(KN5x+gnJ]SM<pP)KW{)p*W[00Jrh{{Gt}:-:2M%?CkZ&OmlUM]]52ZQ*n$sU#a-R19QWdN@&X^@5b[Jng7q+z!oixlc4e8caH(-jXj?lL!AJa7.Aj:rHtz{!!^qvm8p@<j7AQonP00cj7[L*Av#J7%&.<Kc6q?lH!/QC+5)K?[[XLK{v$iqyxQTA[WnuROj7F>0KxAX1k!4vpM+K6(.5xU[w<0/]II^m}:pKgV8mN13WhD>sYh!$EJm:{L:eOwSD^})trm@0T16dyjCsesA-cB^/.c:WhNmk1S4c9Kn:r?cd4x02Y&-mhQg0o-=YJ0uXI4An5$=gj?%<3dkY%lmIK=vGZ#{ChUZ[1[Eu^bG=8hQddBt2(kO*u^?c&/7ghet[:#@ohmka^J)1Z(}I81fhLSJ%BSWBYdGP:eNfkcmC>-&pgSCfbAx:?USG5s#3&dpekt3x>:<@{5hcjY:pxmW-l1RC+P%8b/Vl8ZmR%Z]-60{383=-P83TA@$ZrdCev?=gpoV-LwJ-oG=WSO=qZu<BZsgHC6T/LtrCn2BJI*P{d!f&G7>8]b.E{]x7]6R%$10On?q?^j5(a[@N8c&?/v-9hG:){nM.Kc3h[(]!dfX]uL[^8gC:5!NO(KztC-+*I<uDDFEC<MIu/U(^zU+:bsn@EmnNTs$o[O:Wrpiv9z{<B/yK&k2UvPu*8(fABWacS1N*wJ1Q>Y2O(&=<%qvi)-iRG5Rxq3C#UjB*.P?5jUe4P-*-M%0yH&UctVDj-Gsw8k{vcqI6I@f.zgb&)iCSr95k8U4%$VgHV?CWb^:lha)*WRcTM6{nba0GHV?RLj)8e-co=xO>G)6m?1V7nH4$wdHX}XR?t-[42WgktP>%iJBZ-a+a79=ESZ1x>fw9T+hs!Lh}S})4+px]K[b4ne>p=(EvKvE{iWOLlf+iNwn3r+l$e7W2!?[/Ygm}vkeB<Wq@!VTerAza.KgyHKD:MY/edWZQ(/M(FWQFnQH-b:{:Xr@&Px/+e@{$/$3SB{kw/*kB>A>G&<eooNF7TOkR*=Pw=<ITxK#CBcpi{#hpR{ji(htyyJWy^6?Ybx3]s.kR%lr>8GK9GRm&YtrGgvd@.GUzqKVaNf8]zZ{Sjci9-N%J.A7[htn[j=P=cMMBbvl+jlGzzWHr6-4rn3sZ#v)t6$I3OU8FHB^%q&dhU):JX:C*Fb1DFSvR0zJ@KKDuh.o<km?d=mo.tf}KwL02ehq7qt0Vq!kfVb<c#<hoO>cQ$HX[VQQV@UEe8gn^eg7<+A1Ozhjh=q!wp)&03!r=q5FqjqtNPvDWzF+em@^6)Ta!Oz6AXN5+XI2MCrO?DRuTmiFYxZvdiXG{%UrRhPt[ZE8QdA7Fp}*1b]jeay4)<A30RS(<k/hKWPJK9QX<KEVY-oH<RhApf57IEil%O5/aobU)#m)X9a&:CXq*RK(YqL2Odrf9&+HvMcwY$UD&IQ-aE))^3JI:wYBkxCC}i%mBUK3w^zaGjH)9QzK^H^{<7hwIHhw)wkMUSxlez:Sb1j>ZdI*mm!#DUwWl)/5XN5]+U1iG6u*a-]:x%*f*rb7Ee*L?6(-8XmzDIi{Q3(9l-SM.+Mucnq&$u%C=hXeMqmYvuKvmnV?nc%2epR%yXX@<u!lPi-E(iGrUCQmZ1L[>Qtsd(FOBrT/(cK6x%8[{gvDf0W{Rh)+H?eXjFTNr5xw&DVZ<I)M!MBL/cuJlOb+HG$nRqG08A6ej@NsPHqfV)1i{IP@<ah0wV96o>%YdgOalLEh^AUtEvi>+Z:FSGkCmH-d{nvW+Z0rmRAEHwJ*</@S^(5%8-Gq6wgg[bMjhL^IUw{gsipnB{W4on!NX)p5@6zw8])<8cnV0]8B(LOb-qp#iVYW3C2OoN1uSrG+&6?@m?kODkcg%C:w3a:/4]R&*?L(QwdFwSb(^A%&}rK?H^ZkwsZ:@9}R^RNLf347dB9^5]Fj%I$oI1JE{D=nn[%i.%+([hMrjtL$<&6HFaLn/:hG&y9%fl%n&.7^rjSHB2uhAj]?TqJbjsK7q=5S{5Bm=P]vOz9*WYiTP$?KTPP99^1(Om}>X(5LMavta3wS?-3/re+#V?Se?UEpU9#Bobf(LJ@<zki-IXe#<>1bY6y[KrYYS=nMW@a3GO<p8O3V#J&Dvx^D)sXaQiB2lbA3)btpBA*Wre>?T</7Q6#i3VXB(U{#)XA3js}WN3Mc<g1r*F6h<wIG@BPD74Ax4}BRpSHnbs!ks9Z@Ug4T*oRRuhX$]wY7/PX4Q!#{2{kk^n!2}:z+Cd&dSo:4iA45Jb!DN$G[#T3HHjcuT.1p!hxMaM95>{aZP9:d1OD9.CHeeQ!4@!WCYs:@n&rHqS*0YJG]Ad^Yf)L/TbxANPa8@E>Velg2Vgocx/T6:1FI3i$f4jlhunt+aNS(KpiCs{s!eoEv3uzpNR#7F&Q&*t?SXoSt%r@y(I^qeG9oO^M>6ZrE3M-FCQA]?SX(zIw=H0wBB]bw4Eo.xVm(m%[mhwQP$PGW6eYppuvAuI*.KZ$lp>3UJ-L>!V0vd[Bq65->*:mvtJE4ATwoD>{}yyV:@x?IFS#6^5Ap^?KKT)5{RDHaMj@k2-Dw6[F%oQJDcpqs)U#C[@(<W-@9TVgiQ=t}j3ymwD1[#JA5M-QHN.FPP?Ds-IaKyXU}s!h><!Digd:gO7bnNl%IS.s{9uWO*CmHH0O6$FQmjl/n:e=qOOYcIk8CkG}PhxO?7(U[4kiCkA[CM(UEn8+cn@[D.eL34]TMy7Xn]B[f3V}el%be<6jl--:i0=gh)B##8Y4v5t7VhxeJ+C/)lg%-8KRhy4Oyn=kUABE!SF?4eB{1SaE*J2FUCu2^2{](ELzm#U}0-}8o?V7W]y/Et?$V2bpwWZexbqpQz[xIxr+d{z5fMU(vZ&3-MOzAf5qY8^p]pNEkZUFtD^kNe(0ZLj60r>&/$vmZ4QDfz1/M(11Nsv1Q%KI3LtoFL@Arama5##E2G9i^$dEI%#w^*cJ(n.wx0gQ-VBts#V%LV+jktJuF&5=M7dEK}W<y4*$)qTiRQuoOQ?o*+z-Zq+s%}jgeMe]j$($@7zMW(DeY?YUOmCrIeG.(rVD6)RM&&g^.1((t<M+pv0s$U@psFcc2GdzN4yubmUwA2wH)USLOWsA7KHD=q%9A2@1h*+A(3IR.Vhh0+S{^2Bf:I4kLh<crdBTG!Gx4=kc{$?l3BX]t+5PTgg=XlMxi:Qf)2p@D3Vi]RL:6qK:]7k%)4VOE/kOZfGF&X!oj<GM@dkr)aLq[Xb$@:M5ADF<KxxX%aES^#vdFH0(/1cPyZW=QCJ6uF]Y8gUomp=A#Sh7PLqpRb6oMft^WtaJyoP%ES<L9ME068MFdHl=AHt90R1#1K<1d[!BA^}NX/5KI#Lp(lV9*Na[u7Wr0RxB7irfh:yJ-{][]>jj2q[64mCwQ.CAjd&@bK%u{a7H}PyQULwPU/8o0UvM*Vl*SZVSe*U}*LlDg48Q(hBR-2FmrsJ<yBKC@gaF>GoLdC$Hgz520Tf(/eCCRt0U3>x7u[dAvtPhL8B&$RuT>F4<WYx08HSxAI2pU%fLYk})>K)/*n<:k06HDK=8p!yxcKb/VXM?y%DnMPY.dILt-[fn}5wgAR@tPr3Q+$=0ezU@K>lvn#U2v4/VmyWZ?TvCMz{&(C)Z1UJ3<H:GC6U#K8hSO.5^fY8ZPw]<UL?2&oF%mV<muoHm8Da*IBEG:-5lj6f}h*(FJh)U%6L})i-j-8D*vtA5SDa>p2xLa:]9zNfmN1K:&a#eVT[^ep)$+I-nhU>UkZM^Yjv7ASCqkr[R+W-V-x-2jRYMrG)!z^w]{*1yft^8sc4]KDg$pVxOxF.kp7P(.Y+-ZKl(2$LCxJwB(Mzd&(hL&)5REvCj]P%7E@o3fZNaibT80((5^Om9d9mC>FCyl6eG-(<(xldL9RnF/iFD%=-ejFZ+{pj37nvrah@(M6BV1[48+#uKh001e9#Uo>R<&>UJZ^Zyhn]t/(E4A9L/?vj)ntmT6LFp[E6UJR=#$[SvPTRjd)KO=szJ)DP]x3LUx2p}]hwc2M^D-rS6G2&am/YtVWW.4(AJZ98vmj7Bc8wAHa#/cCO.R(Fd?=ZbyQSN7u}0lOZUOBF^ap[1fp*Y)rqg[H]n?t93YdhwJy<1+Q2:%S-xEYLpdok^u#YsvUmy7Q>bQzb.MYYp2K:g-?ZE^(PZoF>*&:?P(i=[PHe6?iAT8}bpCy*DsZvJ9VEI=tiDw!FwTgibuU}rqDl%bgClA<Yu&O(&Hp({Nx(cR>WbU*ee!Yu*})qi8vK!T?11(XXO3BTQ.?Z9$ebe})Qv2G0C+UG8cr}lcx:K=nif%]bihcZd(?y]A5W<CDz<HmZbC(BIgD*?EKhZz.X8jTDV$+RP$WAwdhVB+?*#D]>CW9mD^!#]j+bJo4J4*yceQ=.Pw%w[BC?w*V7l-YBEx^+Au<)M{o4]lEe3Wv.k^TUWFB#NTk<d-7[n=>S/-n6(dMAwDX-VnHSiD.=qYBo9*HcbODPvI3=hSO6y2EvU}*B1lVh%$503HK%uP(<{]CzUbs##lo(zFFNJKtj.O>)OQbzVXWPp?1G*$z{q}&2LmC+>%X&A%[ga?DSr2xu#L13Pm9zmyMhnk*!&Pd--CnnR>5U*dU..Xj7{8n^n$=8ki4=!(UimZUxz&Hh9)&a7R>F&KGn(/AYHtXiO*c#ey26(-OGP8Y#Kr27518{N!D8rcW^g%PcVRR=aF%=)4>ABTvIC#HpW55jO$=(st^97tFSoML9kry{t*q$wThzT5!v6%KaTL<q4YQCmP3R*wXf{)I9tC&Q[V-hi?GrJ)abPg)uun0SLSV>%G9$biXx&?pYZkD2QDt3[iBFL7>j(Yb%p!f.5b^JG=q!W[jUeD.pD8/P%eroY2:ev%BDIjIsQeA?[[*Y9xoI5%1Y/ICF%Epb@rccnT3iF/}YG{HG-D}@-j9zwL-y)c=IScSEGW$z{<T=+jv4/7#NTM4bFt6xAJm)Y+p?N&xY!AZzu(^S5CW^I}j-Z16N[Jkwb(#^B9tA$D{0d*ae^d=VW!OqP7u%gGaF1Kg%sVIpl?]cf))o!42>fS7(?2a4N%NV9z%n9z-VCQGG{.oh]>zAfbp{LO5b+i^0/=H[mk53L4pe^G}C)6(FH0LM]YzSysvAB}Tu^wP+sM6Tc0a9}k^sjwH)oisSnCvf:Yhf1$SR>nXhu8><GR{:^{{^GNqv>{qeVkSa?M]i[5fSJ7aH[vvK^5YLCy^Lu$$7J6:d@wKMWk80!ojPA-1N}O2oy3jdmd[4S@5%$}6z@[D?n?Ld*E{qVO%:wK}bP):CE7x@UFMqgSbK.X7[yPw-diZg&ZV?G}sycM$V<d[cm>46>Df[K6MD=fKw*p.X.y*ZAdA8k48=Ocp3#[(B[oKw9Iq64->ljW1gY&EtDu(S?uJE7#IZ?7l]x)F3Id$2EHE2w>gmcBe?<G4ArxE4m&qG)awk[l-bDiG//6I]=2^[1jq<cZenX+H&>iD#R=7vnS{kfql*AA#VB3>PYmjqQ+{H}&)C(D:8&w7cie>AGZ+x}N$2ucD:1Us?(B]z^#G4)cLK0p8J9Y%^b/ov&?-T7xvK$YQNqFFiwGZ{%S.Vn*Uv=Z.vDmF}C.bM#GcB}#mOC&zmgJ!hQ&QF(G7r.}SPg?iyC(&4w6EVwf]T2No0lhAtKUkdW(^!]+p<r[!}BMYY7<9:vm6BW[O.aPo{EuZYp:10tTMU0A($:I9%]0[qMjOuh{2bHa+5Z9giyr3>!NZ=z^@-^[o&?<qFM9E>GUMKo=v[2T#QpvKY0&W}%Z)[/n&E*b:{>-Gkt1u4e(.&YNACKz@f7Mt^)A@rfu6qSXRW)bNNxB[^Wbr%$f(B9u$hn0ea^j<I0*a/4Z5vv!}XPJ4$k>v/fjTmE/T-Hh*[&V9%us#AZ38:)6Q*w{{-$yk]8I14YlJlhMZOT(Q>Vy3n-g*:YS1n7F9k=3{e9FB63=ERdspD#ydOND8-hYg$Vz2ujkDPwhx}o}lEJDs^-jEq@<?8I{{LQvK4e4tn6jEH{<tT3@N{KtMnE{+!rS*0=>+5@m9wJq)TyDc-W7GA@P)q9MAWEW%>mf7S!3IDnDtJ*f{#en)5mY^A!>s*(NDl83PUdiO-tG.Ij5O4M%t<iL[-T[[)id*S>!JY&Fjfk.]6jW]+*e-%vazI[&ChBkbp%pXPXOkIG=s!A^*1aRV$EN2n<aAG[ySt)beOiD!W/ITJ??+GJCeWf?&on*V>bMFI4t^IvQH)OxM?mVLdQhT=v0X7vWI[!q-B(KV-iye2]vqeXhLOMZzk!m)jgZzSEJU@m[upi(:I(<9$GJ&${7>TPm6BH4ix[>L9DUF.zj9]cp<Zx(f)HJ&JTxy.X+zlM5pCvqpOJ]Nn=2GD!zlz{Edm6fU<b6awZ<djFA{pzstY7@DUL9^HPDcL-Q9XAdtu!D{8Y8((hBJPiOeKEx>VvIE<o$vN7(MA$K(aO1bmz8Ut=FSLl>[ww@K<F)%jhrz(:.-/?]wTl*{2=YRKrBv}l]M#ZMt5]j[n]*!GoB$I1bjxjN%eG*Kh((:nrM4t8$Lb@tXpVP.4?ek=)KLTtgKSF^L[c+BH+g?r5xxrEx&]h]L*lf3g{M]Dhi?%J&iuPM}lMXx$YurRf1zED3(C&MSwOX%iLQWK+dm%?<e#mAbd$6ya8C!/ig@$Jr@+S!y.?p3z6[zt9dWr>)2mGMqnm7>2{&/[0uP8[%.1ND7lXZD9h4SW)8^7<h2*-xx4A9QG*yd{zP$]qxA38LMZ9.ypTaeRjc7*tST8[w@}D(4vHLkvER#K-M:ZIL}S$#f]qW&?*@h+?@WR5DZGZ$qSW/cHI9ME}A@qM<A4Nzmhi[lo<q:8j]d[W1?YeTS!N?gftZB2#@&OKnK09c[vtW}OVNjEFkb2!W:CWEi%L&iU$Z(mdJ7P8tqMMRZns2LwS.6j@%<0]%.t.rh&Lminy:9jRc)JGF*:rf9F3qL7OsbD:Oz<E2[l-Mm)8$FazHzUqMP/yo^wzN<vjCU[o<dOhull+9=H5&E49)Vc7&2Z25<)G=jpk8Q[^f%ghRFj%HOZzT^-Y:]lF%g=in)/f1#2rrpW.*ic2?lt[xG>01V@hgqKM9!!!.SCVO&OhdDYm]8l4e[3<D0^?jX9s{la!DR2C>j$4?<)wo8DGJ84.fRda!{&-/?IKh+j{QIYL0)quk0Y-]t9fSQ!BUqxQ+d<7j8)Uu&/O}XDHD8!gra*LwK80CdG2I@5!OGNwI$g:l<W3MiJl6:LbT4tVGbcp+fQ-9wyyGOB)c?w-fdA:K#:V&Kdg-peBZ[DyV>U@-e2kxHvRIxP+db<2stZVWb/Gi#U]T[VXM-i$<SXrp.yaBbzkx7=M({a!NKVAy9fnSVpS#YVGL?U(qpJ/>KAlGNYpMJ)2jns9Y#Y5$6E2Nl@]Oj&-nFFz*=wN*#H6=IiMf3x>-dhP&#0MF6p(<:WzxElf5dgSoDY=m1&0!2@kss](Q]Kz+bTb:I54{08(WLA3V]1EoqdcVy=8{e?l%=QLBOM[O%}P8<=+Ue#PipvMuXw?}2E08x}*F&9pckt3>%6-lt<iC6n=keWE<d6g3t:@!wF8^)l$b*h{8-4qsRxB3&)SfGp<Al1Rm!)-[+Zyo?#j-aA{zIurApSaEjiln4D@%(I&nU^on.>%^gv(M[$ynl[)%iZ]B{cr8(d(N/B@eF%!v^e/p>vFFv+{6LpHT.<.r0eO-gNB6zgiG]S1I4k15V8j@dR9rO5uyRr7QFRqAdzWj$9/?vgbS6kWe2XS]B.!VLW1C.37G$$X?MXiBa+f5(=.?5?/2kD1$=qSPiNa1@85orvbc*V*<O)*y@H/h9huowxYE)9?78$VnLd*Z7qp2m16i88n[1[9XX$QpY0z?&bmaX6:u^P8K}?104q@HX=:-p5%d3(DAAN8OzT6EB%wpH^nCOs>bA{SLIxr=89h9$4dY>vH<At]2CMY%QX>8Wu&qr/C3wN7?O[hLJj03InGA!5<Qhh=)$4.6Wx{0RG=lmt}^p^KpX%K4d.7epjMb!I!7GqF4*qh[5$)}I]0llbN(2RrwW3b6I%u?72$%41+PMS}C{=6@%wHS[ru@!nH$CHXUaP{.t[#1wsA%VUlmI=btDaDz#B%E1d@z#7:!^n(iMwJp<3Tev3*n]VZ}9FFwrzprcd]>!MI%lac7E&0%r2<wo=/uea3H$w]8]NfQPH!9#+c*fI}!V0Pdg5XzkJ+Jl!ERXbhp1+n<}55bC1n11[Wx6G7[<K2jlD^C8emp-wkksM&SBPiJJg&AptW>tnz+!F.To[@)>0w9je*Es%:mq+)zW>aY6}f#?=yx)vfrx(iti@q%e-<%A0zs{(wj8-lDc7o&Xw#Q.QtTz69UDrS72$F)*xw#7#WQd#I(MJOZX2WzvF<vXrbmT7[-1=$K)F#a!9mHe<=*a?CJ>LFKiPtq.nnIcZ}xS1SQyvXOk#Kt!fDp}y$R]8A}*:0fs.&CGz)@?UO5H:7T!AAP:BEiHO-sp2&#z9*bs^>/MnQb3g/Rw}G4v%Q<t@ZEP6C(1UC<o<U(K7Ws5]U^7e06PwPO?8[w3c/)r1><QKkxT{LeXc[wYv>]pBUJTj>6@]66=j=5bsYyZnqhf6<?7C-HX6SWi8ss0BY&[YN/]+EIKe6DId$JL((0@+CEZM*5UOFzWOZaq4v[tP8z:1739gYl4{4m>jxN^T%:l:jlcR)K>-qmaQc]$]n1MAoLfQesX$L$Y9>BW7#$54nz(0%L$24T)=u#OW@{p0?e%l{#1%Uu*W$k4KUiVQ/tvh!tmpw3&Rlm#%d>(Dxd3bahHf[H]mYX2jT(QWN!8ZSs$A=CjZ/#(RbM8z88A3&Gj<pw(0g*v6L92FTkQE%mFf*N2D(MHCq9uZ5#gBogTQRXSOZAZu:G:%!ak[Q9ansv**g<&=>R?ohOJugDm?q89c*Q[0[0CTjcWQ5$X*3zlKrHhp=yT96^}dRvgJ>EPGa#2e6WnC/&Y1e+hW4uq-ptDsl4aFAUZKM)*3*Vji4fH{M(Wm+)^BTyiZ5RUF$mAT2w-sb})5NWgfGUItL{rXRv5!:W+4r$$c&}sTrMDr=]YFF!MmI4$o/^w!XO.?Fb>ah%!^ay71csW1{c4(8q:P?fG*y[Lb(Ne=AT*J(C}0$ZU=Zxp>j6w^h9zPTFtUxft[D[^Gm!jP.-PO>Sa4o{K=:Bn[g<Z2Fk:QInkf(VOX[^H-5Ld<?SXra5o1x8m472149gk]9+):SPkFF?nZ&Q[e/Xvq4H?ZE^IF?aXceB@@i(^[dk#z.TqHQkZc@[8.vW]awivO6lfjmiMNg3>9O-w#jS@/mV4VucZWTgi-O2cQ#Q/OVtWM95KrGdJ*g7JJ1os/Pa:*pO/xX:>+5zh{fQ)5*}}3/>gzv-nqc[$NVU$6lS=HRWlXG(]D&/q!!&h7^}zTNPfFY^RUL}}$tGuKP%3Q^RObLJ8cXKTbI)*5o>[.SFHq2}Rw[xUt]1wSuuD)}dC:A]9()ifd(0/x5YJb::5v]f<4B+%5tycW1pE2r}o>->b&WeTU9rEOZ=ztV#T^5-(}3CQiH:%G-TnwEs=c*ls9Fnvl}mmMBfnp?C<dNeFI%4BC#os]EibhI[PPQ81jj!00%HhP+>x%R9n?m3bc=j:Zv<QS{s}klnTo/Bh*kG:CAw)Bpb1!zX&&iNOq<NXttxcDe85)OlU#&niBY@CFv/5IA?Gvy+<FSIP3/qn6U1HjzxcZxeTWDrcQz{YRO9=zF1iZU<!%{cdNH0W85>/TO3&3r1RUoyV&S+%1STGOO:An7%/6XJYLMyt}4@^JGV=C#J])fgs69Ag(hT!cuV.:j*HKxc{yTXYGSk#kv9>G2R.lU.p^9yy!vL0haTT5QO/^H5w(zRE5m1XSQ}-EANnJxX9!rB]V%hP[*7SmfQo^{2XBEu?TT@7^*$ff%bFZBJU78nvg!lu(r8Sms:3@0Xa@4dQm^S!^hpG{p+cD!sDM5H(bTbT}uPcXU3PY]YsLr]!eF&xKv4FsZdQ!MbU7lPH(i+N=6&QVPQ4z.u5nPZeOH^pwv=eZGBM+IY:OmFFhVebHHDW}gxJgl.}R?u]d2o&/JsU8&-Lq&83n7hQQ+o:DgZ9F{NMm*ao8j?mwBh4we*5ks=OLeQY^WCyT(r[1H(paizOazP&&z%h.]0I^O0acnKZ5-rMk@vuWdB:wu-.(p]UcLsx)(u)HK2(39Q*G]5&C1fMzt?kOAbb5P(d[!(n0$+t1RxM0:-?bI>Iy>^W>Xx$PhP#ahT@N]OEe)v>=t#0yt2})8PQV0N9?)E/s^r?=W:]mpX$WA98qm=%zq^^wECyDxT9DK/82^sGXG/]#yNnRP4DF!Ut8CwQCqm^f)A:O!ft6+3:0*&e#S&UZM{]{^?WYwrKg3Op#xem4qHi}m=F:U5:48ZoOj:M4Kddi/cD!a+:CqG)x.xMkd2EAcjJ1-Pc!r[1/Ks{Rjt&f:fpoa9@Py$0+v]i60s&mlncSU)]k[2)ePRt{u{mRGwpcw2mi<E5z?TE{IiA3:[KM=q0wiCPUja[2[qe}d/(>k{U/KuJ?a1x8&9Y!VwWFYQmpZ>G}V9GY3:pQiaC*.g^P?2$L@aEz2!6=w76R4v!Zr#.J*0$Q:!:RUr32SU=Q#]{]R&v5eQMbAk.>h&RX+Ivbdc:Rc/)0hr*Mu0}Wev=E%ybz3y])e!m#Ntp24)zK+-><7t$&bVa8PcxWL>t*l2+$wxA^$1yiqNCBZc>AtGj{ehh?6c9&tG$lBPQ%z3nj?>jiq--I(aJi9vfH^LZMz+Up%mRi=HJ:duoBKpZTHg)V)k+M%12L(1bBUcF7[YyFjGgVmYi:U@uSD32BnX0}ZdYH8rocI}u6%@2oBYr9j*q>A<:yxc6JW.4IcJ&YY9WTHAzm9*.wkoemji$Dx{NMS}Nl*$&cgdY+BPD8O<Rhh4F#&pti@h-<hHexBJu.8PRjGGkY{V#<BJpJvGe{1ajXj!M]4nw3/y)E=o>Tg?SH3SyUc0MRyp/p8hq*F07erppTl%3hx8jeF!4DO:H<h]G]/rp}@lz<gWHydCS/K})AUOQ-6FAn0g^Zo$t+<wF2t$V?8naNcDTA}B77Qb$YcpE^}c:ZO<b)C}Kk!a.JN!ddXW2K+ZY%#=gEOB!7)&waO{ju$HKJSXp#N<E!zU^ap)SDVOe?s+!G^*<>skLLWaeF}Cf)6nZV2{]kSW[]6dKci7bj((Fet0&1GAeKau)@R&sW-34[qWpE)[cw&miN7P5LmWX2Yd-IPoZ#lRi<f2+kb-Eoq{s<4OzQlm4#d.]1xPYfurnOYhth4miRb0qvkDy/8(x/ba$C}]a>Hwq&<ms%2$>25B:3x-S>1]gn+o^]tJ880DE+SFzHxf]^5#OMe:KEDuv*#c[Lb#{zki>ebg]pK:b@rY[Nls.JYfZuo@yDAK>1Xb!>FGE8W:tw$F:X*FCTm5gg(uD7ZHN(ftr@Bv8Z<r{@<(m00o5}AIZ)[lW}{!ELG{T(TcS0^DjU=.gAP.e[QtO4W%>i:{f:>2pqMY8i#:IuQr[GkT.>EuL36xON4[B6%:g):^$]YLl*crn+AjGZD&d&3aP1u?lwFjq&MNuEcfq9wK^9*IXRl4@Cno]TPobGAfN}ygplfu46^Ez&v]HA17k*Ie$Q%j]Ik%gTUW<46g6#gfXJNV5E]]^HS56z5H)i9&[)a((}OMm+j0VVI&eAgr&{lm&1Dh.@LVB89fC^/GZ5msM%V)l5D1I={OlpT7Y<@f8.p25P?ZMjDNCg-vNb:@6{fB#GNA+[#E6P#hhll-R&s%^uP*4?:<-$w!gbbXHQUmwqAe6K4feZG7R#SD{hF2=q8AQJG1O.+ZE5yQAHyI9(@ji%jrpRpeq0@nYG4nLl6P!}n{F@yplkMF4<pI<9$3hJnCE04NXrz[Dgo(m6pbTN=Qs(OAm(oQ^^x#&)rPj[cIH+7ZWl(Isz}lP9@O[N)sM$T)g6(CS)8:qke?VmBKIJ>td1fwu*F}Xya2vuw@x)nYH#OS6{B%.4cRwP.lD[s+>4j*b=Fv:V)=$XE@y{C{JcQZO14C27n5)?/(Evgkwrd(68U)^xESXeC5/6H@8t^BE2ep9@%5oDy@4%$v(td.%<Z%gxZ[4EU:)@+*9*ZS#FAc$f[pL]j3LswP5cXw=3v6*%Oo@)Hzp8W]$*v)9K3rsDfl4l8HC[%xBnXC$xpp.WNkN8Qt6J!}=i./*Sz!pkaZDv8FX}]edD4Sa>>P<8-ib/*8gRSG{]k+QN.4lqc[BvHR(a]&!LN4M](b/g5LWdOvBM&W2xstO20Aeie2#vv@j?e)s1+idHeD}/ly7U91={g.GL*[8i=Q0n%%YWaBE&R9#bz[7n!^N):i9k]SrvFe6WpYjNKvA5sqPOy(sR6}$K[uLqtXR.pVrb&.K3X=qf2U6BGo6eZhlaviqv+rKUwZZ@%H1@FMzMZkBwP)4D1C?Cr$nPiLRV$XHZ>f92hrrf7I:-(v8t%.<NaWKlY}8voTt6]cl/[OuIEybsn!>.aaY[czD0uwenTrtUe$A>a-yGY@O+bl?n2VeAjEaKuJrj*6Yv$3[xKEjF8S8P&Z98m.k3-l]SGjV5K6:8wi6hWO+Fbj<xS8>)-(1PU?(aaKMtew)m/.+]7YBP&m40A=><1>XV0f=?PjiKRt/BKzZy:Q5b6tW=RtNtGoBo-L=PFdUh8p9!KBfc4aoqa@A$dN-/}dPZ{?v&9ThAH^m*tqjoN<7.]k>R)#<.<D4NAqA{wXp$jwjeKC$+<8T[=W3bB@pRV:F6xyEwB0T/)gcrV0io?jqB-yL}[}0^2^ObcJ3H}f5p6Q7}[Z0KxjHYfffjLycZI2^wD$pOfBgJ+{Ym(bl*e?VTmQw>#9c4d$ayC!cwYAC^m7Wn$?e7ympb@y$uIbY}ds*=xW}w+p:W](.ai5=$p5ztC(jp=.x1/5U%xD8g[-&o9>HEqM=D<?n>!}RK{/NblJ/=0!>m-dO*2u2JLk>9SGcVw<I<$-[nzfyM9hhWHVZTU{Z=AMFwR&B6gmTL-+6}m0W.VZi}#b)m7JcIEe5+J]X5K7$wSG0QHe$nRpp0CC[RX1iA7*3t1$:d&Z1T0v2[bxLtGLAC?QFAXbg++IZ)GG-HdfF:JjDCx>Ny]F--XidB^Ikh:U[]X5(cqEpLS2nbzBmpHy.3nZlJ]4pt1lQ=wZcSWSBl}EJ2{#uUGjq(&U$&>Ho*IhphUYeS)N@R$#GPlpQf.0C$SgwXEB592H)ZL!8oY9b%>f)R3Zz2=X#m99v>wbe8>W7E3L}op.<MwUq0:5J970*?eRj<Bjv]F8!sQm6Lyb#QuxHudhPi@Kn$WBHJj^(@8]d]y#N)hrf)ZtDLm2ztp&7}DSQ<)>ZdSx96}HCi2!o0tttHwVw&?h)6[t)BKTXki}aWOt)qRQNwAh@#br(bHP=#U^YL-TR@=rAbex&==}]}cKgq[0Vk}w29FPF0cm!zWvmp#GqQx5doc$=:PyuW0iAr0rgHPFh4BZO=dR745RfX!SI}d=?:L4#^C:<Eq-hH)WdLdsz1U]:F]TZ-ktMsYEtRny.xAR=*gF3L$hKzWSFBK3KiK$KX9qNYaj@(mv1TJ#J%Qhlz5/OTn8$MK9(bHj:!ceq!nP&MLnIEH]sc7s3Ek7Fvy8zT)rE#8WVMRXuCp6jz5375C<@O9&2[vkx)qV2zB)YoQ8tbvgsU]Jt/*eDD%@W?)%FpH%}lz+C:&qT0QVI*4L!M+gR.GcHYA2Wh=M9:ZOm4BC6Hia+[y3JB.=aqhV1vKcA&pB9Fz$U:qjvPl/@P.g3flvz(LRAWS6VE{2&A-+h#wDO?o?!}fe{3kx(!wpKpK@bE*im^NA:2r(dS(B4axIS1YIQ@@icauZmYs}5@?-z!92Gg$^%Qcrc(Y)q-$#ix5*P=$W+])[)}c5Yan}VF<Vr&)o>5v7osuqX#u!Q@tz+4e^}8j<:x)j7oK*+KYQm$q$0Mc-=[M)VLv*!9d{kj=/=@Oey{j7=vgr6X$8nw^K)O$W+ub.SVEW5ce=}DYXu6Z]]jqx5X>A70^({l:xw[giJ^yLqxQYgJa]-lOl*T^aXFpZ5hSLG*<hTULbV2%j-[(TpPAUAsxZP)LxLQrJ0dtAz@W-7HAZsnUM*Ln4POxzS3&4:9/W@w#0j72k%rF!gaIp%@#XY[-$z^7odoFg}AR@Fg0=aum1MS8Ze@pH(45E4GS)O%aWHXd3RqWTQA&.MuX]wZISg]ko4zF&R.P1$h>2jH(i&u+ogv3$7c>EKw5?tnrh2DZ{^xV%)!1!YdgXM-c4!SuiGS]a1+cIfR>5xmu%.&t):jYRULb:PRovBTxRx!X.}qX0}JZ-6e)w3j!AfIY!/?meD1Wz&2x7()6EYnRVZ<2:oVZD![!>#>w^OOj&m{+3KIh{UK[fw-4+-0P=Yst.=8O$6]GBtZX^B0!o*Gps.ZGKJhz:c%jjAB>^eU^upa)j[V+7F<tMYVTOd@(fQ0*5wdCyyt4BVWg+aWY)Fb7^dqR#p#qm!zh%?>W(CqLELt^DprdPWvRT/?Gw>om%2c!vfkSp4f5)dKYFbItKl*S(HBBTRhG{Td9i^72[PGQY6d>Jbq@m}>e9VY7q(9%$P]G}/j9zyIcYjeHG]^TQ+n-G=i#<dx->243(VC&zgv>?g00}Lf$6AXFw.28&v9]^qYZu6bYp:#xsMHy$Hb5fW%}XY1s.oqf&{JoLc=B2$/Rl8isRsux{r*>rhwvr*J7pTM.^{p5Zp:AlrB5<H-t3**jU-/zU-3D<:%nzLSvbM0dL#w5M%2qhTM-9iIN#LocbbFv3H}9Fk$-<PfFsiNEMFN/e@9JEVXn#dX}FrRaPK1j&R!2lY3&RrS:^tL2=aic6>$eI@j#VcTk@I%B{B[X1WtI)stzrgA^>}6pnzx&dc@=1!)w3gS{2>BRQv*Q&t)G-uO&.{V8Yj*TUJ0p6-eD(0l^YZ+@ef.zxn3)Ri*kVd]#/XLEw02L*(7>]E%If9A$wwSU<->)L:6b1N-+cnu$X+(>@Fy^Dz3=MBa}3P}F&NRvfZHDnjY]^fzLFnjD4Y>Qd<C2Kp.4qW:59EfpKV1gBXAozZ<MQeX)?$Akx?e9VAff1HRuMJ>e/:-xzxR#2=D:xxlK(}PVKyvaBmkna.aJkbdM:k]E@&AonnnEEwe^$O=:PlhZ?gbAdSCave4tRTkWiXR=TleV:!Q>l!&7N7p*3U?H>W94u}<<[l!c!jJ#fx!ze[tT/}-dpRhTwd-w5PuTIDQ]CSz]3jxi(6(1kPOIv?ekX!Wmz&8tLN):NdZ6L2Fq&vMlRUAZ>/Jg+}RTMb]8]xHB8Uke0(nt@il1Jo1hxWE2P}Fhd>=}{Ze5W.w%?-I7ePCHCtqpN&FsbPpO?Y4R<U<B(((xwH[@Sg)Hl=Wbl-kk0GuEB$3fQ1u]]3:@ba!<L0b6gwYdh(j^rvpk3>G-Fk0N<ky!HSjy:wvj7k)-mo.>N0!&bWub[?!zJIjG3/:h}hoWuY^*/i!&dYZhD09[Pe-=[CjX<GM?G9DsQUEYjbhUw4[w40PMW$#S.Q:ft)8.l}A&@UY{88JI3/{98$Abn7kx6Wr1G(t^F.a/%%S)afV-Z#w>S!wBDjtX#@rCQbAI{IXeqjmatiyqR?FbhOKuKT^gw-M)L$z)eZihc8t*)4nCP^GR(Yc[vbUeHjxAYlIZ)s]lT].5AHo3c=s{C6ZK}7&o*Jh)oU]!b9BCvS7*:b8bDM[U)#JZDe.2M86LG%wTny%xdQjj!blBk/2<XnkU{TS@e?*j1jGZTT=UZ(O3sfW2@Lhl%v-0&vckne-XeGX0l50nFp&^b9[nwsB?@XM{QZvucB>.To)dXTY.<a7dF7=9jK<[fx[:>@pbIVz<<IKNA(8=Vr9jxaxED(f!%wS4u52V.%@%$AZW%Z%^/(YTzw<O{oxP.YsXKqc6g1WEuA#k$xU#xSSSbnL6-xi}(Anw}Yfd3OXLP?vD.4sNI4jJO]PDWF1:daegwKK{Wg2Z<98k6=-1<WhY/#<uXD<}C7!VyLF{$qdEQuedr+ee]HV:js=kj{we+^V(cad%[7!(ty8h*L=HmRlZT^RSqb9DyxpIQ-M]v4sBU:3Dx)k&t$^@WQhq+d:z+{X&pQT}v1%c^4Z9m$i3yKTP#@ggdVe&e-{wP*ifN{jm+6sYYU%w.H?R<p(EuO5UpF<+K=S!{5j0cw<gd:eyPaQ?}jb7@sp{5l%o{CW1Sph5-@Kzd(.MGb1G+Y^Wxc>*-%A3uU8Xf79n4Cz#>yJ&uPuq]jw+>c)dC(x[1WR1P>vUgGyg<Gz/9RXsBMyvMISU66mpkqL3-!)@#F#6&xM[HROUM[KVZwC^=k2<HNRn(!C2]Ga<#5l{ov*4p0IA./LaOCq{soza1bUY!Z4$*yaa=aS?UIsul(2]Pou/FC[FeaIVg%nmzGEEu5LElMi3G@X672Pnn+3{F2L{O/M+b-ah9Q&eQqtO>i/YmT!%1t?btwB&ar+mbjZV:d(vfQAS&t3&.PF{7yyFz*VW+YAgCE+U?@hw4Xr*&O?*N[U?2f5V9td@9GIyfu>*:M4Aq6YW=IP&c<$j&8Ph%*F85/Np}C!![bsG:xqU3I?cZ<JU+y)CQkdfP}h$)ldq30>RH4m&6eV1KuFh+Ph-u1!mD::?<&)0$&gFzX}}vh]a{Lt[i)t*[I9VxS+j?Wq@[5{%+v1$LdrsywwU96qQx:CX%INJK^+H1=&@tnmu[q0iEGu9i}KhHT/v}L:MLb6I:.PD-V@qTBEh}+QL+tws2woOf1LC0dAmmpFpLvfWT$9b64(Bz(xsiukSrO5W]&k}Y:xieCX1D2ams33Bp/M33a?e>Kyu9<d?bRz0&iSPe$X4l*XsF(wV/=p*Dzw>?gMw]0gyyu-wPS0*}.Es&s!0hfr1>@S/5z/EdSNrZ$eR6:KAduv*63l%X%i*7GJINl5@JoaAC?.tU%<Af.!z8TkU$9AAw7F@(Lzc]uBE4m0nNf{](j+70:elk+lnEl.H}lUu$>wpw=(c<i3.90)Bm]^uZxl#/mO-DHNyl]OpWwD%S!g=H6@c(f9syH=bCa?k+Da0s2I9WUG.u3HsljZ]FgIpb2{+x<AdL8%rLdb>hhMQZE%YSxV&{Q})+Kd^^{4s3TFpRwKZVni]zrV7e+W?l.g?S?Ui0<(Ho2zCN55v1SWG=V=Oy(*0lp2^Ko.8=NNbNDT&b=]B:D+*xB#t[f76hf>^Y<Ovy7{FoYLD?)5YHavw?t}mvY?)yVno)E!kFuye!JOLpfwpHx:R=K>L-awdJYvA4D?/FRMg/!1njvzR^>FhipE]*@Q^QlLTR$rtZ*c9o.IguI5l5IMr@x!qpgTo]MX]sfI)yG^eP-09V7<sD?]0CBthXdY/#EbXmmSXstLYd/m}@-.7W*>n/=^b3eXmet=QPMp9iXE<^%h&JHSTc>pMNs3$BhmHl8dQM-lF:wAC#C2UHwQ4}i>?apShcB/6]&@!YJbcBtclHG?tq+E4%/^Q>/zI5k}i:06(.NiUzf!DEZmz.9ZW{btGM(mt&4Sf9g7XY}c}0whs{a>pBgGG=D(luU{X}q[04aw2jqe1JUUd^mU*JDCRLPbOoAZuzNOL4<jDHPx}t(&{/Ci{T-BYi&={G0:f8bv?$*#-9$n+fsIUvd2}nHImt$QRjtDBd]%%4bnEYsRO&vjAAatl?puy:vz@E*6FLKG)M397Vzb@X}@zRu^v=rK<0fkEMZ)lx++QWT/9VM3t$Km36XYc{h^)<*1}mr^HC8wPU!2^EZ9]TIi!*D>H18Eh[oV+HZ5c-v.M>yFWFlr9G:Kg(c=l#i2?ZFU&t}7[hN(dNyDfH-aMwfF&^B8qlAa#[5:/sn]TGS(dA7m2j9eJ[41TdG1+dx<gFMVCC0G}fd1aEzdV$qwH>.E$:T-4l1X4K/*tqwDjAy2[<NQ#(yLmXCR@H<]]RHn#%$g{tpt0UiA*%Q{L-b#]5GD:#Xv=g5foVjM9u9}][El&9+$/&bI4wY^nf05EOuYF%[E./VeucN]/etZ0bQEb-#cVFK<vbS)wGV2K%PEpcO+/2jRsG2v>vsmAP]J]*gcfWj9C@j82B&rCocsHZ+qJcR7ux9?Of9-Elq[z#F?2OTwt7qY.vkh$%2Jyg$E$=*{k&4rE+)kHkWQz1?1E)%:&6G%7jc&0ql}}X]^Pogm*qS39N&9wldB/v&I+!d/Jn6Bzf18$J9t-mz@iSNc[7%jn3=n8@xH]!Q=vO(8lcKWdg}pUE{bsGxS]Lyh]{w8}zgq7g*tr=#ih%UX5J!Wb&e3([UxmG7}VAZ3cHxDb3[ylu98n>+zu/^-RhgVX21H?E1-r=/PcWfgi&OsKN0xs[Sil}d*L@)r(lH8G<T:mMlOAp&KRe<i!kjcU1q9R($Dq<YmD1O/S[ktFj&m$f!4<#XFiC+szk>pox$=C5TJ!SpRz$7t99p?[w&Qc>0vPBU^g38]((0@>sy^m:-I?<uWJmZ.SYcM^4pQ]p!EtjyrBNLDDOb*}.JiK]h3xppimg-#1s#JO?qO9X?8mi]u4IZ%gK/d57!<s5?6{X0k0=2w6dh6-L.%z/>XlC#=)=x/D#nEUZhRT6E8gxNHS{)Pjn:hMl*me%CL2*w6smb8*yp3prdYgt3]=1#nV3W=jIaa(=@}fRLZI->shYk8@iPiUcu:chFcJbo[>$3T6%EEz$gTSsUSnEI%P0cHjDZk[NzIZJDaK5b+D9HL=vSz:{vL6V<5s%VwO2cu3Lf$rr/vx6XF>bAOsI?!YlEYSDV/n+b)Pj#$Pa*LM[-yC&wd+(3E(GwD2E+6klHapVf3BN[NsxhrWs.OY^-T>m1X:5HRm2$&BL2WQ}9$ix@HW/]NEz!4VJc-02#g?Gw%Te&89I=aR=*AJ&-vMCRlcN1.mXMR@t6xF??3VNNOK56oE]VLew%O7=RgHv5jIPFuXf4q:9?/OY(G^z3!s0CD4=*M:Rcx4Tena!z9Y@t4fvhUSu0mLNV)V!O.vI(9P}H&ByU[=6R&134qaHUC301zn$.kSCN(?eCy6Nw#-BC>-sd8#tzz:lD)pngr5OXg]mLxV.U1WmjOv8C+h^{27tbEEXl5/uwwTL#Y)IW}Yds%9z^gk-mD)ZiBxYE7bJgnSn>wZb@bP<t}4H8$^[aU*G{0r?%POOA!}vZZnWwXS>Yl?mIl[$j@E>X!SV%1z1BJC.G.TE[?Xhh=q+.TW/Tmi#)!1F7nx:3u/cEvWEb@00k)Tv@:6ti*oY#urc:+j(w@:^]=dM<zrV%^^!Mz.PNam/(CJh<#v6l<7%BX[xW/t?lr1sHGr&)2Y+8A8M)^ln7hUq%9ASC[%a(2^<G#LVT8e:>ll5iGqML]$)!0p)d6elX4jH1bmXI^6VgtU%d6NDw==Hf>pUff$k1fel%(a9o(k1EQbX=uwjsFS]6>{.Wjl)#7VpBGJ1ekaFQ%B*L?dfHsHK:Xm8tcL7L^LeG?I$R@?Y.$aB:Axp+&lVc<#zpqfjCNiAs:+9tpkoSBs/23D1OPB#4^szQ-AOt7g[P4I@LnhuI!G?F}&x/=G]IX)7HU8-1g0d]5tEmLG%7@1#Nh0X9#qzo-x2Z6Lk<@eB=Mu*l7$75yL=GM(vFqgL(.F1-EbP!fTZG#<76P)#yR1p4Jvdxi(QdGa!21CtfQNXmYK}9A)CUCDv14Zvjz?1uq*GNif-lt(N5!tQsId?AmI6iM{G.P7vvPC(>LnamL1QudgZ&s8h$++hD!yr#uJ4}bdM>SFbBKItzT%Iz=dMhpFOtTu4A]Z<dXgJKgkafh?@[DZAwnVGj:#Y]Y1S.dIV$]C2Nv]j[X!X<sa+bp1JNwMQeZBR0UW{iqEi]u&&V[1L^x1?-6S9-ySFn42.X(u:JU.GELu][PW^oFlopWVidk{KF*7a@v?C2u&aMr1d>G[[G?UL}9E^1J[):Gq=%un{}TUwf#X?De(?a1WhFT4]*t6U$0)B#50r.R-*W1vlYc7aUf-FC<=%vE^@Qsq3}C9iwFV>DHUV]iPqkf)WW0R@OA6kcgil%b*zR]YI*mRkGSDf.59Vvhxmkg#zn9BR=W+cpGK4mgHke=E9c<3VE]Fn72w5({gEOydBb8RzV57edu5<V-2SG2F5MUP+YY^<9BWi/9YKp]IpXY8ck/4$pqgfSI[@VWc9E6{sPL(swXOc<m)c}&MLs{Y6<FKBNNO9q&]}b0Oj}JnBf?jTw4bWp1Iz5FH5NZ7h:AOT^bXE3VPp928{/?cp)X?:c]-NLU=VbKj*$}@(^(v6zJ*+^:iy4Mkas#2gS>asi0Q+XpH!CS+?.)fuwrKg[).p)>emj8DNV#g.{7FAfjTxb}Zjv}imYyiJBXKjMftCF4-U}/BriQHCw{6qau.u=C+CNnlos?E2Em6j<fFq}8BmqcEsIUQtN!kklB(?Z^}oTfM}=oEu}Gf1BP*P4)]G..DSeD>sW$Sn[0A#r4/NaQ>LK>x1Mro$4Bp$KM#t-FFUp%mRCCs@m+%S<GJeiaMhk@k@}!Hr0HP8dU0GZ7b[b.GHwr^?EUEN:-VJ+o=gWxORSTBVB(CdVGhMjyaOz:PST?98vIb@nHD9#nV)Z%=r}LRurj3<ds7gRHt!&X$%-qgmA>ND%ue7yyb)l!l<7%U>qFblpx<tm8+c7qSiTRV5^KqQv6I5NJEPrWr=mZ><758@b$nIfflM:o*zAgFH)f!q?lCS/}lbw.yR1l.rvcu?!8+#Y13=4ObTpJ=+}JuRm7gU1%i=G3-rt=.l%I(gRZkBclW9mHJB?fkhwIz#X*iUfHc(<wNpT^hsPn7b)fwG]zTrt]I?tH@QdC&M:qw!*(<g^>]mirMyX#k3Vr2UAlt&kyMN$<A3<w?Z4T0k0A{bPdyz!M%D9CYSsu0KVyxLL!0c9Q*e?KGL&}b^jmMwiqrwF:3/{8en4K9O-dkPvgOs6R)X+.-F$H0Y0lwPKFuG[]yiY{h4FO9TlgE!alACJ8jkMx5Bs>*a=JGYJ3h]>3h9}EZ>q!Q<V0AsMHUIqzNDGL-rx-$:/LIg=sM3q.vBjtJ&3!*9G[RZiUBjPr>)a):BYP7$QO}y.1L[eJ.KFt&Rn:x#-XH$r#p09WnY47sin(oeXiAvQ{FX=?U/$I/.@w}zh{ghWZRLE)SlC:RP0q.%Eg6T6M2UeT:e3]FQ?!y.l7beQwX0Y%O9*a@>2#vw<UtXCO+k!A4I7tSMeP89%+!%Rz)m5u6.9d*YuQ-*:>-89oe#P>?=*^u}11y(s(T98bp2S&^3+9-q/5/%yxb6GUcd@nJfJwp5W:w*yUO$C?R}XU(*{ee}.mT<f>S3GJp.7$&sR%]^Kz}7(vD(lubNr+(WRC#/3cCOXUS%*5tTnlH^HQ5+5$pMcdYHAuiD4^j^G^@ZsA!OAjDOK454mXur6M#qL?0<-1[QH*xiwzHzQ*yr(h!.ZBZ[R=ZMiq/fhaS63Yjg6y}d1A%}8m.o8/PiHJe^.oM(cPVAG)GCP2<]y$4$&J[RxTx6)E&BPfg#XUceh$x:GURSnZEJdM5Gp}8Cvas&C]Sd6@p?-zSMIK5qZNa6Gk!c*+DdLAc4:FwTc:IJO=lW3ETO3!fnHi9T]cUibA6c^9a-Y>(UZx%*^t:ce7qVbci&F<o@m+r=1:Rbpy!qH21/l1)#E.0)}XhmLJZTx]<Aq=D-Vn0/]$q&M}shkD]f2Cy<2Dw3I5u5.^-Z]<-U]))i60vv:#M*c6Y4b=u}j@Zt)ga)m4ra8n9rmtER2@q*u91qOH9!Olr+M[0fN7hDJ8GQuCLUM4fD2OEZp>Ijem}}z4P]sI08DHayGPL?Ck=Kx#:J+#])m.*oWF]2TOkOaCS@UdSNoJXkXB./^1#C.b^[/TTq>S#5r?rTCMY:D>]1.2Pn01xu)G}QFAqE?/9p#{EiXvhC([$+AiOch*x>@qG7QKXz6n$hGPS![PtbZ<O88ivD5R-q=BLz(ys->N8]oxz.MZ5/ZAIikZ.]DLL5cpGCVLNQ!niK)4(85!8c@tdPs6kvvip=<u>@/F+uJ1dX3/Paz3Tz{)ctDVJWZ@??um^P?t[Z>X8FA)KIvl^C+t%gXb3q7mMD?u%k5J}>Zu!iO4f&HmgHD{IxG@}m+E+UnhrYl>rBa[fDvqs.{i^NW@V5bn)I[Xj-o4lr=xh[mto6yV(EXD)U%F}&btMB-1xepkEz>5]k9/W^]2uCtX3M-{Stx<xb!%+ojobXsBoB*&BSS:t2lWmFa[$-zi$U5uT1$*#GfVY!!31KKaV##TiRGwrx-([..34tSjmLEvaSsM3#%Wvkb6cCf75lnUgB]ukHf003*%N>&vCqW0GF&S=(f&4$Y!f*hf/>}E@*=rPDoi6MntQi{Mb5y5CJkESF5y{P2N$Y3-?p:^Im7A(<bm#2m#i)o4(%S<NWe0AFqhw7V.eErrZeY12z1j@fwNgCx97wL7vTiZQ5F8I:n<q.Pm%S99Xk?8)R6cJURwulM(=Y&Jk:A/w>[Y7TR=6Q98!M<i%UNU-jVro0$Uzw!q7}{XlYB#p{QV2U+!tgYUW*@VH::dd^potDCAp2lrW!6t8lE}a+$mh@8(Z75v0J2J5f2d0rgEaDp@>e@.>v(5/MHei%pPCA[-Bn@!VTxvioGEd@:S({}o?Q<o5a(}[(y!@{6$R6UnZXa2av6rO:x4#%*olfngB/B0E/C$z(tB7/Ae#R2b-hj.Rh:^Zay>vdR8[jN>4T3Vg0.ea+7DBs)-^vHD]E).j:bMI85tS&BHYV[15p8a*R5>NTLQN8q6@<my8zcOS9sRM&%W--olyeeDGMv>X}%10Qh=Q6:8?$Q+G:TAX)*<+aMPY56<lSTR{dRHr*L]zF/l^.h}s>SKLq:%yW<ud[7h&]zOj]fBm=dUOW$[yZtBf[=]DML#!?aRnEOvqPd*-u*:tMTj6^=e0txYaywoXR0HsAy5$9XMp%(&]>*LvR>-Gu-Xfn1j2BAK/RVolrtU%%7S@T%2fC5a}mK!1QBvh=wa7[(V{MvSeAA}&-.)t]!Vni#e07bg?h{6Z}^Xi39((rS^=0#>/BVG8ZfsOC]&Hcp)sAMLh2Kcn>6w[xLv5^9SKLuos!EOxOsB3]VGeAKDyC([j4g<jFatfM!Ks5P*IaFe&!mo3I0C^a[]40wv)91S<.ok:Wx7/BC.H@38R8Rx4{tnTc7F8(+#TD0#<NMo}Zv#$A>k*#zrwRQ2pADsrl-i1x<kpRPh(-)!2h0#R}}/qp.sIHsne]p1CO8SmXy%BWs@s]vPYUFmKwM-U&)Wrwi$TDWf=)srD#*]d5gSa/E7Rpu+-tC(sNIrYJ<<[<GwiV7E)U>{v./5HJc.$n<o/6xjQjc-{3@*<3yIz[{ow(}NkPhhm(avp-6mvG^T}9lS8edB$4(LampFF]8?fn1##LO&d%IVqHG7q$lF>CVc[37WUc-K?=yjioO+R^tWimteZ6{)..1Eb?Zpi!nxO@R/f?R*qV.+LsB7PCGbWLj3!1gn%f6aN)+A>Tdo3@>EyJmX45>#jZH]VTk<!H@CS]Ut#PlFXo1ljfpUjP+1pTel9s1GOEG9]>A-y.hTi}y!o0KiM(S#$ZYSy/sOvAC.#I+UXLeO98Hl:jgT}$ggd0I>WM)e2OQ*WPqc%m=eF]6UhMSA[->4GXoENN<^snwqI@<mXhb-}.NITa3L74<mPkI[H73Kf$scRH{]7sms42u&I>(zTPHL+yJDbLp5I3^WQlPiu[)4:Em=v:4}Aohm/P4^Oxi{$!DC@rz*=NtM9tOAZiq8Gu1stQ+#?9(Jb3uU6<U]Cc02EOXJ*!j8KlktpYM3J1}Z@9i}!w/oJ{TX#Zi4&sCq!Fz3vCHp<A4zhDkjZmTckD!JDJymzZ2=da+9(bh)iE6fbSCz/vw+rRuY{@8Zm%mWbbMFo[HcQMh<S#GFGue4q(D-GAt2%#Q]p9&QrK3IK#U^$exb%uw)L*5uX4QkeiL4JNpZQp)r7:f>Xk1b)/7sBMQ=Yr(RLb>h:ey$2.j>4d4^Hxdn&yv95SJj&tL13Y{zbIe2CJh4Q?Z>^s@(/Zz{r6B*Tg@WH{5.KMwHTNAk)bKV$YsDd]IJ6Q*54AbIxjqsPGz1Q^O$j+P<Nz-Fs5v&W]ak$DiVG#pPTus#Ae$0s!)gzuGVn{w<B.&id6DO&2)RH():zs65Hifr5Y+KN&xH@8Vyic6q$a7v?%A8vv(MhD(*pHF#)G/3yPsrTE:DzJwGSMf:[Q2T*ZDOY<xRUssq%%T>}tzzqa}gVI1n2PD01O!#$0f8Dxm%RzsO*#Hzw%6pUMeL0GuLN2QK.?Fp5Q!Yr@8Km%SR6j&p}qNA#V7&xHH@c%XSW%>Fy9P*s/IUwW}l<Aw+.3]=2EF:W%Y$t0OTg?T=WD(K0{X/rf)!IbiF5vtbg#e%0vvQt(so^m@Bi+IAXt50RX!h^L+jYSky6AJ0GpK}vBthZwmuPdS>qSkP&XKFq[tLeIu5]STR#a24p^mdc9/!m<{0XV!:YKr}WBWQ5F5&7v&b]S$IDb{$9^LW+rsSbSjR9xJN$x$lf./gt2}>^IdeQGMvZ*l*g:n%u2:IhD2oT@kEFQ[t>zSEEd2^&+G(Jn*g-92S6<e7.27.x3#>^VrW+{Nrv61bn:#J?JAkevQfsfu.QT-#k#p+%?]F9<F>yLtv#PY2yr3w*:(Z%Z1mFH+Ts#tH0QgVB&:nEA?IL=fMo.Z&Xa3f@M:JtY3e$WiMbh7DG=/a9{z)!]TXRTzN]bLg}C$OYy>gkljbLEfJUxDO=G>m8f.h5]bu-G8BX&tH2&T61138D*)/v}bGK/nXXzLiO*KXIYP&hRtGR&q3GH.U-<^3Za]%)NxRtSHqLnY8M/7IcuouA(gi!.BIb9XdNDY$:cLhZ=m8$R}tSDEDhuCzy+AG)[Vgiq+-40QDNAVGm6n>V)2}pT54aZmfav2auXy{D*Spt<2Qu-sX}Y1Mf)q$wsKS#t)j{1mB1BWso[N&IFC/jj#t@q/=h^L6s$t2&nBtPaZ9ReX*]3bI(v5fZ)RwlPFJcAh&+c95X4!w%+MeFb-@VijGOPjC6!uE5gVo43j=qp]skASs)YRaPj9Eyq$WO@p+:DNP%Wv9n(GA[8bI}Q$}Vif%TRXc]?>1BX:G/8z2&cG:Jc7LEZOiuh?L0F:#IeZJ^[tD5fuYaqjB(t0@K-.P7[s/(%HpLA70iM&00#jy%AG.g1rEI94QNN#6<I2k@!OqQa&$+dRt*Eq]GS!oKO.jZCrq^gBgfa]DSDm.G-iv2]p%AsT13X:CFfC.^ucwG:3r7%rkDS?dLltl*C=%-0BHW0N.u+f]O+wy&x)>wM4!:rBq&^vz3G/NXmNZu(3odjzwya8F=z0.mh.wA5mesAj@?Mm.WNP/)ew=W$(r+zS8Ulc+8e=ioR=T^fVUXac<*F]vqCfO?WWC!=mrZ%q<KqhK}Q2OoM.69Ws[n2(u.W-V{()?W5HxcudybVge9ufS3eCfA&uQ(f{{-M:<].ZQO5.xCb{8LPR2^TVjQ)<7!}U8+=<5>8nB4xUk#b(S?ANSF.^n(vmmyn=XIWbZ5e4(+?7s.vvXGd*HvB&hgwQtH&^/0Rureut&#^%W>&P44s=Zgp.P+(0e$13iTrX=V}}Y%y*#:O+:RsQh=wJCiB(ax-m6!-qfH[qSdn&ue*E/jgEdk]Kmz6D)^eXM?Hq$muPCa-Ntbyz(r){]pXC>/>3(.aQ@I0wqI:tX$bP{]Wgwn4!V&ehX1B?q(KEz/lT810O^ogZZu(::fOFv+?u9><xS$ROyUvZ>eJlt[TPGw9>)u#]Ur?s+.3@=n>QEQfF82FCklaAV*3m9!U+Eh>2bkE/K$%xWPG}aSYMus.lEDyg/$?XE]nFJ+ip5ehI:}b8&41Ary--BPheT[?!G20DjH2LGKBk6bWF>{$9nqPH4#YRa7$Zt(pTGXzCwg@]vvJ*Hm)V#fnEryaS6)WLQNEuR230%ZBJd9!a1N^ebbkl[xvcr^<oF>mcJ7Xsg-y9CS^vEk:XZ{QV.2wDB3COujp/+PWXI}p1)EYDYYpi%M-nE-qx8odS0)IYV=Iq0u2>@#IA].yK94$qt*uI:MOrQ8/wkDwumf86&l+R.C7:IIGLwWvgK2Jv>Ub@i^Ey#f/vs^Gl8/-M*)l!>s&!=FgfieS0j0)a>uWH7oP3*&:W&<G*8d4)Y!HV->Zx%5^6d&earhpy+P6Yx&Y0!hmPFGCpM):P-r)gHdqUVON5ZKQ2e!w9L$5c!J+c]>}i7>6+Gwdl^REev.ZJNt{Bu#^KM9trdi1=nNf]L6r9rW&7.gJk]JT}UO]TfXZSxLdRTi{>0kmOinpYH6cA7DCpdbo6YzlaE3fdgcBsNKoi2iQifKq{N@C:V!$8^%l%-lY71(jjtgOcdR(X7aQdj4j7D>1jK#<?.VMqbQ5*Vp@}68N}DGcs+*7d{l3^^2q)zvrKy47v%0msPEmt9ifZ5)hJ5Ptb[pRjvR0.T)0)0u1EPeGl=GFGGGc$eqB10=NtY6]y&QU-TvH]s!@*vmqXLq6GOpXgV+@XKb7EP0rSjKf+OwrKN^LV?N%ZJX)eO#5yFI{>k}&GU><CG*}F:S{xQ32XqJ{Iw0WeFmGnT2p<TNEvP=h6tMdFZxf@=P^uW!fZjGizg][VxLB+l2*+JQC{g2A0l#rFlGr:#Od6.c9-SUA?J>Yfv{wg1eT9.--m!:[fr4MZlT4^>GRH-b@-mF6X6ea=>v)MPA&lEg/>](rE:f+%N%m4A63ZHLZU%VF*W*xoFq)Zay:RwCDQU+Y)luB)FTUxp?UDM{FU+tm>E0<pZFc+f>31GhO8Q.0veXUJ5CDkR6u9KI)$De84kPVseZBr)&:cO$:K5aac{f7JbkYAhsZf(bPaXL/?g1@[%CRH}mwJ[1AK][w80n6}aFTspFRx64<>bX>4ZA<wuR:jj2cc0pJD}Z&BJqp>i%8s=wI1B2.&86#l}ut0lxQR:UM:A#tj68R(M{6HwUp(XTW[L(QLVmH}F)2n-p7TWzmDf/IwTB}}AzdyWCH]XlzKuKsdjio#L%xS}8p)Shu=TO0Q7}cIn{}CCE0MJ[PM[zf0CG7?(a{u[.y?nE=AfH7WBjgsIzCA3@D[srK{3ZyML{m:T6UishsaFwBGJ{@Z?H9t]O3Dck0W).iH-nD%Wh78xfCqK*N(*Pb$/G&2ZO$V613Wp{R?b/=iKYu*B3n*TI!juw8Bf[FrnpgYF%k$0t74J]%Ak3u^R!L&-yjJs]z@lZml9:-YWj<p[{j28(IFQ{w3dVmt=#.u&P&jP[gWY]dOVYCkv}Vf8E%FayU$S2&QpZF/A^kI)x}Yto+*v4ly1n[Qa1W1ctviM:%j?^Y0H[wly>l2c3oO.$-VC371C}PbV1@8=2gc[:Ej?n99Dyn}[vX)afiRIu5M)HLezQg&J.dS&#C8%?B7j92jGg8sWaG:aBzk46vp#vIRq?LWSc4H<8^KKf38#@GKJy?POJ%OV=GP1-try=#+i=R9ZqK*=urAf]=l&=lGL>O]i*5aB&Oj@XHtLO}Y.X@#fRgm$Y[H.v]RsdHZbg#D@x.P):#kBEJVL:-=K8!sKdmXHuR$(-VDs^l05pCS[3nPw!YmxCsu+Z9pM8([5?HZXPc$s9#n}w]noQN=Be@ck&>:OCA0=rs9{G>gH4.n2[His<ypy*..JtVFPteL$VcGb4w[*V:lum1gg/teBEYfBGLt92sRr>)7NhRVzQvm-dQinE<0H/ve!:zWU&g3!Pf#S%Vp?wLf!xks+L}{]-a]MV<?^:(pkufc%128uIMrEuU6U$4kgu*lQzBZ#{l5iN1JiiFOcH}+&ifn5q9:p%.QXFsPnJz7>(pO)IFWUqSo?.4T)cIMxptN!?Dp9i$QJq!ek2FbKQ82&Q?@^JrpxElg-Q!.Y@b{hTNtrh7FKqK@LPuM>SEq38qBbCiGRkbnKlW!q#s0i68qB.CVRV%qiK5AJ-QPaWYxf{m/}{Eb(/<wX^02MHy32+ND3c7=+:R]!8CEmE%4<D.Edm2ppYFQ<I:DGW?L1uws7{Bp!sBGa]Wp$)l)lCjCjAnfvP%LF&4C*h3[ZMzqL.{q<-?3]xN2bz6%ME+Yod][P/D5xhU}qgi3GuMg*r0xgYhp4^gSu!Thwro+9#CV&^WGgY:8itVFc?bT&bS14diwsSsWTDCX8!Ho-&tQl%mY#>KaME)FIQ%$kQL.t>DZ%6SK?7oM]ZxL<TpzSe1KjYc:1D*N[(?pna}:fzinph?iv>ygq^.y80.CRwTwF-*w:n?EC7M%W+JZPjo2U[&gU-lE=0e9U@g@HUq[skno(^uKpK+9z1jwFi?%L}uKanni@$e{Vdmr8m3Lj#S2QFl*hMs<9.+-j8t{8TXtpwt#<6nvumW-A^MX-&2DfeX)l]m@6dsH&stUXz2I8Bj%o@*Kv5fn}cO-i:zW{88*{LZg9(zZ%*1O$>eXIX0]P=)h16QqrGdV>9ONPgB]MjdW68t#JRI(T^N+pG?dn]tp0(D(tQbmgOjKOZ+=5U6@$JBgiA77^4MyTRdPDG3NNjcldj7C}-gu3W/4rN{ra(W*NKre>AM)sK!?#[AL6H^C6syuYTP0O77{*WmIfd!vMaU]oU0ZUX89rXKnr4u8$AFRy+!=p%^Mc@Hw02dDDuefD5s*#NdX8H?5hB^!sJUcq[U7JoG&6z)c65C6@uymVFEgq8!+sXTwIFgl$fRlLVe^^^FYakq-MEcTpu:C>U#C)NJlebwPNe1IgQ.bY1]r6XIfWmj&d2(((#LP6tG-myQGauE(K5@}6A0Jdt]=+A(Bf#UYFlTk5IiC-lTAKLtQ<g}j3CpFS$ic^KN-nI!$b%1?LNdUj.i9c[3G2^r@)Cgk(s4I.L1A2vBeWdFlW?xBU^1Vw0M{OWwe}xFRFa0A1Pz$l0p^7f{C%Z(^l?T=+8=e*Uh}RKAv3bS}LhBG/7<r%!r7kT6?L(}F*i!C)1.qYE{0obpp%Y{^R&RTwB2FajpC>(W3XdZJ#=<Dc!q@:Rx6?.K]i]jL[BTuQZsGMq2sAxdY0*MNB.7/NopHW7]mxK[Fe#1uQ>Hch/cB1!%=tDJ:xm8RVF}047$@sMH){6{B2&i+h4i0X@riaqZaLJyyc[JrYfTtC7>Lo@R.}Scge9aG}j3pC71zgZQrP^zRm7HF$@#b#<a($awbyaAD&3HCc}WIfUfc=x/M%<]6)@IAub@6%I1pTSD9Npys0f.3)l4vvw%oz9qr&s%ckG1%lPCR2C$A3AfB2xFj(-y:b0*)O9u]sY:HF^A&wX52}09x4A%]ZWDby20<S{aYtL#ZmiZ}S.O&Z=dkq27Z2?pv8nD]>n[-Ht.bv}k)g=Tc5@6<W[3+uueH#N6chz6C^C4*uN)<9#<=3iG1ULwB<9*f%po)zMbqMPBw#O&Q5{TtSsWm%ZzVGiZYdDXQzrD=$:]4{in5Bls/[]-ZP:w&8TottxZmWxjX]d{r<p4^zVvXRQOC9Njan.=pGT425hyO#oqqGk^(Z+WZ2zx-TWd1XL^tI[e92IY+-#JN[h4S}osnD11WlCHRJAiX.5kIp4.$NQk?/hETNqjQ[u0<pB&4d?-RkP*eK=3sC7IWg#?/du%A!x%hJYsqduk2$V75jdzgI]*1Tlzy@X$cnfM%*c:B6-8K%o@Y:7ISY7:-tc%/(FG]R6BI?wB3.@&/zWMTxUA::B$QFlZRiiqvBiw!{IB%U-fIYoUYE*j{x}aVJ)hyqNDw}g:XmtWx#(!Mgw8%!WVOK95FvE4pjP9:yE!([c8=TbLzXA.iui9II3.b[GhO5Z?Nh*SPq4?iH.x-N=&<i#o5p?F9K^N>C+0Y9^A^%c$XiCW(-VfEXwOmxDIO0qcItu{8jp4Ke$U-hw]$/Vu)K2Q2AEV#jCgVKGA5&AKE{&wfxQ7]R}AKwUaxcCs$)<5dChc6(#T!eM}gwK0mC{wAi}]lB[$nriP0c?G5.(wdaHlx{@1BL!.a2C6BG5tytA3*^C^o#w.?52wYmHh7P3m&DH!YD1[^8T=d[}#V<XtIlC$Ho(13*mLE$hs%RXOCk7BfV:ZiDm&fJ%c{plnZ%s.Q>uTvD]5&XY3mN9[%!)M:ZF(Wa)z@I[%6JnyaxB}Su=3FGv8-B=r]W<%RB.yLj*1=2/>7Cac^*10A=bm=GW]/Q6d?>x}J2}m)]Ye?OKhSS^.)mv^zYz$5Cu/LED9o1qmc<$76(cKI+VqO?{XJ<j>T}&m=SXjXAaq!bZ).VoP<moZrF/K.y<ll&@Oqxq&hkduMq[C:{+$Kx8#lCk(B-c3-9QESb%:+<twZ+^yS5!zBt0[(2kdJHJ#Ohwsw.UJ(4.J>]vGbjZW>wWV0%@vJ{(KoGW8TM$ZLDp796@#3B=aAI95clGc-0&E1@Cfq!(/??{.S1hn^JE8LUqw(fNHVUpUD*v(tpX[NA5K#e*1lQ6#+tye%$g1df4:&)=>}wpoXhVEBiCB6Y(R3Iru[RA]m714UKHxt0(k=dyzs?)VK0Q}V06#17ZY^s)RRa.qGgdDe?bNdlyuEL]:MbgshCrASvz&]TGwoEa6$%T}>lYz?aK#3d}(q2ivBU?!>*ZP^p02LoNWKbxjuuYfPeH!k2z[28{1Evl(zyt?nfoEtl0U8{M!+haB9gO/5C7K}ylY*ft-f^U(e^-4y>Ir>pUGn)Ws{6Wz>4!m7>8>>njD*Pi04rIksaKLe{/F5zu&.$eo$S5a:F#TIl>qsx}2nx7tkEUuuv$h]!10J*wnr%0Wd#ho?}N^&v64fS?s7nPJ9=$sW>tfDodxqc>H%T!lHKQFYe@Z%rbV.r888Ms8%CxX$)raA:<Fvjpq&%&6fs}ZDX^o!4>@r5}uwnkRBdn&}W)L4qmO4*}UPl)3!V=ub[L%CKU3/mOEKf:6G}(1pgHDAfC.3&+}*0uquWyLi+]Y0lBSxW$%Y*bKR>{&0d4[D=El9@@WRe-dB!OUNY$v-twMUe#7d$BgzH#t#biPt7lW$rP(PC%hl1n9)AJc*O0khU<L?4AHd0(KjLIwS[%{>&V7w&M!wK+(Zw9WwE6$)bC#WuO93}J>uVC$q3b2QQAqx20RMRNlD8SG3wF%eFvK@S@:L#uVep#L-*%n2*Yj.Gm7-1!#2fKFeSDAO>Pi@Ng^96.uW^4Mw-o8C@E3MOVpOuIZ**4Hq/l]Ufcw9yLV1v6BNSA/PA#K1}9z*=rpPnz}b:)nE0Lw8LMx2njx7z#Hh-OqP%Ju-VF!PdC#}p2xA/)H&A9@gUSXMIEbDJV%Y^zOD4o:R@HTIHyq9tNt*ppG0WxgE8.Az(mLTcSI[d@d)A?KH2.Z@?lX6Z)iPG4GD[O>%sXsJ>S41Y=n{/h&-2fc)7jAF2Dmy7j0epS$6B$cT:Ei<]Wwa*wZ5(nC1Xp9lzYv#62uIW%2!CRLr<ApMUklu-iSx1665^ipk2Y5&@-Of6/V%du[%h4*z3VFWR29O<gJ:epJJY&aiv/Gj[S9@yHz[]mX.@K3TF5S<68/rIRI$)+?0(4Y7MuvOK1qaXxJspTg1F28c@V6R8{R7IKVr{Q?Qy5-x-o!Svb-bO%-vgoRN-G]yhi25(WN:BZ!2u*#?BP=}[{lReRCk0jemkPGv.1LOtUC&Fr6a^SI(.]e-+s6=PGAWA{^{A(C#+tupEb$8L2@Bs[8NK)7[$+$B(lKq23w!%h>Y)4<]ppO}Ra]6yKejJhVEnM8s)Wc1xHqajH*{(iyldaRB5cwFW0:L8K7qun)#A<.qOJct1a5J@)n*&JX-:V:ZjZkC/ZmpyIRF8.!DS1herFJNAJ19Lq.)2PyYJ>doHB$M.*3v5u6[HIiB@pUA[q<5h!O0V2J&.w].jG?3np=V}0cZV?6:TEZ[O&67!Fv.K(A(BHrVf.-C<v)pCH!Dc[zg3.Wj3dwPYVk<L2jM*t6B%2BDM$BaV&Y(sW%70dbzKO}a}%A]{@p=!}iOmVakk(2Dek[*.&Q#@3gY%dfmD.?Iet96Qo{YcVd/D41#TrzfaglY3nby!Se@=H=-CL{s#hU:RR0Dw@^LuzVIz]9PyYqWSW5NwtIfs>*%mN8m!K@g8e/EGJd@kXlnYvF?lg6l:[KgJ/H=0^o</cemm]^N!ZxDHcmqA)jd{bpi4OqQy9/D*4tYwN(%Im9#n]7gE]9#-RQZrn&uMB.jB43o}4XNvF@P>C16:gd$/KX2u^gUqq!=oZdLqU>+e[!3gFJKzhpa(QDyLK}[C@T?)f57+mA0lkySCB@8Lyez}#rJoRD7i^S#v5#%].xk2H?:h)Rqp>wIu:joriNvM5{.H%w4zT2FeB?NT0}j^nCy0-$u6p9VQkQ5gx^x[r@U]ap$*iUqk?9$g9-pXMmIk}aw*+7ymM9M-Wd!?ONXaxwWFz/8=/NwQ^PD8w?%3aoqa<4uZ8?vfH!WYFKp3l-coC0sh@&$lYx7OZ<g%*%Un36t7:%gYfDiu#6Q=5=Sr{+:9FjI:W@c2!LOeO}kR9uiMeopS0*^qDYozD!rM9x%7tm:pJpe(iutzHVMT-ZJ!HQgH?L[c.P2gYnh7rT*eM(6l0hDS7BF$^Xz*opJlYe<}%/xM+b]W3=z0h^OkHJ?5PJ]0M}eU(L-d7Gv@Xcp{?p0Kj5Xd##M*<Imtk?6:cQ#o!Fmgp?abCQ:an*IBLHD(HA[p3aD.=EP+Xi:LDuNsywuh/198}{WmBr7BOD>t+3Tp<Xs?-8#t(Fe%xsF<f@x4pk<@npu0%:ttHFYAjwoZXJ5hTyR^&N+noLAGPlk^gkZqKUw)}dCq!&*UjhivS:TacBC5%PYp1i#QkM(Of2(@[Py%K3=apDv4M0dc1]*CdE3A^O41If:&Pu2[5J+Cx@oYFHdq5:l]:@.^d2Hek42Jh)-x9wxpn6O42t$]z8RMeqA%v!A*A65EwiqIkH-Pm^GPSd11S?30yd+Y28#o61}MB=e*was}]E$&O5UgR92yNQ-8gQp!^Ds#Z^Jr?]}fDYAorqrTsSWu8h[ppgeh!^%5XCatl5B25X:L5Z*r<s@SMz<ayt9/ToLYAA:nj=VpeshQAXxb1Wd9&VcGF%>3ItluXN1J=c5c41E)MT[w<7YkOnz%1ZQ2w0yP-mkgk({7P*$WvE}lkbcB(gBERt]c3]g+:j73<iRbrhWoZiW4U]Vw(PmDD<u-d=*X^o8:5Bmxsb+DpVD%LMa&tySC1ZI@(]L6z:T55IVp-?CtB9RpP+6}DNQqu^{}Xy}oGYC-FTWRKwNUg&(#!>t59}q&SH0aZ^&{R)G>8HCgcX1CSrZg#}Pq}8FgUtOZ%Nj]eL!jjjV(6}P>DEb$D:z.tzQ2!YB7=gBf)vQ-58.KiNY$0[I*Pmd5r/Asb]j>2MBq!L{]ecNW49Js1oIq0<wei9Lm*QLnTsTBI.W<<8Wf-S?TxZ$0F&4xw^PI^{bZX)CgEV$w]YB<[jrravlR>O)qpYah=vyYOS+uw5vV:f?Q$h6A5qu2+>:pXSA8C{fA<15&?OMnE#/O@}SdHsKPwBBt+jVkmoE)uqqXgtN(QlZ=Cr%eLsRT!Npnh6+9msIgZ0#+nZ4cWw2ju*1)i^9Jnv<0IP/m+sK)W(7?!8D>Mmtbh=RF.+>o>tl4z4{oA!P4+Qq6:@If(C=V.SU<cNY(/giqqFH0j7h9DQn=l1PLE<M*V&k^U(BJmIPMjYWucl)w}9n]?cA#[mK9gas]s8MLQvKh[S6i$HKZ1rCD0icDfTTFZB8x3EIMMaP[paHuap(F9EtlU](Vx4^=c2Dw}p%oD%y!aZ5pqo={G5D8Rg!R=rxNz7m.n[H6o2oZbs84JIMR0<]A.%eA@WM=:kWmxVltGYzh6Q!nET2^qS@!EL}LHK[R:e)o>H%Xn3s-z0QLBauO/]Gu(vaJIK+ITXEvVf)nHzC4B%]PXEaakuU:)jAFXzE?etra#/45Cd%b#J3HEPwb^xfU.1&d+Tp8Nh./f?n6euAj.w:/?s(x/86:A{InL?gw*4GZCWoW+Rwlq3<{=MBJ]ar9S.ylcU^3R1^>QnfC!}{vpAHM6<D7W^NC6f(%J(W^E4W[45r8Ob=MbNA/Zfq[ohK+q<!d(8tgJFgV@5%&HS6U$4o&c7?n&w*#:WyF[pfkhUxAr$yf:XM{Gqms9FTvK!0:RnAmLrhtOQ-b4Zio6re[<Wg=zf>XJh8cA[a2%ti/NQ{gB}axz.#^x@ioGM?51Rh$a2gAs%5haM)Rg{<YDH(NpY5vrE*YR?<$vGbpgaF)>8^L4zl}Mi73}OcgSrbT%f^%XcM%lxi%r8PNu}XaBK^CCz7Mu@m?wBOD)HgdWytvFB!fiCg2wLTT&hWNaus=GP<6hs?EifDipX.@k(5y<5g?CSeN%zGA@S[}!-u.7G/n0)9qG2QTLLcBLN/u&iFJ[Gib7:()a##4:Yo^YRqpl=cb&Ys}.rvQl-W.r1893^.obhf+sZS<Dqs+V%IAfe(l=]bv#AzTNR}8rtKaP4eWHi2iDgVY0ox2pb.G>Q+N]q&8hFq#?NTUNX.$4YH#{9+h]?gIpilVJr6YGeM^Jq.KLw!aODezXSdm1)MquNt+}LNbmtG}n5vo!-!1>97vl-OrK8!md9eQ=3iYs<rB{1R9)>(/%{wE5dAcnEN>t]w54i]TiPM#*OO:G^uf7}7.]zx:l6L7x(&u&xib&stdXBJHS1I4#m1)z:4[)D.05deb=>ZmsHJt+LZhBCY+CI-IWk[FTLHJq<S4vonP7tpwAQ.$v9<@Fs0g9gi$fae1^^c5eZ!<<!JY0i]C*nSl!TXBL1A$5y^3!sHm/{X^PR%+&9SjWDB<Qv=0b:ii>4wq)Mn<0Kl5UHiA}&*f$C!ja1^TO(JDB?Z5}LH/g@Mx=S9W%VS^z%uL>i-:QD+TK{EjL?wTH+wc[U+i.%T/Ac:Tteax&6>DX>FFCf{avva6gtN7VrsYRQr%[7p.q@KJrJhpa:KsAgAU&Fc^8nQ:]1$NhfzikP?/HYF(lz[o=+@K<6+U[(UNpZ0s$B7Z4LpOCS+$jxa3&nt6Fx{umG%6UMxJ$YW:}{+P+1D2Ug-0qF}EVZ-pC/{:)@zE8mQs#Ohp]{DUm:iOQGVds-P)GHytK+kP]b^=rp5*J&skhjT2G615jv=<bRaCvNtpbP7$CLer?!Z81pUuA#S@Cl/UgGaxfNK.)<WXP1}qJ#%N8*K+CIgzfcPz]XUEx89{sGuur8Xu:x/=FiBP)R5fW0dWL/:wB1D:w!]M#Wu%-Nn$q2mem:a<=4M&WSu((({bMPYOb<-9E^eOh.j}QtYwFj$>o0CXjz&Y1T2p*@=y05I(NdybrbZ}MpZx>=N3H#.v+tRPWH6^b1S%wG.LJio&E7d&-6umWN(pnRkBd4<DI9lHg<eT:wm:ve3[MsEX$tmT.3#lk0%(eUQTX(aQ6T+/5DLNb*vs^pYUKilbnQd{sJr{nl:q/eBlFQIO?>[ka8=1[SwSyt(B=26UMT2d#SvL]Bg4t<[LBL6Z@)@D}Vm}9Z%Tk@^uB+kDE@)P5e&G?h$2UV@]&GH[VQWRXSsLzWpqA%h^{MW}zBwfd3<T*p^781]en03E82ez(c8^heXM:1AJZZRZvYI&kgPP]2^t?nQC[3BOEt}x*!:ja=1pq+!0%-@fYzfto%:F-DT3}c:gSM6S-H<%hx${FThwYLOxry<&(co3:oO.D$5okm%JAF$bm?52m(4aD<*fHAUk[rt+JCS1J!ERYWr0xxR3d9(KRtTJd:ikS:AZH41+2I&+Zd8]OEBZxKxHX9#U#xkKN.<t>W4/nzq.E@YjdUHHlPBJ%.dLnH0uc[v-IgHWKccY5h)zp9+c8HTvY[]bL(QO3ZwA8#Ji4hg2[Y3H(07kV(}4).*R?Ofy3mC(VH{=GiHWIePO%OE#=?/U%YFPl275t3oUCiiaBVgHWcU0RG4X-wD@U*Vpb&>X${PD#t35C9k0%nMq&b5BrVCUI[[SHP>POCBLqmYFVwZJlYweZ2Fbmi#>qsF!cTdHGAxq@qYm@o-LO/).oT/e1mhJjQ)?!mS7Byx=6R*9CY0oivC)VkH=jCk^>A&UQ0Vv1^[FGJYCv:e31NQT^F)Q{-t@@nr6L1^a0$vk)npZydc.AbpfTEmOwmOg=4r7ae*xd$>y5}m)Z9gxv^MO9p]Z:[T}EL{/vBu]-I+uuX:en[G/gZF.#FmO=vCrSevkYikn9IL{u@[=LmDsU=h?f?REUi&8L<[1wU!Jk1B>[bBP]<-Mtj{30IFEGZDO#28N{k?fn^jc3qnzgFuW}MI.+fi5Fr.Z8djXVM?RAQoHs8TAyNZ8DR9o6*j)(S?2xb&LW]r=Rl>D8.=Qzzbi2h@UwrO0LJvw-q3HNtM@qS$mWLcrt$?WBx]lYz$p{jin?QfSis7(P>r0y/s7*49*WaV/*t=Y8x<5&2/E+5DqgU[]S)gtB&HxUDoj91$x@5W)mc4HY.crMR.B=TL]AQ2ym=e)[O2<NF}TOp@WcvfE[60y}T*m{HosoFt3*90=U{GsFdYcqqo2VPQD9LbG]LU>:8?Z3loyExbG.AsxB0$t-]=mD5F(rLS(=0@yr?JSD1vmo5rLdwl9(5/FlhU6#]&Q[JRc9h+}eL#J6j)EHu/p2=/e^vb/Frp*j5[Oi(ZBp)1w#LT6}g^k}#[T1ij4Hb9^*E=Qh#NuA!g{?ba}9IoRZW%r}31U}&N?2xBRRduad<8w/.PzZ2vn)2M>Zhm*EFJWUKf>MhJ/7jN-S3.fax*)1YA8ukYxEu}c]}gMXQROg6z]EhF2&{JIwZ[bFXlL@(Fn[fp>&6vCqj5)lo/NzB$:-:Zu:x%XCdB16K[ha(<654Th}koqBzpj}L+C$94rv(k{@Ayc&khJe0XkZI7D7GE#}0ZC#sM7VuqGEW[v)5gZICQl?J5G2F)dumEmc.D+ay}R]drZ+]5{g(aliX#FC+9{f.8BM[XNh1[pp&xIUhNDm3vlGawzPk7/L18W/3L.-l/L&F/c}jazDx@w9sN=={pAKI?gSd&{(%9X1RR-BzJVgMjM++}g/9pgMzP*:^u})uKEmFYOPmz.SZU:(o4]e2V:G2(8z+bdCC(cS9i@6@L3HbU@J!}wgRaJiWKx4?z]n+k1q3NtD4Fwx!l>:46h[c4/e>)gnPKOKyYz-)qj]AVJQd=*9vz>OZv=JyBMG&HLwL5oC.HF2ga7{F1bW^Be8/F6aiKl(6S@F!a/273.F.XD0y]hW>9H*Q3#eB4dq*=/+uCe9q8W14Fi!GUl]j9}WHM0fy@g29gs)kC5[M<vgmmx3G$@QJ}&#vwV.q.7a9qvRW)9w>ba{m2iy?:Zw@V*2jlUZ{92?MYavnty3}3&g0hvmns4RG43XNmKk.Ssd6S/!uVO3NQb:ti@./xYh>pf]#vHHW^$1GzPb]=]9Pj6a#w.WMi4RzS0Kw#45]+8c%21}*->-2P=eCdaba}iAi^TKA0jlRpOs!We*2O20QLe:IOK$]!9iFy^8P]/*R2bq}?r28M+7&MqDTVbg24+<OT/+B5N^LPCp5R?<cA9GaAT<>PxvX((1]?@fIj<-qBbvV&55^e^Nis5%ThZMvxyo7Q=/4)4*DIuM?cLMZtiBt1g*4GYbdKH*yQ*O^I3!@z/gg=:eR)e&iIHpoVD<}Z.5cE65f8&u++UL<b6(fkKZ=%Gj4MLwX}-lvi:!n3PT{y1C6U!XYUK@U-j/^i{hssc5#OQB!4)uWUn5?eGK9@7mxHF78HhwusuAp2+pTXO.XYTum4CRxM@7%@0)tJ6qSxL->{MTxv[oK<6A8:N!GTw]rjpOg2*.g%[K4)!G(#$T39a^>b{xS<y46<9gZz!bZL7@AzZo@7M}8A&UL1!z[oNE(Hrf<-b4I9D^j+Ga>a%JOxmI(TqnNV*d]4<=uo>LBbLc3u@u36.GQ3w7lz2vhS5&mDRt&C)cnwDVgsqiA]HTe^:}x$}yZ=>u.2WcaZ6ux<(!i?ThM9KZt(u&d)S<!ZargNY5TM#=IQLi[p&b2<34J0I4I9C6AQh0%Y&dYAoD/s]Z0@3*73aJIl5DX*leCRP/J9]@Z<&6@qEJP(RIOD:+7W>^47z$l]X@ZOpYXJ:w^Kp}$HRi1ey]%bo$.sa^wrf&k@kh$f23RCJbC08B%DbwO[10:]3ToXX:F*ZX%q-(((Gm}wsMd{.>E%rRR9Mvy&3Tu#7PaE!1iOOtQJGRPj4J&$Q9lcr2-7v<!YkF5vTB43HiwEF/V4<0yqsK*]s$c6l}3u#aXNFzNX.di9/$QQ-3h9nOMsY36uxMB219D9M)#U!a8cuEKu^#D.dlS:^t1FwP5gKzt0pIPU88o<I]:HJ@&]-@-$NC.aNd2I6trZK(^K)&{lyT=GD:Xy9WSbEO2:]@QM(Ze.>vg#?.AxQw.iP1fbu6OW9=&R4Tjl9&x8hdf+mrZM=[JG=<2djzDQOH3*ikH%xJg41R[#iF73:qN(fXK1$^F[a:c{9!xMd*tLX:RQ^@#P)Ux)h7ga[47Ax}?o@7v-v<dvjqna7Hrb}2v5IH6OMTaW?U<Yd1Oi(gBwO*0ErX$1?azqXvxsn?]8=N}v>a77Csa$T-k4}e5-+Jdf{%9%?t{-3x6{Z%y?ZPtcpux!{kRhXfGY.<U8jkg4AI?LnLA0L4&^Q%x]ks2=!)6NgwcY9Rbot$3!g()/G.*=eUg><03zcGof?qN#4?N.?7>SvTbj8ci+)<LI/Gm40xcodRiOf(0]p&qu^b2^H0AG95*-!@xm@7aCysX&ed7FIll3L.liH]iZCP=MeRqLDYPmI]!f]VZwkxo^aBnPMzzoXT=/TL6OYD.<otNhe@4X=&ye8:SF7-U[>h1tF.C(5n5TxZ)X<buN!^C7O?X.ZDGbtiG}@H5D@&zP1h&i:+.Md/Ewr=0cJ%K0VS<wyA1AdsPwMp>J0w{z0PHCjtKk/y{WN.TEr#oZbNFAM@d%8CfSRgsXKjivs!WA.26xot7V06^i[G8223H}@r?C$/u]*9R@e#qcrJ)g{?vh:owr<S!3RqP**wCKXie>N-vka09ZNy5$7W9ksaM:]LmB{)#G4Cl99zY=J5P36*dO}>(V3IVl&=&7k[0nn$D.u+bMeSQ<[P.L)Y#$MQqT1v>!F%woTgByCC$O%J1TG(:%2(dq{10wo#KNBZ8kcw2LkS{rlKvXI(zBW=1VgGwq@$6X>n+cF<mI]K0+HUr%?XdRVLE(S::W3FjJQt6dJL3b&l#fbW+WEKckAyy9wr7rh:uNBKiC<Dh]k6>xcvQDsDJUDU%X]XSq&>ccH!]y8o30u=4pdJ(w!G!vVmAg>NB%n]p3NZfM8y?jSDTR>DnwY:3fN&!kF[LjWE3xR7$rq3R/yW:]3qeeUnPo1h?1b7lVDGCqtrU?N[@$qpZk7zAnS@qW1#gSDMpCqv/+qiH##)bo>Z4!]w>JjW<(KpPUhHLMp@!m6XF&G}}/Enyg:6qzfJUf$K8{Uk1UW$9hH]:JXGWmXlyqHIsL9eNTMC^Z>&yToIgQHmjJ}=N>AeSA4MGHwRgtl$k$&=::<i5a<55s$Ka&a1@&Ju82K]EUJ2DCp#(mb3d[RIBzYAHOzeCkW=YT2lzZ:Kvw[)8juR>gcZS.g*](5lGJ8[cct*2eIO3L&Ca?:C3KjqSlaq]+l6D0MAgNlR8%Hs88L$}S]*03D6wX:rbnZ]-.Wy8bywJtjk$FzqmA<Wiwmpgx[R>75Ggg&$E>cb]!NUHf1^Whtr+6KGFhx&LcAPcupu@+IpaY4Ea.O-q:[@31?HGGad6A&4i+brI?m6H3mV>>HN>RJch]SsJKiP>q:4!Z*R7rLx[e]fVr<>h6ySizl{xf-xKfX)SR85OK/T#ZLY>h&p*Gfj(o-U.lHy.i*<J/Y+(q$T%V0Om=BH}-:$4J2Tj@zIk#e.)AV5B8#c.nP3>kU^-^xdeN3nCdczll/El<ATZjDlheq$r3pzTrP2*#P0^13P[KSQ448<Q0oWyIL6<dY0zmk/4Z^z*I+fh<=ewQ31(z*Mf:S}PkHSlEE$9c%saBwRaUM>6.#hLK7oFdZTP4$[>]Qf.H3Cj<eBPw8Bc=5y!kd$l8]B!gRT?ccb$Xc#R6&=jezPK3!lE@[fxl*WkWJ8w=$s:-pPtTz#&hp&d$O+5mggntQO!lkKXk7WNJ1d1ZQ5B/OVSPRJ@7h$#Rm68[dqubHfDeaogM[[+v+*:@/OHU{>WaG0)c{:-b.mMI9R%OKq3JorY)e2ewzG/e}JPzYO))vOK!PrLMa!JP4D:a*&#7QkUp#9kVKRw/BpiHe><wzYq5y>VU%m&c?f2vDHcAEay[<*jyoz]pM7uCN86h$7U8nE$^zCUNa^6opq?n.b!Os[vq!!kp+!j:AQbRi=Q^P$}uvJjI+h9i-x}BTJIS!Q:wL%Pa8J:1pQn>DrZ$9#m#0!MvYn22tCi+]#Kc-jZU:)KYZ-{D2H48:Y0S!Y-(Bb.15W^!ODL(])f0c(9neA:TiP<%L$Cl%)<Fw0VbLF}ha4ZWXc:L{F0Lo<nygn5$FQZ>NS{mD1&QS>?Met:f7:2Z[hGTFGZVpAu<a3%zhLYHyOK<0Urru.!9C7W*HO}5uQPm3:hKwv5^=H8::iJy@?O*b%]ju>oRnx#)cC.$bA6CUvq)SLa{6z*AiA?(/7CTa]3l}?nht@VEE-<iiG8.#rP@y)&ipVdUsTJkcqh3]tt3MtE/-b#yIS.]A{lI=1Qv:prNw<=[GDh8Fc8KB9T4M)Ke+k)<1e.m<*=$BKR9Wk6:C^Lw25DFS5dgvG%NJj7SOs*J&}DkFe)!=ao1vdu!9%SGyaIEr/5Y:koV5ZnUza=.*E/fdDz@z7c4n4tv{AC?xI2B->854@dSZtjKTw0Kbu/%Mn{Wj[6xNOq?T<rDy.1DZ3OKxOe&5jD8YjE3q[mg&pP(uIQ35]Ql9]t&kg&u*EF5aJuk^?EHO.4:pJD+7}vkup6b9BPOEc%X]25mO$^TfcOmr^bi6CdtJ=eM@=^ibv}?F:R=<P.qttow[C!n5i/ZK%sw&sMA@ze%/>9cLU3CvX2=NrGH4jVE?yoE(Uq!1)z+D5Ewh4U(M5Tzt0x&tP4e(5izdP58:sqie:xaV+NukMhSU#Nq[hU(Ll!Wk@{(Fa982wSZfd2?sE![]Yt<+sCSU.e*}oYH1e>9{(>D*C/<)S6nSG:&HpcnLAWjoFNDga337{Zb+1UV{G%9bjcNxJDg6}R1^6ZY5Xn&w1idgi^>5L@.GEg6=]Y9I?UkEjLuiuClk>/z}l/[4}J9Pm=@NY[-EAA%J8IBY-E38z-.T7Vgk:Whf)?HNWn2JQ+2x+69$2Jql[.3H}im4O1ne<kr<q5S396Q@9!6rt+BYc&t3.L-Vq6C9p]yYSuc@HqI3qK.c%pBcmTPo=vl+Cr&m>p=oVw?((:AXs[lo0n+]$#FJtTaC]42:-+CK*)NER$m3Q$E4Rg:B@M]H-3dMSf:fvXC?#G5j}<<fNsC7IptLhc*1}4=bza4g&k8Qc%ll>=D3?xuoqXhSLFiPNQ64Q%5lYC$=MU3t=0S(Ra5zAz!0:i.v86XSv8z!orJ<dMuM6@d{fyia!wYk2Z?{sxK4(TJS038.N6.Yo[qX?3T(BFB7O0W+)jM!r#^2U.Y>7F&OCY)tmpNsYb@D&bX(I@PFS=U^UJGg^?D)/]&m7E/1-o@mQk=zax6*]3m*CWm!c(FFbiT+N&lyWHa&:jwnY3&i7ly?cxGkTC8@t0g%$rKQT8m@bH}sv!.z94V}ngV#5<4iS!RpY<lH<f2Snvvl=GSKvU]WLbeINpnJY4k])6).>Sv-+xScR)Uwth*Ir9rtr&ewO*zNJ&&E2edL$N:yt5RhX6Vm[{JCZ5[&Z.tdDPKODhrSy:gChNT5x2s5{=L}{h[$X8N6cZ{tFQa6I]IQf]*8jV1B7r9$IjG<7KxjkbBl2GubZ[8Z29GP]WK3wHx:P.*PUgqXsB[K<Gi:rxtH<#m=z$ms3W<RX!#0-=jSG(3!k7$3qOGPgF)X{V8=UmxNe)1PSBHin]-1b2C?j/uO+#@fKi6aZzMkGebaqac*n2M(Z9q:lziJIa/TJ-X9x-M6mZ6H8wKckX52h(b9o8*wDJyP+G@jw[hr/A{}<Gz>f()2(<O{8^jOWt(1MofdA^Nx2Q1breq}*{)T2Jf#$<ov2DAy=]0vIW&02C2P{FxL:/hsLChFihVGU$1YGSAza5MY.Qt^UV?&bqzye2se2G.qfQJa<iNThEIM#hHLRYgLEO6iFV?MV}XomMqcm=XTe{3{!=Z/h1%:W%Vp&nVLtLwaz=j44M:J[gdm/X+KK?n2OKGHKDQ:kaozjP25:$yk@L#%L^z{DqU=S8iR:g.9)=L<fW:&Q]^sEw6AjvBhUfY/9uXAw[W#?%an*sgt-lBQ+eQ58?wtAAS{0YavZ3Xv8/enzuxgdgut?tye)6bu!oBup.9J$/wgNuPJ^@(I7%ugsRjxD&pTGcW(*^btH])EonUUJya6h=K}2N]/YFn952f2Bpg8/3Dp$9k/LJp{/s!XEBL8OV<F&UJ7Wmu20=4V3e^a-^XmXiB}DXBba-Llk%l}+<x%WS{u!C8wL4(ki6WGdySHoJ!Y#srj*7CpT.QUM.H0-Qp{n}O]mW}[w$?yj.tR+./hb3.yjkX%#Mze(wl?P3B{pu9gV{Wu@2l0{CL{-xm5#7J/.S2ieqsba7t>&tm+C*EsSENfYW+XCfrKyLLeRxswZrC<BJ4r0@6+oXdI%Z>1f)p9EW=xVB<+(az<P(/4fp}c/!}6<3BKZ+x-Ry5^38HsBm(IgIYP6B)?QNYvOR>v&2}g4n[iaZS?.?5nth1Z[K{sOn<88y.o.qHXvB)trL8nNCd]+u$lu}:M3wO!]yMYgv?&}Arr%dg%GWL}4wqoci3=xEVkk7y7#x9^*>Eqm0B3^6%21&98f+)B#bb[KGA&><2[Az&IGl+s5r6Xh?3HlQ=ZmpIE5v]$$Ztipq@a9.<H.y0)o@4BcHbqSL+OkUS(N1dJ&}f:%IejIWRLQ(N4-&=N@Vqva#]H74SlhQ+*fVpZrc{8ySFmp0TM7cp@957[-+OUq7j4fjPmJ=?)z4@f&K8Ep7:rj&4*QMJ?kx+.Is9F1Pl-na%!Xmwc-=:Y1)a-^$vGJf45Vr<FXyzu7QdI}Q7s4tY95GeZ]*Af[hUq@Rs?#zy[8%b8peL2#fr2WyZ]=K?g#zh81H>gx$o+iqtV3zEl}H+jWoGi1fT:!K>O8V+mtQq]$VR1y9g5KTewA$P(?AHSPeaE0-NLx3e99*u16x^Z+070i!Pb23KNWmO^Ug>:SV$3S>={F:ASQI}8Ge}=-%d.Mi8}G{x%0CkT.>D35!U<FbKF*DCv-E)l]-ba9l}4)(ZAp:O-pX0iLMg7+j]i$<k?/l]cjO4nTREhDi7tWU[VB4LgnelIL+Pml*P#TSt#o2+v$iDPrdGYfvFWCd0Jxtu]8>}HfI1KWMXx2M8$dAWiqao^I&gK2znBiLV:Q}7o:ad$LD:oIyF0Xe6$:(hm/.KdkDzMhF<cfw$+=9RQzInLQW+8kf]O=[$p%8C9e#96bQVBl$FV<$)DPIw<cyt.m?e8ac}+=:c7EWCrc/1UVoIlfr7?P+!#bVcn+K@^A9T5r^?A+w+H-bG{Y$VldsPZ@0?0F+okj=uu)TqS@I*+v/LF5>Kj/Ua.k+R<(L1Z%7H{oO:(7>qR49okPEes:P]gu6eWMqriLFc[P1Mis0M?%zeuync@K7sUO(49(MJTmj+cHm9X4bQQy[e!uh)*@9?eN(lf$^gwwP=(lPCNF%>F6.XcY*k-u4@Yz:6sH!DRwA({B3sFb*$nFKLk)FnXTD-P]$>xD2Bo+(sn2}rN?GH{(V+t5fsOdqGErGd}5=Jlq:iji.zv@R1(}jsvl$p{S7hgtSs!Cz>Mwr]W]ejo3K[!2^l8{V*qmLcqBNwRxDR)Dh^fuw/4:6>FivuT=mbDo2}(6davMHH#0QQ4<KY&qYc8vu]=kW4eZIKqE[rHKS3y((($O1GsTp+><&Xxp0ziSXw!ywtEftaK9I@]XIPqaO<avz8<3&nH(7+Vxo?fXNd}lQzy2LgmRF^[#j5i<:]L5]1Wc/fEyTJd*CJ=E9]=T9T+%&JVmQ8F2W:.[6E/VAfhIe*aJ#r$(D[Smjlr&@GeiNZ[@Oom}SaPkWnSB!m[sIrb]2{D9h^cOZHGX)OHv$s/Si59JUaysXFW7YJQY.^}uI5mn5sM$C7Isv0/B:%1S-UVatFRBv3<pg]y:$+tOB}NfAkG?30.4g!-@7=KT:+(z]g3=<.EUwFUW-zOs82[9}/4Uno)%}Sg!#*kTA/?RButewsCG84:$D3!0uzK-1HLs7OY!Gc(DXZgS=FEdN3bBTR%x6lv5#1AF<PUX}yL(US1tPtS7vci(ee}1TmC5tzcnaxusef-a)&KiHlpQdFOFk)OfXrGYZutBa4wO3F9)ZH2=]cv^m*][Jkn*/C>Bk$u<kCRJ$UOlH!#.n*Jh5yMH0cu@E{B3m@@xt+A*%9xzj&1z}s1ZmM?5fF5T9pOHIrrh#.V)/w}?YbQH:r3tQ[rXDg-+nBMEzhCJkuE7OP.s3H^xZGeMU/+5{}/F<(38Q30WbHU#P3*@:(lK[b<N9c@*[e).4HHs^pl[y}$M*D+RPe(Kr:.sDr7@fNgIz<6d&XB<0qZgDgCN(wX@&2db<V>9[@[T4cX8FAlp<InaMSrxwPgT$#01o&T%Z8cYVR6]K<WU$wwh]e9f5xfggQ74s:GrHuZB]m%X39@9[b5XbiI:Nx(X*rh4uD%1)ynz<vLm.fR$at&Np4[Nj>Y!RI?JQCZ])H]&tY1nwz]*:>@}>qmKfjN[}@GvQ^+kIEU2w8*+ck>C}=G$mI2fmJDbv]qrSp92%znX:Sp^p&i[ImmARb5sosTiD^Hs312sXodomMc-Gef1.iZmYT0[=op3#KKd#R01$ItT.tg$MkslN}FMCJ#/CQ>54uUJ*r1IncA!>@a:dLV0hzv$!<ZouPRl6TR!mIx(Trw@@JrKM45gf:Il?i5Xv?s%48GI#jo<l5z[QAPa[&48YY%7!{C/H]^xk9}@hw>D=5-<92Kk{.j^)j[YrQ<g@4[BJ!a?0VN[6MtISk<J-:(EwpLy2=QDv1oc)as5YX4qiV&O?zW?a)Pq:21Biz5/)YU+%)#3rRr%pOmRl2LC2&ZQ5yB>xXww+ou9(cO&!Q@s].W/{:PnFy7#V^(:2lCPc)lnFcoA!=nE:Q?Wp1DR3[=GDo^r4rrRqXOS&1^+%emOt.9#P[[p#imIkictjXRYoH!jzdC}URslVl=8]=4r{iuVh54Va72AXs^@g5t&O2o<1(g6SZM?%!Qw1g}d+[W4+60)>xDmJiet4@&#T.SuOBtBnW&+qmPsLcL(mtTYIi)GBTx^S2*K!jF$j724CeQtR+xq$YHI$8U!M[C-/MWG>G8j<6]$6I$se}E<$^zaSP?AJil1yeb&V%tA3gr[D#QmD-s8/IVN=MPV/Tvc&DAMquq#axWtW/NAZTA17BwfQqP6Xc.}=ln*h./G]#GuzA8<&S+#8r?J%HJ16CLhcq596TRX8I2R$0D@XfuV(w*@A61NPuk[t8JSj)BctLiNK)5pZn+FG+:=w>x8>&a03<ZecgNNI]TJpD)0P=DjpLn@Bs-%<nk0*9q(jK?z[C8!h+:QC}Y}s)[%mxHrlEdd)yQe6bLirQ<22-=14@xL/](wYQzWv[Qz3WoeZ9.*v@!pjo^.<{V>jg!3oFVrr&b6^yWv=eZk*}t][0sw$Jx1IsvTiVltpw<{bh>=o3?W+zslP7evJWlE3DfAXb9iSEmDQE0Zn.X$d#poqk*aQXiOx>*]?o><&2.E%ERf.+p.hb(O=ljPqF6ry%@HLdjKaVC%7t->Z4UMK%u):c[>!Q%3Rs+8Xn}1[I&@zLn-&q{W&%n=NH-vo=T)d]!B(xq8O2eHhOAskiIUvgB9wq^f%3V:Qbps+@l$?o91#C$Do#hJcdO?6!QL%u2Em!5{x&V[HC9r@uKBvSvA%n+m+fV*vM&!nzVI[B/xQQk.85WSk[hlqrSPu9XxUqLXH^bEM*!ny%8KG)x&ef[mqEJ5=f+Go>4*Uqxm$X*-N6Cl<9*>s%]4fC6$rJ[NU.PhH<sd?Zp{9}IL$w{SiZ6C<{p:!aQ*D^6AACRZCHAF[p-T34gK-n0PeYn>SwV^-T[6Ki&?a?9VrDj)<zpO-b]x5N/aw(1jFHZv&(}S>CrkdS:HmI>J0Pak^0TxqNGhK/pX1*c#+dZW*X4je640mO%wxFb[C[&e)Ws%}Q>P?curyDEIzZYIY^<-V3.5!z)4jn@ylF0liL7!V=fpQUH0a1O-JjzegC3vo!6@>1teTWWK.dHP^G$Eqb@Ig2J2s(PumZyq6v3UC#8h.ij(E7FGzdBlF[g!l7Z8Nfd&?#=+L-?CC!:/sI.Zql(H)>bM4d9FBl04%Kv<L7pAl7kRF74z+g5<S/kmDY8b2z)a*p0cQi@]nhLOx?bkwBtp{{o<rGmH:1B}:[b@^t{KI:TvM>yW3yqF0M^6X/zNjkw10+At8yJ<!Mol%ZZx)[eJN.l=)s3-JzZHh&A0{CHMv2k(l{t0J]KIleC:pJZ>XJ5N1ISm{)X8o2oq.A3g7S$Noq{1+->s}whQz#T!!r6{ak-Tt4+>e2?[kX*zO7wtw4#w={#JWka:*+5lq$q/lXLtv73K<l5Y1oFAtnOer:s#QbInXQ(7Zrtpk7tGVu^^tR(f*3s#r^lIe?nwO!8qdh>D.krnVcq^eXS{$oU-[^?%=R0r%pU+T**4arNK2e^x5e1c{b*GMvdKnAA47jjxpNLJ&gln(E7M5a22v!hHwyO]$[!7aIbCopXLyph7z(S<d%Hf.lYI{z5fv^:X]EwPrcx^v]M/t}5U5i^.sRMo%o}sV#)e-IJCTbl3]7+)ZhgUpTwyimMlP*<Rl1bJQw!5t#v//xlKFmH#53%-YLyqOOCJ&NC5n%r{!@-+@!&4gz5/R<SaS#R@}7?^c2]tz0Zl@8bWFN-}kZ:rOnS?Yzm/oY$eu{$Ll0.tXqwLer876fhv1AL{e2oyiMWufKtGx&+fLOkgxf+?+ni6f}t@[x917f.NW-}%9iy.#1J{$L<D)ay$>[P}(uXj^soG5=0b9hyAj-8uMrq3=mqq-g]6bLj.[#S*SA8e54e<9wql5(jqF7>!<JqrXmAN8Pu1+e2p%E@XE00pA]$[1R8fVvU-$GJ.SZ}]X((({b?-(X}G7xQ.tPimisLvP9-C#lHUZa</tF0PoT#69quGZb$5FGKABCn]lNaK>9X+#Tw9n{cB?T$IVN}kDC{mCK52@QY[[BS*1fsY3<4E5ru<H(Ll1l^PB6tCKet+a:A5*o&O?hY/LFT/lB1qg&tPLMP#I5E$v=:Az}m!D]qKRg72k:t3IW-vi$qDcE(J{KZSES5i?WSzAnO8PuEsN7Nvm:H1NmH00.gcXR-G=)8?K<6Mmj$pNxBWg%z1uEkzl-Yw$j@q2q+m&HfxJg8Z*IhCe}l-9{7jL4Dx*KE]CXJ9L$FHf8o&f.kJHa:>6vMn9H}u?+v2]G(:cLku{5EK>8{dCq*foK!enDlT$<BEbbr[4){=D<>9UvGu1K(vEnLXUz?wZ*Fd>kiv?:><&>YF:[(Vkx>}A*AR$g%%D}Ou#(YFyb7JEq}}?}OXrH(G9k5l$Xeu$99b!HAYsrcUm8xco#W8uOUsso$>zd./dSt3/-$b2a)qNQXj+K.cvNb0$#kq0S5Gx2BR$0cWRFWI^ZyP:o@qVC6dw@!xI]P1=dZOZRUIp.:P9+HC:W08mSJ><{}GuKyye5G{6ZuVZs:L5rp:Jqn+Z$oXyv##rKV!igF7r$7Lepvsp[^Gi79UFwEQ>s+6oIoZN7sPTA<-:>cu7DJ.!uS&dU0V9RLbUwfCZU(Qj??@Ls:V8fJYuV^b8OI(QJ/8d3sSPr]v&}5q9Of+r#6ux>:}BqVQDH@?^mRGLD54IO8/^PyQ2bX*2g<Yxc=W2Etjj]QuB+ExkANW7>J3h*haOUZ>$mCU1!TCuH8aqsT:kLVqyL1?YAe@h$tsCh*6Mi%$wPQS(]$x$FAs&B&/fI3iZvZF+rl*O$h*l(Fd1PccfvDTRtw/-O^oWRBe<O.%>#[Z1fjzUI0{eua:lXGSVxWl4RuN?CSFq)!+57S6l}(y6Rf6Hw3*kbLs!7v&Li]sl7OZcF0F=eznWS{O$[izhXcxR<6*]wXLTXYEWq]Dd@X3n$BBVW@.N.@+Eq.GjO0(aFaD[tB@8.c)}VIJueHdJvUL0:6WYlUVc=FuJ>tx{.{zO{.+=Zz6!.Wx}wk7]%n4lrfAUUERF#Qu8o-C>0%c<hsWPP(p$:O#Ty{v#H{PG]%SZ:+z8c.K.4!uMax!O8^{PRH7N<13f2?3zcN.nSC{nuNwdSmhSC$:qJ0dH=x@uVE>#k.V+H0Z7{1x7^L?Oj]h?B$HgT4Q:2#9d:Qhv(SPZGy3C5gV=2f&+MAVm%p*cllehP3aobX})[AMJdE:jS>^DmdD7rM2n8RjIKgzfwo2$CQYxfyz@OVaK(&S):B$#a@HFpC2Og^Wb}):ZWJR7(sU{dQZKetZ)u{$Uz7bqHR0CWjBdPS4R*h[t&9u#A0Bugd)Wu6I+Vq<w2!0Nc/OQI1Ud>i.1u%@z@*$3GZwgoV)fepilJHv{]d!pq5>OXA0bg+NRPc5heD74OuDh(<GBM7#!fbEOu7L7PHPP>*$B}^sI#C2Swv%+%DU1@0l+AWZ7A]i:QC#ZGzK):H1?NEnO>n7lH!H9=H)1<A(4S}%$sO#DJ(})UOz}u^Aq8TH$YHW]a+yv/jY(LpoE*R++W2(?ZJ@ScA=^!j{%Khvgxs<dHa$f/%?[BPg2xCoQ1[XcHk{r-Ow(VWA3zOH?#--DW)4%tKAuSIrJ{[j8Mak!/Ft-a)VT9]s/HJ9!eh$x8A7a:&fy=&7>cT]L{$XL+T)f.Ve)<E+wAHXJMz#6(/bP3]Hzpa4w+Xg49BTW&bT#e-)x%NOp?02s^r[gjoEr4Uw4ChtlPL$nqVmjrtYzQ$Dx#Nwa?[VTRZt)itw=N@17:=v[mYhKaZ25>szuGljpghT?F}*gGy.kME&W<[e[9&Q.(mC^CD:*@yQl:<Jf!Z=aj6K@5k>5c@YZyyp}BDcO5:QNQl>^1qTZO%!tCzvo/n*u#1as=7v+tCj7LBii):y2f*Y$Y64@#f{5ie]^&S^(&K-x>&AQTrWCaIaI$}iMlB7WmIRv:s%j^JTZ-(C{=8Xg7(n{u0?-{Wh<glp(e^PT!sbsvlDMzS#m.:5V[h-E>FiM7U#bvFU8EE(6pTbC8Op8}EJiHM=53hf[+#OAj)Tj]WeDB=%Uqc7ENv6SskB((z*O@TYBZ[e9q(+{SMTO$->rvOGfL12@Ey9i7(+E$>iMuNpT-5$vMwJnO]k^crW)J(Q^Mn*4!63KhS/ru2{/S]MF6LSR@f0fS<[)iA1s>^6{En{n>$BmWhJ0$reB-qvd&+}!!J#{V6lrGewIb{5RDLkr=.pG[V+GqEzjvW%$8%aNL}A-/>]pfEk23H./@iOVh=x/X9FE-}=lJoF?fXa<IX[mUl%7U@#<-+vuJQ1AhC:xf^aeLeNdWC!*jlaWJSD3j&loVxKGNwTstJYm=6uXLw8oz-:mnjD*l+]*.V.XqL>c.31^Pm^)h.uG}SaSn-@S*(+Xs2NW:BkiczOldL)lMBkH3uQ}0vClIw<(#:/%=grO]pL2Dn(.z-Rhv+xYY7}{>R{&aF$D{)^n?zy#mqU$YN-szv}^$(-O%AsNv>vT#*8br$?W2$DWC+)d4<m9}Z.Eu9?LAo#oZq5IIF}CmoKUk]gkA-?Q<d5sS=J7V??kxiINsUcZA6][IL>[i6^uX[RcZBBW#3TP)3ddq>vmJ(lr*H=?:X[@Aa9KIs){NYeD(&wd@?+lh&JQHbyFa%90tIPeEAw=Q}Jz[t97i%jEwtUqJRLAeV#E@VV=U*^YtVMDoaTB-31}wO*vJW64xq$bvhzq3{Cj-Hkxni]7?3{?Skd=MTvW&?zvLbekhW$:WFk7lD4Gx(<sUt(%JSYvDrxbRtby-srVBl[t=ek/UTV+n.wCYM7JkqYWUf)sj:V%V^1[GvUU^MkNy#NN%/K0@ebfwetq0SDR^1r]:3h:D{24s%UG#v#ELWN{MhT#oMXpbIM>[N1z3C)xjm<2GQ%keB*CKfO5jQ]WAf#JDyYv+C$%3r$Q*I!GSR%[Szn%-)NMQsXpX8}T[Mx+5E4Bmn@KG0z*3[kQ:21lr]-AnOars2Zr+$s6aLsm@l/w+ooSkuxtk<GI/=xeJHnbP4Cs$}1aBI[&wRzRt1o-jLlV:#.!tC5J7iGSaZvNk5ZF=gQU=PrOCR$=u]ZtY1)UsgU}FNT)96OCn=Y3{&]NTD<Kaap(j65+9iwWzuwLyin]%gM8qK0[cF+9{Swq%Ar:b=z9QPfs{M-<f=P1#r1ED]Dk[KvOLGqW:HE{+pZk>N9p^fRv#B8LKt9{cLUy!p{FTr/YF.2K{slB#li+c^x+:<O2/{vv[yQCOZ{9.tcnNfPVoE>M4ag^(7D?jakrMZ/gOm8>F(chwg+ft=q<wE/-11vKsz.7{Ff$oK1W^enleV$4eaN(F<@gbX7>y2F(Su>VNtL@XesE775Ybfn5q889WT92Or!&r=3]y0DpHUjBq?nAiK4[3QUZ<M7k.=}2e.Ed]8wgL=3])E^LV62gju!47x(K*d>nSjJ%0i5WV+LJp!.IZWLytuQNgzYq0]@:Z<}zuP<LGZ=Sv8Y/:>Cw[F+8[iS4/Q*Ez>{ue}3k$NzJ&NA2@wMB-1jsL.zmJ]<M%Al)Sl@aRjc&?Xd>La=@5*9+)ae<[N!i!wA)>nhX=Yg5X{sM/eckZjYQPX0wr)zz3&C2z]tcUVF09Q$vSJz4d?2]bxhhEBwB%%gQr/S?6xt%?Tkg]E.m#d)g#<puAD1$]h:QGmKaPM*C2Pm-L}xURy<PJf62pXNts-tTeAcuL(Z&pMWPc=y:5e[v4-O$hw(:p:@3x+A[8wH[1o.(P@WhH<{3#ES6UOsRO[Kh^2K)@-s+>>DuhD4wW^Bgca1>Db(sx9Yf?]*&tWZ=zm9NGOeY+:j4H2V@y+/bl)I8AZm^8JiA+Mb^Q#Hs@4<q%w{8!q#G6hexPblvzOr[Y?181c11/JV@Rq?p=O<+EPc]1l#P8enY7zr[f>AtB-u<0?4/fR!<-1xZo%$>TW:YtDXwJ}errvJr$mcjFB1USrgkBKJ)&GQLK[k}jcUNZ[EL&3X63/kWG@PmxRV?>b-CACa>P68.^T.53UsR0J)7k+DNc6k.N#^6afVV<1UZWlBn$2WYMORbbfG%v%mw&:SBAhUZ4{:[%gQ}mc[0e/Di0(WAtw)A&RfdxDS.&bf0EyHLIn:$#ZlvC6Gg>PR{NW7?FeF/Fm3<KP6AGSYsh[iq^]1-NJ}5VQ^OW]0VzKg]F>Q&}o$N4)+*=^w)PhYiWwp$ai[LjhizICP<U0}IP.ij</}pW=f699nOw^6vm?3J+^C5y^?>c#O/VKa{7H?oMdsYuhdEN&&TaWW%oHr98S2quTGyU/pZxPv6N.b&fe3!0WuZu?3&QG?Doc#h%!*^7v&.o^4B$B1WGcax@a?#<MV*X4P6IONo$194>eh{rBt.+]e[bqo{d2M.C]4}eXBQW=!0e.?}nWMjepOG0HpIjSg[^-2e2OdF+b0Eq$>){T9tQ&$P!cHfmoJ^^.Qhq[>4z$NN(t(4+)(pOl$.nm0D{^)6:Fz^5f(9<3Z-FG0t{L@-XH.:PL^z:%q/}fRjo0!8}{coQv#8<l!G/C^PovY]0WN7rKpg8YkIceAQ8W9K-rK5DhXlp(w2]>K}izsB)QNpDE>RmaZFfL#UM:V4>v$RJXsW(e#7<TaB6#LjQc^V7dc(/4O&ixEi^E[Sd1f])G?q6i6A/%E{wmISqse^&msMaf7sURMEWV.3>8=WL-RQg$AYU4&ShIBW#Sz28dy-eK*U!%[=!)3+?cD]Iboe{JI+t$R<I=7G@}g@58zdzgLOo)VhwOfk/[wfu/-$f1M4w)l%%ilFaS6Q6Sg9<IGUBQLy3:I]g{%lUXsCViy[=e^}26&XBHx(wH14QQf8/cxQFw?fw[JXNU@8yxlO&9dAF7y+156w]9]3&T7H/@WR.}xIU#Yz(>[W7<Tz.hK#u<RF=^7=jw>fR576b9UO0MSo&$8p#U}3DPGQDZ3>]:X(zh/mCj<On3^-2JDR6EI7!G!]UXKW4$7y7LNgdJNeY+npaw+<V%SgP>(C(q3Gx74YHJR*[{bBh5W-fjf8#}nI*hB#<t<O:FYw3L2mUjY1df2HsPS4*Ec0E98FXbwq%ci*OZ0k1rL8U#UYjJ:84B1=jPu5}6<hA&bc}&x^qW6/e.VPQupU[[w#%[yx=Ym<V:wb4K?Bsfotwvzp:P.NN)/AG=nyXEUf#$hr1]a?:sB=fv]]iN4-Fhjq6>>&b3&=iuW[9al2z<e%uP]APEX*gp>12u#(7hy%s9)coSg/i{w}!{!d.T[GMICI}Xl2-og1}>i&4He}B(YSNNK<O]7r7/ES$9(&^d:DG]nwcsk}&(=jX*(tQIsGh^oCp3V^Fh/:?Ib#Uo@a7<K{o[<xEGE&XPu)BQr8>CUJXekvElh0Mg^AzPLbsBiC!&>&Z=:@=lSy4!2q!P<E?S^-I^c[!ExqxZ%)1H0fgpSth>$3Q[ei3Hv(U!UCjZ<CO)Es:=m>R[B6ro=#9RzRX5>qbO^ga6c53QdO$3k1OR$<hl?)6TS9)=%CrbfD.8r3rs1#k>sZxD.R$v4YHv3!#%/B]O+09EqD15x6#TQlMy)h0sHC[@Y9V^zpD}ifmlV0PTyd8-1ECu6=OIGfkuo1MbJEF:V1)&d(#N3RJ<bCMfsKTi.xR}b@gM-DC^MNNxLUdW]XU:wxGkq2M*rwwVnS5.Azh<eaZCCq?>F8[3RreI:PHneYk-IfzMV3&@Eqe2lhEv&.khrZ^Fb>-r+<p{c1aTqqWDa8>[EpY>I$@H]646CgYZnR(NgpBiGk+8.EZybHsJkr@g&uZ.f[!X@bB0ezZd+q(#d4Z9pS&96%sD&l(c2v(XH[8>WKsjPuSXz{hB)GFg#QzBz%$!ZW]-wg7fv#aHm=-Yd}Ut?CzEN9AqtV-VtK9WF?Zj@2C%.DYYu}f]?e[(B5K%G8A@!E[R6iP8DO6tLiV?{Mn#1i4kAZm!LE7lZ6J4FwM/9S$yw*1:a%gWTTXavVUlr>5)a1:?i4nvmgpoRgVgHk/}W*@pg]x#Y#s8#HQ4wiC(^#kb]+tr+wUakFPB^Pn)F3z>s%5uuRX=-$Tf4?[.!x8IMhvdvulB&]Lm=186492Gx>M<d!19s5z{b@=.nk{1AAlYoG0}Z9skK}Wly+V]I#]eAb}jSGs1h-51:S0tH(L+Z$4m=3G[!W<s1+<<{EicaOhxH$Y:{M++SOn@ec-$VP>evba!p[s?:oRy[^9%z{!2EPEG])*tyzka{))Y?=N<I>W=Gv@2A3D6>[&yr18:Bev2SppeW{EZF+jf.MBM7sN2Kj2bjJaW?k*1.{=JQr{nRPgDa6<[j3vKfhyWn}-nA!RgSMx0jQStWhyp6%fl&u:)tfYQT{ENY5K90<hhw:j7!XqC^FU:g.=eGxV))NkysDl#!bI^lKKMTG$%]nfZtZA^8?43T]M(hrsD+iXt%?KI37iSdS=t@+<Rh*NP/*%Z#D}*5/MrGw*SzF.rSwu5v[{5Mo8U+>xM9P1!v$N$1MA@$!0I8KYrvt>fI.2zVq$aSlOF&NKGPj9IFX4O+/85*x&tCV(.>B@<BS*%6$E{c}Ak{PF&P1cD6v}rHX-F/jF6fgQmfuOiAv{F81h(Bamv#N^rF%Er6K$(DTO:NNSxuY-&>X@69:B=e@eGhEf*T9N5TNXCeI1(]8R4h5l6C4WnBOjy1SMTVmi)9Q0PJuOF22<Sv:XpL@c0&Vz0ZR57bfQCj9qn2aqx&ucg)0m5!F8^oBN[%d+Pn-^Jr37K]8xI7:DJ/[PTO3cJ{m9awX>Blq9<<M]:p4*+0I$TFxX5d^8T<ISe0=b5mLLY>a!)Q]2Q5{H%)fe8&{B5aq3w=GzGQda<-Ul.v635LAKQ[Nvd2R9C6/3FFNQ=lAPI!OD4hycMG.(Hu3#r5UtwXjb1r3.mx@C{^fg8?.ex1ZDDmp#TD7K=h&Q5I9^k1A4*wcPukT<[agI#36n5%]+1DWdBn:I2SpNW3)i%G359p+#2)?<OKCIef6yKQs7Rg39!HVFmUJ1RFvOjGIbz3tnNrx#3b8x5T5$pL=pdR9{S-&[pO37bt^<8ch::r$4zD/2u(i>8MR]^sJs+1^i*Ji2.6.ytN/-f<nl^D7S.nN=vhk=qecp*@]AFx[ic+sP1j%bLx)/&77gGG<J{XpS{!uP]E2eWSv7#n<i.fMiv@+rwzwHc3Je>oJi74usr:n4>+h/fk5v+WX%s^ii)?w&J<!9chedL6gw)pL#%peZV0tg1Mp}d5VxB<Z%U6kXK%XgaB=ObxW--!o*5ITUOt?VBqVX*gTitV#R%l<MY![T#i3$#u&XcIh#([d.JAC=BkQDug[Y.?GfNODd+}JoTsBs3Ka.M&NPwq:tK@[Vg^k?ar)R^L{+Cm*Uqr[?a9Jwc4A2aowiSr0*N8.m/9q]!VpIA?2HHIduWS!.+CsaUrXLwjB}kNn&l=H&:H2L8L}5<!1hdtVquvQEbw^7DCdB?0ysVS6VPO7CisfoOq^JO]rJ{hd&qNTmr/0c}k@>pz4z}:e<xvv59?df@V4$SkpsbD+1@Q^6P2%o{HMzAt-V[&[m/[8-%NMZLOo]7g4hsFjwoZ?:WcA)kd9-Ch)HY5A*0Z&/%>HxO{#N1@?5?Uc/NBu6N^MOZX+l(z.T$b@>OR^+#$kEMR!e)1!RJywW^qV29^I[&i?n5^GW$Yfg}vXPd^MA)TO93JE<^Fa)vi)P+tgwzQKPp>=$X7VLbC>@5rlTESlk2g(@j6Y/vGAR*u}U70g5dF4B$5EEZG7T1%j4-/5.4%YlW{y/nXdy2j^i2]^.1[dT5700].#aM<wh$LR]0w(tJJTovZxk%Qkv2B[33S+a*5U+YzOJ4>TeDCAmJ#?Z<O3H3*%cF^HP>MkUe)3>&8-nVvQ+f(}CH@(%N}hkl=/v*RmYBn!l6V]*-5mE-[jd$rDMX63&skb?NQL[zWQt^P@:R^Pg]!Ncp!qid^/(CA[#vR{*L0z@QqDr[H+lj0V3i7g(jWm.B0>CbQ//kMO#[A9n<g6%d51j+HK7yJ=f5-is0xLx{v?]p<}q2#f#!6KT{r^Um5GWze{McwJf[atPfVMiubm>xh-Z53(gntq]Sjf@]Z3&eSZQ)KUj(W7G.-aD.G%%2gF.piLFo#32!:1AXXS<.jwn/:24(WBL[uI<19ae}jptEWYcp(R{G7H5J)@FW)RpcfO9zJZL([kn(GPtqZcEFUmg[Dc9*E=^UL5JnEXQsBy&mFb0yz@HnTHZDT?ISgnE%kQ7/69cXNkTPjF*d8(G<et]5n)n)P0r&p]qg$=VMvsU:4[Wfc/K%kH{L9adA%!zGKbiVfiTpJ]JILpY(tM@fT%QXp9t(oTdJTRPaoBD&rK]w[ZDf60+K(OWLOd<<JXh(Qxf}j-lp9.l^T0O9#9]r[!JrpO$S&dl6r}16hgY%*XdTD9fr1?0+s%d{sMbO9S-75NIA56QjyM{NzVS?vFbT0W=lvglLy]mK?v89Kz(Qk!/7LeB5WmWZ?*j<>}ZvWl79T5Ry&%C21?ZZFxDcAOor]J1pvS5j!+Dr=#zA{60pwPiyV}:8<k9ea78lY6yU<nE]Y}zjm.>VYTl8Q}mX+fuolEO>)*M9ZhWp(Fvf$)NOl]VMwAsw1M<>*AzI)f>BD8)9m8^ACPVYEgr.sj&A+dl^xO@S.K:Y]5}?HqvfuNMJ5sfvQHX6(8+W?Op+=8rf^ar(oZ(vH6f%7=Sp7dqf(leWV*c>c!ET==<dqM0q4<5Si]3$S0m7g]bzPtJN>!Ogk2^2?>Us{Xj%]]ExLX(}4}MjuMW3kc[[ZR!3JXBh!Y)Z9qP#IKH:NR?WuDxaVtg8R}cRSuShh8#+H-B3ppxMuc+<PXqh(..h{K}}=/kBUq3x?yDk.bzClzc%(:qN?B<eTWFO#*pJF2b35x5Y99sv}N-5-+=@apH3b#KT:[WN+m}lp:]%:iXO89m]KA{WADwyHux91#OP+Cs]rxK)4+pj+DZlYr9M[ZH>HlsLZzGZqc(oZr#czT:YFfM}%hD[8Avc1SEg{-W4Xrep-<f9!<TW0{j-jf?Bv94%Fu])=Z@u5?b=3tH>-kICXPGfJ>*{9K4t]4SkdPMBwDYS+q<^:Tl=Drn!Jtn218z!>&A&]Qkbs0zY+0DN:51TQ:!/ZJ%C-?ePAeDql3SK#E%=Wos+7u!WG3#vjW8#vK!q+ib$y[Cm--tFN1{CktY6P+(RUi-4RW<}-P2IY4(*x6iJPv)=8cu<Ly}#0lxbnAJN<A*Mk#.1e<nq#CC8cTrENfPN?eHLYKhXnR=SRj>xbV[v4ETf%<NIz6@*hxjSSoDB3cKk).0:jK(1oFm$9I7NHb{82<Qd/u41NmoEJo53mo*APykb:EqbwWu!T8Qz$FwZ(>*qdq9n2nsO8eeC&KxsXXsQv}jQR8B@PA50Jt8Sq#sVRJIs:02rQsOxHvBH.r{OL<^mW9@U..].GJ?Ti3(lihmg@=<8&L!JieP?rJf[+Lx-)ST#AU4Z<C/bcuS:wXl#<Ki}^+SxHd*#DEzv)4q4KUpI+&[!@1HmR($*57R^.jqm/g)e@*t22Pecp>u6UggS0J1lf)mpInCp@N/<oQW2uGW0bM3eL}@}]F0X.O*4HMW0tz(oWw-&:r@.)G).O8QJrHn/=%*h<HKoOZe@=jGBeiHIk17OBTc/NNx4dS?bZ*.5c:du$GK}:RK&##I0EUR!as5p}K&t#d@7Z+pHo/.yapHX-C<^*]t[Qh9sovZ&:p}rd::dKdRJ#ZMjR^bjze5T8dY!:zN:(+M2)zgPk&$I(n3]uwr}M%qXjYlnn0yxbR)6G<M$Gs([MjULVg$f>x5{)nL>VGfOX5@$c$d{(8KXSt]dM^s@:NR)tSU0n47BPWJc*VL<Fn3ubsh#8e-UIN#RM*oIZIghYQ7+ocoDHKw[V.SH/K5TDtxSaG4ol2Kah/X-$S..]3[yq6Dfqys78x31MyRTw0aRG}EMiJD5IlmFfNfA@Lyci.5X=6kyY*PbO1S7PHUkT3]pDT62f8z}!Jqx>]i4nwk#(}??&wN<Ypw?W-G<QAX@$tM&8H3@N=fS]XxPDHcxo4}Mr+lFX.jc*l<2uiiT4prfo-<?ROiAN}bGY+kBQFD@qE^A8cGvkW}SW53WhR7JG-=.jVy$q$Uq2i0Vy}5iHD-W2PGY<QlSpwFH7=RFI9L?vzs=amwPxz5rE8MEfL-a=oUiB2Uq?6LFUOE{@KzQ2Rvg>HS&4p>Ov8UU]za[a0&X0+S@zD6P}*0g!-f6BtW3)xE[2}(:d0-6=8-5yX+D]rOiBWjPK1bWKosS}SO/N>%06vbjAjm#h^SN+l8YZU$DG=%YNQW4.<3)@^ZM^$qbzTqfeIiJ3tCI/wJU8gFR6KLr@=AY0TDi4r@>-yX>)EH?dNL4U-erH/.NfU^yd]h//XF(5B7}=w.}YUk7g6*>w<O{&fQY)-BH-cf&V=18lK%Dfd37!-Vn4WiCH?&8=3dV4nw[$IpVaBwJ.u5a7?JCRpEQU-Ho3s>yRl*h:ixjer/+b8FbaJ:6Xf<thrEuoON(]0)cw7TPx?x+cC[Xwax%SQifK40c[s[Lg^.SMtmH$U{HJl5]eQ24E+tU![XWwR>yQ0T7v)Z?a7F+A&qeQoS?Xt$:>EYVnsgxG+?tcX.FhZ?P->^fv?}M?Y:#jD<5u8cca{i$/rdk^Sz46-8.<Pcp$J?RN9hatF>5y%yjE/)FesUN81A{W[4{K&D!*iytcl)D3twt++qvq>hHHMOVsjj7.#(e<N$nAg7ctR)n$2Y:DWS1y>BiJv0!G/!<e-ptZ*?pbsF$LWva<E2za3+:e[4j%>he>?i[<^@2DlHn^cAdO&V$S#WZj7!5-Fi2y4txM:5QaS/R!dpTq5>ecfl?f5[Q5(f)M>rlNAuK21#%B3AUZAaOP+6Sv>d%{DH[/BN>(zV08{<2pr9FN-ibO2iB/)G9pM!Hnd}boH#7)2%F=P=9R@E[4W}uLQ}=UD^P):#-3271.BwvILrs2qbiiE7ys[=b(6mF6!R+y:.ql*5yCL=Q^gU1iVxjfr26paYxAvHW7D?N2Sb[}N<N4f)TmrT0{H^Jx(P3wJpLgQsLNNCn#hh:SRQCADM#^Ets@5:-?I[ja^>Eh*a7yD[m)40eHaQ#dhv<NgCDJp2!N{x=7BnnB!D:V<$a0HL%(4#!5#eCaU*0/-T{D:!ed9=Hsp0Ad4I4ITKw*]9[iI->N1U!neCr=GZt!u](Ih2E8j)6YwI/R&:TL$:ZhWunDjDp^Zu0+=-8p<ItQ)@qmCIqD2cXPPg}e3-n)8Ys%5lf(5v1LDs23Mo}U0@KaIx9FD9OV.5QNMNX<ufI:a!iFSItk67UzjliNcEF=HU5V[5g=)^:3Rlm%P.NRHAMyyX2Z77Wj=+b3^3B4No*bg{p?j^$o{ccWT[x[w<@rEz)NqVIF[8eI(U)/ntLV#QJ?a*Y<r7bGoJ3mB.b$8eptRWtCynqz5QHP#JZL$:)l^-@Smsr]-$$VcSSJa(NtmS{hqH[&}aY}w]@lO6$::!ry>W4P9Aex5Ya2sqDC(>67OL}KIojp^W00mPM.SPTmtS$dl<6zr:i=ATwWP0%fEqVv^:!DK14^?9*7M3C1!?Lc}Or&p3Bwa=l&IYv#ryo@EWnic>7oBC{-mM}F-V}0&31G5h/By6-U}?p#Y/]?TJR#.@:OtWa0kHMOV).rFDpcv)T>E^T?&0l!Y$Mn/P{uP4)?jVw0k9Utij7iepAKCP*APi&-r{SmFL#KH@Vz8!0:WqNiZdFZ3)a]TjrysG=RkFO^JX-g)AgF#L%tj3J+k@2ZDaI&ybyX2*4J[[R]$w!2.Y!y)%K=y}.m80gxd(wWjCdsJ6y-Og[j4H(7n4V(&j:v{?8CXQeWB$C^N4tAD{+4dey3?A0^+JU6^w?UUHCpqHZ[G^<JloNeVBb#Igmlnl}iLqf@UdYZV8!2$<LCzXRzYQqu:jvM44]U!P98yvjKGCgvtLX}]rFpKflI3[8@Kzgn=/^gBfNkuRcMv]f{5nZ5tTAg:@zKI8<5(Lw[:)Ln>a}8K[#)Jp)k-ZYQy30*w^&TI7V]oDNO8Fx@a*GSFk#YbM1eSR0dr4@@7qnBqj/UU)A$0zEsi2}I5pYE0%<0o0f#b?Jyr1o#R#O7qo$o}nO?gv?)s3dT9x{V>u>NYV1O%4a6^qUF{-+&)Fs)^B0K+zEcu0?CtDtLQGPUw3CZv<Uk5m1[=30RPX6%:n7x/zaZ/z=^3dkJ1qYXb[cwUOfr:KZ**C-kS<0Dr*)zT:i#xy8=boUUmH5?T7L9oy}+XdIw5*^}^niuCEyo(y{=FTZ>GBOpn}j*4V2k*$bOunOuAO>I)C3o1G3sgYvm$Xs#-50.enCVwh&Tjbv/dez!=&p$7MVv%P6wYfJn=87S6w2TP0XchI-hXrh^tg+}oBpkKWJ2x7XO[7BmZ@K&e}:rV5!p2=c0)j)=t^v@X6e?J8UgEa{}?[i4J)wzl>GnKHJ}U%[B:HK4]I62m*t-*m727bVze7TU#.yIn3%}BK/U>NF}c]X8X6JKEB#j[p*oDe?YFpu&etixJ(:7cu{.Fvkj8V?MR%LO3C:O3a(tgOw4tR*Vuf6SJshH4{Aqd(.#7{:L)/7D&R)vq*cG+q$@%FVpfFId!G%m&D:EzD+jd66Yq!9?^LyTZ-BQ=$kd[*xam@i<35[DqZeFypizyh:MYjz4s[+#R>#I@k86*K04Kb)zQBS[Q)2a?Nde&DcCvSuYZ/]@=IshJ]=nfQvRf<n[rg^GQd%LZSiy#m6>#q0^7:X9Zq/)G*03CeXxx2$?-e.3]a.&.eswlxP@[x3A#TlaBBBqNsu{Z52Of.1Z}.07Hj{RE>eltS)hh+6s$1oiK0y0HXi/^@]DHYsuEs@dd>cExFq^[Dw16&pj%kHpDeFa?cAPuY1OT]-7/#x^5Fm4fOrz0hC+Ji#<2](+JIx[-7sx8U4vI^i>C1N[p}gEYjIr&0t/v/{iMSJe}ncTr?)*H5AzD^}?A!k?Y^/Xvjv&pQt%M.>$:FLtcL&[MUD#ZXwtbO/T+o:[}%bhUS11#O-6^kyE!7z/Aov<8HoeDJFBog3jDa]6KtZ}fg^[x>2U-S4(SosXhergCPrPjvfj^RcB/hyFT59Zk{8(p[+<&bq:jYylzo]f^t>p=JOlM/Bx>z#c1=:a6v5C.?8uQ/>@Hr5aX+[gsYOf^?o-17rzya*n2We<Ku!3]mTaLDd%z5W6*Hdw6..J8U9!s5<T$=l[W?VAjF]MV89.(cEg1Ku*.jr-yTP:=?:B2@XZW0BFkSDYWX:K-65K1f.auA:vHu{dlW]ygRm8Az)!oaEEnm>uG=BD%b<^.D(D=T/q9cu>^[-+m%7w.OxR$SDewPAlN2sF5qpYurL)!ot)dy5{VO#vv%?(xR3NG.JbO@oQNV0BaW>DS:<&JX#!5W%?mN0.w=50s@w>6}VmRW=Zo=2&XcSCcY7Qp:bWieBV#pzodzF35so6my780)33yJ9DoE<6mry*9FNa4%[0JPz:sk)F(A#*Wz2LxASe:S&ErC#jEYe{]L$B?Q8NcZlP7C&>jIV02N%W[=#I#*qI!4rUT*KgWqRDQ3=6Fp.qwS@dk7tS4R?9fga2LvJq?P9bEF/r7KC+1hCl/EPiaLFP!B1S8^!@q={>]$beE!5SUlX$dTLpep<j<pEUn3X&x47LPMH+!7&4&n8#CfQ8nQ0ZYtA-}xlSRgO/T/LOoF2YT>a!bO]pSUV#wt8J5Ry5rB6s:L@n8dYpq.5Ehx$8WLO(l*K4f2sIN>]A0AgdcR.!%.z/l!Zq2I=v5</Ie57y3ll)/FTvIL1v9X90!Tq5E84Ez0YXkjQ%b%nLvH:eO(&g$jwNwGauNMP8<2ig*Zzf+m1i(bLi$+hO2UeFp4.x8I%*zH=3smDDw+gHDPt[qH]uDCV!!HmiZV=kfb%+7ep7sBd!@X<7.A*FD]P:=.pWJbj%CbC8)i6^I{y2ie&EP+V0mrIw!<%M?Pl^@=y$!TGd^UVAM[fQZDH5I+ggm7L$QFF2V0EArc*3e}p)FNsg.L-j*8prM^gWsE4/qF<OOg}XE78-]Njxp4P}&2n!6E:1+/6M&jAHL=JN(V%eoFoh0BR]Goic>1Y<FrI3%[ObAUw:c0xfK#ur.&aVQjkFr0hx!kK4f8)ns$#LLCW^]}Gch1@}h6iZb43zNau:tc]s3H$V%:gLJ[g(m-xg<){-GQiU&1:UJPZ#*U.qPckg]MwT+.5fQwXgzGGYG>PGH%1LPv]^:aN.6N#1^uqcwVjtT)#raQFeF=}p&6NPK]JH+tO%e(1E1D^7v<l:=:MPAKIfyMF9D{TqUW[ld0B)%)Us8WJ^PF*+$0?3fT->hJfvH{loK$b?j+9:$fs(b:nl*j1<%Gp4.cv5k*uC*J3jmBAecMu(.5d8J1IpBt8=xDbiU1e)@=/B+8*lInygnb22QhnCF(AYW2IQCL5.[qG.x+n(+cFMc&3E.ZibUPXqfyko8gni:tovj<7Qk>zlzVR>{JPnwvU:Of(]pBmho*6Kta<h!)h1)[iT/V]b9D*{OyDv5NgH#fwF?]?+(yafD]%M.5:dYw2KXocLgs*=o:<7.vqY06z&gGxpxBQ7kiks7N$PnY>pT/qqEjw?d^OT8PJ(#z1MRHX<>+27dqKxI3zz^%m%31Qb*kh)c[nH13^B0Yjl/1Y-GF#03DE!4bHS#G04Tf<IPPR1ThuPr^)xPx#-dTBjHTd=c-Hqo{3nj5lg2t)%>^8fO%}.TZ0usDcMMO<i]8vQ{iT:RmrfkSLE:0%ehcMtY&Ga-o%JrkZXI/f9mD)%g1)fQOXuO]q:)heq@6KdeQ@7x&HH@=4-cIO7w5x0d1!evy(&83[Xw-8IAd>!y>x7si9c$uRLawD#]0<6k3kSvfZ4}IXYz=TMEi5*KF}%NTnP@D41BSNFVo1dDXQ+Au0lD!^5=E?P+5=}m0IKmWQ12.raDJwc6E=39wWZjFU+X::Vr=E65!3ZS[0%hXA!$&NJlJ+-+5lWs(S1AZ[RDQVe:v!ilD{Tr$mwsfPG(j$mn=F&063qY?AL%(xyisW-5MfC-jAz$Q<N(ASDteYa:B6^{MiVt.VpFU1<iJ}m*nB@lj6q+usl<*b}bG04eEIVVqz0>i^3=9fdw@{LUC!oO?sX&9l#NVpk7x].l9l2^38PK+ZSv2&T[U7.Gt3um2Lp.aMbZty{k42&Pq6RcrZg0XVWXLmq!u}o:na/T$wgkk#KiTl@[Yw:J/WP=t8V$-$G%N6^QLRk)TxFrsWMh5S{%rZF{=4fnRh?b&(KgJOM20rw+@uJQR>dydBVo=-gmpd+6}5@gBvxU#y%J).^g}:ymPW?!(p90M.X>DZQ%B5R=X]<+L2b7A.n%rgtjcg<f%}V/iMBiQs*{a%YvCBkHCPYim{XOLG[oZ/cdn8e16*j1PD<Y5DpMv0nto[qKm-}OG?6FNTPU}?62HlGxDs33q8(y>=2h&+p@<W[F#q0}n?@=jO3$rt.9mr9+VpeP![)sUp}?B5vA#>ce14+Zp%fC0?v^vTmrSIWV%^iOx9iGHZXozgD-]dfm6##ihS%mohp+*HX#Lcbm=i.8C4rqkSqnqjc4I>-!u-yWNvw:ia(jbv6XKm7NJ0hTwS65eH6=IPk&ZYuo]dee}wlc6/%vw0g-ajIHPJBmF<yhpN=D-^aT@j@3Fjr:&j/DQ/{fcCPiElIxT:+2x7ml5iUMUA0v+9Upn0MiDQ/3wxC4MC#HBDsT.L3nj[l]%AG=m9]x(o4U:CoOpjC$[i#MT/3JO2fUeyOUF&3D+fzgX92N+V8:7auc$Zv*&r>a4}w}MZt&Fm&cB#-Vr82!WtSPnHyiMOf%eT[h9Ds9nC+DgC%uB#NA<7G[Eye[1<@lq&5P}]?0+-]dZ50q}#t>Q0IgxDc2D6%:lL88j5jCL^KbH7@qB2Mz{7PZoi<PFWLCLI?RlQ*X4o@Zv([V$F6bV*kG/%+F*n.vGul<?p@fX):jEDD/Tm^73D^6izzw5{%1e%#k3V3b]FBLL+C3ju/:.Q$lN@s6L>ABRJbFhw:CPOI*{!BLObQ{=iI!BNWbE2mZ/Q*m%#TkQJ>6L-^kYb1vi.gu8wT>l&#MEXvY3Zd8=5EmaxAlgo>w&(TKy9xBzGe5NK]RXBe3(9cTXpP&4w&PtM4!T2B9sf@WdqxoLM8-Cy?ljPc{1tw}%E}:xHhzfLbL/4ET((8492mhwCGUj^ssZPP8VX!F.-17U$iL>lu3PwBeqik%^09[0{p7Ll#bnIuF!>@fugy>oa14?IjZOl0$OuWbPxk<NP1x+#*@STNO!di&Uq%E!/M@YPQj8{NVeAA1rw3NpiXBWrd!$cx0x5X<D!WC+#bplVYaI04jqI0Jgjr{)%[xJfuu!6^)0/M70?g]EE#dJCaP3fwr37P$=@}{!T&ARGA51M0yG!ei-}R=o8hTvp(-hmF]tTO?AeL.Xt9f961cO:w=$X(%65wn>}4g+X=W4zzqN4uen(kRj?#f-F)eTd&qO]JY(GfQ%>1zBbQtbTg0*vln/?/{ZB<)uOWNn7:{TWO8]0:e6hQuo3GtvjSPXD)nG]xT%xm<9L2jr!/6?N!1S{R>]X}A?HEkIdeKCiek{%3C(334si:9fI4&5)4-9=5*#h1U-499>x*I0>cMSYOn&(dT#/rN4Wy(OQ4<4:R8b?[?b]<R%iZX0^JSU8/^{v4@lHD8ayLJ6}-#n8L[{ikq>+X)bpG>v%w?s-SaChhhN?Pida.gXPiY$mwN5lvUwX5B$I-3dX8HD0xen(kYmUHWB.pF6k.3DN>*bn8@FZF<oPIoHdEGe]#(StPY/cyfWKE:MN%N:TWX<lIU:MhLWqnf!J/8Z59e5#zV#2LuJ/cp%T!s{m!uKG0Q#S+eb(7@F3g*^KBiKa{HRAujuJBk&BiuZE62Bz*WyME::oqc{[8Bt-.+*PIW6g1(tzti{Cc@SPT+K#3FBLZHlTIY({C/4aqcZ^Zlb8H:B1-gdN?#&tC-e{>Pavkmgr!HG^4P+$C$^/2-d..0G?shZK!+.zOaNxGvlePa2Ygu9)58:9>TbGe{xuFG6*Gbj&l)q)#*-bTy7e(md86an&+$Pm)AuiLtZBO)Vq@b&q1]B@YFv9:Ebs5g5T[[L+WEy(%AmP]vwM<)stvJgdm!=9iaA@Z?cTRvXSU*vi6g2A<pdrDJw3P<5Qj^(G<c&<(-*8@Nj/{^3iTsV1/M!q/P^nkL372aG)B8Gi5jZgjY#ZGY+B+HywYC?iAiORN/+^^Aq%%mude*!7u9k:DFbTuzONv[eG0E@N=>sN%4?2u+wH1ZN^BQmh<%}QC+UG0LnxsV/j?0Dh-a$aL!g!gd.@Fd?qi#D.pZ/^9kp<Sbz55cxsN$zw)x%#cOu31x=VJTTZeV@[078i*(j79HkZvhSM1=<-b#U.1*7CMb{$qF[rWH.J5B!*kkf6f/hLMJIBFjWj]$vXc7L@7h3MG!?LvG-z)(^Vk>yl6R@FP$?$H%bh}6*dVVeeN>%KMGLXMywq1WynPEQD[).tGME!S-K#8O9F<d/M?PsSh={5Q@0KEiX:V7<dM)g2<%eBAvNhbE)xVgB6<VS!)!equkEIUvqsF>R&Dc?]YpK4vKq&CD(II81?4O6YYpAIgw)efZ[QYIV4[vvu@%PDT63g*GEV<6pRV:3ib.AaqxP}4LYv^Nd2pzi!wNo-v)tyHio#wJ{pG6[4wuF0h&%D!Rfacj]N<5%EgAYvo#wdqV2icy7s#e7g+LEa(GVVf@68n<K^}h%5h7gudR&l5901Rc?U7Iri&e3<R*I.A&f^!e1XY<{#89DiH30>Z8c:YMeTX[qu5R7Bv0s{)0bkq#{JG}G-U4@=<TeL{XYmdIB=[&^/q#Jd(peNl*lnR[UXqiP8YIzl<@D}e&Akxt7ol4a7reUuKFuV]$sMPh8yfN.*kE%L&gT$nzk!VUv:x+t15@KN?^I<SYhb)w!]ws.e-U^{N7*(V<KJ)S5=XnSXM?Vvvjk?kQ8U#0d%UqpWjsD#&53CCVAexgN84yxs-h7H{Q(Wo}F}X[HLZ{gW!qN#h=6n6sjgd3@VU&8o.<-P:Y.#[kx>{1fZE0(1(qe7UhtpgNCU]PNm>)h4G[FM^G(m{.6eDf+2(oC!&2F{zE9F7ZIiyTh2so8Dh7jDncHfl&AC.B<#GL4H:}@7NKSB}Bt.M]tTf[14(OEh970R+[Fh>ni$*dg&qc&(1^ZNxh}M=>^RpSe%?N$^k6)d&O+G>+N-g=@j*]n?5-Ha*00WUMIYc002p*XVph6wr4YJBLs*(fD%RV7XJtueI)xg=!CB=v8!9gD+NCqUb/)WfSgPPED3A$Cj}?fNdp)6z=>oM1Bjc^kT72j<vy^.$4<+VhK61-1{fI9{Az*eS?xc$[JI@}V[O)6aK{*U7Ete}<YIV{5ZGRx{rtu!&=F/Jc}Ed]Ir)r*8]iihPf:ifPWq}9?aIf]A$w$I@R:0g[b]4aafVYS:D5RIh*/7a]Dza<56Pa0^pXkYy.X4R^mb3*5b:g]ku4@MrDMrRb94^TCtbR7G=3+4OaZP9hnPA1p-Pi43thEpb*nvu}@^eT*/U+kSHTHE-&$$=]h<v?w[TIM[5QQG9H@A{Z.YXt#.S6rEHi+1]IUrn9WDNcL#gbRi}tTTI<X[O&ag!gdT/w<@s.OU*Lsm=G#H7UBP.?<AR-pg)G.sNsKVe8Bb6:wRr}}.mE/LkvwZ8#7p@^7?K0pmT@L]={6w]C(}/hGw6[8#s2?4os-F:LWrMCQu$BKTO.GPpz]g@@DdU1osVAsH8)vul97#a^?q1Aj.NZRm9hl=+s?QJ{o8(^k(2:B$+K&!:TAfwY0%#R^>APB$?X2Pxwve}:LV9I.rJ(N]*N4P:hE24N0{Ay2$a3SlAZUXk1u{A+lEzPO/N(h#(SL%Z>h&gvnM4Y-/-/[t9Mw3Pyun%))P]GL9GV{xUdg!.()!wF8cb$5H68d&yqQTZx@{/^*nO7wxoaR6&}6w0*R>Y-S%N5bLh-0OQzXGdVXz]D!T{w90rQp]Aj<.K/3)ulnG)lC@>%=4WdBNE*ESb^GdF#o)ZlKuB:edK7tw5p2pad#zw8l@.l(hJNS{RHZX@TtzNnn}ROmZ%1KF.L1/k@*.9axX&JtTj>gCJzi+LECNcxhb<FR3JAlH11H$%2p0YvWx5yse%.4pM:jPtF.UU2?&T*V:QhP#^:7Q+fDLzr)hd>[p]joG)9fuBK03pVo$-wjFW2ZZ+]uD*XXk=XOZMvcyu^MkcYclW^l(-6+lfhmP:}a#>Pj(+J?$Gn<sMG=X&J<XP5+{D)J4A7!*]pm$8S]E?UB#vr<4FQa]OPEl(MhZx#1JotJCx*!L.bJDOV.]tu8?IpZsb)uuiW6TaIAz/K2lAO#IJ@k?^O39j.7pr[I*:blT.^q8.JC[7DTbIlZ)&fbuo>czX47z(zLnk>1C$4${@sWRJQ4C]swKO$i5)3mevN5da5Dr6?cpiB3Byw2!M]Q)5L&8FeA0mq2xFa6AV7qV}RDp4S2[g]tN:l*dEF6bfNQ}>x!*fs)c:dXVl4$A&w?RIeeQu[dz9qz.Wy!pH(qhfnc*+eZ$vY-@dsr$&I-(z]bt0!6gx/#]/7:aA<RZExbpx*9[{/>(G$4^-b=3OQQS!FSjQcs(6AGq)]BUzSPEH}oS:Kc&2.@@wgC>b%U?Uw(R+DTc/IPnKve1GTKS-I5:.TmVb8:.oFvKa}DAskjbTfuw/=Wc^.DPq<07Lw@xkwV)%9ta<nJCd*$YUxz*Pu]3WaG.N*hK]U@I<:Dnau@zOa*i!w:IgL&pnRm+A.l8S+uYQo+lrOz&r>%Mi:E*6#hMT@lvGux*TR#IRfx9h6O[I21[jjEw^4Ranj}.ms+u8w.M-]^^3<t4Fk7X0XUuaUAOf4/E*XX<6}rrFi7DO6eJ-*XI{]^tf!Rx1>=lTGY>5H&>zzZ4*+7#]hN)6#DePwc*>{IKmqNi=hL*.Jg@n-5bt%Icr.]/:zarfe!LAK3QJr+iqs0LI%9-<A=wUH7hHO-bXkh3qNKwB>6O2VCJx4/Heh]ALH/906ax+QRzsR4<M7fi:Kawe<TH9pxq++aR5ZB1A>H3vqNoM5$JyS#%y(L4DfUNbv)$VJ4X8%igjuwPa>T6h+EX.#aq+Ng[Qg3-<KtM%QLo(H/*]M)&CQkyV&L+hY>pku={3RRyxDX4W5f>#[$5=xT>j7jj8S<XRYtG}-6sCD/h4ZfE<eZN*dWk+)zbd1zlmhyDYr-(h8U*${@COqCk-)VR9/0KHf!)%bnWZ]-2l>miS><GX)SOyIb{f-7sQVkNNS)sJCeT)6j)RHo*ZV2-**2+8GwG.UdPT+BrPY1)tAkFtz)[)=6<0wy6?QSFXd18>92+$vGR!e:AGcOlw2tkB20iZKZPm=i$U[<W^#gCgY9fk>T(YH-z[(B#]#dqMBYan[[/ln7hr](/(3fd$H7kSFbRW=}v:wf7YVPv<=co)eT2+4(LtlbfzI-g&AQB:IX>fQr[I&>&2BsLz8c)3Z#3^xSuz%o?lR2>-MPKZi2dJllRIMxIJF[Pe0EYFrZuBz*v$l4A:)$I+:UIk%EfI^v1Z02dusfZ(<f(L{P-dTJ^{}%g)PG*wfF]8/}2@[/:uIc@Uq8KZ2cQ%59o6>+Na!hpC8N<D8aqRe}sTY)tj4^vWX?cRe5SDdjS!a)QE*jo?*z(BamdyzZFMUia/m^C4TjqS+Y8&((XP/Li8})ifnj@ne<cMNSeD%4X%1H0Qh>Pc6b$YLV>w:f{p21}@5J-V.oz.@<YC)3rVnzNiwZO=OqpT=6tbIjXA](eP3#%-NArTGe%Ss]T%a.]cI0<ev*dx&Jlz51!*WZ6dsp8owEY>Hl{M.E)?R>Epf1c8>4ds][sLPmk307q3kN}VnYSk#H-fw%eh74L[@NI2nX9>MK/$SSEZ6>&ptS2cn*4%:BNe?7#cnT@+)@**C@Y0sF8JI(Wr8g(fa6}WVUF(=nRELzSDI2C0m@}*xBCmRZWf]igX>$9cnDUyOa<]geyT^KbB&T/:kXo}JG!c5+pQ9k1vAFbJAcr:qYz.%#VY+{dK$if(69mta(3z/*.vfOv$mTffNsB57WF0UkMrtJZT+OE=$s7JUJ!tYgVfiOt4>4PpHEK=y9Y#:^-0H5BH!!+n4l8laSG-MQ*z!]d:Q{k+)G7#::BTlb0cen9dpulas8d.{&=5I5GT}13pYGOkLM?+A!w{Z{7!7B$wee9%#^g=KRV9LBj(14sV)!^[)S3!e[]?H{HwE&SPi@u}TYmAr5trJ/.sPIOEFzdM&P3<CID>#?@3mVb+TL8Vf+-0aGlqiz^^+21X.dgZrc0.E?b(hQ8ci1Z-t43eKkxri{O7$hvSspU<@FCg4e15mpKX2^T5<ZH$v#3HPa3kka4p3GzL^B3OxnMi2ZUoe7vzbfup9+Vts.qeO^GQpA?A-e7iOd.Gdf7/t:H/e2XDnESf40T<927)2^09wyNej<)ed.cs22ca9Rd/i-}b]f@Z<z^whWzFB-o:j}FX[}rc$3ju&m8(QuqqW#7+U1uYq8P=pF+qf:Clj8ilX7dJTXhQMOjAA.148D7T=@5XOaJ4faL(F=iqysZ{.qK.l8RSP$W[&YxmI!}+YJj<#Z[y!RSdB1+f:tQML{Ya(G&YnS[r/KV3pR%vN?#ZSXN/Plw>mKD7@QtFD$>zU]5pG))XY7s[FmDyYB+x+1V}8X)=uTeGf8@:nA@Jn}Uzivi.Q>}x]$??Em@n+/1#O.mG/w[*M[]fmy{:p1M4jkF#t@R!k+#?ocp@:yDC$oBQSf#DT$D62!N4j7}V:<ZPnZ]=7Snj#Nk$25bctMfhsu[/d?p/?=^DP$DD}Ksu<Avt.La8/h@)321^Tt^RR41.)YPHGdZiV>kW#Pj^]!W(^E+9l4-jaiI48?)PO6}W--@?WVR!vH$3P[PVibg0HI-HA^N#tn7=lBTW$-i/qrD+TOcSi[s/EbiU:.knzi<}H-ewF?t8FpXsiS3qsG4Yby7]v&R%GJ3u:R8aK3CxdXF9]qs<53={rRFY%$}kd?Ebj(}Hg4(xDfVPbAH<@^aT[B!:$gtjP@d@]DeTK!y?&&=::LqXX]ZaCdGw%3qOQARfCD1@2=K$VAuRzCbI=^@:16gq<(8ZAtH}W1U-dy{]6:V)Q2x08/{Of9Gq5>!xp=S%t)bIvzM&i>RvTw1k*xTr}tY0[FvifeFkL><2wCHO)!GwdreayLiv*eAc)juHCpJOBzY)iGJFEgj[B+#<WYiN@ejF@{YgBolNB+u.=hXKPc9%vJSFZM]9j4r1tv%Zw$AE*JVl1Aa$Pu:ql<:?$W<(F@@5qkP&:4=-AbDUcOLKJU6Vk*Nj^&PY/3{>c0i-OqOA:^b6>BVkCR$emHpGgFgCsDBz?OcvyA79yj-OX:c>q{{Gzqj)#wJYzJX-]GNr*P8v9Sv=LaGm)/NNgAD#t^I%8wCsB%pZ@cRz7&9R-/d7tLmQTTHNO:-N7vd1Je&Gly#lO&>9esUzKAPmy8g:7Vvi}32<@oCwodS0LHl3To?I4XIY4+9vayCx7+G8!7iR>iSkJr:2e@J8Gl*/Mr+gaD0rDFbG@{mfk&xQC]5-m.2hY/3dl00puiS#UFi9yzDT<6BJhB-5:*Fv:xd^SrChTze/n5JqH=<+nZDtzstTn^2gxY7nSpRhS#kr^3UiA)H^{/bBGz^0gqAmM1mLsUTP=5GN(qA?E-eE&:aJF^I?BON7Q!}#:AF/KYYST{2Lsw=>:AcVwju+5FpCVtQzF1g9Z[)?QUEGB8w-=H:cZ75f=VH^?}VwdY>E.?Za8e1CYvdoG^+SP@AFrDkq^W*hnp}ON!hFE0xVaATHo&Fb3/S]Qj>rGasl^q:#G}g@UtM1HF@%1xo>=>dWK*?HZ{QT$k*.b+O*FeqytihF<FM5x#/NdfzSa^]eFmQ%fpyI7/5P=>%OLXp&+HQzuRAnMy[$i!n=!qX[7ow=dhTA035sqYju/8rv#2#Cf!ZJtmaraMuy0p0h$6i>-6y$#=oKy#r]-B+e#3WO$KGi#?HLU!%DCJZ7{BrGsjQDaseIk0{$AtnW0fZMni%wf@0fwnBU8#K!*OPDYNh)xFAbAqGfzsMX@H:]iype!Udu{d+)gZ<wFyZ-2>0XgVZ^msj^U3iM*Y/Y@&{gB{k-6SZ!$%&)2v#XE{(#U=e-&O0l9LLyLkYEfw7>K:2cWi2{M?iY2]k=UjW1@u8Ie=1*ki:Yhnrw65m4w3Ekv&i$Q)Wc@oDlB^+OC2cY?PKx9cavA-ne%spxh4Hgt2>Vjo#AYY>ptzVX(L(jHJs{C(+IUY}lZwg$G^DHu7MLF62lLWYjO3B+tS:BY}[Dz!=l1WRds(5o.w-kod%rwH$vw}6+*(Gx2Px*OcwdJr+KxfpHLP{-R1qJWzA4<aN?A%r2yhN$wm7Tj.G4oNfPbXh>[?4sX2:?^Uj[1<E>BYF-.x#R^WEEnZ2QhQd4SkKEzgqa#lR8f*(OwL@*Qw!5#LA4JMs}*kBiT<}s%!1:D?S/YGP0G?r:fF9hV:FDXD:[KMT6zWiUfOb?aj[[%SXjg7Xe$xnz^]khjPsPzMR46=id#?w)&J?PG<2gcqHtR=#k:n4=.(G!UKjCPkLl9ljU(m.C+Xr04)]Q=hYeU+zGJB>8qAnKMbQ2#?M?I=:WF8}:[2{WG1U4]v{QE){@([Ybqedh9snw$-0Kjs2HAZ!Xu[.n3J4=HH&NjN5>je.A-V+9@1o}No7Ox}vI%@KJx!Fy$lYlW6)t@8KBS1ou]XeGA+B-Xo%r<G*jFNe4AL6xwf!+JDe:D{3fEr?5bgDG^1:z5LQi(Q7Ft)MTR(HND5UPLWL/T/PG-$2#Uve7iSDmm$Y[QX:!9OpH#MqFDpAw/k<DirOy:@Rc{G9>-aMl6]dTHv%^hzAjD.c-3+zn36z77PY7e55%/S#ryGCT&$47{@Tue]5S[N2(6KNu=N3>{()k&h[?RJ%b]k$g<(x(]NNiJG}B?t?l4$0g!?0zY%j^&B+vZqJ0DV!{P-Uis}ME5{NtilaKS5Cr6OjFQap-Lw#K4tI=M<oDK4ilEQzR:cUh^!}q{&)4TBR5XFOX&(WZjMC5Uj]$d@1UPCg.AzIu}X:I3<7?=X:?q3E+>jAy{WML#tth>1Oo[fDztiD*7h%[aDoT7(bx&su3zZ@B768H62IuXEoq*1iPdU@bqwuY/ObHb&*gSgAu@GUIC:L]e<F2&7Ltau(#%ATMOU^jeRLcU2UEMV+z%KX)=5Jw>c&UgB#$JFx1?h5K{mgI<q+F5y.V:xEa!$3G?>f.#3!Uj9$5*QvF]ABk#@BLcKvFy>dl@Tf)^V#jlv@!mkd>1PiTSM-px8dS<7dQQ{f8sgCoisUqVc#Kuz^=P??gi&Cw:AP7Xpx?95u0c/xRArc[FAldv<{.a1=gOj4sl#{}i3A/76UehO?X5Mmt}rstE.VP&d{OSoGf11JU^ts89BVSc@qPHV.{iN(4VWxtdJ%of#gyg7(yb$T0S9fCsC4OK9J6>rVyZ7z7ek$}gy9soW6-*1F/(U%Srvm5E4ECv{$Wu:zO7{4I][l7(U)(WS*EZ5u8gLW]kKzdl.1!Ds)2nSZEJ=f@V$5qOS:wd.6}voa&$XXAfB4{{X3xiReL*-R=0s7iAa6O!$K?o)F#A$TRXT-5M-A0Bddyhq!E?tfV2a4AS(RYK-V/?NvZ}lEy}Z3V-Y68U2@p1AT:Oi?j-8T4<MHI&T{f--FyqgD{(/gZ@f5E*gB4)HjAkj#ouB!tx#L&r$cvET2vk%k5#X$gS1-A2^#D7-H=7wOR@JNU]E*W7f-AQCiD:g%[x>5![?RMxPdS>WvpDaDX+HgD5IwDU.0=:mqJayCm7@X)%vQl^p4@et+V>mCt5vert3Av<#]ztu>r7N[kp<A%[3i8nF)B-OmjkxNjPhDf:nX($EKeOX&K}CQ)c]YJ$(5G7iDx^d@0e-&FSh#k2Txyr=GcfC/Ej%6JSBqKZ@$HX=6Z^v1$*Ul#.eo=wzj[gGV:aYz80gApJjbV4}wz<1dN07)P30*J8Ot5a6Jd*+TA(Z?a$<.4S2yn[w:JjU&Kcq&e+#iB6N?):JqZ3]PZG.x[oj+u/XG6lv[CT/>WVExfpwnbkZ=)I.)m!)CHcb&^j8apn9ScXy.k)*asgu}PAjU7DPwxY&OE]%<F9GeMS6ig&g{DatEo#4l{])PnulaB7m&^C}e{&#jY&h6Mvp#4N4=VE4r%HD86>i+>5oiBRXWLoE52lno4pSOqDEL[8BRA2o1Hx9e[PH+r^UBut:r[Ztt4*UOze%dZrep!n58=0B&GCe1+yaPi0wn!A^(-X3GhTmKo:mMimO}-AWChCfQ%V$0f@Z8>X>MXb*#pTkM}7W67lp(FS73(3D9F]AaVFpj09]HNpaq!:5KQ{e37M.(2B!r3&>NBIRr)ZiTNrJ%9iFZBhX)<+[QRnN]dn+ha*AC/#o%0Z6y@i$].kwJ!gU]3AOf[/H+4)mh-fak#5FgR^HOrZni(u1uO(#GA#w(W8/tD(Twcj/NZTDpC})AlSMsWaL-&<prUat9R7d^FGb$/={p8v#]8nyi6V?4KpQlL7Q#ho6NKJ>}v}Fn@3j+[/kOUI0:eg10bt[@li.-zl<i[LU?Xk>MC![$aks>/{zL0u>6]8HzcQ7GM.)iTIQ5s#fu}^BJGg^HB>JgsHNHeu=sJrF$mF9CAuLpQe^=t6b.dBW3:xn4P?MIN?15QuctW*</T0ep-W2LLy^5%i}Z##5?nT<h>}MLL?tGQB0-Sm3M(KOpv37X9Zft&e1WSf%cLz%LD>IltIIvwe)kMtX.-g3A*N2Q6plhtb3:0)}^Z]IZxKClZ*&zg[1BhK5pJ(Boci^M@B{XY)M%JOQt}6=)!{^5:I*fJDru-:xue*]]XAl]lG=&97kNMoOPK@4^]HHZF+Kj^FyuO8v/CowUi--vk5sAH%W!Fr/gWgda)7Mpu<njaFQ!:t5r0:IH+N5jN<N2+ggnlN$vE{<3#^S]#3Ty90)e!PP1^!*JG8d[>k./]Vm$Geh5RQo=bvvB7&4v5DmXKTRA5SJKfDy(gd0-$#ivk7wuIOD%2<b%/C@PdnH/VFJMbj)}/^L-RPGk{eJ.oeoIrNsc3%WT<amm(=eY&LgJ=RJ5ehUUHA1H@=qX<ItpK-S8y{)v/c5@H5zZ!D6(*pU?^lZYA.#Um1L?5eha?G$bM$):3-U.]AhGWiI3M]!9T[t^GBr&NcN4^IUk[<sMSybrV>7duQa410?p@CJ}4K4<7/}bTZ&Z!W>Rzdv!Bk5Q.zPYq^K<7@0Nd#EOgYtWTvTx3ZC+rGF3Re7cMJF<Q+p19d6xO8>lYNz(wNwY3cw+k/Zx8H!xCg}APx6{-327Cs7%V(O)]zUSUhE($y$&UvVw/F4crm)yo$FeEAFF?wl2*#oWLYO0W[S708-)a*ux}s!n}o%SeVcLBdx}ev4krO>]#p2$1h0!bC4.E#e6>z>/3qgQcP3Ti?D1{BipKZ4Cw}>5eX+l}-?V$ULJLaGi!1c)CM3sf=>A^v5/]TIcv7%:m%o43H]H0/c3)@f/}SILUtO{KN:#9c9:$%#(5-7uHWVr0!7-}]Y#YrB8()l>CS[zv:+L?MVFu71=n<I7<HjsrG56<D!MtZy7l4B&FQF>G=@b*wF#R+ULPYBGNnR:YJ@oFc:hKay)Nb9M[&nc%<NzQ$sMAY1y[pDDn1&]VwfHQchMxhKgK071x(fcqQO8pQIt:Ocn>xk]:c88U=yc)Qp1DJ*qZX{cW0mNlCFjtQfB0F{K?4)2:8$d((K:h=Yk)UKXe?lbksG*R)mbssrf*<0?:a{URcebm@Q8-4ul4%%)kG[r9]>$n*vgtsbzO7mbcCXl?kohupbIdlP7AmOZLVV6.GZ7M57D&>)C)3<Gq>-6&}!<PP-I07.aZ@j^]nDCbJK}Kom::%Tj>9-+XH%*L#^Ib@?d4<FOTL6fYKe#tu74V*&=3g/QYxSgf@$X$2V4]*yX#?H?FgE<&A>gcPYPWHGoin(N60WynbdEdKX[yIK42@4winMotrrCXBFx]4?CG)4q>uUaNEL+[o/q6/-[.6lTOk6vGWxFf9j-l9^4XzBi8q+2TEdSJ--A+FRLE#DDKcbdY)&<G#Q3l][?WHp}etmCf3==./+n+AU+}qrZ^C^[ZY&R!^ZGBvPW[?/HThB>omf1y+O=#jHz.OOy(Px?XB8/CVDs?AwJw(?js5pN}QgKdco0F7<9BH-L7gExQh.$h7O=M%[Li!?Wc>6SHr}P&XWQCgK{d(<-Hpc}d:NA}j]3r*&{)pfXyzCQkYe6QQk{vX>?S-JfbwQ{*^24UupzfEQAcaW%z]Ztx@f)lf5ny*pnj?0}VVa7dZIPyXt6JU4OMrE$#KBnkW*5k]O=IFZ2jv!4PO7ngEHOQlUe7AJB+H9N{s3B+i6NOzuD-SMevMni*!$#*2lytkAJU{%7O7tDJP2qt:&}E1gek%p*IRBVcxSk)]56^^j#UBy=kkTlUDt+d^d6P5)$U9S?gZQ30gi7oWF+RwkjY<p/.h[X?1hboL7>eSZb3zuVBOvbwuaBXAYim>s5t4Md^-Z@75G&($YH&CIt3SB}FAHb:zW=.)8d[p1q&SduPzL@.3j^?+kbAg62eJP(j$PYykJg7rkPI?APEc3#EGd-P:g^O[J5l1s{VxsV&i2ZCcM59@HhzFU[@QgY>%+(EM:[T9}bD54+g#CR8#R>UMHkjLDZ[H6RHt$Di9HF=SHwo)7Ni?k<J&gMt4vGm{Wotq&HxK@P^(cMLdYmSEQ0ta7QOXwl/-xKf)ss301>6V.)&?p6lC1e:w%}P%ZGW@:u&-G6nGw[V26zSN$+X}Ba}UfnGp7CUUYsV.)HE[#[lzkGwy82pf@Vz%]NvN:gW{bfVH87xV)kR6}h^-)2{}4Q3U1[wlY{Zbh$YGh#(7(f/<tAMABA8PD}EO<<MclD:{D#3K}M#+K4V7^K<<N507omA>dn&+V]]AWI^D0G4bsD*kBj:j2xFqwAig=tSTqEiKlN?w:USC&+K>@KEj0&NgwdRczU.ul/Ols[u*9MK4!w19RmKxWwL[sGCrv7zOYB&eyDta8t^-FWi)(!n]ClLP$Q(v9BlSgOE8T@+BN3pe/MW>eQi!80wG5w^uv7bV3{!^TNQ!S&8(IDMAVCixUu?DO)Oilnl@4^$=UYH(mCPQqjVV=F/ck(9Ir{f>!-8D(>+IJ!YR7h8Jg:gR9HxuJ>D.A9}dOH@kJSV]@jd!Zk2L!NbGNBi#D^U@%^E*grmisSQnV{*18McGc]-KzWYMBqGzg]*)(F[MVStp]5tMt6EftCHZh(.x.x32W/0O2c6&4#hS.LSx@5(F<)d:.D@@UTFuycyw}^Bp{]7R1VF#BaDfnG-UtA)g$klzNzhYTMV5=QJae)3P0iDnZuF<PccTdPoC#o/LSFcBJl4FmMaol^kuW^BqVEhEu28(N5eh.x&HM94+m2nsgcOu.Af4XKf<k2OkZty)=OsobRNQ.5^WAhl#p]SchV?fU*7B$ur9arnLEUm-/zrjrH&Qz7*s%tK(gPU^$SrAd&FUr8]z6@w5ub$YG<iTc.+0mT}oGP!Ym4o1tP4&bDW#mKsCArhS)r(ZQHm={Fay=}t:cw(F0arN^E&atb&)h{YutrN09ss-[tpC7#UTI2[@*RNyEviZX^=z(e[ybUy@}Rr(REWEDmk+hB$u7q]3<1^fKm![?!%j5GxnJP:W%j2^*HiJD3l)}<medRei1Fii#Mh[<l}?r@po05Z?z:Sw5g6ra6+fxA%A764M@4Vsb6ekXhi4vIYu82gG}>:EV0xF*(Oa*VF)HR#YtH{%xhB$2+QD?G8Cm^OHfJf4lz)!.zAez&ETldS2{gAwFMdY?39%SGaAv1PeD^@pprljGB8!n)QF&5b?S@gll3sTZQDA%k$@xpDPpOe4M8i]])[#V}*1s#P0CaLZSd(r!W0bNZ+C{@ObKt$^Y3OeCvN!2mKXrg-J4xspb$!!RpMvX06q[eU^?C:$zjNr(ac+M3<U+O@kVR1g+@9W?6DFG}4a8DD[X=?PGpzJ6j3F41Qj[YRa?z<IAML}cs1Du:z]yz^q5=Fsch.EFGP].kweU$&})X:fGYkEQhBl@#UUiLB4F.iQ-tc[1NwEX8h[ryGjy[OxlO7n3gMN3^3KI&}@k+]LXy<uEU1&-4#i:}SmE:&AL.-1<m*f$@C/@^(3iJp/63N1#pSP<o7EiX&Zx$[*@-J$qrz4jvLP%xsY+&W*e!12a@.bI9uX0FXhdrkh$(>S)5[?7NMw6^#8iP*4daMxW5xxwcujtTDv.#0C<YmQkWu{PrsAzpZMt&5!]vJI+&m!j-eE$0(wVizI.ON4diR=w*$@#}].!3!)mLx4y=xDih]z-:CV&s^BWy&l7Vs:x8FvV8%J(gGy=p1tpW(t{l04]6m1O%]{4doMFKN/c&eHN^k%r6e4c4Mw[^Ib9xz^bo-{11x!K4.8fsQne$YR]5K}73P![o-BLDxkfNv/{VOILbcC<sPqPCZBu92K&Mo:8wia=w$us^vXo+tkn0^ZZ1(PUlxz(A5[R*GU4EMdbXqpCzG{WLogL!d0jA]Vgl?s[Oq4h&1)k4=5?/vcDGlNp$<{$0U9OQi8%(8YXFN8SAk%r%t^Ivt.SIsfq=r[1GIt+XR$#xE}($ZSzXUjR=[/=dpJb+EPDg[FbJm3ansKw$[s@=aam4-I:&UIEnU+rArja12n2MF1#n{G^HzI.zRUbqE)PQ6)q/(583)469=GsZQWy8tk*!6T?>$W%RfSGxtrSJ0$:4o&F*t&)5Dt$petq5:[bmw{.A6jLm]0#FSWIJea(h8zo-r)d(Ps()*aPgT6)+B6:l[.X0@AH#1EoyY&=0x[^JoAlOcz}327?%a4483Ff(MI/nO/zyT%<9ony<@1j#5xbZqm9Clap>@a>!j$ZT9px{NxAX{yXgEJaz*Hf-$Mr2$!.@}Q%Lt%mN%=<4n$DoV:{<*wjR>Svgt^iQlwH[m%+]]8%j&rX>OrOO8IRanEf=Tm%+S:HnJam2xs6S[zWm+Go4E=W2Y=Q//aie6(uZ6de*vF}Le<Q5sJM*I(uUefs%ROJlr446UT@h6N0cs?Y6rJsJC>dsda3$%9EJ&cBb:8r&m:^%P0hZk{-*C.$[o9Exd6INf&uxvBSBwzX$(?rq&+XeXXS33yeYDXLN+64?Cpl*%Cbp(=::=MmT%gPKMONST:vvj($M3:TiGr)uU)*kP]G=P6nV2Dy+N4S]pC6frdt0m^unM(](heX0ac3hBKavun!ukNW)=j3GYyIfa41MjUN[4kXJ0lj.&fqt?v(TZ]Xd0jvClH1u?Lw@qLP%GH]sj]E{%k}3*FY0&^^4[a!YAE<9^Aeua4i*l)0q>5JsG6SkE1+Cq/Ak}{[1bkkIYPo#l@kPv$F+8s)PRxb}9gN6Q6!e>5{sVZ2ea:D4P{>u>pwszvPd(5&$0bHKR(k+p<Dc=1Xy=(W*oVGTd!IE=7AJpe{#dx@UrmVKghP&<fnmpX^)]2Rw1W5gSg-^G(PA).-G2g?cinTc1p>Yu]2&RzsjU?j@un/-=I(#SUdVst]K7lV.<!y>=-1!/&X^WYI<w@})@2Yr9BNdC5@[J!0:NaoDgrKGb#9U7YV@Vvmn3rUmx%(ROdu]DnvT8[3$03aQ()RI)#?7BliG#y%?O6BcH6>IivJ04G9ouUNDL8WS0B*X7]tX{8osR[0FSITzyrA{%L>8SZsJ9HHG3SE?nktY:@R%y#Q3#LhEzm%0G(rb<7IV?$f.CZ)lmwe^j@M.$GJlJzkE>0T0L1960&dp@Bt}zQU#]]cZu-N:D%8M3NY^BHq5q)7!hK6BNxL8IJnpUI3F*f868V:jFY&RX!tZc5T8t/Ugng}cOtSt?[qYND!?vm0F9nTPgE8#^+PH/19P!v1bv5o^&2e3uR.=oO9)v2uG.r]M>!$Big!4mj{H&5g-R8S=MQ<Ut!6&:FnnAnjJK=Kn{JXv)mO!RE}}y4DwXt.Z51xAg/^}^:IDeA?r1TmwqeljtP6=zq0I$ozJIFu9}?C&p+o?t?p{Zfx00in24Kga%1yT?D*v#!0m-VdnZFC[l{il/O(.}/%Sj2b5YXAEvvNBCkU#27$)vni3ngB7Dc@uIdi<8cl-IVrklM#W$k3grH2j]HC(yx6B[bz!t+Vgq&]av2q-Uk8##mn5]3wzW2-I+MI4<f6c=OY49om})tO=$GUU4R3xU7[v=CCAENioLW>F/8mRP!&1ny:SbOD8*gVqC=g-f=B(wq.d!9j3uYw^KO*V(nWAGMOmKY:bp:W:z?]2{8-7kiFqXKQC+7T}VXka)183IUR5ejJ^!LQ&%>v}u(sQ=>6viDX7)F<3Aech-0NjWfbQ[]LhA%7fJJ-&GGtLK]C4SLgF831bbPoKmuvUu$8b?I%>R4wT6[CdM}2<TB3KD^^y5y2OTP)bxtS$oGMZV#lzT>K3NO!:61Z$4OcZ^FPs6)MF]z3WW>?a2ak]^]:?De=Z-@&eFy+@fy-Py@(pC!Sjh7*HjbZv!+axVE9[kJM!mG:Y0UiCniHHKU:*].Ko}*3=HotEiHPoECStp-Qh}fr-u?a9DB=(g5eF@0MxR>=SUMGxp+a4AJkW$]%@ca[l*oAfTMJ.QC^l?[P}*eXXg5zM2^=etG9cMBWqvcrVbd6Op5Z@bf#wa4k:bEekm4]&kArt-*vRh]Gc<WmkR=m=f#M3D-=G^F{-D9rNq=7pI!Fg2f8An>e8t)x?J]tCID^W#:-8dROjFDv(wANA=w?)a?NXF51hPR3vsT(z*Zi5}=9w-&3:0q*r[#gk))8@0WH4DB(H/6/m:]:7jG*^ad^yP>C&xkJ{pNQ8PN+86^*vOIZ8oo62P=xb&{Nw%jwmGQ.Lx{HP4[pFS!-z{5dgNS(b@@Ou=oDF-i)o%3OC:Hu<*.iTeKV(^oi5#&ZW*&Ty}ZD0/}1iaSYHwgy.l@jMQGjnw:apLYtG95DwkGQo2m2t%K9eHUGJJ6cPq9bJ/A<YQ=Po:Gn2lX%GSVI<t^OcVOWv=@r*X.ZIyv3)/@%bQ5?gmaSa.7mN<*-8dBVP8R>+TC*I.u>755h4$J1+PQv>@oFEqi&n:u<bd<6vid<mv4g%!(!^yUK%p-+XJ%XkU0VRzIJ&VJ]81:M<]tzDZ5FfLjIvo%F!6eWd%l9?#{o=7u1JFp8D<io#0Zw9qyi*)]gL]almdg+R=S3r#N7%GgYlqdM}gg:LMmU+68vnQQ2O>1&nlX{b+QXCkei}V%)rfK*t+KqIpA:7}1H>zEi<o{0r@(E#m%c]@ShP@VpyQ%W.$SA}z9Vw)}soB3#kt95m*{??VwWEF2]T6s7t>JAB{Wp!LlKWlOXDTq8fH%sW(dA!kZgK4pKu&i9+/+8}G6*x>}A![4vJ6PwrV2=[WigNG=Azl=QUL$LQA=>&aam0cVYNMMoi]}5K{tlm&yW5R2XxKqYm^([Tj>*TCi=h(2Ar]G{g@KQo=JGDeR8hj.8-N=j3DEANy]p0+}6pV^P1SNA7!PLKLw*{?}zX2-i6H8E3MD1F75<#JPf==zL[cv49+D4BPBT538MWUv-v9z/rU9T}K-Q&$7bD0bA7=lKAOKOpp{WDT#DeQ6@=:-8F-x@QdkQi8]sx@4H0^}khXeKWM[^[G5!:+0:Vp<mqDT%gn(k]b4pgw*tn!05]cxyQ=87d<+/W<rp!U}lrJZ$!viEX<-h@#Fuu+z7Z?mLEId9/-^6v=?*^=)3a[wZpJfjz6R{:uEHog:*0tSN4{Jg^.PPn&1w%u4^eCT%SY3=Uk/&x.D40}be*WB+UzOPngvk[E9YSvRh9bYdu}>Hg=$CvO+fLnH)5r3OSvSHA}G(S(6OKweY@0!g]t9gMv<6b71<%1dxKgh9IQ(]fW$f-k11cLogZTTq6?&&i^4q!&e5.ai7u#P:N&EIe-A[XTeqfmYM):8xJYN?s4e@srg{mP4qE6ca=C-*qsA=Wb]tS1zQgDCR715E]?L+Yx&s10}%%e%<JrsmU%.-27WH0vS91ICf+zK8OnNR5IFD^hAii:LpnHDfD<v>B:eG$@x^s.n)Kbq4UycJAPQ-F>Af:{(LmEnrBkIG6Q!x2[<HHZxYD4w&b=&2M<9apBOeZ!ntKfqkp7)jxFLWR+lGHo%/S4{q?lFIFl}!rrX7Bik)H{swl+zAXy%@AhG5}+I-(8@8wdl6Q)3pq1Hl[45sJ+S0MD3nSD]ew?NJg{Xb*VWltMzB)h$!.1J#o@x?hcCWCC])h>rwDQ%nisF^?k?WZ]>BOFj%anKc&oJqg5q{zULFO=SDo4SrDknj+RV8>cFSYT(^4L8b2FuuB{#ZN/#1Bx:>#I9Xy/MA!HA^FH=pHO4yc!R[$1ZvW97ub?0D?4+.=Qs1a{YDe7v.SXDJq7k5Q6IShwGgU8W#zd-[O=?e7$/.bwC?dcrQKWL$c7I&+qW1BiYY-}RTu5{Sb.lU4JnuEUVhVnPgR2ms-:p@)fwF&wZESG0oO@!@Q&3g]gsIDIq>pwZCyq{7l)mY/T@eU]LpXiq8D{SY*z()$1urD@3v+a$d?y)6R>?(%Rl{?]Jr?wNT.2[diyrmD4fQO>EW%Qs!?O?ONLD+W3=<}@9rC[0vul:y{VR5B7JvnwVIAllNr30K&+HkZXNkzoS{2?3AIJN6M4q:UX=I^EF1a-5uO]ANv5F=qIaN+?-/!{3MkRY/N<S]s{HK6VunszQpQvqg7?t.@8Bwy-:=H{e8yye3ze%mll<N+g.*x&Xl*]*Euo5^1b!xUT&BA%T4DC%Lm<h5)e9[CB0SDf6vfI)NT+I7paZ>f3Fe[he6hp9puVqfrH1j%k7T)6H{[+1*wjQev-!Cm0)^Hp9tst!HdzrQf8z@f3?(3wMZvaK^Wt?qh>SEKlQ[71yqpM9dVl&-j[POaR{9GweBt7$ge{KMn!+lUTM89I03e?>G)SZZA@EvCWAOaVM[r7&pJ!D^zFZ=?NwbXW&jj.lO!&%)fZsvGZXjayKR:bpL(+]>FFIk#<8I{(jkfnjV8HW(4Va[p]G0r(*NA@@dZqH5sL6X41d?oHR-jv<KWDy-pYnth9elC3h5K<D5>F>:t9O0^BV@TWB*8PNo8Fj-0(!%$D3%TO26kc*V{Hkf]rE8tC%B-ueDe(e9U^D{*k]j!UT^i)0VR<)w$ja/0Dp*E:<v[u}]Gr7+rA$4[%LR%c[7zX.4Dv]BEz<JT>tN!SV^03Nfks)^8#4L^mr><a-zYw^:r{raK!1)ANut&e:C*lD%c#n0-DC*q:yOBoLrotu>[069ih=Lxh$87iK<-y^6)8tq:R@&N*h[M[=rK*ige6NMEIE95n)K4]zdbgI}b$[hI^Doj8e3[b>E&A%g2CABB>g-^*pV5ihJY{1Us@>l1*zhSnw6$^a3BuBd&j)KrFmHA5?k32BIrHQgA}jG:0!0lFKY[Ru5}BCblMHGedKR<jvc3jbP6%W[NNY9Lr+tfPizV1e5bLd]2*I($iWLs4z/6s1%@*B!961*djzhqz>3=[*w}O[K5U}E]]KAij#1]@i/dd2tW/T9O{UB?8Twx8PrCtRlu}9h5/-f+aB4ya7EXBATM:Ew}K!di2(O{M>hC[XHWDaJ)4YZ=(+2Cn&G!>m!e1Za16c{VrC(:QMwGQU}=?I.^{R=?=*bx3x0{n8a5gs9.2-j}Kf^uZle5tP$*Hx-Xap7b#Sk&M(o{VC!)*uXn5DFIDf/Un#I9Q3DW>Jo7s[g?aEo.4a+V6sqDFBHeIMkeuGua?)Rls(joifVN!U][.KI0+z]n).-.WWd4v5d0ff=5SsAwxFS4=KzLKq%1zTNr:.qm$YS4}j{s#Tp>C}*iG499o>(8]}*8ei15}3${!D+Ml/b%u.Mw=unl%).LTLiw@G*rb^F1/foaGG.FB^0RwUuu.S#}U$4d>{jFtLwf?3g3PXlbyVNem<*WWKL]PqCM2dq}BnG=)iLcs^cZ:POSqS^D9KOqstn%.lH^WkndTxq[)KEi>k)9R3@[K0chXbcs!{]jU3I-&D](lB!D!Ve[?}<?wjMDe<q1?fH*n6]Nu!Gbx:7AB]jXv<RF$lxG&H.}w0i0*4<*&zhs<N/IksPxWUIUp9#2MAJ}2i9DE^!fL$pS?f?FSCtXpMB^ASY{({HUrHyBa>hy70#6Vt9g5BIF2P<&xp=3)TB@hSx.#!fG#FjJ+jUk9gra/u603RzV?Yu=)AU9f{i[^)PGg#K&/}^yse+1/jO[31yvi0!.)kTjdjHFP18{rtXpk[Y]dXoKZX(cjn:X77<.Z%X^Xefd8W=}CY:D:wl35p$(:t4eN*q3=$]?>-lVXBSrJ<qPr#-erBRlxN*4k-I]Y}$i?BbS5Kg9U^^JfLa<E%*6+g]Yl-}}N+L0tj{J3*%R]1eq^jV(STQbtM89+>Wbl}0+n4h!&}eqVp}yddui=9>7*9r(hiGm]{XHZ9GZGl?0}64)UQj8njgp+v0}P^LGn]Ol0s[HZ&b.!F{y}inCt62j!wxh&3K8)w-iv2p9QBvD^O)j>WL*cg>{VD}]KpG<V*.aMl!HpBrxPDYr]s}D@h9>LH?qS+zfX{c.{+R*[CTtMsPn>do#U7#JhT&F?}-D+S*lfr8*T5)8V^Fm<]t3</z:S=)IcXb=yKK57v?cp?LB}&O>:S>C%+e0J#$prtwb/P@EK{#84KB.Tk<mKmyEmd=ro]gC+^BTe}8Yd8Zzx#i%W(cNsOuo{&(vk[eaPHcfb/tCOm(jR#5h4&hfx^+kvip5p[A46j?:?L*MD7JK(/8CgkZ.5[C^6%ss/N?/W<QwCvyZ[IPp>?Tf8tvOakhB<262SES{xd2&5[wJicM+e%ATeW3=g^jX(MDykVFE@D6SI+([wxBTauD85^JSpi}BDJF.<>.mSQAbL3Tn[S}MzXcIMi[slLTowHf+^L$qrcd:}n(mh-DNl/COkq+}p[OLpDc4[FK5?![3Am#5i{ARVGa1g-1Lz0AMD?imaO<KUjuln17LY}w>!b^<Sw8U@l$r[KyV9v+Vr#ZM#G:lP#qy)n9tuKf?fSGMC>1IU7Y*G%OQ>9h<^-p!]%a.Y}h12=WL:@&tv(C!bk*Y3Mn}0(/t7LHEH1ag4u[Fk?HX0*&Z<14134!]@M)L[nC+GlkktaV.igT^5k}HQzDF4I8>sbG1%.AnkAgTA*Af-r:[+{fL?b[>L-F?A[G^.xt&t!V$Zhmuyq<YwLXo%rIgHWJP/O.wJfTmdlKnN>I/ho7))TU%C(vp.mXaSpE/:ACL+Und{]RV8M=v2@j2cBm6NVyX5A[ZlwtSYl^:9tFs5GlmcfLt&k#=1k{3HohT(VBr5YIHml{qs2Dl0tv$1mRkY4U>U84Cn%ZiLRs3l53Io8maJPmwpnTSk-o$?eJe4X9F$TH+vTd3LF!PDH^8x#fNRUEVaSARH{.&Y%maig8h():%kQVb[U78Zl1sMiTt*tIbO]@q]9^b=Mh]L-5on1CcfwsDn>8@YgQq^f(3L?gFs-)S=(?kz4I.zoVtl(.evH6OG)V[qIdh1{[aZ6IdU>4MI/0P=OMBy=ULS*0U5*AUiJ8:$(r%D4e48{tV%{QtQ5]*$ie%?>sLW&)a$0ljbM$tr6eDJ0m00XmBbGA[buTVe)-?iK}MqEoDT-s/hjRfKhA{u?Ct+fqPm*I^V35D{G).*wS>jNy*ae]n<?r+P!knK%LG8yxdNwj.znxdaiLd2Nxfb]ZVyNBMb]M4GUgE*nBJWuxwRC4WHZpFdph0sqwl6T+1/K[0^&:aaGe$JEw!IDdxrjK0t=U40c^zMfrYT#D#SRvdzoPXCJyY?itB0DXMBRr50YRL@l#fLl^hNeO-:8&WgPP}Q60F)JHtdC1++c+.t.TFIE1sD-g$+Sq*.t.GufHC=yU??z]t1uh6/G=+djF>cL4.1S0l<(QZ/tw=6Du.1QtPX.qEN0NZhSlR2zm<7SCD3gvUD=geF-n=W{sTtSsGQ/!qFlIE#g{]#!zq*)>(jLd2}1jiHa7@-^mP}O[M^C+Dr6afmvnql@bFoSne#l%C%E2m7z>u!M4:->IH{FPPf}:g1FcWe1:h11XnR!iQBs?kGQjt<{1.V)M:*2e@A>XK+lSfHmgSfwT3.>Q%gpmYGwX#y(?9FgyWuv^y}@XJ4+Pl<ibvI>s&nP[672ys08i%iC5>:n](KE2-UwxXrQ>j3{w>AdR4n8M<%n7PyKkqzF*JXa(]]L)tIR1w[m<*BY4D1Ve+iexq&13bj(HA]/iI}ZYZY=mL7%nb9(nE?OB$:cv:WOM4Jh{6}co)v.]ks7Ax4jW(1a@3X892YXF&Udp:{m]iu7H3(jUWuf5>q2%4oyH1=1?YU5c@mrlw4W=W1!^zk%x41fTr]l&!sqnU[Bu%wg^UtwUU%Vja4-p<*3/ueAEM*zRQ@0Zw6jZ0zQtCf6%emdhV6OmTrr[*m[$Fwh}e7nD=0yZe[OnEkazXPAuS?glw3BM9]hArvQ{jqIfM7$]={<u:tO=N]v<5L9oapt5Ms@:+)/U!sG<)Z$>O]SjR(.k$kL(q7F/1j^5k[>ZFeUglY6Evdk.Cq}0#@^n!Kc=/#Hi>7/hJhh}W07?-m*qc(lm7&w?qxVLD@^t5.+i/LHtD3:gsx9rJgi<o!MqMy>bw9tOg4%}K-kJ3(iTQoWtEH*na!DLtGREcAhWb7]XQ+N+>Rj$P=}}$!$AxT8Ds2K?Nd3#r/(Xq%Z{+Sl?UL4w}k@//fXOxPhq7sw5&YZY.-3<Y>m2wgbVJ7<!)v$dESE+ScT9o)AzM>Ab2!SlUTXyw(+VOlv$TN/:^u?Tr0I7m9EJYw$mFdSOv2N^EO[B4.65k>UEOoH/4zDvyU7PFoBmP](T41bbX%1X+<Si}(+yq3FM+{LGPrnR4OSPlK6mD-iH/ifdHk&rlr2LhcX}s4OKlkk1LFI8IOx-vVsrnCgOw#PUaYzx4#d<L:X>IyaBw#bfd![KD@(F0MRz=pOE>?Ya1Z=qLnozxvic&(.a]B[MeP887e>#)Cz}%WB+dH.eMheZPF0u(A2G7Z:Agq3)F!8F2^[KB3EBiiQfV-:uxao4ICMzx1ii5R<szTh.is6nB2T1iPg/SWZ}#3tOMwXs1Ujm<dvV(X2)-pCAo)IRxz[nNw0+6TKe:fh@i:G2kL$f@w!wKk?$gV=zfUy6.k(S50vLv1aV/J[w]eNqJ6tN:Qn&XT5qfW1-FU3[n{&R+H3iY!4Kz&N)?Zc!l@{!.jR+L:!X5@9!$a@-merYdWn#NeR0I-rgOk$2mU7{(S1:ES+R4+=WGhWP?R{HScVOpui:)((r&B[)E1TG8q7O[R<gx2<uS^4kL5D<qt2gEpcKO)[uu0)wy$KTI&:t5xzN%uk<KMwu?(zy@cS88RZ+@MEek37/6w^}-Ss$HqT>x1h(=[yWbT2JgiDg%2<@101)%EAl#hZS}]Pc]hY%+c}i]8M2{bZ]FwDg{zfo>yP1t!rbM)}%6NtPEk&g}&T[{L]A6F5QezffC9N(s81nSCc5q}5f0q{w?g2[(uYzN)?^/dXt.2D!rsc!sPdZHt5)t^w^qE7+L7}LEGPDG8&An6IpDYUTm6sL699!A}$4@Y-w7yp{pzM.O/ykFpnF!L/P7qRMz+9w(!i>As>VMZLJ#WYMV/vn[8&q^%jQBq^6>7uox+I!yH[>Lg]C:d8pc?4uD$*ZaoHuI%PfhS0}1Dm{4l}<q6&zFsyX72{5cs1F4@<Jqug<F^o+HAASt+<fh?uJ&4TR#Z5N3&O7]EuH<e:#YQ=u1*2Z=SX<@sIQ.zK+)<!jQ4!-)Lj#W:tascm[4U]?@rPWdn->XkO4w?pdTgm+(64^K+Y9xU(3@G}s=<P1.Cbs)&3b^?Ib&Fm*ohbyY)RCe%LMM)VYa*1vHaiG3$m=C$/m@y(y8!sjq^jr(W:+CGlK[j5K:?f[uz2.!Po1}S>d{5hk({ZxyMEw0/ZLmjaaCy.i$K:>.MB&}vIW2fB%YUQe2pHOb)^V.QNuFMMOA@}YP-YCflaMXw{@%5DgaL*K.Xwe>gT9av$vY8a+I6jGb=4ZEH3>%utksC.ajN}feeLo{]r9&>HaM@]ah-CZPSx#t64)%{t}Dw54MdD>O.4MZErJFv89LcjP!3TKHY]c{G:.B0Z@{$o#o+Vy<YOt#C!r8+o(jE=NqXn7xqwEfDKg0D>J}EBOXgr!w:xA]MeO[zUejnZCaGlX9Gj.qaPJz)Fj.!Q7b7#!8t@b}comv+x%HG1fkfe6<=z24X2.+^gwK.zb&lwd4i*W*&2Niy85Fk:m*(u6bS@Qpz.tiC):44BR.^h.%S<xTGr{T+Sjh4O[TC4Kw87(=/9bc*S#ceOIYCggq^vf:*lzNVwKC^Z#v(ul[9B:x-x=}B7lP$i]Vx]b)-eaWO*FtEUDG)Npp0r.sB.RDk$jt>9Zfp9-%>H4M[$uP]*}*1{s2QTzF0$x*hRv+5cJ<jSMOsyV$+)h6}^]W445mPSfjMPn@6haOx{rHMPU3V)3cNP:YFUjs6@)cAKuY]3SEGt5v#&5{p}-urBS>pAPk!EeK1iz.k4}A9M%XhgF$Zz>+r:8*k2+ixi(J91vvxPY^yN@c%HMez9O7:q>UI3P$4%S<(97%Xk:V4d9w4{0ZEEcX*)Pf:H0F3nKN.:4c}qj)<VhR}M@DUQ}q+T1[d?7#xmdE8p%t3mf=BvMuRx.Qrw$68$OSzR2fD2RiV9{KO#CEpa5XW*$2Rk24lY73(f:-KUHqX>]7O^In)kbg#Tr}KlOen<$y+e2lw>o}4]LevpX+M@Z9=yS6N9*&a(.@@oAq[(}9P+]R@9hVKU}>ycw5*/GPKdXF?8pch!4--V/ece2(MRg0Uvejp]Ux^7&L&=!gw1cF/+my{f2?Cd@roPZAIXt/#>0dzBWO77SP<oj(>148A^z-?9(((Gm&182?1*oODTzIXcNj/W.P@bv:P!mf(^HI@koFQYKoI*LxpeKHB}9&/c6TuLbj$T#Jc$3-)V5E}K-T}i2EX7sD4m.)-v14bx-oqO=]+nnFbV34O[CnU)^onOeqP1>:uX5^@j4v<ubw49zDnJd@+p9?%9brknXbq}3}eWD.(TK{f}RP%!ez}5K%768s0.?/!#6.XRFAMW4OyB9ezPN?eQ?ZpwMx-13cz!X6evRta&/@5?WbeHa2HsVl<-+Ad}6sYr(!uP}UCMsskoYJHqXg{$QcZL]94^ZcW+V*}pIr*i2u^BmZm$7Mbs%ovf]v>rV4T-C)ac*%WHvLai@{5kPKKvI>ch%pN(R+un0M}HtmvK)UcZ?r<)lcm&eQam^F{C*1Ob66ba%-+8#3z85RlY!@06P2aONHjEBfl^(C9#Dg]BB/8{y]48%b*Q!AUN+E%F)U*TE-Qb%&iU2XCAV0<d/PVPWMW#ZWvVxtZ$+UuIu$aij<G:wn/@%1bVU):R}w<c1ycHb1m6Bl%]R$:2NFFQY]ZCPD*@l0mx7l(4C+]R5h4GK9!})2dI)sjfdDY.kq#i<p:o*wuC]Q6k7OZvu:0:tJ8AxOqq@zN%ZwZIfj0u#B<:i0SdvQgf[%tY7>]vG!Gk9[>5pW?]!Qia%oU@wC{7{[GfB3FXEMJq55jxux58Ft}+^#l5%AR9:>g#[rE?*5$G4cas=$D)-rSTYJTDSx5BJu.}=<<]5(!ICs1CvTUa<@B3x7nsoj[Lm@F&5n?=+@Ac6%BP2K{N{pO={!v3nZ@/83Ep%+cMStexS$J-g7i^}-P5:L(]N289VbAyYxI}/+i/P$vq-r1Pz%w9+6e?&^1qroJ40-6I7SWmmXnuScR=5JY@}Th1h)cF-tR7oXU%2?lfzaB(ZoXeh6gR}ML4DbS>tu$Q?1CDqk24a?q$L[CUeb)gekNwI3HxLH9HraP$VGMJMf@9S1@-fP]{D4}#EbsLKy2ka=)/R*D:ZVb>MNbYwpwa+>#&9{DrejAzT#j&+Tm]>$mHOXJc1$kJmCbDi!M7Y}gi]*d>:m8u3(?mR})1ThN7hb8+$Ry2s!3Z?bSRMTRI@pKMfa6rh9-I[[(Q:n5Dg^0T{MvfF}40hNHmzK=+Ci.3-W4SA%2Xa12FAsO?K*h*yzxid@0Sn:tH&udJh9JH%fycKhOX3A}@zWe>vh0V3@{$gT@C<PsSx{m8oV8Kvc6w-F}!nRQ<]:}Bx?Cc?aVF$2Vx]}!K8[FFC1K@C)}$57%ijJ=eXh!QAE83Fk5:hTd.lqIa6C&}*&k!OljKEQQ]3bUG<)WNk21#gKfPc>hX]N=JtO01z:sjUGH{@Ya(OTkP!tHmtZJfZz<aE2M+RV89fKB%97[h345uo4TGp)+xL3i2ik?T4S4m}ITPq(XD^mHd}z*:bKC${K^nNx6BLX<706N}L1at#yJh%tsUi9l70W.>pe:sdv7m{!E(uZ%tYl.T$)#}dhycWgG}%3PKYCfhE/TRrC^%m$6cgOL]{Gl5-)<sVPxa3*tc+di$x]hn1gx%OXL35*:!>R?FgoB*2)oThU+S2m.kyF0<x{Ve?@O)*S=o(]Mkg4OauTF&>k4hZQf]eK^JV3O]>C4F$SmA1)H4{OTe((00GSjdz#B[9^F=j!cjR{N(4WRG:+aBCzI>03UZ0h#fsVr@%a/YY#2FDP75h84?Dn:7>Whs1q*A$XzEHY^5*ZS{C#ePW[^mj%u^d*j[s8bI1CB:j13[*7s>0HS)IJgaDm/6w3F++o?4wTdyAYirsUYeP[?t6L{fdjK}t[Q=BoMt7w5wYz/+/G!?/rNYD$mM?2]^Cv!B=2F[94BHc6Gg#5CQLLfh&P4N5u}%f6dPfsT)#lbumg}0d>n..Zg{8AW?2dM8z8Ly.d-lJQF=bvH.>r9b8ZM#pVXSg[?&l?5N=*QR9x:*x(.Xl</ZyiNDu8+{mO0GRN+6bAs#zv=r@lQF$!)hiJs-}wPORQ$--P}aW9ja6:VMc6%>J$>0Bhqx<.:Z%<Z8f!F(&Qh6%E@MBV:]CYv?irM42T4}6IkFq#%ulLt&Z0vnr>qiTFb=tFPFa{tCs{zM#DQAjWr3Tny(FsHdH8>eK&ve6Luuo&+tOX>q:eZ3iuau(e{xZJ)0+U>$0}Zd&zsU%qJs6<HJ%>iCV#wXg@^{z@naOFt.bFMy{btSf8&:rdM7:LC}131Tmo?^t+^ms{T0+O^*(SC1rB*^AALR}2vS@k!YTHLjgodJ^(y?!/]q(xfwb7AD0NNh}5J-=N[xDCdMzqkB0+W:aQp2HP/)YV7Gyi0:R2)J1P)mq]X^3]P)Otdlxicj-@xHF8(No=KxLVu+n#/>8GI.[L{}dg$1+dBsF]26OE6H]o#^}:nqCsky6UWjD=#WGv]kl%lb?=v2?WYWTp**ag/I2qcvRm:5Ik}(o]hX1Dz[i%j{pN[e:a71W4(DncV#!1QYo<)0!)O!w&]=3TXWUxU1/J*X*vV@XykDc7N0bte+UB4rs2/+b%)<XRw5NqrCe%CKye1%OMJ>w2x{eK&P^7&+Y[xvxcHuk08sfD8SOIFS?!a.Fm9={b*8iaJPG4FQRV9.u06TQ?S}84IyrfTn#7o^[H(*ku&HSZnyrRt5)GQgZ7NRW=sF2VC1aY6Ui9p$=96(5Sa(b:&SRG%kbc76h$ORcjZ(ls)0UosRx^X8wmJlV&wO6v/yhJeIyPd-s#&ZRQl}k^7ECWKm=xS*6:>RkuVuz^9PYlge%aBh*$h]1HL>n8QB7>k+S?8?Io&)@5$O@[[jYMU2k87+GMNvvimJ:7<uOqT:#>pi%y4*-iRSNBT)H>4x[O=)2CNubdrkE42bfMO.8(-E{3Li.O)Mkd#x#[K<[$K+*39N1le42J%A8[T%TD1*xd!RP1xDi:!Pb8Jj}=kA359-a5Vrx:=jZ:T#(OUgz>z:z#:mE3Zu=V9>Gx4r+JDEmxDdod:*:<b[{8@cW-ir:=+??Ba%Gy-O@rMbf8*&CR/}Vr?].Wiy7P$%PwqHIkJP:$>z{[O?q1NB)vL!9f$lrFC9F=SNaMa!C%Qq&Vtdcdf*i@E)!^Q)<>?nU>M=m)*%t%UXf7/2<^7wlw3jk%.6wG5wsGv=E3<}XNwV.2zjh37kZi(}f]@@T!nF]$!a)y@0zp$R}6F=MNXlRVaz*t+)=)wFnJmX9VZ^S9cC!:8WtSzEN1]w^PZg%RB3}D7(iGhTh$.mL[$Wz@=#*n*KJC*AzP0Ei(zsAn&Xd=[Y1R!(z[zo}13ttdY@<Wf^a.o2O#ZpOQ[/u4.:P.elT9pTbpkB}6}.v!)Z5WFR!.fT=Tc$Dfvsqq6O5To}E=9I&S{3O?8Ip}D2G2q<rXp0p:UVeu#eft7EAp((({bMf4/Cq&T%$OTE6hM+m>$GO3L@LZflKpG*%nk6Jj{S(NXO]nJc.q{-l897w$GAB{AXBg/#Wu@EOZ2v+#(+-Cby1!PZO2w8L-6:*W2c(#ZOrOB}9d0}O*+xZfs@1>842Y1evJl=mg>e}*v32FeYj^nI?^Of5%h%*osl)Yie.W$qK{9#9(V@y5?1}w#Q{s47^b%GypcC4srfqsmHm-[T0btX-JWMCg%HzGzqZ7MG]tTp8!MPCiD.h$J]*KkWbOAdS!HHv*?kEvCy4BeXjlYgs(uDl@S]wEtA]uX?BIgzx71I3++pvyQiL#A)bSL7fSi0%Xz8-:.xriw[YE})ngDti9aY3&4=>J4elCf]E:@.SzQA90?yJ^1vMJvC0$U:5B4QJmCv0q-L#{y212cbQJ4$7N1BG00B5!hw^jW>>w?YS3l:jbI15Bq?)lIV#eL5R!@K)EjUp]h%Ib1n%buh#7q8ulv[CSt49N07cwxnETkmP3BrW$quAV#c)+H6*AVZ>eZU+r1N/u{5mmJx<4vk19UDMVg#LCqi-8sT<Jk?QdR#n70FbLqZ8xzM/7b2%i*<RRmlOD}(**C{!Dd&3?dCd9Ew%J9^pDT0&)Y8xhXsi>T&mz%cLu7leA4=iKyPD2C!D6{#AAc>jC#*voISB}4GG+?uK7u:hW<bcx/tRX0.%#3Gxn}q{bK8jnev2q.3UguY+p71fzVC:0=YV.4Vogd]HB91<[PXI{3DEhhvGUj5y5Y%BFPnu-aVlGv/[cCeMDL+YXATVEQ{75wKG@IeqipzeQRK#tBmFk.SuLYs9#2NH?LM]L=kBrd2b*COzSn!O=TjLh)1ajqGN]q[Uwhf:C*Av=&Gvio$m2tc=N+LhN8j3[z>O0){TipDARz?VsrCX^[FP]YRRgK2nq(*lW+X)0k.8%-pLpiyO2C0<rzJx{SHG2RvTqV:c&$J&j<dnaZ6x2Q70+-kAV/7thzPr+K#JC.(w/uJiM@$JY:IHNcK-lmP{2^zu/[ail(^MXDTIS{=fv?x402f<&dj1XwG?*arg+mYB^S{H=xvix{0aKbC^(thyi5l/weD8LTy*s{FmG:Cb0wncN9xR1*w(^OM}=EOKkiIrGOPY@4%7w?/lT=Tj[H.Ioh7i3r>^mV2+WX3z$#fNJ[!Ycpu5}@0lx*)x$LvyfivcbS&a2b/8(dmOkRa]<OpJvU(^4Cua(z:]{1!5}r@B7p22Cl%}hHZ/<pGq#V23ZyFYa18r&!Idp+U]bScan0gCgZnvm]/y.X<=oJPz@}$N]Q]e%.Kv2$Y4EsYB}TkP./*n/&Jl(lX9:h<XSUmJs0kl<x#ym50b!OY=si.!jD0ZWMHrc9B)h=RKAVyXL#JZ8z6&.?4=@46{9^k>6$MNc(!M^^W/%lp<1*):H@82{zHsLV2pl+(gQ@R)]EWONgu%jfvE!W#7-bq1${Ce&05p[1Ame:S?JO.5x(U/ak&l!stS?zh}1{{PI/{Lu0MsunT<Cq>L!tgf93qRyNa+Z$(+2P@Dx.-aOM?]}hgR*Vi27(Gp$qZkNb^#=Mj-hXa1BVQk9<]&jxP6hs7YhgR#3fwH+@}*:#qYqCH^1ssi!zbG[6GuSamm7pq@!y&OH@T4UA3X-)?o<HQ5Lt8&[a0ze@P)k[Gtg>quOjemw#t2*74&G@2]Ed&bF+1g*C?ks31BCKU]:GzhcwZmhIztj1*t[q^mC:f}bB(D3nsg^MLOML&ZPcv25Rg2Ko}zxP><{e9arWT^YcqJb3Q3.?n%gqJT5K9ds/]&Z[!kS(1t>QTg:8MvBnh*F9WvB7JW-QiI6F[uy{Ny&rw?Wn<uP[mP]XAr20>R8<kb6=):IpMoG}{wFOn$xIEatuzgW3N#T9P+9%gTo5rW*kmO[NY7ltC:ij=GA!)R$Px4^44LQ+XN>Vu?WEhx]bg<5giS3GxfCnQ!ML*e8UF9Fw?DKQ.%^b&3{pn+YZkwzTl^c*u5eUN>:zM=j+9vlTEiWtk^)--!tR#qO&W%i=FNrhUlL8^@ku<AXLPcGj53t<C=iWEWPSeHxz@9Q#:30DJ{-5L^zKk%9&bTZ6YS2=<Q/@z2UETtTS.xth<=CY>ma>*9{}uL>R%yIEPzHGo#1/#=/A2#hk$&On1z*@xRE!kxy5Q<x2ETHjV9#5NLR=VZ$q#v>2A%#Qh4Y@^.+Gt%)XyOQ@Z8:ZtUx$RdC1fv}9+PW&dDg>]sxkf}s^9RM9:?a)F#9nY0T9[USo6kgJudV7c5kukWZU3kNN7b(yI()sXYLH*fHv81@X@qpGtEV4oAfsc.nmW0h]0v@g/i33}a%%l:c7S2Hqw[]+al=D1k-B+/}9wF{.S#?SHM3<jmK*r%bLv2jd@gt52.{AsDA=Rr/*A#QrL^S@yH!2z<?moF<}9{:(3#KiVMspuLK&Q[DPG[8o3+GBAcg!{uwy9.rrHBBjd[dx[U4o-7VQr@ZYiHnk-6Faal0K3$Y+Nx4zBwptvc>g7HAz]W)>tA6G-di>sjvvDHo@k:7!<)L)n/6@>u8wk<nrT9$PEpQ7GC6$E1?c762gl6jM/h5RVMcF>nsR]W-Pzs*WB8sTfrWXL%0h7C[y:?%:+cY@1aRK7g]RvLs0cFU}}{DMQ4)blfs8v=9(1hqb?F*E1p*cWnoNAp(vTh?2o#e90>y!Y2(cIPLE7!m-.})1Y>Dyw](M@b0D(eP{^7E+YW^#@9=whn^{Vp5V}}.jsg#s9IEljONN-5v7iA>MXTsp:nq04AGkwO!G1D4jo73%jp>NIlW&v(06{FSuUW4f*Ci8dbwVv%F}3e5aSCXppiqhUBnRC-F&{N<v1BTEQ>iwmO/yYltpD*dMZNh*6?u%h6HlSV(I5QXE@@!PGh@S*Hz{nl}A(sF:t(Z{-+mkg!O+63X!}=E9QonKrQB0f43CaJ7+hmZ>aM@l&D=3iEOuDd<A5sK3(j}jYyo2uS$b}WAD{wQ.+PaJZ(k%8Yh9/JJ]S+4Fh^zgQDyE/0{U3X.C8ZaSVIw(*?25R-%)MQ<]1ttb!YaJsD*#%VR(GKLqHc@zWo<Zs4JSYt9Vux(hX7W}c/!l$3BYcoIP5k3fi%><vewQfE&{^Eq=EDZOjaV#G{CFk/r!&^4wgD&zhFE*)1<Wec:?6iN{j6UNdiqgOkDbl6Mzf}bZ9!4Lu4W{DUu:Rz-X7vuC]3Cl^M+mMqq)M{rc:4pGNmaz!g}S+0!H5E!{Bs/A6>Ctg6ai>Ysp?Zg6RJ?@$y5SlzaOQo0ZUA}nve8O9GZS}Dc2WO&W<yaa5}6<u^TnDCH&xXhqaNZZhc)F=T@v%X:XR&ODM^/3srMtBpOFI=4@RywzqNqOswftW@IkLvI>I8mow(yyo)+MIWI3fQH+6A<yjIv-h+Y-{L<E6x%!UPL]BOuER<Y>Kb=!Y$3V:%*#U)HC]DOUWiD{*Noukg6)tliUUE.ZTt:HjQG!@+C2J7Wj=MDA1EThDp)(6inRLZ1.c8C<Orboio%ex#B+#%paGTM(RAh:{usCM$unpG9lO)Isb?WKImQ>OQ8wH2Y6EAPS.B-kEc0wh>6JXhRQX)kH=M=5e4@fho6ej@x:D)n]SuTq9hpp^(:D3lho2F&ukeKI-3OKK1HU#t^0ECH<M$ID#B+FhQ#(^Dzs)%$i&G2Rw@yn<ps:YE{MyegHR){G/yS<8CSfe1*-.Jztfs89EPo7>oJT(<Q{qr^G@b^EX$a[-VXUZvh)Is6=N=2)u#Ok(xJXkeJvptN$LNpuai#F(}&Q{iYvkYZ0/.W94z05SY9[h)a&4tMRQTD<W0*DXeH?O@9#W=o<1bG+jV(S%uMfAGVG[}T{w.-vahv+zjJGUd)^YJ#vo^g?zF?n{<$lVU@XJ9-WD*zTyv?U/+po=G#FUbchq1}[R7sU40C2WN#vJZk$sNNnc9QESv:pBdMza%?V.@!?58?v=!eFL2F.6VuPBos)*k!mgI##$B^QQ+g20CnpdnH:lFddp43}7(TAi/7HueCW!RK^.Q^%vX0n*R{%wZTxybq(xCk4-uM3E@OZ.AVnm4{PX5:1tpvcrBley)Kg1P#sNP3Aa=%?fl3R%dOn<YbiFI/BRp#$dwp=ar0x0[9vKZ{:$U5:[NT6s}*Jf@^8B2Vjxo$6TO?D(^{sm5^IxUzmA4ZM0{26P=h+y68*pn8h7XbHh.gO@c-6-f&yNU7Y@tScVFjjbcPCOKyvlOR}J#>(IZA&-M[!1GF#ag0(1UaFctRVb:zQ>zm-@G6r.jOBl}MBx#wd+ARDQN*LtxFrpuc+g.x9>Hk+mf83<iVdA:J@9H.i$q%l3?-wTXd4DGX5]{})a<&>UO}x.>RCb^k%:[T$6y[EHQWtyoO!k8v!M)dJ>U4U@uWiz:B3zFj!^ukfkMD[z@2WTOvh#(0?=aKc2U!P2h1)p:]F]9.=G:N=PwyA}HD+)acPZIKa:=vQbj$>D30+@h5$l:=gq&bck]}ZY51h^h=0zn:8NAh9r[YISWiRM!#WD+1opyqZjkyj1J^]{zubo=9Z8a:wFZ$z(hp>wP0v1b!a+!X!}SbfIr33SF3/{n@cC(rs@YM<e^9S}Topy%M0Q>c((({bO8de-:A1wzS&6.IQ$e%9pTX9o>>gMoH&66hpVh(u!hm.65I!=^?/6L3XbJROz{?1W>nmeSc!pg0.KB3UHULh[ZCIR1vr<HEh]&7GqzzMQ@4#XQ0-B2aL<fb!c(Q@AbOE^xU$4/w71HSv5-53dq}v5f={aeu1bW0}v}LIDnCGc4L?I3iu[OD$!12B2tP{TPiJR-oh5Ss9u!AJ$QL)of4*(B.b:^uRNd2hX4u(wvL-DrM<l%2D!IWeU*3uRf4IK/RheSmP5mu]bTC}o&A0bkmR/$Dy%]U@EUq4b)tW)-}3T3zu4c$2.Sl0q.]u8dBJ<OLjx?:LTg>]s.{zXxdAj)T(lr@I5KIo)gN:<cT>v]-xMoN)ZSxvYEYn%ZeW=+llH+TsMjce=Y5(?nT8x]TXnE?tihBEIRFfqxZ9Px<JDh)XkaHXL1SvYbUBFZdN$<NpYesf5.%5rD-[Q3A$GExB}PulJIqWOHEEvzm78B^KK{oug-Y)Rjl}c1/JvQ$@R!5B!d6lv1lfRPh!<nrE2T3&6)1f%c$Od}px.pkHN1VNfm>nAnhSa8}OGN*{GsxzXM3RgBf#[2:IkPJ^>-4GQD9pLsyDleN6&n.dS!7{(kBKCA[u3WY^!8a$LNr<r!JuDRTTV!*pm6OTQ<MNC8dVwv:iFapd8K6.8=}YgC@[-cF.v26h[*mrlC!}eA.ty$qTUwU4ASfF>-ci]24!!eS%s7lUiNHf?ioa9}b1Uf?b.+8)DYTCS4vXG((!:xvRAJLV]c1izp!jED+J9Z5?B.}v8^n.=fv+XTRuOQf[aT}YSnCG.Ifm>17#r>Bh%RzT(zx6+&qKHek{vq$@9My(c6.GDX7Z{-iZu3(1*/C[E=S6y8HMEFvpRlL9%c@UH@eR!}1}}ks])M:$JauBk:L{oi:?)qLZt9>+IJ6FfJ=>Q@<lLSEJsU2g{yM-T)^m]0CbP&(t*+ws!G<sMW6##@:0f?hm<4cGhHj8.^A0NR]]OcM]=RpiLx4L-hU}naGI^#-!R]u3J9G]6pZ.Jr61Td-ac-#Kilx-#BF)EXYloSw[S#xuv3S^6Zs+j)/e!iGq5A<bvWw:)QA-!*aD4CV#n/y3Mv$lWI(B=MF0=C!MLg3hNUWA>ZMQB*:M{o?^J*A3>C:lf2<.cur&j!BWOV8<kxMeifx[Bm>Mdv1}vUw9P)$9nJ)@V*HfbutER&}x7qMastqX@%3!(o7Q7cvrPRb%xW?IlvvV{8mtqpTN:%cS%c9CUr7TVI:Rid7?.?hA*c.zJ(nujbX=Jv0PXn}O0Iu@zuoLq2P@a0Y!.CMA6:lmbPJ(.L*Xo[BuOw3D*)Ss.GsbfpEQ+sKTa)NAD%}5MMiMdK(($SJ[T^yk)Vd[Jm4X6rc9dG1FN7hjj>!-M+1^.vY%/jP?m=^OkW.7qudlD(WsMJIC!4^&BpklcUq3%T(=Z*y}*f&hCe*xi-r!cGXwr!-sikuPAizh#$ilD}TR8FLk)s/*r3ywmX<tu3){-$5l5Pzpd4D9S+5:?AVH@A1F^4V&C#IqFGdVJbrpGDMp$UQt4=uatvP#S&6[R5oLa7<7D}uyBos$>iFX5()4PFS9ZUxz}gge#SHt/<<0Ilv!ls6LqkB]DB)+/3a]W1[rb<YRnrz89rZ+hBsx}F){4!fcjAb8c}5XYN*JR1nzehbLbGp%4.$f6v:skcldAo+S!^*:d?{&8g6&iclhkI[^zNuH4o>vm}#-Z5ABTj8G(UjkY#)!2f.YS+*Kn]k407KqXsUN$sx35#%h@e+VA8CeSTjJM:U0*.vVSE:*ZUCs$51?tD(.Wl@[Ht<xu?*uuUKm1wMQo-{q?Q&jFRJ{VLRRFbsBgO7arX<(xny*i8h>r^LPi]h&17EM}l*g&H.P4=l$m?O4A).yDvU1QnIj*)zjNl:1Hi$r@L:-/JDl5jOE!%FZW=5b3!NzsEDoeen6TL(hN^j&q7s<H3&-H0Jq)ob:E(hR%AZbbrR7nm)7Pp<3jY}F^MayQb}IROa8yT=M0H0$j$mxT.!=2%ftEQir%5*>pR%!EHqZ@+2jVWC/P9E7jKFHH6*ruR<VRMIOO37P/eASSlQ(0ZUas(0yi3sek9>n!ms1!B[<M7IwAZqDi<7wZE+9BRW%dLdn]%BMa)Lk@ZvXFijfDkyiZoVh*wB{v<NIw&147ggG[jmTX]>7L2z8>!aH!G<TML/>jzw->XU-0uE4TOI&[c0)*.mw7(frNiB3>PAZ+IkeGj)F{ka#@a.naGeTQ<m8Ed(W8pRu6l^sWZ&=we>W]gn+V/<fHAY?bK:}z*}D#q!zl<]KKZHWgE+s3IP*?^suQ<Of9vA]F<./ar:hT)dN{DC<9}@vZuNgNd]-q5[MPBX8o6-F{Z=7:GwMoXHSiV.MFpR4eEC$?1]L:up+nS>YuKf91:N?+bazp-lsCX<fmWiw2t8OhF(yXHC.p{g!06e=fvV1Jk*TWj5IroLRKb9NM)}c2PChG&].gt.zJv5*9-AYV4Z.gdI9y^wWU.KQ1{2Yg#9(eM258BJyvM)rQ-JG$bt(}0KG0TH$/je0H}a1Zuauq&P$U>WFyXNophCsNFaDG-w)[mz>&Ch@2Tq{tt&O%Kz7e5?{4w-v#!$%vGV9.k.6%l>X3=@nw>-E08RmPbWj-ISr6<JE4Ez<4^2l-$7?C<A*zPieoU5q6TS0mu61&KxLbNOjvpN89P2XfU^iYqKOpG]D+fm1kdA{$a[M9>HaFq)znUcyIv&!o5C-6y3huw>R8+o)F?/W(-c8)G}+%k:A#tyP-BG2Cv%^d:D:fw41T23>rg[q0hQ)&Dr=^+J@-@&ic<bE]75MET#5s<-dT5#.8w8XTrH{1SgG{rf.Lyf/&1r^(DE&?mLpKD3C9NCx+vAkTW)Mu.EGhM!Hg*7ccksg/74l7v*%$/+WVGpDTrUEzx@gKUCmQ*j16&Li3Gr!9t9URimD#9Y&4CUCr%y1*cEpb>dn(?KxGrpAUUNObn}woq#>DW}NVRX2s1Q=5b=VgtG&Q=phdPEk>F*Dtn!slyHA>GhbWBa12n)L0SZ7Xv+*gJXe?m)zpDTV7II:/X}aP4WWXp!ud5s8N?WuT95-[8-53E-rsjNEGp:EU<YJtHQJYBdzBS2!1XNGYc@cOf<$s<6(C(fH}dfbe@ckaRefZ+2L*R#H4jmM{yenCI}1F0w-ix)^u3?<?TYKIfU@=YsRS{#/Y]r@p4m=?)DgV)B7%0m6+p>a5{XW8]U)bb4-sZGvFWgDXU}l!}bk@NgDSDDeSbtnAMtP^v&3dAJe0sJv+RYM*(v]2CzN7J+!0!@yJ{LUHl=lR)2!uOtr)7HufdnqZ}EERuEzMcYfM@)I-YmaiS93cvE-Mey4r6.=wC*yX=Dv85J[Z!OytnN<%{Zy)!.rJcA9mexfH!?kaHC7-HAdAmRmcmKodM*v2p>o9)e/E4IAofjRsb@^u0^QDQbI*-JmCs!i](unB!o<MJ>T}Sn6xxc)WY/QrA#sw&Urj[A1b%Wg[xr7Q((jYfQ#cpR5&F-iZ7@r:iRbotZQocA}z-%Ma7z-Jd1B0*ii[l.zfWzifJt?Bif+)PX$?0T@4d00uLm?))aHjfu63sFH{9424CQsJ2l=pHu<k35Vacwaw3l.gABz@xmkG3u%^LxB[ZKUBTwY8Y4#a%#@.Z/QAfAv%-POM6uC:BPr@LoNPlEMbgOQG]+G^BF602<la70/#sUKhLvk{Kmm}PMu8RJbD&czy9Iqb]jmz:PaSRl:C9}@{hws+BfdvZsO!>HS^@(.Up861Z6gQV-4w?Oi[Y-prgwn9>D!rhZ%<{*MkBXc@]oOfU311vMTUx*@{1GE[Ql:I*pHBJPsgRD%T#yPlW}tBG^BuQ9e2e{*u2OrAz@(oXpL/xVx*s?8G)P(Ts^N1pS{or^kmo09TR%^QB3zR<R0i{HL*TqV+tb=)tq]X4#X@+6GaxDANY9AjJ]BP^(GolVR3WY72#B)t&oOvi[6w8a/zXLoKbm.d(EhAg(no(?=EMo9DZbav=bEsZxZj!1O{DSs&[Ow-&bm4F*7@n-)rBxQM?.ZD/4%>NiI/)4Vl!7%}57V$Zs)6s=E3Ro9j7.}n(Ae5Wf6N*3]!0%)kc)iPS4QnOso/BRiGf?#T?eOWp!F#7{)Fpaj5*zruGk79Fu^*.VJ68y0oe[@8IDdix@XNi*<xN?3pPXJ}RnX]I1aLj51vSghaQM6z+nt%nmhQ{%hj6{m0$yNZ<tpafgF=7$s(ek7PSd$&m4GNV2&xoiRXE/t7D^1*a6UMf.fKE^x@Nvm6&/G((0@zaBxkD(Ufa}abI{k4BU.6XD0fIx(5@}&eBQ>em=)c[9<-DhgY3#hZSpgq:jG](DzY^8kPqv)TMiy}xy]mW(>CfMGsWfx4L<}@8KN77N5k8fRS-^OGx0f1z?e-gy=iz4H]NM.5NwklGXdBKQJaD<)t1]nFjOjhUq^9->s)pBdrGgu^kf<ZQ{BwCIfw12DZ6UR/=]6GWf+F1aZSbio4A+uvzz/I0N9unrJN]hw[eQ&+lbS}(X#JUd1EhU6xelx+.k+QqBYwUXBn1rErIK6-X1Q<Nz[PAPz0tcDha{(.dZsmN]Bc(CT8Tr6ZDd}@yHtK!qa&V1Te!e?1^Bq/fFPe>c@vJAW2&j6G8KcsXKB=P/pVxF+kL5/D{-0aIqFTPYIbMnn>0hSFacj2])vgBQgBMa(kHY?/4YB[<BxqcJ1AGfUUTMJMXpH6d<t4)YpVDRS8(pYq7=[OR{[8Low-os5k0O?C.dxvpwaS<ThTgy]HOh^.BNhMt-2Pud3^VmJjO&^whzK0{:WY%3!#r0(ByFwC<zsy#osX:01y<E>BL]6k*=tqAwr@7]}x7:Erokj]M3}5S=FV(Fdz>#@B4GKvN(cODr3j3%9T*^>-4)4ANY7zdX%&CBl$^c8^JFnvy1WK9Z(UUWID-1<GBD<cY%?Y37UB<0Xmw9?MJ!CyH@D#R*}?tx/3l0HK+j{Fri#S<!WjcEt.9uB]jHk^y@)te4KA}PC<TkiVmaE>KSS?.?DHRQtSfO{G}.aAsX+0PM{(o[t0GG)xgZB)cj9OJDeWPp%)az!i)Hl=p%=V!!r-9T>heU}ig40NCkSVDL?YoiCkF1KL@PFh#ZfFuORzVo?^auvqN3Q6xp:)?2F%/4{F2nKkr0)q13dVtPIc2:bBeQ8nWSSQg&BL=d36.$U9p^igH=[BNFxUc$#RLPp*Yz.6]7^%n9k&AR38a7]rV)0g17Vu!)R[5nMJkp6U8b8O]VbM9<Vbg$m^0sZjZciCt5L-.}Oh0^:]2]U]BuVm8N3seOG?RBmxnpdu<d}O6)J!PRa#c(31UU692=sHfmx1yPQ:LG2IADmxm<Nj6l(Lm3c>5y>X4ZzyHB.Y5sJhA/[tzO5p!ne$d!*z!]E@zSrn7CEP1+nWP)h?J#*F-(i8?tpBon=?[xmx?OBTjUc{{Z!{&(SS3{%*nY.6BqGPd?08Ce=9&Hd$hO).<MCDOk4sLYWL}b&JEEUIz{X2uE(0)ofn4Q#2Vv=Qul-Xe[V$nN^2LENCj1kreXXUNmArC+=PFon47bOgyctF+}%Ws.^38g+?9=ks-a#debie3!nQOA-lS43jP(xs65$TsJoK-Ch6FZ(Yo4XJ&QQDDl!XHp/{kF6QH3@c7sI)^a5lBNIeUFRBu7}1}6tw)aWOv2f]Zlk6KyGx:f2bpIRhfo#WwSn3WqIv(?OSn6Q]d&?km$H%gM!B&*wvmdk=l9458xdgSIund>=W%oa8t!B+D%c36Tz%>D^h&^+Of5s89Nst!]wt2/!9fyP3%rPQ(aE5WlTuWsBejO-b6?2fOQDY7ONaCns?bf]9lbdQ>pj=s2SI-USVSny69ADL/OFDR@^n311OZ&?w^j^{T6ko!nn&:pFFYM%b4]Ds/kF6K^gPA*e2m}?0#.k&F&^dKB>%g#2pIH@+e<luSx98!Nun%obzCU}zLwJMU8g2gdjVOLzC}OG]:M8c/T@pf3QYNOFxv^H9{A.KlO3!y#f$x{1mel:5&Jr+*%7E&p3}<z&dv<QPw<C9N{ojek40{4!0!Wf%x&m7y9RpZLns}}A5nPy6(>2X<8&}x&Iog&}G<IoNV-xnheR.v<pgXhQGv%xOPHO=]^489uf$}hM3D$%>=BKor+$7$R=%WcDKB7%:OZZL?q$4Lvh>V3nvKL3bF({:8rd]Sss@$}NT6[bU0GP5d+Qv&L94aI:u5U95)Td6YYbW9)2kcv<{!1d:}2mJpENp1T}H1U=WuJ<5?bjZO9mn}(K-O0^KaY82Q?8P[+0P(G$fu3/4]AK]%V9+aW-SERJNToH9/9rmTu0}<h9Pl)IIYZr^wd}o3gkgP<*khw()-TjULd<sMse3V3L.5[MJ4w{qh5]8(B&<49^Mhv39I@sjd8mcS}a$JIfOwxC:pjAg5tHFuHdX{fK]tm!X/@lZ7)FSxvKyr&yNOC5#dDgKzQa%wp37>F3>Mx)<9%K(cDBbx0SD(gDEgz{KAeJkKrtR:=#4Ass*?fQ&WP5qN^I0)9w5jikwc4t!oR@TY1+G1J9aYuo6anZH{Q/mk@f]-4I)jeWoMH1D@BNLusKr5}/$.SSr!gtvdz{5Q:+O-pIKmqkYawq4./}uy.>Shp9=#jYD/EF4WT7^<Th&R?b}tGE*h}qBjP{p-P8B+o5=6^8qC)3@S--5E8&d}77/mIpSh8CV7Ov[P{0&&M&=j(]jzXh1pL4%25l!)ufxXwFp0?&$IH:9bf>4.5$O-@Tu(^srXBYaW^>}G48u1?qWy/qr)Q>U.!8ARreDii=#N@E?PrjSsq59u3/TI-!{zR6wE)OSYQ1$3gqka[.kClzL^&<=lO^Q(($&o%8}&*DM8:0Jv{D<:LCoA<ht*i5Z!J7}qI]zV{$+POwkz6Q>NxMmK!s!ll+/2U0oEwW{W.cFfxzea}yv}FwZKjBok$Au-=zC17cVwp8fQppKmkiUZ/L<gXR>up5H5%V*3gNl&sisTq07*-4oxC@Aisy}jvH5Gd}4ZR%+u4z.SXGj5#Gl5pZ?3Vi+y:^eI&eUAFJZPt/ggwl^k]T#-zj^+.#e^5!2mcgvwxJ@F!Rcx88r(.=agMl/aYTEgND^OGXUhsr-O}@kkY1!jX?AL]4Cge1=)@]=*6+.=E?AwQQL91y)ca/lJU56tJI[<xDEf%##Qh<&Yd6IMDp5OPm<Q#zBcKyk?:bBHX6bzZUb=(5&7QtHJR?5tDnfJnzV:[j8vP&=S3rvJMgWpc&:qjSC8-eUPm]90EhJu3FzED7rGH/!>-v{Z0+-8rhsf$Rd&R^Cm?vzrSUq$#nsFL/pAAuu[Sx*%/x[rH:dD:-C]scfI0<imDiG6(ZBLF}C?b2j91E^/$(]>]aH!WdBk+FHT=P!4/IMv>qzAOP=o3g+FQd)hxy3<pZgQy2JTw{s-WSE>X^rQd?D3zj=u00kw4j46okgnw0w:aKG#B)mRp-y%V%(qR.G(pBaqrkf7@Q1&SNe^?YRjf7*kQ2DIX[oK<Lr26[x7Y.0FW)y^YM)(dm3nfJUphB0PH!V%{P+@k-}(>Ho{&11>.v61m:e<o11enCdC]jTbfZs2B{[<0Eec{lRPRIzEEE@>pKwL5?TrNI]SZf!-bA=fkXPmF(^%0uyKl%(qcQCo(8Qh?}P}/(7U9OodFfv%bRxWmcX2lr%$:TSQiPKYUT}dIyBAr8iZv:byG#KCyCI+n&!7haa9>ONyj6Kc?<<UUx<.$%Ch)lUf#Yu(Iw%r5<LRg+a0P-ecZ@C.=)Ea()1N]YyI05uQ*KQuNcsgYf<Y{B8jeiBCRHo}-Q)d5s0A6jTi!G&5(?ZAe5MZi[fbL+3vt#.PiMLZ3Tm(<LLK*DM(L+IuwEk&yJU$:[QuG#s?NiMca9Ka/R*qdfgB3OKl=ApVhR@Vq]3(AbCGUdfCJ?J0ew.Z&!1{8]L7$ocex)Wm}cjuOGaAoJ9NnWw<(]0z4B-39Op&=n+#TOl43cZYskck9FSPDm.f*61aIdq(^IWbd>KDp{]&5VO%G[(r%D+ot9bN+3Wm9N)tuaCmP1!6p<+e]8?Kv*OZ>SaLHX<L2@*dpb#X5:0NUfY.4pSDbEmkYXdt*C4]mb#<J^u&gipOF{qY.qlaNd!(*=#/-CkeVI0X31Uky>.P*3u@=WMk5Wtm10epWMfqDjf6yU4LhLf(UOwG<mPhHnkh-e4($es+c]^B%PJsJAy*Of8JFV*Je)eQ/}E!g95Fa70H?^rTEY39*O&wFDS&=Zs^Y91%jryQ:dX<fMlp*tTDmDjmC&}2A7*jrg$tb%{X:SK*IZXj*uFIX6.4Hp*IEdoIFH.bVHu>E#:EE&T{M}P0kf>0zE+f36?t=(((Y}N$AUrazHf@(G3%{{=2v2svDe>fwUb/)Sa4Ia@l%k>y^@Zdz+n3a0n16to[p%Iqc*Fv$lQiY0@pH4/bj.MbFI7FP{ZH^x]c]m+B]vG*8omuQ4>>K7HC<c?63J!j=z.Phmc!CP6+1AO)hc+*bWFb#.3V<2/aIqCv}%Fwae%Iok&x6hN=HPurUz.BrKUwsQ?&<IN-3j3FuRWJ.?snBpwnFhXjzhxo&uQL+vS4s!q(&$W^/C/V9fpH/SZIlQmYImA9O9R.kI{+qt<^UP+7ZA90LHDRhY?JCLPvx9%CAkL=OzuJIZn^R1K+5%v(?]k*&qH2Oj&k5.>Vx:7N-f7Kak{@knPGbnBOAxODhT=?J9U=K+(:w*pCV(szx6YYC:E{qmVV-LgK*qX?VuDV:zLfYi:keK[bwpd-MtU#cr{r!y3Yxi^M7?%.=SixDMJ!a3Q&6xbL]fHbKTwsB>PI#M<t]m8Fete!GNt0paB=}2m54J8QN0e6q-7]7B0StVC<A*SR<d4V1S0:Tv#5oJs}Y}Xc8K26S9.!DN*(Zm3+4K{Heqb^2Frwa)$DlJ5?!G=Ue37@>PNa(dLFm&r9ODBK}]tvfz3nit2H].$!ZU&Y95bF]]nNJmks!Uif&^@k$p)-LNv9i#oRD9AGBzEirX@8PYAGPvOb}4?A=zUSL9^b{7BKE8$d/VTu1*<fNa(ig9qWvId)-c]c#kRqVor!kv*a*>h{<*85:s<BJYPD3R53TKO$%HaQ-x[[m3S*#KSovDnpzj{lP<vNwnf%D=k399Ke-(PSe*yB#hjTblrvhetCRwaN{9Z2c{5GCLnqHON4-D)-aK9r3!?kr3*4088nyC7n^3r=B&G0Stk$XCG12)5ddKX*zw*mWNm.X08qB^40#IMSd07c5DGlI#>IxO:oXLr<sL)D:fr[ojF12R!g9+6}*O><(a:62-Gc6I5)DDm8!sG<PLS0j}yxBYCe1W8E&U+V)IbWaCRKKoN=ck7kTNfh?M)pCf&$4ipTmTgAX/5xp^NGTE++&&jJWT:=sp<q}3n@tvRNkKdcGmI4N-3fLR][iRetyTiFBq90e=Sp>Zq(pd^VJ[FWeF#YskOCKnKR^!Bn$gH$*{mKTmc8i)9zX<#2]1rSZ+RXKrXyAAbl3d=ecJJPP*u^tjijB:E2{AT[TgQe<&!x(?+N^G<yszfasm!j)Y[75lMJ!9.ba9*E(p#ExYM9<av8Tltu]Q4Lwqn{w0)^RxDH=B#MMh>dH[^0L*/ed)DOPO:k@M#hZT=A#k{l/K8HFMYJoI#3M+kz{N@Y}E)8p[YlvgQrjVIjSCn%s++z5WYXeqdslHvdX/!4%xz>]AedSn-V#9u):z#A^oWk))N*zdzoKxaQGfjCp5I{{Oi+0Loh/HpCL2{TZeH6?Ni3[%!tRmjg/=f%6jcQW9kKbJq%Jd07oLb&28ep.d<UVXqXMB<}laJe.z-9Jhb<h}*>%H7>POD.GF:-Da]t@un9nQv1jXTt^@Wv-0K@U=TsbFD*i$dS([ueuv}f95>KVO>(RbZJ{yg9?}O&Nl6)k[*4K9)()D}2!Fo2lr:d7uq1&dz2/IV9WiQK<t5v)PY1Y!w^vk}2sTwF!I2zd<hcccAH5vZG@x3MNemsd/XI(wYq3$1G}Da3Bcq7:<96D#nwivZ{z<4A<DQ%BH#=iqM>M3{).t2=z]n.0==AkQ=CIW-5CbCDdO}2wQ(i3r<{pJwvHd2/UtJrdv])U?KPrDhNaA.UD}Kn<63UrA<(2d>aM+R^*k4n-64$n1eQO(m.vD3]V$<.&Eko*[teSpZP@Vz{O*^6EX[*n=[fmJE^x=6*(d%}3H3Z%DU^s%KU:#ZfSM>)ERpK(9#1kj%.HAo:3Rkbmd0+oG}q/!1TaV4}k?@oMy65w}wi6U7:^FE]WG!6XP>lhvB$PIrC^%@R4K?j[vvW*hNGZ(@?-iuQPlk@{F*l58(iU[c<.+)3KjG$mUPz]AT8FR(@jRC}6!M71S:Gc+{jbo>8jtMWA#TXr%lgO(Z<gcE.5)vCsh}pFib6Yrn!z*Jgh]2lyGXrC<$jkM?1t%-DAms<q%!y>d:@+%HT+N.&]ZMK&l8z:PkkG*0W$h)P:nYL!g5T3FmxyS4AA/dI{iq[[&<tEIvdcGavcpcI$RR2n]hm0$jQ(S@jQj#l.vX5{ZnOA@r/U<hI5vqheI+n@*Km.}n/sbU[8<s6F+7Y+Je>O0GO&llUx7lmCc=*xgMfJq{NZ^+}Rd83af{+#750%T(qU))XzvoJw4bv$?5dF[]zl%Bedgz-gNINf<y!P)%YO6}vD[w0}Xa5&I1Js?mS[x>?<-):pO{j@6qa{{1^pD[koHs9LEUvP!2inxzG5LVcn7Ag0]{P<D20a3mt:u8wkkISVgm@(tP/:BJrvsY.y0!}13!uYjbf?4m{#!4*/?G]dDv@]42C(J:1fk.<R+9{g-/E/}u0W6lky=dp%T]IS.l)G.n/@q{lt(lcu*KLP3k10GKuzno>}tJ:0bdAd>D3WBrA1XwFRh.#BlR]w<J/3zL+dMVd^/xgHsKY9BF8Xlg1xNah/v=5^wLKD:yP8jxI#o!/}m@lRM#pmCd&aI&$E%B1a8RfN[AJ-ZOXt.cFb^{?Du]>tyd/Yml[A2g(GdlnJAV%!23H$z^vJ<ek-Q7[^c/trZ[^AfkrgV/nVh&g4<}w*5#7X&!:1<*@8GEUzr%8Opf2#jZ}KLc/ER^G4]xndJ/xB$o}7Un<W7RR.iaNDnV$Q$nMk>OvBvIVc]i?]N/i#GOPpk-(a91>?4?FzE}Y46Td1[OIFu1MB2Z.4#+BPxUS^o}hp8T0hnf)Y8jLR-Cl+d>Oy>HefY%p)Wtrx}7J]e-(jgAhDAtvrJgHb897}vPkT<TjyI(eM<^uuznkS@<SP4{J=2RrNEM^aw)+L=w*#XG:4a.[bVaAB)]m7bz@V<8Ms$Y:[?)wAYE-ie?/^snTn2op-$lctxPUj+C7pK]y^sVm7m>-C:0:U>fG+]Zj**Q[=wV09R#wP[H.D]F/>tqFd[1?+nSleP4Wym.g2yhZnC:J+e:!NEoREENDy:khop*XHDB6S{ph*J=Qfp6=6Mn=Nf#E1.$zjfKx<JnN[U57NOmM?Xke}k}Jc#*c1s]9FG{v(#L&G.DVHwF8k96PZSr[.{Z$19$3c8xO=EBP[kOk4s<QtA5=Gp*&Za}U@x.nfCGAflNwFPhJCsDfL38OYeoGf.>+(&t&e{46OkK$U@Vt%vkgAz=H.zCs0hB$4N}[q5[(.nta%ne9cewGEGEk^cYSR#vWhk9X*$02PKwan0P3OYOB<x0n9Hu2<+8H/74qBt]-ieep[rIp9t?f17W/!37Jm@)]dcoR]<1w@Je(6sygM]DnLJKGxT]73iDa$BKFz^BDf?4(uU{f0fjmf0t]IB^x6[Y7177sQch&[HeR(=.2nH3$>eSuMVmJ!WyT/}vvIx.!{2IEiT-WIUTX9uuq?BN-BUo)1HsU!<F(&v*:^?k=oIwJL>v)P1:>]XzWr52s0VdkoV-qBFvM:%#d=mV*(s38P-zOUsdYLTKDSd)1PA{^^(sEDW^#)hU8xZyT<dQYo@Zy!zBYt0Rwt9X>/q5N79.kq3u+2fuV2{K<F)#dK6uYOfJx!IthzBJSp=n7gDI35[BAHZ%vib8bTJ::8=%T}U(9)+!GO$]4-#c/.[fONm2^&+-8)AH3>LC)p91W5YNJDyX{Y^mRxW}@fR:mV>+)wCW:Wb)uL(so?8B%^wlTKO+IN.Vno3Ib*ifIi3sQLHrg8LF5k>IFYiqdM-&p$6*owI1y..JugZ!DkFzt?DvY5Of3B?7w4pYn=0ZuRH-viOaYZh<GQfX@)[F4rEwfZ2$46Bgvt-6F9SGv5Zjv((0@EgPOTfruYjKw-M-4tuL4?^*<Gfbz4zl*UjVvF>qHYzdGQ^Ddm*&Ij[Jeh^nnksU:yp1o+WnhG%?6EWir*4<7X0sBTvHi*dTfPHeo>5>6D([tnb}B*mX[U)%[grbfw6>y+c?g^@A3DACmuh#Y)}ptB^SG(U^+<HjS-Yca2xdWuqAfu]c<.v#n$b]h}w>6Wb)>}1t*J%B=ag!%!*XFSv^5^uLJqD^o2OKsy7M+X}(>9]+3pedm$C4tj8W-3U%(*WsqTU?dQfGX.&uzM5Z!Ylox*^ziY!>Dzi&H$)a*/j#o^aQq2:$=e(elUX2X(Sm#8<n-*U6CH.46>MRVI*66]IYATujEk5PUk!3?5*cFJy{tLFTkU<1Xl#U17{!)%cJcsk/+%2YB^2zX#uSULQ!Q%S!LwRet}5unIf1G<tW$4UVN1!erfv^I%d/CZnpK}U!Vrm83mWU%z9B-jxxYSLea=sU9v&{=$bl[lWTTWIh)+&Mfu^0rS=?vZ1r2^<Lu@PgYXVkrh&uzf.f<*}x2r!#utA@osO&2RGc@ZY9KcJ[1E67Cz^P=]K<l6K%]/aOEzm78:uH}}M.nq)qyAxn0Wb%E38/:{Yr#=vyt.GJ*Oo8w#un&KjXmEgGoLcQd1m.<7=c&]NRU?+4bbwhMUTp>IzE}h&Ujg<8YqJ{UHKS!ND94]4W+Pzq88LJ>rZ9l}QqzRS6k=n5W9<j[LGQQyFJg0xg2hTW6W6$]oDxClrgTWQTQY%DgG.4*@af!@!=oVDJXicwDirxDWoyxpQDIEAQ[fQqjC=X{MQC}fN{}NtVKSHIWS->?BFcgW:@n6rsf2}/Nm!1w6)$FY^icjJ&Rw!Me+.ZUwIC^UN>STy8fB3TXTV.MQ!D}7a!*bDn&ZX[8U8)99H+EW-+Yxqir+Vb=J/U$R!W{SMhZ>m[prjI+<us(!1$MxT3N*]0FAFN)CW@$bq+S5p6$LR[%sTk.^ETqb&eX1VEpjbQU]2n3$U<hwx/K.A>o@/5pM}u?Tqh^XmP62&>bPy>0Q*VNWh@JaL4!WHv[ra/px#!%iW973$X#1JD-{NaVpvNbj^Q56=g$FOjKsiGYOU5w%!kkn2BT0%@u#+lRaH*JHM0RhuG2QVh(vD^B%*Vq}HxusER1c{V-QTx8l[.h#yk&lgR&@m(u1}md3)Rd6r<#IZes<O5X=8A>M>fwKPi<yqB3]shMsy/{%qWwI^CjckZp{C2)?ezKMN/YcrW7ejGhY1}W>xKMSktK&+[6[Hq+<B(%-c*cNW5$HjAcdFp@?oTv^mOqbkuNLdGXm7Ye*HX>*mnG<aU=qN6RHD!{bFY5OVnN*!^JJ.@I6e.vP^&uZT!ZR$JjbIaFxvd6(>c16UPU$j)y1HCWjVRWY9s$Dx[h}<<Y[J0mkuk66RY.rVHlT5z[{.QrwN4N<0Ed*3+0*?X(-00:BWm.rqVb%WT}[@6=8R*8.?LTL&[+.=6XBmCY@%CtZ$&)rrPSd64SHwOz<{RTwMGG7KBJTeib.JoRlTjQA-n[2UFPX1%RSXiZyC3A4]m[7}n{Pcy0:@pY30VTltWrwuF$>&S?ij7{nwNnyFthZEj/}HMH?%.{no(YUW5w=hfkF=vllF=Xo&figtnYU):oWjsncU9lSRTTQd)#snkxt@5g1&+&cl<HO[&u-mv)4MOX.k/9Pp@dc(]J5zjuc$RU&JE^lXzH2IirZN}fNCc}UefgFrP>uIG1&hQZ2<mRmbAF><n=FdtO1+?Lll][lqe#2#B#b0y.]2Dz-J6D&B%0R5I8s9(vFSu:l-iYUp2i+$eeZ-ODxn}tEvWZc)zHZm}aiuTGCHn3E5IXyQ>UWP+}(K:}smVHaZ/f*$R=Ebr+@XobemE4B9jZB88T%!$Ac#+]#hWL6{CcQN$rh<SbwA%2/oI4{K]}%Z{khha-(3GiKS(rxYX>8JC}2fVmZp)$aIehdJM5Vu)gnRjZH{^xWYgZ4-J0mWukHa?<7zc%FXWJd/SyX6w#gEe[lo$X)[<a((lJ%vT%G9wTF2hJu3gVerVlkO8%]WR[LG1-!5epbQB.[1-O>?r2Jog}@*d]I#dM=>)--COVV#Q:pM*w+84XQw76M3<TSyCTasED)$$[EO!w2P{}+:iG5mGR!{R$GOarJa$rX$RJPCbXxi24Zw{NfwBm>EWx7NxIda(P(<#Ig#S).cgQ(0kri<}5]WuL8pZm&=jY)sgt89#HwWQV3ThHAqCLnLn5HvL<D2s[lcb&0E.m>Q#v(((GmSdO@6}3{U6@ENA)z1bU}F%gCAWWyFuOz>bpCuwLGG3UxxZw*gPNN$iFf6Q5%J7n2>K0F<Z1DWKG}^66Jla6RIFp{Z+Kq@/A:SY)a&kp(aIXkU#pO>df}r1s16+9/:3n1M#vk!%l4WwGspMAl[p)F$!+]XS-EotLkaao)GcwdsucfOPy*utHI&[NEr*9p6^mbmlBazau0DD<xK8J/^#{HSJ&Z/>FIG2.-paFV*rCJGCzZA]Zxz-vVNw[9l#0#}hTt/K1TP#Xh}?+PlvW?v]OltzA5MS{VsrVSfAfu]<Z0$ecCbySvN^}WPcbn}:kdKm>l^7tN0q0A#$kTNwSKg2k6nE:u:YFbYm1H7:MQ29fCl(ndRLrJ+iDlfP}N/F6}s@904frF{8Szxmj1kH!A1gjxggCeXvN1X{1rYvz7Lm8kF>w}!6bA=%/jE3FPmplPtI.O]o83IwKc<:4@VxKB8&b+3uqdkzV$m>6lm289dkUjKr?@[]]?S(U8%$F9g5JOQyqeEhqAsswN+joBS-HN{6%yxeg.arK3+x1MNXHSWxN^p?LP}9RfWDyE-UL(!Wj5D!ijiG=?1TV6wkB?Mv%AfNicg55?#0bQ-V%Be:Ng[#]XK/Ir[@Q#Q@&VGrRz<Q$LBa-MJi#^Cjx2GCcZp/:1(tk<X*[4[tsqiI3&c%1H-DQX>o-smO$${dHR#Du=>z<}w(QDKt1knc5=[GqX(2I9ireffHD+q6VM]baEsZOF[H@EoUQz2K.wD&QDqE>?We-*AlmM{0z:][p}M2^etA{pWS7+/*(1<E1->T2MxE6-W@E8(*e:8Y).<aASN-H4UN&CF><spXW!0me+Aki%.EE1uikm9.sJ86tPDXacy:Z)8$}J^RD5Z>PpCO}B7]bWyX<zV%$bY)YvI5Ogyx:LDFSWwb!UuvT8<VmsLHikg}.T/9gH#iIZsC}Y4mqQU[=}WC#PQ/M8T{)qgdy]XxPDW6K#e=!2tqB75H()89d@]1kY%J}M)zp{Ep/Iy>iGVbS$ewLua]UozCLnw+@Gv9I*#PCrHoDkPK8w4:D^&M$N3DIpD7%1^eTitzuTq-BZ-8u@FN04oIK$YfQzbTcV?ao4[Lrh.ADWeT(^3zLr+2:$%V{i63E&nXFC[da]Klkvek-Kz}6KrAF%$&^(LqOLxW.{}lMPB?&]5)O-+@C#kU3qqDyNJRqQGO]*XP=tU=9{94^8AqNov&q!#dx>0:m8N<}oAzOb^HNcz!<utRbcp<6*dbD9N4q.BY&{}tZ57gKW:p+4S#Y7TZ=Y8</pEZJO{kBFeDZwf![dqOxzXEYR#O(2+:o4hq&3iNut]-)]tB!%&%pXpMf:mVyD9:(d)M!($tOqrPrK-sgry93w$O<G{j!nlIv}nz%)M7nL9LPPJS!Q}l/ND0/E7E0Tc2XMLRj)!M5.%(ek6rqb$GQK]NEjrKtgicyG%v>^qRwM/o:lbl-RCc3Lv]YGU8!MT*EfX!ip4*$)Z3>&MEZ9b@r9P7&YSP(ODKKsHbXLEQ/8y!$<n1NqBW:3tj=@%%.U8o1DdX+<U%H*v)z:D$YK!.N2f}aCT-IPo5$*ONmG#]Zhst%uSt9/t3Q0L7w!viL]SdEA6v#[ObsYI*+jOm4a2aW23}cnW7^Z5wHC8+}lsA{}tjOSKUHV8rJ6nAmVoO<zB=VU8Wu2!+ui5fWHtIw7ln0!K.g3KB?:KdZcR>xO0^7z]O}GGJAlTO@R&2i&RC]lx5w&9@YR(elP9oe11A{lA48ti718H/X*(R3nRBMh&2JzC=31d8<vb2%k4W#H{e(((VEbR82h?lDR8PU[BPOxKoYH[sEFA-ygTX:WFWZr<F&(GVVtbQ1Pii}0wFayY-=U[92T@%?bBJ?>@#6vGdqN5aM)T8[J*HT9Beeg@@&3f*PwvMuIU}HtrGNnKoh-[e?9e2b6#}=YL$kf*{<flI^98$09[hV?@%^^$vP##ZK:YnTYFT/y>S-?qgq!g$F^S}l46servxl0WTQ@(KUU${VuGFeV)M*}*nCFwNxt?=sLd+LmvE)%vyN9Xcur(JDDe%[SYx?Fur1]BQTm}=4JRI3h=Z.p4{NZk%:T[.k[{t.M.C*5D]bH(GPa>F]azEip[VxiSvC>TOmtUhO}i%6h@7c7)?VsP6Z#jG.v/4b3OUB^G]j8yxOHK7zxY%i5]pkb/DKG}{wT@wR}&mKkQYh/&si}?w<5UxAjPn^TRf#?sQIPrZrqlW7e4.NSZ-}czd=>(S]]8EwYfI-WWww]8n59/KJ#Crm0:Qhe&=uLFzce@(Xr9QtVH}o7f@VzXnW&[Rcp*C%d&q-H@r>nh0gaR$Nv%.M5k?LodChAowC56<l5xA#vWgfU>.!$6p+ixK!8.MQNOMxSOsuL[QV!Yoa:mj$8M(v1>HT-OSRN8#Bbckw.p#-P&t8NU5dLT#Gg:(s7:-=$k=u!D+p((FvJRynd[EP)jKU&x0bgg4@lSvR9#VIytOLeGb}V/T/Ct&y]Uk*a1f<2Ip/zRnhlEj:Z4ZA4hMbnqQFzQ@0*i?.=r#y<577eun^*syoF7k(kvZY5iNgCp!v%+/&N{yerR]o<z8k2Mxs&xUo4g=@v&P&F/3:4U[-j<w3c2RIyl>Xr=w6.RsR!}bJ.s=ZE0vh3=[4K/Ca0si+EqYhQC17{58=@W!^lA/M{il5z.3si%/N)=1x@OSazrHEA*5K85WM4L[b[c?W@Q{Aef.zyVxgEG[$VPhUdXTDzKrq/Cz>.iU!6h-?YBzRvc$Mp<NH?ts}VCL#tK47WV]je0H4Vhlp}t#$qWRql{zb4}s*)Bsm88nKl7<td+{+3pqX0*#G%hYC6W7CeID{*8?..z:Nds8yVd>1@]?}{g=9S!7NtrH+IPoQ=vxd2Gh>cq$xPNgtm(P@qOR)*!J+hgMmfpl)$TjyMmUTRVN998cO<UDng*N/CiLSaPH=YaUz0R8L-31%akXSbfJKDM}X=ANS');
    _bs = 420304;
  end;
  end;
end;
return _OVM_EXEC((function(_t) ByteString=nil; return _t end)({[9]=_atW[1],[52]=_atW[3],[30]=_atW[4],[35]=ByteString,[66]=P_HASH2_,[33]=_atW[2],[73]=P_HASH_,[1]=_atRan,[43]=3539,[56]=_atW3b,[32]=_atO[4],[45]=_AT_PING,[15]=_atO[2],[7]=_atO[3],[31]=38791,[38]=_atO[1]}));
end})()
