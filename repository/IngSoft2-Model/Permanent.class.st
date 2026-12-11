Class {
	#name : 'Permanent',
	#superclass : 'Card',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'discarding' }
Permanent >> discardAfterPlayWith: aCardEnforcer [

	"A permanent card stays in play until its effect is removed"
	^ self
]

{ #category : 'testing' }
Permanent >> hasEnded [

	^ false
]

{ #category : 'removing' }
Permanent >> removeEffectsWith: aCardManager [ 
	self subclassResponsibility
]

{ #category : 'removing' }
Permanent >> verifyCanBePlayedBy: aSpaceship with: aTurnManager [ 

	aSpaceship = aTurnManager currentTurnsShip ifFalse: [
		Error signal: 'You can only play this card when its your turn' ].
]
