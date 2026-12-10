Class {
	#name : 'DeckTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
DeckTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
		self assert: error messageText equals: errorMessage ]
]

{ #category : 'tests' }
DeckTest >> test001DeckIsCreatedWithTheGivenCards [

	| aDeck |
	aDeck := Deck withCards: {
			         Cancellation new.
			         Repeat new.
			         Overload new }.

	self assert: aDeck numberOfCards equals: 3
]

{ #category : 'tests' }
DeckTest >> test002DrawingACardTakesTheFirstCardOfTheDeck [

	| aCancellationCard aDeck aCard |
	aCancellationCard := Cancellation new.
	aDeck := Deck withCards: {
			         aCancellationCard.
			         Repeat new }.

	aCard := aDeck drawCard.

	self assert: aCard equals: aCancellationCard.
	self assert: aDeck numberOfCards equals: 1
]

{ #category : 'tests' }
DeckTest >> test003ErrorWhenDrawingAndThereAreNoCardsLeft [

	| aDeck |
	aDeck := Deck withCards: { Repeat new }.
	aDeck drawCard.

	self
		should: [ aDeck drawCard ]
		raise: Error
		withMessageText: 'There are no cards left in the deck'
]
