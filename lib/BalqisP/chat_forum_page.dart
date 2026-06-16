import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// ==========================================
// 1. DATA MODELS
// ==========================================

class ForumComment {
  String id;
  String author;
  String authorAvatar;
  String text;
  DateTime timestamp;
  bool isTeacher;

  ForumComment({
    required this.id,
    required this.author,
    required this.authorAvatar,
    required this.text,
    required this.timestamp,
    this.isTeacher = false,
  });
}

class ForumPost {
  String id;
  String author;
  String authorId;
  String authorAvatar;
  String content;
  String category;
  DateTime timestamp;
  int likes;
  List<String> likedBy;
  List<ForumComment> comments;
  bool isTopContributor;
  bool isTeacher;
  bool isPinned;
  String? imageUrl;
  String? label; 
  Map<String, int>? pollOptions; // For Polls logic
  String? selectedPollOption;

  ForumPost({
    required this.id,
    required this.author,
    required this.authorId,
    required this.authorAvatar,
    required this.content,
    required this.category,
    required this.timestamp,
    this.likes = 0,
    required this.likedBy,
    required this.comments,
    this.isTopContributor = false,
    this.isTeacher = false,
    this.isPinned = false,
    this.imageUrl,
    this.label,
    this.pollOptions,
    this.selectedPollOption,
  });

  int get commentCount => comments.length;
}

class TrendingTopic {
  final String title;
  final String category;
  TrendingTopic(this.title, this.category);
}

// ==========================================
// 2. ENHANCED DUMMY DATA STORE (LOCAL)
// ==========================================

final List<ForumPost> _globalDummyPosts = [
  ForumPost(
    id: "1",
    author: "Siti Sarah",
    authorId: "user1",
    authorAvatar: "https://i.pravatar.cc/150?u=user1",
    content: "Siapa tahu cara nak selesaikan Quadratic Equation guna formula? Discriminant part still confuses me. Any tips?",
    category: "Academic",
    timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    likes: 15,
    likedBy: ["user2", "user3", "user_current"],
    isTopContributor: true,
    label: "HELP WANTED",
    comments: [
      ForumComment(
        id: "c1",
        author: "Dr. Zulkifli",
        authorAvatar: "https://i.pravatar.cc/150?u=teacher1",
        text: "The discriminant is b² - 4ac. If D > 0, you have 2 real roots. If D < 0, no real roots!",
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        isTeacher: true,
      ),
    ],
  ),
  ForumPost(
    id: "poll1",
    author: "Mujahid",
    authorId: "user_current",
    authorAvatar: "https://i.pravatar.cc/150?u=user_current",
    content: "Quick Poll: Which subject is giving you the most trouble this semester?",
    category: "Q&A",
    timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
    likedBy: [],
    comments: [],
    label: "POLL",
    pollOptions: {"Add Math": 45, "Chemistry": 30, "Biology": 12, "Physics": 20},
  ),
  ForumPost(
    id: "6",
    author: "Zamir",
    authorId: "user6",
    authorAvatar: "https://i.pravatar.cc/150?u=user6",
    content: "Just finished the Biology workshop! The notes provided were top-notch. highly recommend checking the resources tab for the latest SPM tips.",
    category: "Academic",
    imageUrl: "https://images.unsplash.com/photo-1532094349884-543bc11b234d?w=800",
    timestamp: DateTime.now().subtract(const Duration(minutes: 120)),
    likes: 42,
    likedBy: ["user1", "user2", "user3", "user4"],
    comments: [],
    label: "RESOURCES",
  ),
  ForumPost(
    id: "4",
    author: "Lee Wei",
    authorId: "user4",
    authorAvatar: "https://i.pravatar.cc/150?u=user4",
    content: "Mathematics intensive seminar starting next week at Hall A. Registration is still open for another 2 days!",
    category: "Events",
    isPinned: true,
    timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    likes: 25,
    likedBy: ["user1", "user2", "user3"],
    isTopContributor: true,
    comments: [],
  ),
];

final List<TrendingTopic> _trendingTopics = [
  TrendingTopic("SPM Math Tips", "Academic"),
  TrendingTopic("Scholarship 2025", "Events"),
  TrendingTopic("Biology Mindmaps", "Academic"),
  TrendingTopic("Study Playlist", "General"),
];

