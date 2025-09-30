package adacompiler;

#if (macro || ada_runtime)

import reflaxe.ReflectCompiler;

/**
	Initialization class for the Ada compiler.
**/
class CompilerInit {
	/**
		Start the Ada compiler.
	**/
	public static function Start() {
		#if macro
		ReflectCompiler.AddCompiler(new adacompiler.Compiler(), {
			fileOutputExtension: ".adb",
			outputDirDefineName: "ada-output",
			fileOutputType: FilePerModule,
			reservedVarNames: reservedNames(),
			targetCodeInjectionName: "__ada__",
			manualDCE: false,
			trackUsedTypes: true
		});
		#end
	}
	
	static function reservedNames(): Array<String> {
		return [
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