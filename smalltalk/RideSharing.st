"Ride Sharing System — GNU Smalltalk file-in.
 From repository root: gst smalltalk/RideSharing.st
 Or: gst /full/path/to/RideSharing.st"

Object subclass: #Ride
    instanceVariableNames: 'rideID pickupLocation dropoffLocation distance fare'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'!

Ride comment: 'Base ride; subclasses override fare computation.'!

!Ride class methodsFor: 'instance creation'!

id: anId pickup: p dropoff: d distance: dist
    ^(self new)
        initializeId: anId pickup: p dropoff: d distance: dist;
        yourself
! !



!Ride class methodsFor: 'formatting'!

formatDecimal: aNumber
    "Two-decimal text; avoids GNU Smalltalk Float>>printString edge cases."
    | cents negative |
    negative := aNumber < 0.
    cents := (aNumber abs * 100 + 0.5) truncated.
    ^ String streamContents: [ :s |
        negative ifTrue: [ s nextPut: $- ].
        s nextPutAll: (cents // 100) printString.
        s nextPut: $..
        (cents \\ 100) < 10 ifTrue: [ s nextPut: $0 ].
        s nextPutAll: (cents \\ 100) printString ]
! !


!Ride methodsFor: 'initialization'!

initializeId: anId pickup: p dropoff: d distance: dist
    rideID := anId.
    pickupLocation := p.
    dropoffLocation := d.
    distance := dist asFloat.
    fare := 0.0
! !


!Ride methodsFor: 'pricing'!

fare
    "Default rate per mile for generic Ride"
    fare := distance * 1.25.
    ^fare
! !


!Ride methodsFor: 'printing'!

rideDetails
    FileStream stdout
        nextPutAll: '  [Ride] ID: ';
        nextPutAll: rideID;
        nextPutAll: ' | ';
        nextPutAll: pickupLocation;
        nextPutAll: ' -> ';
        nextPutAll: dropoffLocation;
        nextPutAll: ' | distance: ';
        nextPutAll: (Ride formatDecimal: distance);
        nextPutAll: ' mi | fare: $';
        nextPutAll: (Ride formatDecimal: fare);
        nl
! !


!Ride methodsFor: 'accessing'!

rideID
    ^rideID
!

pickupLocation
    ^pickupLocation
!

dropoffLocation
    ^dropoffLocation
!

distance
    ^distance
!

fareAmount
    ^fare
! !


Ride subclass: #StandardRide
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'!

StandardRide comment: 'Standard tier pricing.'!

!StandardRide class methodsFor: 'instance creation'!

id: anId pickup: p dropoff: d distance: dist
    ^(self new)
        initializeId: anId pickup: p dropoff: d distance: dist;
        yourself
! !


!StandardRide methodsFor: 'pricing'!

fare
    fare := distance * 1.40.
    ^fare
! !


!StandardRide methodsFor: 'printing'!

rideDetails
    FileStream stdout
        nextPutAll: '  [StandardRide] ID: ';
        nextPutAll: rideID;
        nextPutAll: ' | ';
        nextPutAll: pickupLocation;
        nextPutAll: ' -> ';
        nextPutAll: dropoffLocation;
        nextPutAll: ' | distance: ';
        nextPutAll: (Ride formatDecimal: distance);
        nextPutAll: ' mi | fare: $';
        nextPutAll: (Ride formatDecimal: fare);
        nl
! !


Ride subclass: #PremiumRide
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'!

PremiumRide comment: 'Premium tier with booking fee.'!

!PremiumRide class methodsFor: 'instance creation'!

id: anId pickup: p dropoff: d distance: dist
    ^(self new)
        initializeId: anId pickup: p dropoff: d distance: dist;
        yourself
! !


!PremiumRide methodsFor: 'pricing'!

fare
    | rate booking |
    rate := 2.75.
    booking := 3.50.
    fare := booking + (distance * rate).
    ^fare
! !


!PremiumRide methodsFor: 'printing'!

rideDetails
    FileStream stdout
        nextPutAll: '  [PremiumRide] ID: ';
        nextPutAll: rideID;
        nextPutAll: ' | ';
        nextPutAll: pickupLocation;
        nextPutAll: ' -> ';
        nextPutAll: dropoffLocation;
        nextPutAll: ' | distance: ';
        nextPutAll: (Ride formatDecimal: distance);
        nextPutAll: ' mi | fare: $';
        nextPutAll: (Ride formatDecimal: fare);
        nextPutAll: ' (includes booking fee)';
        nl
! !


Object subclass: #Driver
    instanceVariableNames: 'driverID name rating assignedRides'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'!

Driver comment: 'Driver with private list of completed rides.'!

!Driver class methodsFor: 'instance creation'!

id: aId name: aName rating: aRating
    ^(self new)
        initializeId: aId name: aName rating: aRating;
        yourself
! !


!Driver methodsFor: 'initialization'!

initializeId: aId name: aName rating: aRating
    driverID := aId.
    name := aName.
    rating := aRating asFloat.
    assignedRides := OrderedCollection new
! !


!Driver methodsFor: 'rides'!

addRide: aRide
    assignedRides add: aRide
! !


!Driver methodsFor: 'printing'!

getDriverInfo
    FileStream stdout
        nextPutAll: 'Driver ID: ';
        nextPutAll: driverID;
        nextPutAll: ' | Name: ';
        nextPutAll: name;
        nextPutAll: ' | Rating: ';
        nextPutAll: (Ride formatDecimal: rating);
        nextPutAll: ' | Completed rides: ';
        nextPutAll: assignedRides size printString;
        nl.
    assignedRides isEmpty
        ifFalse: [
            FileStream stdout nextPutAll: '  Assigned / completed ride log:'; nl.
            assignedRides do: [:r | r rideDetails]]
! !


Object subclass: #Rider
    instanceVariableNames: 'riderID name requestedRides'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing'!

Rider comment: 'Rider with private requested ride history.'!

!Rider class methodsFor: 'instance creation'!

id: aId name: aName
    ^(self new)
        initializeId: aId name: aName;
        yourself
! !


!Rider methodsFor: 'initialization'!

initializeId: aId name: aName
    riderID := aId.
    name := aName.
    requestedRides := OrderedCollection new
! !


!Rider methodsFor: 'rides'!

requestRide: aRide
    requestedRides add: aRide
! !


!Rider methodsFor: 'printing'!

viewRides
    FileStream stdout
        nextPutAll: 'Rider ID: ';
        nextPutAll: riderID;
        nextPutAll: ' | Name: ';
        nextPutAll: name;
        nl;
        nextPutAll: '  Requested ride history (';
        nextPutAll: requestedRides size printString;
        nextPutAll: '):';
        nl.
    requestedRides do: [:r | r rideDetails]
! !

"--- Demo (runs on file-in) ---"
| rides driver rider |
FileStream stdout nextPutAll: '=== Ride Sharing System (GNU Smalltalk) ==='; nl; nl.

rides := OrderedCollection new.
rides add: (Ride id: 'R-100' pickup: 'Main St' dropoff: 'Airport' distance: 12.0).
rides add: (StandardRide id: 'R-201' pickup: 'Campus' dropoff: 'Downtown' distance: 5.5).
rides add: (PremiumRide id: 'R-302' pickup: 'Hotel' dropoff: 'Convention Ctr' distance: 8.0).
rides add: (StandardRide id: 'R-204' pickup: 'Mall' dropoff: 'Suburb' distance: 15.2).

FileStream stdout nextPutAll: 'Polymorphic fare and rideDetails over mixed ride types:'; nl.
rides do: [:each |
    each fare.
    each rideDetails].

FileStream stdout nl.
FileStream stdout nextPutAll: '--- Driver (encapsulated assignedRides) ---'; nl.
driver := Driver id: 'D-42' name: 'Alex Morgan' rating: 4.85.
driver addRide: (rides at: 2).
driver addRide: (rides at: 3).
driver getDriverInfo.

FileStream stdout nl.
FileStream stdout nextPutAll: '--- Rider (encapsulated requestedRides) ---'; nl.
rider := Rider id: 'U-7' name: 'Jordan Lee'.
rider requestRide: (rides at: 1).
rider requestRide: (rides at: 2).
rider requestRide: (rides at: 4).
rider viewRides.

FileStream stdout nl.
FileStream stdout nextPutAll: 'Done.'; nl.
