import 'dart:io' show File; 
import 'package:flutter/foundation.dart' show kIsWeb, Uint8List;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/api_service.dart';
import '../config/environment.dart';

class DeliveryDetailScreen extends StatefulWidget {
  final dynamic package;
  const DeliveryDetailScreen({super.key, required this.package});

  @override
  State<DeliveryDetailScreen> createState() => _DeliveryDetailScreenState();
}

class _DeliveryDetailScreenState extends State<DeliveryDetailScreen> {
  XFile? _imageFile; 
  Uint8List? _imageBytes; 
  final ImagePicker _picker = ImagePicker();
  final ApiService _apiService = ApiService();
  bool _isSending = false;
  late final LatLng _destination;
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _destination = LatLng(widget.package['latitude'], widget.package['longitude']);
    _markers.add(Marker(
      markerId: const MarkerId('destination'),
      position: _destination,
      infoWindow: InfoWindow(title: widget.package['customer_name']),
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
    ));
  }

  Future<void> _takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera, imageQuality: 50, maxWidth: 800);
      if (photo != null) {
        final bytes = await photo.readAsBytes();
        setState(() { _imageFile = photo; _imageBytes = bytes; });
      }
    } catch (e) {
      // Fallback gallery logic...
    }
  }

  Future<void> _confirmDelivery() async {
    if (_imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('FOTO OBLIGATORIA')));
      return;
    }
    setState(() => _isSending = true);
    try {
      Position position = await _determinePosition();
      String? token = await _apiService.getToken();
      String baseUrl = Environment.getBaseUrl();

      var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/deliver/${widget.package['id']}'));
      request.headers['Authorization'] = 'Bearer $token';
      request.fields['lat'] = position.latitude.toString();
      request.fields['lon'] = position.longitude.toString();
      
      if (kIsWeb) {
         request.files.add(http.MultipartFile.fromBytes('file', await _imageFile!.readAsBytes(), filename: 'evidence.jpg'));
      } else {
        request.files.add(await http.MultipartFile.fromPath('file', _imageFile!.path));
      }

      var response = await request.send();
      if (response.statusCode == 200) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('¡Entrega registrada!'), backgroundColor: Colors.green));
          Navigator.pop(context);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Error al guardar.')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isSending = false);
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return Future.error('GPS desactivado.');
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return Future.error('Permisos denegados');
    }
    return await Geolocator.getCurrentPosition();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.package['tracking_number']}')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 300, 
              child: GoogleMap(initialCameraPosition: CameraPosition(target: _destination, zoom: 15), markers: _markers),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('DESTINATARIO:', style: TextStyle(color: Colors.grey[600], fontSize: 12, fontWeight: FontWeight.bold)),
                  Text(widget.package['customer_name'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(widget.package['address'], style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 20),
                  const Text('Evidencia de Entrega', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  InkWell(
                    onTap: _takePhoto,
                    child: Container(
                      height: 150,
                      decoration: BoxDecoration(color: Colors.grey[200], border: Border.all(color: Colors.grey.shade400), borderRadius: BorderRadius.circular(10)),
                      child: _imageBytes == null
                          ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.camera_alt, color: Colors.grey), Text('Toca para tomar foto')]))
                          : ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.memory(_imageBytes!, fit: BoxFit.cover)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _isSending 
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: _confirmDelivery,
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 15)),
                        child: const Text('CONFIRMAR ENTREGA'),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}