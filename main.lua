math.randomseed(os.time())
local start_time = os.time()

--GAME DICT
heros = {
	kalis  = {name="kalis",  category="easy",    hp=100, hpmax = 100, attack=15},
	ryven  = {name="ryven",  category="medium",  hp=75,  hpmax = 75,  attack=10},
	borum  = {name="borum",  category="hard",    hp=50,  hpmax = 50,  attack=5},
}

--GAME FUNCTIONS
function chooseHero()
	local order = {"kalis","ryven","borum"}
	os.execute("cls")
	print([[
##     ##    ###    ######## ##     ##     #######  ########     ########  #### ########
###   ###   ## ##      ##    ##     ##    ##     ## ##     ##    ##     ##  ##  ##
#### ####  ##   ##     ##    ##     ##    ##     ## ##     ##    ##     ##  ##  ##
## ### ## ##     ##    ##    #########    ##     ## ########     ##     ##  ##  ######
##     ## #########    ##    ##     ##    ##     ## ##   ##      ##     ##  ##  ##
##     ## ##     ##    ##    ##     ##    ##     ## ##    ##     ##     ##  ##  ##
##     ## ##     ##    ##    ##     ##     #######  ##     ##    ########  #### ########
]])
	print(string.rep("=", 50))
	print("            choose your warrior")
	print(string.rep("=", 50))
	for i, name in ipairs(order) do
		print(string.format("  [%d] ", i))
		printHero(heros[name])
	end
	print(string.rep("-", 50))
	local y
	repeat
		io.write(">>> ")
		y = tonumber(io.read())
		if y == nil or y < 1 or y > 3 then
			print("  invalid choice. enter 1, 2 or 3.")
			y = nil
		end
	until y ~= nil
	print(string.format("\n  >> %s enters the battlefield !\n", order[y]))
	return heros[order[y]]
end

function printHero(hero)
	print(string.format("      %s  |  difficulty: %s  |  hp: %d  |  atk: %d",
		hero.name, hero.category, hero.hp, hero.attack))
end

function hpBar(hero)
	local filled = math.floor(hero.hp / hero.hpmax * 20)
	local empty = 20 - filled
	local bar = string.rep("O", filled) .. string.rep("x", empty)
	return string.format("  %-10s  [%s]  %d/%d hp", hero.name:upper(), bar, hero.hp, hero.hpmax)
end

function attack(attacker, target)
	target.hp = target.hp - attacker.attack
	if target.hp >= 0 then
		print(string.format("  %s hits %s for %d dmg  |  %s has %d hp left",
			attacker.name:upper(), target.name:upper(), attacker.attack, target.name:upper(), target.hp))
	else
		print(string.format("  %s destroys %s !", attacker.name:upper(), target.name:upper()))
		target.hp = 0
	end
end

function questionGenerator(level)
	local x, y, result
	os.execute("cls")
	print(string.rep("-", 50))
	if level == 1 then
		x = math.random(10, 50)
		y = math.random(10, 50)
		if math.random(1,2) == 1 then
			print(string.format("  [ level 1 ]  %d + %d = ?", x, y))
			result = x + y
		else
			print(string.format("  [ level 1 ]  %d - %d = ?", x, y))
			result = x - y
		end
	elseif level == 2 then
		x = math.random(2, 12)
		y = math.random(2, 12)
		if math.random(1,2) == 1 then
			print(string.format("  [ level 2 ]  %d * %d = ?", x, y))
			result = x * y
		else
			local dividende = x * y
			result = math.floor((dividende / y) * 10) / 10
			print(string.format("  [ level 2 ]  %d / %d = ?", dividende, y))
		end
	elseif level == 3 then
		x = math.random(2, 10)
		y = math.random(2, 10)
		local secret = math.random(1, 5)
		result = x * secret + y
		print(string.format("  [ level 3 ]  %d * ? + %d = %d", x, y, result))
	end
	print(string.rep("-", 50))
	io.write("  >>> ")
	local before = os.time()
	local z = tonumber(io.read())
	local after = os.time()
	if (after - before) > 10 then
		print("\n  too slow ! the enemy strikes !\n")
		return false
	end
	if z == nil or math.abs(z - result) > 0.1 then
		print("\n  wrong ! the enemy strikes !\n")
		return false
	else
		print("\n  correct ! attack !\n")
		return true
	end
end

function fight(hero1, hero2, level)
	os.execute("cls")
	print(string.rep("=", 50))
	print(string.format("  fight  --  %s  vs  %s", hero1.name:upper(), hero2.name:upper()))
	print(string.rep("=", 50))
	while hero1.hp > 0 and hero2.hp > 0 do
		print("")
		print(hpBar(hero1))
		print(hpBar(hero2))
		print("")
		if questionGenerator(level) == false then
			attack(hero2, hero1)
		else
			attack(hero1, hero2)
		end
	end
	print(string.rep("=", 50))
	if hero1.hp > 0 then
		print(string.format("  %s wins !", hero1.name:upper()))
		print(hpBar(hero1))
		print(string.rep("=", 50))
		return true
	else
		print(string.format("  %s has fallen...", hero1.name:upper()))
		print(string.rep("=", 50))
		return false
	end
end

function enemyGenerator(level)
	enemy = {}
	if level == 1 then
		enemy.name = "ertemis"
		enemy.hp = 40
		enemy.hpmax = 40
		enemy.attack = 8
	elseif level == 2 then
		enemy.name = "groz"
		enemy.hp = 70
		enemy.hpmax = 70
		enemy.attack = 12
	elseif level == 3 then
		enemy.name = "strikniak"
		enemy.hp = 100
		enemy.hpmax = 100
		enemy.attack = 21
	end
	return enemy
end

function printTime()
	local total = os.time() - start_time
	local minutes = math.floor(total / 60)
	local secs = total % 60
	return string.format("%d min %d sec", minutes, secs)
end

--GAME
game = true
while game == true do
	local hero = chooseHero()
	local result1 = fight(hero, enemyGenerator(1), 1)
	if result1 then
		local result2 = fight(hero, enemyGenerator(2), 2)
		if result2 then
			local result3 = fight(hero, enemyGenerator(3), 3)
			if result3 then
				os.execute("cls")
				print(string.rep("=", 50))
				print("         maths chose you !")
				print(string.format("         time : %s", printTime()))
				print(string.rep("=", 50))
				game = false
			else
				print(string.format("\n  game over  |  time : %s\n", printTime()))
				game = false
			end
		else
			print(string.format("\n  game over  |  time : %s\n", printTime()))
			game = false
		end
	else
		print(string.format("\n  game over  |  time : %s\n", printTime()))
		game = false
	end
end
