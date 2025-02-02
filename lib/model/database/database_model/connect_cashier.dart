class ConnectCashier {
  var id,ipAddress,port;
  var databaseName,userId;
  var userName,password;
  int type;
  bool addIp;
  bool allowConnect;
  bool allowNotifications;


  ConnectCashier({this.id, this.ipAddress, this.port, this.userId, this.userName,
      this.allowConnect=false,this.databaseName='olivetest', this.addIp=false,
    this.allowNotifications=false,this.type=1,this.password});

  factory ConnectCashier.fromMap(Map<String, dynamic> map) {
    return ConnectCashier(
      id: map['id'],
      ipAddress: map['ip_address'],
      port: map['port'],
      userId: map['userId'],
      userName: map['user_name'],
      databaseName: map['database_name'],
      type: map['type'],
      password: map['password'],
      allowNotifications: map['allow_notifications']==1?true:false,
      allowConnect: map['allow_connect']==1?true:false,
      addIp: map['addIp']==1?true:false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ip_address': ipAddress,
      'port': port,
      'user_name': userName,
      'type': type,
      'password': password,
      'user_id': userId,
      'database_name': databaseName,
      'allow_notifications': allowNotifications?1:0,
      'allow_connect': allowConnect?1:0,
    };
  }
}