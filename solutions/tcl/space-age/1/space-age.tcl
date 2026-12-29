proc onSun {second} {
    error "not a planet"
    return -code error 
}
proc onEarth {second} {
    return [expr {$second / 31557600.0}]
}

proc onMercury {second} {
    return [expr {$second / 31557600.0 / 0.2408467}]
    error "Implement this procedure."
}
proc onVenus {second} {
    return [expr {$second / 31557600.0 / 0.61519726}]
    error "Implement this procedure."
}
proc onMars {second} {
    return [expr {$second / 31557600.0 / 1.8808158}]
    error "Implement this procedure."
}
proc onJupiter {second} {
    return [expr {$second / 31557600.0 / 11.862615}]
    error "Implement this procedure."
}
proc onSaturn {second} {
    return [expr {$second / 31557600.0 / 29.447498}]
    error "Implement this procedure."
}
proc onUranus {second} {
    return [expr {$second / 31557600.0 / 84.016846}]
    error "Implement this procedure."
}
proc onNeptune {second} {
    return [expr {$second / 31557600.0 / 164.79132}]
    error "Implement this procedure."
}

# extra credit: generate the procedures programmatically
