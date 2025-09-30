package adacompiler.config;

/**
	Compiler defines for Ada target.
	These can be set using -D flags when compiling.
**/
enum abstract Define(String) from String to String {
	// Generate project file for GNAT
	var GenerateGprFile = "ada_generate_gpr";
	
	// Use Ada 2022 features
	var UseAda2022 = "ada_2022";
	
	// Generate debug information
	var DebugMode = "ada_debug";
	
	// Disable runtime checks
	var NoRuntimeChecks = "ada_no_checks";
	
	// Use SPARK subset for formal verification
	var UseSpark = "ada_spark";
	
	// Generate separate spec and body files
	var SeparateFiles = "ada_separate_files";
}