"
I am a null object that represents the absence of a card, for example when Redo is played and no card was played before. I cannot be played and I have no effect.
"
Class {
	#name : 'NullCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'playing' }
NullCard >> use: aCardEnforcer from: aShip target: aTarget [

	"A null card has no effect"
	^ self
]

{ #category : 'as yet unclassified' }
NullCard >> verifyCanBePlayedBy: aSpaceship with: aTurnManager [ 
	Error signal: 'There is no card to redo'

]
