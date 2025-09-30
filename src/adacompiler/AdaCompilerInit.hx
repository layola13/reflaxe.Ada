package adacompiler;

#if macro

import haxe.macro.Context;

/**
	Initialization macro for the Ada compiler.
**/
class AdaCompilerInit {
	/**
		Initialize the Ada compiler.
		This should be called via --macro in the build configuration.
	**/
	public static function init() {
		#if !ada
		#error "Please add '-D ada' to your build configuration to enable the Ada target."
		#end
		
		// Register the compiler with Reflaxe
		reflaxe.ReflectCompiler.AddCompiler(new adacompiler.Compiler(), {
			fileOutputExtension: ".adb",
			outputDirDefineName: "ada-output",
			fileOutputType: FilePerModule,
			reservedVarNames: reservedNames(),
			targetCodeInjectionName: "__ada__",
			trackUsedTypes: true
		});
	}
	
	static function reservedNames(): Array<String> {
		return [
			// Ada reserved words
			"abort", "abs", "abstract", "accept", "access", "aliased", "all", "and", "array", "at",
			"begin", "body", "case", "constant", "declare", "delay", "delta", "digits", "do",
			"else", "elsif", "end", "entry", "exception", "exit", "for", "function", "generic", "goto",
			"if", "in", "interface", "is", "limited", "loop", "mod", "new", "not", "null", "of", "or", "others",
			"out", "overriding", "package", "pragma", "private", "procedure", "protected", "raise",
			"range", "record", "rem", "renames", "requeue", "return", "reverse", "select", "separate",
			"some", "subtype", "synchronized", "tagged", "task", "terminate", "then", "type", "until",
			"use", "when", "while", "with", "xor"
		];
	}
}

#end