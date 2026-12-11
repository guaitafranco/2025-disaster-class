"
I am a cell that gives the next card of the deck to the ship that lands on me. If there are no cards left, the ship gets nothing.
"
Class {
	#name : 'CardCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
CardCell >> applyEffectTo: aShip in: aBoard [

	aBoard giveCardTo: aShip
]
