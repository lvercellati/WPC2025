DECLARE						
	 @BlueCar vector(4)		= '[0.70,0.01,0.90,1.00]'
	,@WhiteBus vector(4)	= '[0.80,0.10,1.00,1.00]'
	,@WhiteCar vector(4)	= '[0.70,0.01,1.00,1.00]'
	,@KingCar vector(4)		= '[0.70,1.00,0.00,1.00]'
	,@QueenPlane vector(4)	= '[0.95,1.00,0.00,0.50]'
SELECT
	Cars				= VECTOR_DISTANCE('cosine',@BlueCar,@WhiteCar)
	,WhiteVehicles		= VECTOR_DISTANCE('cosine',@WhiteBus,@WhiteCar)
	,BlueCarVsBus		= VECTOR_DISTANCE('cosine',@BlueCar,@WhiteBus) 
	,KingVsQueen		= VECTOR_DISTANCE('cosine',@QueenPlane,@KingCar) 
	,KingVsCar			= VECTOR_DISTANCE('cosine',@BlueCar,@KingCar) 
	,QueenVsCar			= VECTOR_DISTANCE('cosine',@QueenPlane,@BlueCar)