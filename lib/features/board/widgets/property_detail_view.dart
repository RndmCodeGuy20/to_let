import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:to_let/app/cubit/theme_cubit.dart';
import 'package:to_let/design_system/components/animated_bm.dart';
import 'package:to_let/design_system/components/app_toast.dart';
import 'package:to_let/design_system/material/theme_context.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/entities/property.dart';
import '../utils/status_helpers.dart';
import 'property_detail/edit_notes_bottom_sheet.dart';
import 'property_detail/edit_property_bottom_sheet.dart';
import 'property_detail/financial_details_model.dart' as fdm;
import 'property_detail/financial_details_section.dart';
import 'property_detail/property_image_carousel.dart';
import 'property_detail/property_notes_section.dart';
import 'property_detail/property_owner_section.dart';

class PropertyDetailView extends StatefulWidget {
  final Property property;
  final Color statusColor;
  final Function(Property)? onPropertyUpdated;

  const PropertyDetailView({
    super.key,
    required this.property,
    required this.statusColor,
    this.onPropertyUpdated,
  });

  @override
  State<PropertyDetailView> createState() => _PropertyDetailViewState();
}

class _PropertyDetailViewState extends State<PropertyDetailView> {
  double? _distanceInKm;
  bool _isLoadingDistance = true;

  @override
  void initState() {
    super.initState();
    _calculateDistance();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _calculateDistance() async {
    try {
      // Get current location
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          _isLoadingDistance = false;
          _distanceInKm = null;
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      // For demo purposes, using a placeholder location for the property
      // In a real app, you would geocode the address to get lat/lng
      // For now, let's use a random distance
      final distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        // Placeholder coordinates - in real app, get from property address
        position.latitude + 0.01,
        position.longitude + 0.01,
      );

      setState(() {
        _distanceInKm = distance / 1000; // Convert to km
        _isLoadingDistance = false;
      });
    } catch (e) {
      setState(() {
        _isLoadingDistance = false;
        _distanceInKm = null;
      });
    }
  }

