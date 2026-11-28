function nextAngle(angle, previous, next, count, step, pointer) {
    pointer = typeof pointer === "number" ? pointer : 45
    if (!Number.isFinite(count) || count < 1 || !Number.isFinite(step) || step <= 0 || !Number.isInteger(next) || next < 0 || next >= count)
        return Number.isFinite(angle) ? angle : pointer
    if (!Number.isFinite(angle) || !Number.isFinite(previous) || previous < 0) return pointer - next * step
    var delta = next - previous
    if (delta > count / 2) delta -= count
    if (delta < -count / 2) delta += count
    return angle - delta * step
}
if (typeof module !== 'undefined') module.exports = {nextAngle:nextAngle}
