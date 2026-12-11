"
I am a card that a ship keeps in its hand and can play during the game.
My subclasses define my effect (use:from:target:) and when I can be played (verifyCanBePlayedBy:with:): instantaneous cards at any moment, permanent cards only in the turn of the ship that plays them.
After being played I go to the discard pile of the deck. A permanent card goes there when its effect is removed.
"
Class {
	#name : 'Card',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'discarding' }
Card >> discardAfterPlayWith: aCardEnforcer [

	aCardEnforcer discard: self
]

{ #category : 'as yet unclassified' }
Card >> lastUsedCard: aCard [ 

	^ self
]

{ #category : 'as yet unclassified' }
Card >> use: aCardManager from: cardThrower target: aTarget [ 
	self subclassResponsibility
]

{ #category : 'as yet unclassified' }
Card >> verifyCanBePlayedBy: aSpaceship with: aTurnManager [ 
	self subclassResponsibility
]