// ==========================================
// 3. CHAT FORUM PAGE
// ==========================================

class ChatForumPage extends StatefulWidget {
  const ChatForumPage({super.key});

  @override
  State<ChatForumPage> createState() => _ChatForumPageState();
}

class _ChatForumPageState extends State<ChatForumPage> {
  final TextEditingController _postController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = "All";
  String _searchQuery = "";
  final List<String> _categories = ["All", "Academic", "General", "Events", "Q&A"];

  final String currentUserId = "user_current";
  final String currentUserName = "Mujahid";

  void _createNewPost() {
    if (_postController.text.trim().isEmpty) return;

    setState(() {
      _globalDummyPosts.insert(0, ForumPost(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        author: currentUserName,
        authorId: currentUserId,
        authorAvatar: "https://i.pravatar.cc/150?u=user_current",
        content: _postController.text.trim(),
        category: _selectedCategory == "All" ? "General" : _selectedCategory,
        timestamp: DateTime.now(),
        likedBy: [],
        comments: [],
      ));
    });

    _postController.clear();
    Navigator.pop(context);
  }

  void _deletePost(String postId) {
    setState(() {
      _globalDummyPosts.removeWhere((post) => post.id == postId);
    });
  }

  void _toggleLike(ForumPost post) {
    setState(() {
      if (post.likedBy.contains(currentUserId)) {
        post.likedBy.remove(currentUserId);
        post.likes--;
      } else {
        post.likedBy.add(currentUserId);
        post.likes++;
      }
    });
  }

  void _votePoll(ForumPost post, String option) {
    if (post.selectedPollOption != null) return;
    setState(() {
      post.selectedPollOption = option;
      post.pollOptions![option] = (post.pollOptions![option] ?? 0) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    List<ForumPost> filteredPosts = _globalDummyPosts.where((post) {
      bool matchesCategory = _selectedCategory == "All" || post.category == _selectedCategory;
      bool matchesSearch = _searchQuery.isEmpty || 
          post.content.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          post.author.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Immersive Header
          SliverAppBar(
            expandedHeight: 220.0,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: colorScheme.primary,
            foregroundColor: Colors.white,
            centerTitle: true,
            title: const Text("COMMUNITY FORUM", style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 18)),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [colorScheme.primary, colorScheme.primary.withValues(alpha: 0.8)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: -40, right: -40,
                      child: Icon(Icons.forum_rounded, size: 220, color: Colors.white.withValues(alpha: 0.05)),
                    ),
                    Positioned(
                      bottom: 80, left: 24,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Connect & Share", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1)),
                          Text("${_globalDummyPosts.length} ACTIVE TOPICS TODAY", style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 15, left: 20, right: 20,
                      child: _buildSearchField(theme),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 2. Trending Bar
          SliverToBoxAdapter(
            child: _buildTrendingSection(theme),
          ),

          // 3. Category Selector
          SliverToBoxAdapter(
            child: _buildModernCategorySelector(theme),
          ),

          // 4. Posts List
          filteredPosts.isEmpty
              ? SliverFillRemaining(child: _buildEmptyState(theme))
              : SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildModernPostCard(context, filteredPosts[index]),
                      childCount: filteredPosts.length,
                    ),
                  ),
                ),
          
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddPostSheet,
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_circle_outline_rounded),
        label: const Text("Start Topic", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildSearchField(ThemeData theme) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (val) => setState(() => _searchQuery = val),
        style: const TextStyle(color: Colors.black87),
        decoration: InputDecoration(
          hintText: "Search topics or students...",
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
          prefixIcon: Icon(Icons.search_rounded, color: theme.colorScheme.primary, size: 24),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildTrendingSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 20, 12),
          child: Text("TRENDING TOPICS", style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: theme.colorScheme.primary.withValues(alpha: 0.8), letterSpacing: 1.2)),
        ),
        SizedBox(
          height: 45,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            itemCount: _trendingTopics.length,
            itemBuilder: (context, index) {
              final topic = _trendingTopics[index];
              return GestureDetector(
                onTap: () => setState(() => _searchQuery = topic.title),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.15)),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.trending_up_rounded, size: 16, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(topic.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildModernCategorySelector(ThemeData theme) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          bool isSelected = _selectedCategory == _categories[index];
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = _categories[index]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 6),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? theme.colorScheme.primary : theme.colorScheme.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _categories[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : theme.colorScheme.primary,
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildModernPostCard(BuildContext context, ForumPost post) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    String timeStr = DateFormat('jm').format(post.timestamp);
    bool isLiked = post.likedBy.contains(currentUserId);
    bool isAuthor = post.authorId == currentUserId;

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(color: colorScheme.primary.withValues(alpha: 0.06), blurRadius: 24, offset: const Offset(0, 12))
        ],
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 20, 12),
            child: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(post.authorAvatar),
                    ),
                    if (post.isTopContributor || post.isTeacher)
                      Positioned(
                        bottom: 0, right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(color: post.isTeacher ? Colors.blue : Colors.amber, shape: BoxShape.circle),
                          child: Icon(post.isTeacher ? Icons.verified_rounded : Icons.star_rounded, color: Colors.white, size: 12),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(post.author, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                          if (post.isPinned) ...[
                            const SizedBox(width: 8),
                            Icon(Icons.push_pin_rounded, color: colorScheme.primary, size: 14),
                          ],
                          if (post.likes > 20) ...[
                            const SizedBox(width: 6),
                            const Text("🔥", style: TextStyle(fontSize: 12)),
                          ],
                        ],
                      ),
                      Text(timeStr, style: TextStyle(color: theme.hintColor, fontSize: 11, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                if (post.label != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: post.label == "HELP WANTED" ? Colors.red.withValues(alpha: 0.1) : colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(post.label!, style: TextStyle(color: post.label == "HELP WANTED" ? Colors.red : colorScheme.primary, fontSize: 9, fontWeight: FontWeight.w900)),
                  )
                else
                   IconButton(
                    icon: Icon(Icons.more_horiz_rounded, color: theme.hintColor),
                    onPressed: isAuthor ? () => _deletePost(post.id) : null,
                  ),
              ],
            ),
          ),
          
