"
I am an instantaneous card. I add 3 to the dice result of the chosen ship during its next 3 turns.
"
Class {
	#name : 'Nitro',
	#superclass : 'Instantaneous',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'playing' }
Nitro >> use: aCardEnforcer from: aShip target: aTarget [

	| boostedShip |
	boostedShip := aCardEnforcer findShip: aTarget.
	aCardEnforcer applyNitroEffectTo: boostedShip
]
