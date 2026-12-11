"
I am a cell that moves the ship that lands on me 4 cells back.
"
Class {
	#name : 'BlackHoleCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
BlackHoleCell >> applyEffectTo: aShip in: aBoard [

	aShip move: -4 in: aBoard
]