          // 2. Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              post.content,
              style: TextStyle(fontSize: 15, height: 1.6, color: colorScheme.onSurface.withValues(alpha: 0.9)),
            ),
          ),

          // 3. Image (if any)
          if (post.imageUrl != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(post.imageUrl!, width: double.infinity, height: 200, fit: BoxFit.cover),
              ),
            ),

          // 4. Poll (if any)
          if (post.pollOptions != null) _buildPollUI(context, post),

          // 5. Footer Actions
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildActionButton(
                  context,
                  isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  post.likes.toString(),
                  isLiked ? Colors.red : theme.hintColor,
                  onTap: () => _toggleLike(post),
                ),
                const SizedBox(width: 14),
                _buildActionButton(
                  context,
                  Icons.chat_bubble_outline_rounded,
                  post.commentCount.toString(),
                  theme.hintColor,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PostDetailsPage(post: post))),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.bookmark_border_rounded, color: theme.hintColor, size: 22),
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(Icons.share_outlined, color: theme.hintColor, size: 20),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPollUI(BuildContext context, ForumPost post) {
    final theme = Theme.of(context);
    final isVoted = post.selectedPollOption != null;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: post.pollOptions!.entries.map((entry) {
          bool isSelected = post.selectedPollOption == entry.key;
          return GestureDetector(
            onTap: () => _votePoll(post, entry.key),
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSelected ? theme.colorScheme.primary.withValues(alpha: 0.1) : theme.colorScheme.primary.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isSelected ? theme.colorScheme.primary : theme.colorScheme.primary.withValues(alpha: 0.05)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(entry.key, style: TextStyle(fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600, fontSize: 14)),
                  if (isVoted) Text("${entry.value}%", style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w900, fontSize: 13)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, IconData icon, String value, Color color, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 8),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  void _showAddPostSheet() {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 24, left: 24, right: 24),
          decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: const BorderRadius.vertical(top: Radius.circular(40))),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Start Topic", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded)),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _postController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "What do you want to discuss?",
                  filled: true,
                  fillColor: theme.colorScheme.primary.withValues(alpha: 0.05),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),
              const SizedBox(height: 24),
              const Text("Select Category", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 0.5)),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: _categories.where((c) => c != "All").map((cat) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      onSelected: (selected) {
                        setModalState(() => _selectedCategory = cat);
                        setState(() => _selectedCategory = cat);
                      },
                    ),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity, height: 60,
                child: ElevatedButton(
                  onPressed: _createNewPost,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary, 
                    foregroundColor: Colors.white, 
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 10,
                    shadowColor: theme.colorScheme.primary.withValues(alpha: 0.3),
                  ),
                  child: const Text("PUBLISH TO COMMUNITY", style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.forum_outlined, size: 100, color: theme.colorScheme.primary.withValues(alpha: 0.1)),
          const SizedBox(height: 24),
          Text("No discussions yet", style: TextStyle(color: theme.hintColor, fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ==========================================
// 4. POST DETAILS / REPLIES PAGE
// ==========================================

class PostDetailsPage extends StatefulWidget {
  final ForumPost post;
  const PostDetailsPage({super.key, required this.post});

  @override
  State<PostDetailsPage> createState() => _PostDetailsPageState();
}

class _PostDetailsPageState extends State<PostDetailsPage> {
  final TextEditingController _commentController = TextEditingController();

  void _addComment() {
    if (_commentController.text.trim().isEmpty) return;
    setState(() {
      widget.post.comments.add(ForumComment(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        author: "Mujahid",
        authorAvatar: "https://i.pravatar.cc/150?u=user_current",
        text: _commentController.text.trim(),
        timestamp: DateTime.now(),
      ));
    });
    _commentController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("DISCUSSION THREAD", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 1)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 1. Original Post (Context)
          Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.05),
              border: Border(bottom: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1))),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(radius: 16, backgroundImage: NetworkImage(widget.post.authorAvatar)),
                    const SizedBox(width: 12),
                    Text(widget.post.author, style: TextStyle(fontWeight: FontWeight.w900, color: colorScheme.primary, fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(widget.post.content, style: const TextStyle(fontSize: 17, height: 1.5, fontWeight: FontWeight.w600)),
              ],
            ),
          ),

          // 2. Replies List (Chat Bubble Style)
          Expanded(
            child: widget.post.comments.isEmpty 
              ? Center(child: Text("No replies yet. Be the first to help!", style: TextStyle(color: theme.hintColor, fontWeight: FontWeight.w500)))
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: widget.post.comments.length,
                  itemBuilder: (context, index) {
                    final comment = widget.post.comments[index];
                    final bool isMe = comment.author == "Mujahid";
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                        children: [
                          if (!isMe) CircleAvatar(radius: 18, backgroundImage: NetworkImage(comment.authorAvatar)),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (comment.isTeacher) ...[
                                      Icon(Icons.verified_rounded, size: 14, color: colorScheme.primary),
                                      const SizedBox(width: 4),
                                    ],
                                    Text(comment.author, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: theme.hintColor)),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: isMe ? colorScheme.primary : colorScheme.surface,
                                    borderRadius: BorderRadius.only(
                                      topLeft: const Radius.circular(20),
                                      topRight: const Radius.circular(20),
                                      bottomLeft: isMe ? const Radius.circular(20) : Radius.zero,
                                      bottomRight: isMe ? Radius.zero : const Radius.circular(20),
                                    ),
                                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
                                  ),
                                  child: Text(
                                    comment.text, 
                                    style: TextStyle(color: isMe ? Colors.white : colorScheme.onSurface.withValues(alpha: 0.9), height: 1.4, fontSize: 14, fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          if (isMe) CircleAvatar(radius: 18, backgroundImage: NetworkImage(comment.authorAvatar)),
                        ],
                      ),
                    );
                  },
                ),
          ),

          // 3. Input Bar
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 12, 35),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, -5))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: "Reply to ${widget.post.author}...",
                      filled: true,
                      fillColor: theme.scaffoldBackgroundColor,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(color: colorScheme.primary, shape: BoxShape.circle, boxShadow: [BoxShadow(color: colorScheme.primary.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))]),
                  child: IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                    onPressed: _addComment,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
