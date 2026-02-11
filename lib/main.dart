import 'package:flutter/material.dart';

void main() {
  runApp(MyMarketApp());
}

class Product {
  final String name;
  final double price;
  final String imageUrl;
  final String category;

  Product({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}

class MyMarketApp extends StatefulWidget {
  @override
  _MyMarketAppState createState() => _MyMarketAppState();
}

class _MyMarketAppState extends State<MyMarketApp> {
  bool isLoggedIn = false;
  String username = '';

  void login(String name) {
    setState(() {
      isLoggedIn = true;
      username = name;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Market Uygulaması',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.grey[100],
        cardTheme: CardTheme(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 5,
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green[700],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
      home: isLoggedIn
          ? MarketHomePage(username: username)
          : LoginPage(onLogin: login),
    );
  }
}

class LoginPage extends StatefulWidget {
  final void Function(String) onLogin;
  LoginPage({required this.onLogin});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Giriş Yap", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: 'Kullanıcı Adı',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_controller.text.isNotEmpty) {
                    widget.onLogin(_controller.text);
                  }
                },
                child: Text('Giriş Yap'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MarketHomePage extends StatefulWidget {
  final String username;
  MarketHomePage({required this.username});

  @override
  _MarketHomePageState createState() => _MarketHomePageState();
}

class _MarketHomePageState extends State<MarketHomePage> {
  List<Product> allProducts = [
    Product(
      name: 'Elma',
      price: 5.0,
      imageUrl: 'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce',
      category: 'Meyve',
    ),

    Product(
      name: 'Domates',
      price: 7.0,
      imageUrl: 'https://images.unsplash.com/photo-1567306301408-9b74779a11af?w=200',
      category: 'Sebze',
    ),
    Product(
      name: 'Salatalık',
      price: 5.5,
      imageUrl: 'https://cdn.pixabay.com/photo/2016/07/16/23/20/cucumber-1522921_1280.jpg',
      category: 'Sebze',
    ),
    Product(
      name: 'Yumurta',
      price: 12.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2022/07/26/13/55/egg-7345934_1280.jpg',
      category: 'Süt Ürünleri',
    ),
    Product(
      name: 'Makarna',
      price: 8.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2023/08/24/17/52/pasta-8211280_1280.jpg',
      category: 'Gıda',
    ),
    Product(
      name: 'Portakal',
      price: 6.0,
      imageUrl: 'https://images.unsplash.com/photo-1501004318641-b39e6451bec6?w=200',
      category: 'Meyve',
    ),

    Product(
      name: 'Maden Suyu',
      price: 2.5,
      imageUrl: 'https://cdn.pixabay.com/photo/2017/02/02/15/15/bottle-2032980_1280.jpg',
      category: 'İçecek',
    ),

    Product(
      name: 'Soğuk Çay',
      price: 4.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2016/12/02/23/18/tee-1878817_1280.jpg',
      category: 'İçecek',
    ),


    Product(
      name: 'Kola',
      price: 7.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2015/01/08/04/16/box-592366_1280.jpg',
      category: 'İçecek',
    ),



    Product(
      name: 'Peynir',
      price: 15.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2015/02/10/02/42/cheese-630511_1280.jpg',
      category: 'Süt Ürünleri',
    ),

  Product(
  name: 'Ekmek',
  price: 3.0,
  imageUrl: 'https://cdn.pixabay.com/photo/2018/06/10/20/30/bread-3467243_1280.jpg',
  category: 'Fırın',
  ),

    Product(
      name: 'Muz',
      price: 6.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2014/04/16/09/58/banana-325461_1280.jpg',
      category: 'Meyve',
    ),
    Product(
      name: 'Süt',
      price: 6.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2017/09/22/21/35/milk-2777165_1280.jpg',
      category: 'İçecek',
    ),

    Product(
      name: 'Simit',
      price: 4.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2018/04/01/11/00/bagel-3280611_1280.jpg',
      category: 'Fırın',
    ),


    Product(
      name: 'Poğaça',
      price: 5.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2023/02/23/06/45/bowl-7808049_1280.jpg',
      category: 'Fırın',
    ),


    Product(
      name: 'Kek',
      price: 7.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2020/06/02/14/20/cake-5251207_1280.jpg',
      category: 'Fırın',
    ),

    Product(
      name: 'Kurabiye',
      price: 6.0,
      imageUrl: 'https://cdn.pixabay.com/photo/2017/11/24/20/01/christmas-cookies-2975570_1280.jpg',
      category: 'Fırın',
    ),

  ];

  List<Product> cart = [];
  List<Product> favorites = [];
  String selectedCategory = 'Tümü';

  List<String> get categories {
    return ['Tümü', ...{for (var p in allProducts) p.category}];
  }

  List<Product> get filteredProducts {
    if (selectedCategory == 'Tümü') return allProducts;
    return allProducts.where((p) => p.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Market - Hoşgeldin ${widget.username}'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => FavoritePage(
                    favorites: favorites,
                    onRemoveFavorite: (product) {
                      setState(() {
                        favorites.remove(product);
                      });
                    },
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => CartPage(cart: cart)),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: DropdownButton<String>(
              value: selectedCategory,
              icon: Icon(Icons.arrow_drop_down),
              isExpanded: true,
              underline: Container(
                height: 2,
                color: Colors.green,
              ),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              items: categories
                  .map(
                    (cat) => DropdownMenuItem(
                  child: Text(cat),
                  value: cat,
                ),
              )
                  .toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(bottom: 20),
              itemCount: filteredProducts.length,
              itemBuilder: (ctx, index) {
                final product = filteredProducts[index];
                final isFavorite = favorites.contains(product);
                return Card(
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        product.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.broken_image, size: 60),
                      ),
                    ),
                    title: Text(
                      product.name,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${product.price.toStringAsFixed(2)} ₺ — ${product.category}',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    trailing: Wrap(
                      spacing: 8,
                      children: [
                        IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              if (isFavorite) {
                                favorites.remove(product);
                              } else {
                                favorites.add(product);
                              }
                            });
                          },
                        ),
                        ElevatedButton(
                          child: Text('Sepete Ekle'),
                          onPressed: () {
                            setState(() {
                              cart.add(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${product.name} sepete eklendi!'),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CartPage extends StatelessWidget {
  final List<Product> cart;
  CartPage({required this.cart});

  @override
  Widget build(BuildContext context) {
    double total = cart.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(title: Text('Sepet')),
      body: cart.isEmpty
          ? Center(child: Text('Sepetiniz boş.'))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (ctx, index) {
                final product = cart[index];
                return ListTile(
                  title: Text(product.name),
                  subtitle: Text('${product.price.toStringAsFixed(2)} ₺'),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Toplam: ${total.toStringAsFixed(2)} ₺',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800]),
            ),
          )
        ],
      ),
    );
  }
}

class FavoritePage extends StatelessWidget {
  final List<Product> favorites;
  final void Function(Product) onRemoveFavorite;

  FavoritePage({required this.favorites, required this.onRemoveFavorite});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Favoriler')),
      body: favorites.isEmpty
          ? Center(child: Text('Henüz favorilere ürün eklenmedi.'))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (ctx, index) {
          final product = favorites[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                product.imageUrl,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.broken_image),
              ),
            ),
            title: Text(product.name),
            subtitle: Text('${product.price.toStringAsFixed(2)} ₺'),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                onRemoveFavorite(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} favorilerden çıkarıldı!'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
