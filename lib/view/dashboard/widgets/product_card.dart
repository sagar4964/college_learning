import 'package:cached_network_image/cached_network_image.dart';
import 'package:landingpage/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ProductCard extends StatelessWidget {
  final ProductModel? data;

  const ProductCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(data?.id ?? 0),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            flex: 2,
            onPressed: (context) {},
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Edit',
          ),
          SlidableAction(
            onPressed: (context) {},
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      child: Card(
        child: ListTile(
          leading: data?.imageUrl != null && data!.imageUrl!.isNotEmpty
              ? CachedNetworkImage(
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                  imageUrl: data!.imageUrl.toString(),
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.error),
                )
              : const Icon(Icons.image, size: 40),
          title: Text(
            data?.name ?? "----",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Rs ${data?.price ?? 0}"),
              Text(data?.description ?? ""),
            ],
          ),
          trailing: const Icon(Icons.star_border),
        ),
      ),
    );
  }
}
