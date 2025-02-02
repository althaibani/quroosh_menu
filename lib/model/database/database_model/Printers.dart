class Printers{

  var id,title,type,profile,char_per_line,path,ip_address,port,IsDefualt,SecondPrinter,ReportsPrinter,paper_size;
  bool addPrinter;

  Printers({
      this.id,
      this.title,
      this.type,
      this.profile,
      this.char_per_line=0,
      this.path,
      this.ip_address,
    this.port,
    this.paper_size,
      this.IsDefualt,
      this.SecondPrinter,
      this.ReportsPrinter,
      this.addPrinter=false});

  factory Printers.fromMap(Map<String, dynamic> json) => Printers(
      id: json["id"],
      title: json["title"],
      type: json["type"],
      profile: json["profile"],
      char_per_line: json["char_per_line"]??0,
      path: json["path"],
      ip_address: json["ip_address"],
      port: json["port"],
      paper_size: json["paper_size"],
      IsDefualt:json["IsDefualt"],
      SecondPrinter:json["SecondPrinter"],
      ReportsPrinter:json["ReportsPrinter"]
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'type': type,
      "profile": profile,
      "char_per_line": char_per_line??0,
      "path": path,
      "ip_address": ip_address,
      "port": port,
      "paper_size": paper_size,
      "IsDefualt": IsDefualt,
      "SecondPrinter":SecondPrinter,
      "ReportsPrinter":ReportsPrinter,
    };
  }

}

class SecondPrinters{

  var id,name,type,ip_address,paper_size,format;
  bool print;

  SecondPrinters({this.id, this.name, this.type, this.ip_address,
    this.paper_size, this.format,this.print=true});

  factory SecondPrinters.fromMap(Map<String, dynamic> json) => SecondPrinters(
    id: json["id"],
    name: json["name"],
    type: json["type"],
    paper_size: json["paper_size"],
    ip_address: json["ip_address"],
    print: true,
    format: json["format"],
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      "ip_address": ip_address,
      "format": format,
      "paper_size":paper_size,
    };
  }

}