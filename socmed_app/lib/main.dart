import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

void main() {
  runApp(const AnimeSocialApp());
}

class AnimeSocialApp extends StatelessWidget {
  const AnimeSocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AniFind',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurpleAccent),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Otaku Central", style: TextStyle(fontWeight: FontWeight.bold)),
              accountEmail: Text("otaku@anifind.com"),
              currentAccountPicture: CircleAvatar(
              ),
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('My Profile'),
              onTap: () => Navigator.pop(context),
            ),

            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('About AniFind'),
              onTap: () => Navigator.pop(context),
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const CircleAvatar(
              radius: 15,
            ),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Row(
          children: [
            const Text(
              "AniFind",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 40,
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search...",
                    prefixIcon: Icon(Icons.search, color: Colors.black54, size: 20),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _buildCategoryChip("All", true),
                _buildCategoryChip("Trending", false),
                _buildCategoryChip("Shounen", false),
                _buildCategoryChip("Fanart", false),
                _buildCategoryChip("Shoujo", false),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: MasonryGridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                itemCount: 20,
                itemBuilder: (context, index) {
                  return AnimePinCard(index: index);
                },
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: "Create"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (val) {},
        backgroundColor: Colors.transparent,
        selectedColor: Colors.black,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        side: BorderSide.none,
        showCheckmark: false,
      ),
    );
  }
}

class AnimePinCard extends StatelessWidget {   //Images that shows in the home screen
  final int index;
  const AnimePinCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final List<double> heights = [220, 320, 190, 260, 420];
    double cardHeight = heights[index % heights.length];

    final List<String> animeImages = [   //List of image links in the screen
      "https://m.media-amazon.com/images/M/MV5BNjRhZGM2NTQtMzgzMC00YjdiLWI4NzctMTgwYmE3ZDc1ZGI2XkEyXkFqcGc@._V1_.jpg",
      "https://static0.srcdn.com/wordpress/wp-content/uploads/2024/11/isekai-anime-2024-rirumu-rudeus-makoto.jpg",
      "https://comicbook.com/wp-content/uploads/sites/4/2024/04/b6b22bc0-41f5-4054-b206-9a1282d242ae.jpg?w=1024",
      "https://comicbook.com/wp-content/uploads/sites/4/2024/02/c414dd45-4e56-426d-8270-476962d9bce4.jpg",
      "https://m.media-amazon.com/images/M/MV5BZmRkMDYxOGYtY2U3MC00NzhiLWIyZDMtMTg3M2FmMjQxMzc3XkEyXkFqcGc@._V1_QL75_UX388_.jpg",
    ];

    final List<String> animeTitles = [    //Titles under the images
      "Jujutsu Kaisen Season 2: Shibuya Incident",
      "Top 10 Must-Watch Isekai of 2024",
      "Luffy Gear 5 Desktop Wallpaper 4K",
      "Demon Slayer Hashira Training Arc News",
      "Attack on Titan Final Season Tribute",
    ];

    final List<String> animeUsers = [     //Uploader ng mga images
      "otaku_central",
      "anime_news_network",
      "shonen_vibes",
      "ghibli_core",
      "manga_artist_404",
    ];

    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Opening ${animeTitles[index % animeTitles.length]}"),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Image.network(
                  animeImages[index % animeImages.length],    //gumagamit ng modulo sign (%) umulit yung images ng animeImages
                  height: cardHeight,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: cardHeight,
                      color: Colors.grey[200],
                      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Container(  //kung sakaling hindi magshow yung image, lalabas yung broken image na icon
                    height: cardHeight,
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.white.withOpacity(0.9),
                    child: const Icon(Icons.more_horiz, size: 18, color: Colors.black),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  animeTitles[index % animeTitles.length],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 9,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        animeUsers[index % animeUsers.length],
                        style: const TextStyle(fontSize: 11, color: Colors.black54),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
