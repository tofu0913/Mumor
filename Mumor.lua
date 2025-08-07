
require('luau')

_addon.name = 'Mumor'
_addon.author = 'Cliff'
_addon.commands = {'mm'}
_addon.version = '1.0.0'

require('mylibs/utils')

local cheer = false

local timer = os.clock()
windower.register_event('prerender', function(...)
	if os.clock() - timer > 0.25 then
		
		if cheer then
			windower.send_command('input /cheer motion <lastst>; wait 1.2; input /clap motion <lastst>; wait 1.2; input /wave motion <lastst>')
			timer = os.clock() + 4
			return
		end
		timer = os.clock()
	end
end)

windower.register_event("incoming text", function(message,modified,original_mode,modified_mode, blocked)
    
    if(windower.wc_match(message, windower.to_shift_jis("*シャイニング*"))) then
		-- log('1')
		windower.send_command('input /dance1 motion <t>')
    elseif(windower.wc_match(message, windower.to_shift_jis("*ミラク*"))) then
		-- log('2')
		windower.send_command('input /dance2 motion <t>')
    elseif(windower.wc_match(message, windower.to_shift_jis("*クリスタル*"))) then
		-- log('3')
		windower.send_command('input /dance3 motion <t>')
    elseif(windower.wc_match(message, windower.to_shift_jis("*クラッシャー*"))) then
		-- log('4')
		windower.send_command('input /dance4 motion <t>')
    elseif(windower.wc_match(message, windower.to_shift_jis("*その調子よ*"))) then
		-- log('ready')
		cheer = false
    elseif(windower.wc_match(message, windower.to_shift_jis("*みんなお願い*"))) then
		-- log('cheer')
		cheer = true
    elseif(windower.wc_match(message, windower.to_shift_jis("*みんな、お願い*"))) then
		-- log('cheer')
		cheer = true
    end
end)

-- windower.register_event('addon command', function (command, ...)
	-- command = command and command:lower()
	-- local args = T{...}

	-- if command == 'scan' then
		-- for key,mob in pairs(windower.ffxi.get_mob_array()) do
			-- if mob["name"] == 'Mumor' then
				-- log(mob.spawn_type)
			-- end
		-- end
	-- end
	-- log('Scanned.')
-- end)