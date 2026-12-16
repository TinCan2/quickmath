local micro = import("micro")
local buffer = import("micro/buffer")
local config = import("micro/config")
local util = import("micro/util")

package.path = package.path .. ";" .. config.ConfigDir .. "/plug/?.lua"
local tables = require("quickmath.tables")

function sScriptify(phrase, super)
	local n = util.CharacterCountInString(phrase)
	local out = ""
	for i = 1,n-1 do
		local rune = util.RuneAt(phrase, i)
		local sRune = nil

		if super then sRune = tables.superscripts[rune]
		else sRune = tables.subscripts[rune]
		end

		if (sRune == nil) then return nil
		else out = out .. sRune
		end
	end

	return out
end

function fetchPhraseStart(cur)
	local curPos = cur.Loc.X

	for i = (curPos-1),0,-1 do
		currentRune = cur:RuneUnder(i)
		local isNum = 48<=currentRune and currentRune<=57
		if currentRune==94 or currentRune==95 then return buffer.Loc(i, cur.Loc.Y)
		elseif currentRune<45 or currentRune>127 or isNum then return buffer.Loc(i+1, cur.Loc.Y)
		end
	end

	return buffer.Loc(0, cur.Loc.Y)
end

function mathify(bp)
	local cur = bp.Cursor
	local buf = bp.Buf

	cur:SetSelectionStart(fetchPhraseStart(cur))
	cur:SetSelectionEnd(-cur.Loc)
	
	local phrase = cur:GetSelection()
	local rep = nil
	
	if phrase[1] == 95 then
		rep = tables.underDiacritics[util.String(phrase)]
		if (rep == nil) then rep = sScriptify(phrase, false) end
	elseif phrase[1] == 94 then
		rep = tables.overDiacritics[util.String(phrase)]
		if (rep == nil) then rep = sScriptify(phrase, true) end
	else
		rep = tables.symbols[util.String(phrase)]
	end

	if rep ~= nil then
		cur:DeleteSelection()
		buf:Insert(-cur.Loc, rep)
	else
		cur:Deselect(false)
	end
	
end

function init()
	config.MakeCommand("mathify", mathify, config.NoComplete)
end
