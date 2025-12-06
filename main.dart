import 'dart:io';

class BikeWash {
  int id;
  String ownerName;
  String bikeModel;
  String serviceType;

  BikeWash({
    required this.id,
    required this.ownerName,
    required this.bikeModel,
    required this.serviceType,
  });

  @override
  String toString() {
    return 'ID: $id, Owner: $ownerName, Bike Model: $bikeModel, Service: $serviceType';
  }
}

void main() {
  List<BikeWash> records = [];
  int newId = 1;

  while (true) {
    print('\n--- Bike Wash Management System ---');
    print('1. Add Bike Wash Record');
    print('2. Show All Records');
    print('3. Update Record');
    print('4. Delete Record');
    print('5. Exit');
    print('Choose an option:');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        // Add Record
        print('Owner Name:');
        String owner = stdin.readLineSync() ?? '';
        print('Bike Model:');
        String model = stdin.readLineSync() ?? '';
        print('Service Type (Basic / Premium / Full):');
        String service = stdin.readLineSync() ?? '';

        records.add(BikeWash(
          id: newId++,
          ownerName: owner,
          bikeModel: model,
          serviceType: service,
        ));

        print('Record Added Successfully!');
        break;

      case '2':
        // Show All Records
        if (records.isEmpty) {
          print('No Records Found.');
        } else {
          for (var r in records) {
            print(r);
          }
        }
        break;

      case '3':
        // Update Record
        print('Enter Record ID to Update:');
        int id = int.parse(stdin.readLineSync() ?? '0');

        var record = records.firstWhere(
          (r) => r.id == id,
          orElse: () => BikeWash(id: 0, ownerName: '', bikeModel: '', serviceType: ''),
        );

        if (record.id == 0) {
          print('Record Not Found!');
        } else {
          print('New Owner Name (${record.ownerName}):');
          String owner = stdin.readLineSync() ?? record.ownerName;

          print('New Bike Model (${record.bikeModel}):');
          String model = stdin.readLineSync() ?? record.bikeModel;

          print('New Service Type (${record.serviceType}):');
          String service = stdin.readLineSync() ?? record.serviceType;

          record.ownerName = owner.isNotEmpty ? owner : record.ownerName;
          record.bikeModel = model.isNotEmpty ? model : record.bikeModel;
          record.serviceType = service.isNotEmpty ? service : record.serviceType;

          print('Record Updated Successfully!');
        }
        break;

      case '4':
        // Delete
        print('Enter Record ID to Delete:');
        int id = int.parse(stdin.readLineSync() ?? '0');
        records.removeWhere((r) => r.id == id);
        print('Record Deleted Successfully (if ID existed).');
        break;

      case '5':
        print('Exiting...');
        return;

      default:
        print('Invalid Option. Try Again.');
    }
  }
}
