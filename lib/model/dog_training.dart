class DogTraining {
  String? id;
  String? title;
  String? postImage;
  String? description;

  DogTraining({this.id, this.title, this.postImage, this.description});

  DogTraining.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    postImage = json["post_image"];
    description = json["description"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["title"] = title;
    _data["post_image"] = postImage;
    _data["description"] = description;
    return _data;
  }

  static List<DogTraining> getTrainingData(List<dynamic> data) {
    return data.map((e) => DogTraining.fromJson(e)).toList();
  }
}
