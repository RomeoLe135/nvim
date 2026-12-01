return {
	"Civitasv/cmake-tools.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	opts = {
		cmake_build_directory = "build",
		cmake_generate_options = {
			"-DCMAKE_EXPORT_COMPILE_COMMANDS=ON",
			"-DGIT_SUBMODULE=OFF",
			"-DCMAKE_CXX_STANDARD=17",
		},
	},
}
