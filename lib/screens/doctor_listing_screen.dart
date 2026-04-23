import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../providers/doctor_provider.dart';
import '../providers/appointment_provider.dart';
import '../utils/constants.dart';
import '../widgets/doctor_card.dart';
import '../widgets/shimmer_loading.dart';
import 'booking_flow/date_time_selection.dart';
import 'my_appointments_screen.dart';
import 'profile_screen.dart';
import 'medical_records_screen.dart';

class DoctorListingScreen extends StatefulWidget {
  const DoctorListingScreen({super.key});

  @override
  State<DoctorListingScreen> createState() => _DoctorListingScreenState();
}

class _DoctorListingScreenState extends State<DoctorListingScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const _HomeContent(),
    const MyAppointmentsScreen(),
    const MedicalRecordsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey,
        elevation: 10,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            activeIcon: Icon(Icons.home_filled),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            activeIcon: Icon(Icons.calendar_month),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder_shared_outlined),
            activeIcon: Icon(Icons.folder_shared),
            label: 'Records',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Your Specialist', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Badge(
              label: Text('2'),
              child: Icon(Icons.notifications_outlined),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Consumer<DoctorProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (value) => provider.searchDoctors(value),
                        decoration: const InputDecoration(
                          hintText: 'Search doctor, specialization...',
                          prefixIcon: Icon(Icons.search, color: AppColors.grey),
                          contentPadding: EdgeInsets.symmetric(vertical: 0),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.small),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(AppRadius.medium),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.tune, color: AppColors.white),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
              const _SpecializationFilter(),
              Expanded(
                child: provider.isLoading
                    ? const ShimmerLoading()
                    : provider.doctors.isEmpty
                        ? _buildEmptyState()
                        : ListView.builder(
                            padding: const EdgeInsets.all(AppSpacing.medium),
                            itemCount: provider.doctors.length,
                            itemBuilder: (context, index) {
                              final doctor = provider.doctors[index];
                              return FadeInUp(
                                delay: Duration(milliseconds: 100 * index),
                                child: DoctorCard(
                                  doctor: doctor,
                                  onTap: () {
                                    Provider.of<AppointmentProvider>(context, listen: false)
                                        .selectDoctor(doctor);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const DateTimeSelectionScreen(),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 80, color: AppColors.grey.withOpacity(0.5)),
          const SizedBox(height: AppSpacing.medium),
          const Text(
            'No doctors found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textHeading),
          ),
          const SizedBox(height: AppSpacing.extraSmall),
          const Text('Try adjusting your search or filter'),
        ],
      ),
    );
  }
}

class _SpecializationFilter extends StatelessWidget {
  const _SpecializationFilter();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DoctorProvider>(context);
    final specializations = ['All', ...provider.specializations];

    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.medium),
        itemCount: specializations.length,
        itemBuilder: (context, index) {
          final isSelected = (provider.selectedSpecialization == null && index == 0) ||
              (provider.selectedSpecialization == specializations[index]);

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.small),
            child: ChoiceChip(
              label: Text(specializations[index]),
              selected: isSelected,
              onSelected: (selected) {
                provider.filterBySpecialization(index == 0 ? null : specializations[index]);
              },
              selectedColor: AppColors.primary,
              labelStyle: TextStyle(
                color: isSelected ? AppColors.white : AppColors.textHeading,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              showCheckmark: false,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.medium),
            ),
          );
        },
      ),
    );
  }
}
