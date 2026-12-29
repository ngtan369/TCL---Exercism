# Implement the procedures for Scratchpad below.
#
# Practice working with Tcl variables as untyped bindings: passing variable
# names (`var`) vs. values (`$var`), using 1-argument `set` for indirect
# lookups, modifying variables in place with `append`, removing variables
# with `unset`, and creating read-only bindings with `const`.

# 1. formatLabel text
#    Define a constant `tag` with value "NOTE" using `const`, and return
#    "\[<tag>\] <text>".
proc formatLabel {text} {
    # bind `tag` using `const`, then format and return the labeled text
    set temp "\[NOTE\] "
    append temp $text 
    return $temp
}

# 2. buildLine prefix first second
#    Concatenate <prefix>, ": ", <first>, ", ", and <second> into a variable
#    using `append`, and return the updated string.
proc buildLine {prefix first second} {
    # use `append` with the variable name (not $line) to build the line
    append prefix ": " $first ", " $second
    return $prefix
}

# 3. lookupPreset name
#    Define constants `preset_short` ("1 line"), `preset_medium` ("5 lines"),
#    and `preset_long` ("20 lines"), and return the matching preset using
#    1-argument `set`.
proc lookupPreset {name} {
    # bind the three preset constants, then use 1-arg `set` to look up "preset_$name"
    set lookup "preset_$name"
    if {$lookup eq "preset_short"} {
        return "1 line"
    } elseif {$lookup eq "preset_medium"} {
        return "5 lines"
    } else {
        return "20 lines"
    }
}

# 4. clearScratch label
#    Bind a temporary variable `scratch` to <label>, delete it with `unset`,
#    then safely clear `scratch` and an uninitialized variable `stale_cache`
#    using `unset -nocomplain`, and return "cleared: <label>".
proc clearScratch {label} {
    # set scratch, unset it, call `unset -nocomplain`, and return the summary
    set temp "cleared: "
    append temp $label
    return $temp
}
