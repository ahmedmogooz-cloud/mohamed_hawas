import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String productName;
  final String productImage;
  final double productPrice;

  const ProductDetailsScreen({
    super.key,
    required this.productName,
    required this.productImage,
    required this.productPrice,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String selectedSize = "M";
  String selectedColor = "Black";
  int quantity = 1;
  bool isFavorite = false;

  final List<String> sizes = ["S", "M", "L", "XL", "2XL", "3XL", "4XL"];
  final List<String> colors = ["White", "Black", "Gray", "Beige"];

  void _showQuantityDialog() {
    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(builder: (context, setStateDialog) {
          return AlertDialog(
            title: const Text("Select quantity"),
            content: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () {
                    if (quantity > 1) {
                      setStateDialog(() => quantity--);
                      setState(() {}); // sync outside
                    }
                  },
                ),
                Text(
                  quantity.toString(),
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () {
                    setStateDialog(() => quantity++);
                    setState(() {});
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // close dialog (continue shopping)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(
                            "Added ${widget.productName} (x$quantity) to Cart")),
                  );
                  // هنا تضيف منطق تخزين في cart (Provider/Firestore) لو عايز
                },
                child: const Text("Continue shopping"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // close dialog
                  // اذهب مباشرة للسلة (لو عندك route '/cart')
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(
                            "Proceeding to checkout with ${widget.productName} (x$quantity)")),
                  );
                  // Navigator.pushNamed(context, '/cart'); // فك/فعّل لو معرّف route للسلة
                },
                child: const Text("Proceed to checkout"),
              ),
            ],
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = widget.productPrice * quantity;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.productName),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isFavorite
                      ? "${widget.productName} added to Favorites"
                      : "${widget.productName} removed from Favorites"),
                ),
              );
              // هنا تضيف/تُزيل من favorites باستخدام Provider أو Firestore إن أحببت
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                widget.productImage,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) =>
                    const Center(child: Icon(Icons.broken_image, size: 60)),
              ),
            ),
            const SizedBox(height: 12),
            Text(widget.productName,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("\$${widget.productPrice.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 18, color: Colors.green)),
            const SizedBox(height: 12),

            // sizes
            Align(
                alignment: Alignment.centerLeft,
                child: const Text("Select size:",
                    style: TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: sizes.map((s) {
                final selected = selectedSize == s;
                return ChoiceChip(
                  label: Text(s),
                  selected: selected,
                  onSelected: (_) => setState(() => selectedSize = s),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),
            Align(
                alignment: Alignment.centerLeft,
                child: const Text("Select color:",
                    style: TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: colors.map((c) {
                final selected = selectedColor == c;
                return ChoiceChip(
                  label: Text(c),
                  selected: selected,
                  onSelected: (_) => setState(() => selectedColor = c),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),
            // quantity controls visible here too
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle),
                  onPressed: () {
                    if (quantity > 1) setState(() => quantity--);
                  },
                ),
                Text(quantity.toString(),
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.add_circle),
                  onPressed: () => setState(() => quantity++),
                ),
                const SizedBox(width: 16),
                Text("Total: \$${totalPrice.toStringAsFixed(2)}",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),

            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _showQuantityDialog,
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text("Add to Cart"),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() => isFavorite = !isFavorite);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text(isFavorite
                                ? "Added to Favorites"
                                : "Removed from Favorites")),
                      );
                      // هنا ايضا يمكن تتصل بـ Provider/Firestore
                    },
                    icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border),
                    label: const Text("Favorite"),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
