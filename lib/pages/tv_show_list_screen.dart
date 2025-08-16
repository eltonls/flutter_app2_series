import 'package:flutter/material.dart';
import 'package:flutter_app2_series/widgets/tv_show_card.dart';
import 'package:flutter_app2_series/models/tv_show_model.dart';

class TvShowListScreen extends StatefulWidget {
  const TvShowListScreen({super.key, required this.tvShows});

  final List<TvShow> tvShows;

  @override
  State<TvShowListScreen> createState() => _TvShowScreenState();
}

class _TvShowScreenState extends State<TvShowListScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.tvShows.length,
      itemBuilder: (context, index) =>
          TvShowCard(tvShow: widget.tvShows[index], index: index),
    );
  }
}