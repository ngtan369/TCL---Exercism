#!/usr/bin/env tclsh

proc isLeapYear {year} {
    if {$year % 100 == 0}  {
        if {$year % 400 != 0} {
            puts "$year was not a leap year as it's not divisible by 400."
            return false
        } else {
            puts "$year was a leap year."
            return true
        }
    }
    if {$year % 4 != 0} {
        puts "$year was not a leap year as it's not divisible by 4."
        return false
    } else {
        puts "$year was a leap year."
        return true
    }
    throw {NOT_IMPLEMENTED} "Implement this procedure."
}
