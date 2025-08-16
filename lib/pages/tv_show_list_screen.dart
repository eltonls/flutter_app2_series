import 'package:flutter/material.dart';
import 'package:flutter_app2_series/widgets/tv_show_card.dart';
import 'package:provider/provider.dart';

import '../models/tv_show_model.dart';

class TvShowListScreen extends StatefulWidget {
  const TvShowListScreen({super.key});

  @override
  State<TvShowListScreen> createState() => _TvShowScreenState();
}

class _TvShowScreenState extends State<TvShowListScreen> {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<TvShowModel>(context);

    return ListView.builder(
      itemCount: model.tvShows.length,
      itemBuilder: (context, index) => Consumer<TvShowModel>(
        builder: (context, model, child) =>
            TvShowCard(tvShow: model.tvShows[index], index: index),
      ),
    );
  }
}