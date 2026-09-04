	local t4307 = {}

	function t4307.new(character, humanoid, root, dc, fov, du)
		local self = setmetatable({}, t4307)
		self.character = character
		self.humanoid = humanoid
		self.root = root
		self.dc = dc
		self.fov = fov
		self.du = du
		return self
	end

	return t4307