  void _openInMaps() async {
    final address = widget.property.resolvedAddress ?? '';
    if (address.isEmpty) return;

    final encodedAddress = Uri.encodeComponent(address);
    final url = Platform.isIOS
        ? Uri.parse('maps://?q=$encodedAddress')
        : Uri.parse('geo:0,0?q=$encodedAddress');

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      // Fallback to Google Maps web
      final webUrl = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$encodedAddress',
      );
      if (await canLaunchUrl(webUrl)) {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      }
    }
  }

  void _showPhoneOptions() {
    final state = context.read<ThemeCubit>().state;
    final tokens = state.tokens;

    // For demonstration, fallback to widget.property.ownerPhone if bloc not available
    final phoneNumber = widget.property.owner?.phone;
    final statusColor = widget.statusColor;
    if (phoneNumber == null) return;

    showModalBottomSheetNative(
      context,
      Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          decoration: BoxDecoration(
            color: tokens.surface.base,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.only(top: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: tokens.border.subtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Call option
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.phone_rounded,
                    color: statusColor,
                    size: 24,
                  ),
                ),
                title: Text(
                  'Call Owner',
                  style: TextStyle(
                    fontFamily: 'gilroy',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: tokens.text.primary,
                  ),
                ),
                subtitle: Text(
                  phoneNumber,
                  style: TextStyle(fontSize: 14, color: tokens.text.tertiary),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  final url = Uri.parse('tel:$phoneNumber');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
              ),

              const SizedBox(height: 8),

              // Copy option
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: tokens.surface.lowest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.copy_rounded,
                    color: tokens.text.secondary,
                    size: 24,
                  ),
                ),
                title: Text(
                  'Copy Number',
                  style: TextStyle(
                    fontFamily: 'gilroy',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: tokens.text.primary,
                  ),
                ),
                subtitle: Text(
                  'Copy to clipboard',
                  style: TextStyle(fontSize: 14, color: tokens.text.tertiary),
                ),
                onTap: () {
                  Clipboard.setData(ClipboardData(text: phoneNumber));
                  Navigator.pop(context);

                  AppToast.show(
                    context,
                    message: 'Phone number copied to clipboard',
                    customColor: statusColor,
                    customIcon: Icons.copy_rounded,
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditPropertySheet() {
    showModalBottomSheetNative(
      context,
      EditPropertyBottomSheet(
        property: widget.property,
        statusColor: widget.statusColor,
        onSave: (updatedProperty) {
          widget.onPropertyUpdated?.call(updatedProperty);
          AppToast.success(context, message: 'Property updated successfully');
        },
      ),
    );
  }

  void _showEditNotesSheet() {
    showModalBottomSheetNative(
      context,
      EditNotesBottomSheet(
        property: widget.property,
        statusColor: widget.statusColor,
        onSave: (updatedProperty) {
          widget.onPropertyUpdated?.call(updatedProperty);
          AppToast.success(context, message: 'Notes updated successfully');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.tokens.surface.base,
      body: SafeArea(
        child: Column(
          children: [
            // Header with close, edit, and notes buttons
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: context.tokens.surface.low,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.close,
                        color: context.tokens.text.primary,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const Spacer(),
                  // Notes button
                  Container(
                    decoration: BoxDecoration(
                      color: widget.statusColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(Icons.note_rounded, color: widget.statusColor),
                      onPressed: _showEditNotesSheet,
                      tooltip: 'Edit Notes',
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Edit button
                  Container(
                    decoration: BoxDecoration(
                      color: widget.statusColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(Icons.edit_rounded, color: widget.statusColor),
                      onPressed: _showEditPropertySheet,
                      tooltip: 'Edit Property',
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image carousel
                    PropertyImageCarousel(
                      primaryImagePath: widget.property.photoUris.isNotEmpty
                          ? widget.property.photoUris.first
                          : null,
                    ),

                    // Content
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title
                          Text(
                            widget.property.displayTitle,
                            style: TextStyle(
                              fontFamily: 'gilroy',
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: context.tokens.text.primary,
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Address with map button
                          if (widget.property.resolvedAddress != null)
                            _buildAddressSection(),

                          const SizedBox(height: 16),

                          // Distance
                          _buildDistanceSection(),

                          const SizedBox(height: 32),

                          // Financial details table
                          FinancialDetailsSection(
                            financialDetails: fdm.FinancialDetails(
                              rent: widget.property.financials.rentMonthly
                                      ?.toDouble() ??
                                  0,
                              deposit: widget.property.financials.deposit
                                      ?.toDouble() ??
                                  0,
                              maintenance: widget
                                      .property.financials.maintenance
                                      ?.toDouble() ??
                                  0,
                              miscellaneous: widget
                                      .property.financials.miscellaneous
                                      ?.toDouble() ??
                                  0,
                            ),
                            statusColor: widget.statusColor,
                          ),

                          const SizedBox(height: 32),

                          // Owner info
                          PropertyOwnerSection(
                            ownerName: widget.property.owner?.name,
                            ownerPhone: widget.property.owner?.phone,
                            onPhoneTap: _showPhoneOptions,
                          ),

                          if (widget.property.owner?.name != null ||
                              widget.property.owner?.phone != null)
                            const SizedBox(height: 24),

                          // Status
                          _buildStatusSection(),

                          const SizedBox(height: 24),

                          // Notes
                          PropertyNotesSection(notes: widget.property.notes),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.tokens.surface.high,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.tokens.border.subtle, width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.location_on_rounded, size: 24, color: widget.statusColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              widget.property.resolvedAddress!,
              style: TextStyle(
                fontFamily: 'gilroy',
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: context.tokens.text.secondary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: Icon(Icons.map_rounded, color: widget.statusColor),
            onPressed: _openInMaps,
            style: IconButton.styleFrom(
              backgroundColor: widget.statusColor.withValues(alpha: 0.1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDistanceSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.tokens.surface.high,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.tokens.border.subtle, width: 1),
      ),
      child: Row(
        children: [
          Icon(
            Icons.directions_rounded,
            size: 24,
            color: context.tokens.text.tertiary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _isLoadingDistance
                ? Text(
                    'Calculating distance...',
                    style: TextStyle(
                      fontSize: 15,
                      color: context.tokens.text.tertiary,
                    ),
                  )
                : Text(
                    _distanceInKm != null
                        ? '${_distanceInKm!.toStringAsFixed(2)} km away'
                        : 'Distance unavailable',
                    style: TextStyle(
                      fontFamily: 'gilroy',
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: context.tokens.text.primary,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status',
          style: TextStyle(
            fontFamily: 'gilroy',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: context.tokens.text.primary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: widget.statusColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: widget.statusColor.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: widget.statusColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                getStatusLabel(widget.property.status),
                style: TextStyle(
                  fontFamily: 'gilroy',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: widget.statusColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
