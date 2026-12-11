"
I am a cell of the board and I hold the ships that are on me. Each kind of cell defines its own effect on the ship that lands on it (applyEffectTo:in:).
"
Class {
	#name : 'Cell',
	#superclass : 'Object',
	#instVars : [
		'shipContainer'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'accessing' }
Cell >> applyEffectTo: aShip in: aBoard [

	self subclassResponsibility 
]

{ #category : 'as yet unclassified' }
Cell >> enters: aShip [

	shipContainer add: aShip
]

{ #category : 'as yet unclassified' }
Cell >> entersAll: someShips [

	someShips do: [ :each | self enters: each ]
]

{ #category : 'as yet unclassified' }
Cell >> getShips [

	^ shipContainer
]

{ #category : 'testing' }
Cell >> includes: aShip [

	^ shipContainer includes: aShip
]

{ #category : 'initialization' }
Cell >> initialize [

	shipContainer := OrderedCollection new.

]

{ #category : 'accessing' }
Cell >> leaves: aShip [

	shipContainer remove: aShip
]
