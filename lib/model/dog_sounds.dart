

class Dogsounds {
  String? id;
  String? postName;
  String? postImage;
  String? postAudio;

  Dogsounds({this.id, this.postName, this.postImage, this.postAudio});

  Dogsounds.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    postName = json["post_name"];
    postImage = json["post_image"];
    postAudio = json["post_audio"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["post_name"] = postName;
    _data["post_image"] = postImage;
    _data["post_audio"] = postAudio;
    return _data;
  }

static List<Dogsounds> getDogSounds(List<dynamic> data) {
  return data.map((e) => Dogsounds.fromJson(e)).toList();
}


}
