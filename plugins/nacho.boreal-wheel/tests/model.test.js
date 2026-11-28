const test=require('node:test'),assert=require('node:assert/strict');
const {nextAngle}=require('../OrbitModel.js');
test('first position puts the chosen workspace at the pointer',()=>assert.equal(nextAngle(45,-1,3,5,24),-27));
test('wrap from last workspace to first continues one step',()=>assert.equal(nextAngle(-51,4,0,5,24),-75));
test('reverse wrap turns back one step',()=>assert.equal(nextAngle(45,0,4,5,24),69));
test('refreshing the active workspace never spins the dial',()=>assert.equal(nextAngle(-171,3,3,5,24),-171));
test('jumping several workspaces uses the shorter route',()=>assert.equal(nextAngle(45,0,3,5,24),93));

test('crescent points the selected workspace downwards',()=>assert.equal(nextAngle(90,-1,1,5,36,90),54));
test('early QML initialization cannot poison the angle',()=>assert.equal(nextAngle(NaN,undefined,1,5,36,90),54));
test('incomplete geometry keeps a finite initial angle',()=>assert.equal(nextAngle(90,-1,1,5,undefined,90),90));
