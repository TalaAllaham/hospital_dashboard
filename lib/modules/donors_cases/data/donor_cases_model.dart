import 'package:web_project/modules/diseases/data/diseases_model.dart';
import '../../donors/data/donor_model.dart';

class DonorCase {
  int? id;
  int? donorId;
  int? diseaseId;
  String? image;
  int? amount;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? imageUrl;
  Diseases? disease;
  Donor? donor;

  DonorCase({this.id,
    this.donorId,
    this.diseaseId,
    this.image,
    this.amount,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.imageUrl,
    this.disease,
    this.donor});

  DonorCase.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    donorId = json['donor_id'];
    diseaseId = json['disease_id'];
    image = json['image'];
    amount = json['amount'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    imageUrl = json['image_url'];
    disease =
    json['disease'] != null ? new Diseases.fromJson(json['disease']) : null;
    donor = json['donor'] != null ? new Donor.fromJson(json['donor']) : null;
  }
}