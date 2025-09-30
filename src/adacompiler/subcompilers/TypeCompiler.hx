package adacompiler.subcompilers;

#if (macro || ada_runtime)

import haxe.macro.Context;
import haxe.macro.Type;
import haxe.macro.Expr;

using reflaxe.helpers.ModuleTypeHelper;
using reflaxe.helpers.NameMetaHelper;
using reflaxe.helpers.TypeHelper;

/**
	Compiles Haxe types to Ada types.
**/
@:access(adacompiler.Compiler)
class TypeCompiler {
	var main: adacompiler.Compiler;
	
	public function new(main: adacompiler.Compiler) {
		this.main = main;
	}
	
	public function compileType(t: Type, pos: Position): String {
		return switch(Context.follow(t)) {
			case TInst(clsRef, params): {
				final cls = clsRef.get();
				switch([cls.pack.join("."), cls.name]) {
					case [_, "String"]: "String";
					case [_, "Array"]: {
						if(params.length > 0) {
							// Ada array type
							"array (Positive range <>) of " + compileType(params[0], pos);
						} else {
							"array (Positive range <>) of Integer";
						}
					}
					case _: compileClassName(cls);
				}
			}
			
			case TEnum(enumRef, _): {
				compileEnumName(enumRef.get());
			}
			
			case TAbstract(absRef, params): {
				final abs = absRef.get();
				switch(abs.name) {
					case "Bool": "Boolean";
					case "Int": "Integer";
					case "Float": "Float";
					case "Void": return ""; // No void type in Ada
					case "Null": {
						// Nullable types - Ada doesn't have built-in nullable
						if(params.length > 0) {
							compileType(params[0], pos);
						} else {
							"Integer"; // Default
						}
					}
					case _: {
						// Handle other abstracts - return a default type
						"Integer"; // Default type for unknown abstracts
					}
				}
			}
			
			case TDynamic(_): {
				// Dynamic types are not properly supported in Ada,
				// but we allow them to pass through with a placeholder type
				// This is needed for Haxe standard library compatibility
				"Integer"; // Placeholder type - won't be used in actual generated code
			}
			
			case TAnonymous(_): {
				// Anonymous types are not properly supported in Ada,
				// but we allow them to pass through with a placeholder type
				// This is needed for internal Haxe types like PosInfos
				"Integer"; // Placeholder type - won't be used in actual generated code
			}
			
			case TFun(args, ret): {
				// Function type - Ada uses access types for function pointers
				var result = "access function";
				if(args.length > 0) {
					result += " (";
					result += [for(i in 0...args.length) {
						"Arg" + i + " : " + compileType(args[i].t, pos);
					}].join("; ");
					result += ")";
				}
				final retType = compileType(ret, pos);
				if(retType != "") {
					result += " return " + retType;
				}
				result;
			}
			
			case TType(defRef, params): {
				// Type definitions
				final def = defRef.get();
				compileType(def.type, pos);
			}
			
			case TMono(r): {
				switch(r.get()) {
					case null: "Integer"; // Default for unknown mono
					case t: compileType(t, pos);
				}
			}
			
			case TLazy(f): {
				compileType(f(), pos);
			}
			
			case _: {
				Context.warning("Unknown type: " + t.getName(), pos);
				"Integer"; // Default fallback
			}
		}
	}
	
	public function compileClassName(cls: ClassType): String {
		// Convert class name to Ada convention
		final name = cls.getNameOrNativeName();
		return main.compilePackageName(cls.pack) + (cls.pack.length > 0 ? "." : "") + formatTypeName(name);
	}
	
	public function compileEnumName(enm: EnumType): String {
		final name = enm.getNameOrNativeName();
		return main.compilePackageName(enm.pack) + (enm.pack.length > 0 ? "." : "") + formatTypeName(name);
	}
	
	public function compileModuleType(m: ModuleType): String {
		return switch(m) {
			case TClassDecl(c): compileClassName(c.get());
			case TEnumDecl(e): compileEnumName(e.get());
			case TTypeDecl(t): compileType(TType(t, []), t.get().pos);
			case TAbstract(a): compileType(TAbstract(a, []), a.get().pos);
		}
	}
	
	public function formatTypeName(name: String): String {
		// Ada type naming convention - typically use _Type suffix
		if(!StringTools.endsWith(name, "_Type") && !StringTools.endsWith(name, "_T")) {
			return name + "_Type";
		}
		return name;
	}
}

#end