class FieldModel {
  List<Fields>? fields;

  FieldModel({this.fields});

  FieldModel.fromJson(Map<String, dynamic> json) {
    if (json['fields'] != null) {
      fields = <Fields>[];
      json['fields'].forEach((v) {
        fields!.add(Fields.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (fields != null) {
      data['fields'] = fields!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Fields {
  String? type;
  String? label;
  Stype? stype;
  List<String>? values;
  dynamic fieldValue;

  Fields({this.type, this.label, this.stype, this.values, this.fieldValue});

  Fields.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    label = json['label'];
    stype = json['stype'] != null ? Stype.fromJson(json['stype']) : null;
    values = json['values']?.cast<String>();
    fieldValue =
        json['values'] != null ? json['values'].first : json["fieldValue"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['label'] = label;
    if (stype != null) {
      data['stype'] = stype!.toJson();
    }
    data['values'] = values;
    data['fieldValue'] = fieldValue;
    return data;
  }

  Fields copyWith({
    String? type,
    String? label,
    Stype? stype,
    List<String>? values,
    dynamic fieldValue,
  }) {
    return Fields(
      type: type ?? this.type,
      label: label ?? this.label,
      stype: stype ?? this.stype,
      values: values ?? this.values,
      fieldValue: fieldValue ?? this.fieldValue,
    );
  }
}

class Stype {
  String? color;
  String? size;

  Stype({this.color, this.size});

  Stype.fromJson(Map<String, dynamic> json) {
    color = json['color'];
    size = json['size'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['color'] = color;
    data['size'] = size;
    return data;
  }
}
