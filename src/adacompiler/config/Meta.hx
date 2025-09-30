package adacompiler.config;

/**
	Custom metadata for Ada compilation.
**/
enum abstract Meta(String) from String to String {
	// Mark a type as a record type
	var Record = ":ada_record";
	
	// Mark a type as a tagged type (for OOP)
	var Tagged = ":ada_tagged";
	
	// Mark a field as discriminant
	var Discriminant = ":ada_discriminant";
	
	// Mark a function as a task
	var Task = ":ada_task";
	
	// Mark a function as an entry
	var Entry = ":ada_entry";
	
	// Specify Ada pragma
	var Pragma = ":ada_pragma";
	
	// Mark as limited type
	var Limited = ":ada_limited";
	
	// Mark as abstract
	var Abstract = ":ada_abstract";
	
	// Specify representation clause
	var Representation = ":ada_representation";
	
	// Mark as inline
	var Inline = ":ada_inline";
	
	// Specify aspect
	var Aspect = ":ada_aspect";
}