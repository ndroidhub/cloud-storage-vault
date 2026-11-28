import 'package:flutter/material.dart';

class VaultFolderItem {
  const VaultFolderItem({
    required this.name,
    required this.itemsCount,
    required this.sizeLabel,
    required this.icon,
    required this.isAccent,
  });

  final String name;
  final int itemsCount;
  final String sizeLabel;
  final IconData icon;
  final bool isAccent;
}

class VaultFileItem {
  const VaultFileItem({
    required this.name,
    required this.folder,
    required this.size,
    required this.updatedAt,
    required this.tag,
    required this.encrypted,
  });

  final String name;
  final String folder;
  final String size;
  final String updatedAt;
  final String tag;
  final bool encrypted;
}

/// 100% US Market Localized Mock Data for VaultOS by NdroidHub Studio.
class VaultMockData {
  VaultMockData._();

  static const String brandName = 'VaultOS';
  static const String studioName = 'NdroidHub Studio';
  static const String supportEmail = 'ndroidhub@tuta.io';

  static const String userName = 'Alex Morgan';
  static const String userEmail = 'alex.morgan@vaultos.us';
  static const String userCity = 'San Francisco, CA';
  static const String planName = 'VaultOS Pro • \$14.99/mo';

  static const List<VaultFolderItem> folders = [
    VaultFolderItem(
      name: 'Lovely',
      itemsCount: 420,
      sizeLabel: '18.4 GB',
      icon: Icons.favorite_rounded,
      isAccent: true,
    ),
    VaultFolderItem(
      name: 'Cloud',
      itemsCount: 1284,
      sizeLabel: '32.1 GB',
      icon: Icons.cloud_done_rounded,
      isAccent: false,
    ),
    VaultFolderItem(
      name: 'Gallery',
      itemsCount: 4910,
      sizeLabel: '28.6 GB',
      icon: Icons.photo_library_rounded,
      isAccent: false,
    ),
    VaultFolderItem(
      name: 'Videos',
      itemsCount: 148,
      sizeLabel: '24.0 GB',
      icon: Icons.videocam_rounded,
      isAccent: false,
    ),
    VaultFolderItem(
      name: 'Apps',
      itemsCount: 64,
      sizeLabel: '10.2 GB',
      icon: Icons.apps_rounded,
      isAccent: false,
    ),
    VaultFolderItem(
      name: 'Music',
      itemsCount: 892,
      sizeLabel: '7.0 GB',
      icon: Icons.library_music_rounded,
      isAccent: false,
    ),
  ];

  static const List<VaultFileItem> recentFiles = [
    VaultFileItem(
      name: 'Chase_Q3_Treasury_Statement.pdf',
      folder: 'Cloud',
      size: '4.8 MB',
      updatedAt: 'Today, 2:14 PM',
      tag: 'SOC 2',
      encrypted: true,
    ),
    VaultFileItem(
      name: 'San_Francisco_HQ_Walkthrough.mov',
      folder: 'Videos',
      size: '1.42 GB',
      updatedAt: 'Today, 11:05 AM',
      tag: '4K HDR',
      encrypted: true,
    ),
    VaultFileItem(
      name: 'HIPAA_Patient_Consent_Scan.pdf',
      folder: 'Cloud',
      size: '2.1 MB',
      updatedAt: 'Yesterday',
      tag: 'HIPAA',
      encrypted: true,
    ),
    VaultFileItem(
      name: 'Whole_Foods_Receipt_Austin.jpg',
      folder: 'Gallery',
      size: '3.4 MB',
      updatedAt: 'Nov 24',
      tag: 'OCR',
      encrypted: true,
    ),
    VaultFileItem(
      name: 'aws_us_west_2_terraform.tf',
      folder: 'Apps',
      size: '64 KB',
      updatedAt: 'Nov 22',
      tag: 'CODE',
      encrypted: true,
    ),
  ];

  static const List<String> seedWords = [
    'timber', 'beacon', 'harbor', 'summit',
    'quartz', 'canyon', 'velvet', 'redwood',
    'copper', 'signal', 'cobalt', 'meadow',
  ];
}
