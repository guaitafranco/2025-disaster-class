"
I am a permanent card. The chosen ship uses twice as much fuel to move, until it runs out of fuel once or I am cancelled.
"
Class {
	#name : 'Leak',
	#superclass : 'Permanent',
	#instVars : [
		'leakingShip'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'testing' }
Leak >> hasEnded [

	^ leakingShip isLeakingFuel not
]

{ #category : 'playing' }
Leak >> removeEffectsWith: aCardEnforcer [

	leakingShip stopLeakingFuel
]

{ #category : 'playing' }
Leak >> use: aCardEnforcer from: aShip target: aTarget [

	leakingShip := aCardEnforcer findShip: aTarget.
	aCardEnforcer applyLeakEffectTo: leakingShip.
	aCardEnforcer addActiveCardEffect: self
]
