"
I am a card that can be played at any moment, even when it is not the turn of the ship that plays me. After being played I go straight to the discard pile.
"
Class {
	#name : 'Instantaneous',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
Instantaneous >> verifyCanBePlayedBy: aSpaceship with: aTurnManager [ 

	^ true
]
