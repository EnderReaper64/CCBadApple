local function DownloadFile(URL, FileName)
	if fs.exists(FileName) then return end
	local response, err = http.get(URL)

	if response then
		local content = response.readAll()
		response.close()

		local file = fs.open(FileName, "w")
		file.write(content)
		file.close()
	else
		error("Download failed: " .. tostring(err))
	end
end

DownloadFile("https://raw.githubusercontent.com/9551-Dev/pixelbox_lite/refs/heads/master/pixelbox_lite.lua", "pixelbox_lite")
DownloadFile("https://github.com/EnderReaper64/CCBadApple/raw/refs/heads/main/BadAppleVideo", "BadAppleVideo")
local box = require("pixelbox_lite").new(term.current())
local video = fs.open("BadAppleVideo", "r").readAll()

local SizeX = box.width
local SizeY = box.height

local function split(input, sep)
    sep = sep or "%s"
    local result = {}
    for str in string.gmatch(input, "([^" .. sep .. "]+)") do
        table.insert(result, str)
    end
    return result
end

for _,image in pairs(split(video, "\n")) do
	local Count = 1
	for _,Data in pairs(split(image, ";")) do
		local SplitData = split(Data, ",")
		local Length = SplitData[1]
		local Color = SplitData[2]
		for Index = Count, Count + Length-1 do
			local YPos = math.floor(Index/SizeX)+1
			local XPos = ((Index-1)%SizeX)+1 
			if Color == "0" then
				box.canvas[YPos][XPos] = 2^15
			else
				box.canvas[YPos][XPos] = 1
			end
		end
		Count = Length + Count
	end

	box:render()
	os.sleep(1/60)
end
