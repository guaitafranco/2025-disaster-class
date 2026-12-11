"
I am a cell that sends every ship back to the first cell when a ship lands on me. The completed laps are kept.
"
Class {
	#name : 'AtomicBombCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
AtomicBombCell >> applyEffectTo: aShip in: aBoard [

	aBoard moveAllToStart
]
