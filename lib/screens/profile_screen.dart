import 'package:flutter/material.dart';
import 'package:myapp/widgets/profile_header.dart';
import 'package:myapp/models/post_model.dart';
import 'package:myapp/screens/settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  ProfileScreenState createState() => ProfileScreenState();
}

class ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverAppBar(
            floating: true,
            pinned: true,
            snap: true,
            expandedHeight: 300,
            flexibleSpace: const FlexibleSpaceBar(
              background: ProfileHeader(),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            ],
            bottom: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(icon: Icon(Icons.grid_on)),
                Tab(icon: Icon(Icons.person_pin_outlined)),
              ],
            ),
          ),
        ];
      },
      body: TabBarView(
        controller: _tabController,
        children: [
          PostGrid(),
          const Center(child: Text('Tagged Posts')),
        ],
      ),
    );
  }
}

class PostGrid extends StatelessWidget {
  final List<Post> posts = List.generate(
    15,
    (index) => Post(
      id: index.toString(),
      username: 'user$index',
      userAvatar: '',
      imageUrl: 'https://picsum.photos/id/${1020 + index}/200/200',
      caption: '',
      likes: 0,
      comments: 0,
    ),
  );

  PostGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return Image.network(posts[index].imageUrl, fit: BoxFit.cover);
      },
    );
  }
}
