import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/patient_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final provider = Provider.of<PatientProvider>(context, listen: false);
      provider.fetchPatients('your_token_here');
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PatientProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Patients")),
      body: provider.isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.patients.length,
              itemBuilder: (context, index) {
                final patient = provider.patients[index];
                return ListTile(
                  title: Text(patient.name ?? "No Name"),
                  subtitle: Text(patient.email ?? "No Email"),
                );
              },
            ),
    );
  }
}
