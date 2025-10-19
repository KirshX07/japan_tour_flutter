import 'package:flutter/material.dart';
import 'package:flutter_app/models/place_model.dart';
import 'package:flutter_app/detailpage/generic_detail_page.dart';
import 'package:flutter_app/widgets/shared_widgets.dart';

class PlaceDetailPage extends StatelessWidget {
  final Place place;

  const PlaceDetailPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    // Siapkan daftar widget detail yang akan ditampilkan
    final List<Widget> detailWidgets = [];

    // 1. Tambahkan Rating jika ada
    if (place.rating != null && place.rating! > 0) {
      detailWidgets.add(
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RatingStars(rating: place.rating!, size: 22),
            const SizedBox(width: 8),
            Text(
              '${place.rating} / 5.0',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    }

    // 2. Tambahkan Waktu Terbaik untuk Berkunjung
    if (place.bestTimeToVisit != null && place.bestTimeToVisit!.isNotEmpty) {
      detailWidgets.add(
        InfoRow(
            icon: Icons.access_time_filled_rounded,
            text: place.bestTimeToVisit!,
            title: 'Best Time to Visit'),
      );
    }

    // 3. Tambahkan Info Musim Puncak
    if (place.peakSeason != null && place.peakSeason!.isNotEmpty) {
      detailWidgets.add(
        InfoRow(
            icon: Icons.wb_sunny_rounded,
            text: place.peakSeason!,
            title: 'Peak Season'),
      );
    }

    return GenericDetailPage(
        place: place, detailWidgets: detailWidgets);
  }
}