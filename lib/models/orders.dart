class Order {
  final String code;
  final String client;
  final String address;
  final String ci;
  final String phone;
  bool fragil;
  final String note;
  final String driverName;
  final String vehicle;
  final String prepareDate;
  final String transportationDate;
  bool hasIncidence;
  final String deliveryDate;
  final String status;
  final String createdAt;

  Order(
      {required this.code,
        required this.client,
        required this.address,
        required this.ci,
        this.phone = '54761320',
        required this.fragil,
        this.note = '',
        this.driverName = '',
        this.vehicle = '',
        this.prepareDate = '',
        this.transportationDate = '',
        this.hasIncidence = false,
        this.deliveryDate = '',
        this.status = 'SIN ASIGNAR',
        this.createdAt = ''});

  //List of Plants data
  static List<Order> orderList = [
    Order(
        code: 'ORD128736450123',
        client: 'Juan Vega Iglesias',
        address: 'Zequeira 248, entre cruz del padre y consejero arango, Cerro',
        ci: '89041698276',
        phone: '54761320',
        fragil: true,
        note: 'Entregar despues de las 6 de la tarde',
        driverName: 'Juan Miguel Garcia de la Cruz',
        vehicle: 'W801009',
        prepareDate: '08/05/25 16:02:34',
        transportationDate: '09/05/25 07:34:01',
        hasIncidence: false,
        deliveryDate: '09/05/25 18:34:01',
        status: 'TRANSPORTANDO',
        createdAt: '09/05/25'),
    Order(
        code: 'ORD128736450145',
        client: 'Pedro Perez Palasios',
        address: 'Zequeira 248, entre cruz del padre y consejero arango, Cerro',
        ci: '65011418579',
        phone: '54761320',
        fragil: false,
        note: 'Entregar antes de las 10 de la manana',
        driverName: 'Juan Miguel Garcia de la Cruz',
        vehicle: 'W801009',
        prepareDate: '08/05/25 16:02:34',
        transportationDate: '09/05/25 07:34:01',
        hasIncidence: false,
        deliveryDate: '09/05/25 18:34:01',
        status: 'COMPLETADO',
        createdAt: '09/05/25'),
  ];

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      code: json['code'],
      ci: json['ci'],
      client: json['client'],
      address: json['address'],
      fragil: json['fragil'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'ci': ci,
      'client': client,
      'address': address,
      'fragil': fragil,
    };
  }
}
