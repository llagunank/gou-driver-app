class Dispatch {
  final int plantId;
  final int price;
  final String size;
  final double rating;
  final int humidity;
  final String temperature;
  final String category;
  final String plantName;
  final String imageURL;
  bool isFavorated;
  final String decription;
  bool isSelected;

  final String driverName;
  final String vehicle;
  final String orderCount;
  final String deliveryOrderCount;
  bool hasIncidence;
  final String incidenceCount;
  final String status;
  final String createdAt;

  Dispatch(
      {required this.plantId,
        required this.price,
        required this.category,
        required this.plantName,
        required this.size,
        required this.rating,
        required this.humidity,
        required this.temperature,
        required this.imageURL,
        required this.isFavorated,
        required this.decription,
        required this.isSelected,

        required this.driverName,
        required this.vehicle,
        required this.orderCount,
        required this.deliveryOrderCount,
        required this.hasIncidence,
        required this.incidenceCount,
        required this.status,
        required this.createdAt});

  //List of Plants data
  static List<Dispatch> dispatchList = [
    Dispatch(
        plantId: 0,
        price: 22,
        category: 'Indoor',
        plantName: 'Sanseviera',
        size: 'Small',
        rating: 4.5,
        humidity: 34,
        temperature: '23 - 34',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: true,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,

        driverName: 'Juan Miguel Garcia de la Cruz',
        vehicle: 'W801009',
        orderCount: '14',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'TRANSPORTANDO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 1,
        price: 11,
        category: 'Outdoor',
        plantName: 'Philodendron',
        size: 'Medium',
        rating: 4.8,
        humidity: 56,
        temperature: '19 - 22',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Rigoberto Lopez Almaguer',
        vehicle: 'W658099',
        orderCount: '18',
        deliveryOrderCount: '11',
        hasIncidence: true,
        incidenceCount: '3',
        status: 'TRANSPORTANDO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 2,
        price: 18,
        category: 'Indoor',
        plantName: 'Beach Daisy',
        size: 'Large',
        rating: 4.7,
        humidity: 34,
        temperature: '22 - 25',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 3,
        price: 30,
        category: 'Outdoor',
        plantName: 'Big Bluestem',
        size: 'Small',
        rating: 4.5,
        humidity: 35,
        temperature: '23 - 28',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 4,
        price: 24,
        category: 'Recommended',
        plantName: 'Big Bluestem',
        size: 'Large',
        rating: 4.1,
        humidity: 66,
        temperature: '12 - 16',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: true,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: true,
        incidenceCount: '1',
        status: 'COMPLETADO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 5,
        price: 24,
        category: 'Outdoor',
        plantName: 'Meadow Sage',
        size: 'Medium',
        rating: 4.4,
        humidity: 36,
        temperature: '15 - 18',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 6,
        price: 19,
        category: 'Garden',
        plantName: 'Plumbago',
        size: 'Small',
        rating: 4.2,
        humidity: 46,
        temperature: '23 - 26',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 7,
        price: 23,
        category: 'Garden',
        plantName: 'Tritonia',
        size: 'Medium',
        rating: 4.5,
        humidity: 34,
        temperature: '21 - 24',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '08/05/25'),
    Dispatch(
        plantId: 8,
        price: 46,
        category: 'Recommended',
        plantName: 'Tritonia',
        size: 'Medium',
        rating: 4.7,
        humidity: 46,
        temperature: '21 - 25',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 9,
        price: 46,
        category: 'Recommended',
        plantName: 'Tritonia',
        size: 'Medium',
        rating: 4.7,
        humidity: 46,
        temperature: '21 - 25',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '09/05/25'),
    Dispatch(
        plantId: 10,
        price: 46,
        category: 'Recommended',
        plantName: 'Tritonia',
        size: 'Medium',
        rating: 4.7,
        humidity: 46,
        temperature: '21 - 25',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '07/05/25'),
    Dispatch(
        plantId: 11,
        price: 46,
        category: 'Recommended',
        plantName: 'Tritonia',
        size: 'Medium',
        rating: 4.7,
        humidity: 46,
        temperature: '21 - 25',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '08/05/25'),
    Dispatch(
        plantId: 12,
        price: 46,
        category: 'Recommended',
        plantName: 'Tritonia',
        size: 'Medium',
        rating: 4.7,
        humidity: 46,
        temperature: '21 - 25',
        imageURL: 'assets/images/dispatch.png',
        isFavorated: false,
        decription:
        'This plant is one of the best plant. It grows in most of the regions in the world and can survive'
            'even the harshest weather condition.',
        isSelected: false,
        driverName: 'Pedro Antonio Gutierrez Rodriguez',
        vehicle: 'W658099',
        orderCount: '12',
        deliveryOrderCount: '12',
        hasIncidence: false,
        incidenceCount: '0',
        status: 'COMPLETADO',
        createdAt: '07/05/25'),
  ];

  //Get the favorated items
  static List<Dispatch> getFavoritedDispatchs(){
    List<Dispatch> _travelList = Dispatch.dispatchList;
    return _travelList.where((element) => element.isFavorated == true).toList();
  }

  //Get the cart items
  static List<Dispatch> addedToCartDispatchs(){
    List<Dispatch> _selectedDispatchs = Dispatch.dispatchList;
    return _selectedDispatchs.where((element) => element.isSelected == true).toList();
  }
}
