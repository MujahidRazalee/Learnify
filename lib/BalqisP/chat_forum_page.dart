import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// ==========================================
// 1. DATA MODELS
// ==========================================

class ForumComment {
  String id;
  String author;
  String text;
  DateTime timestamp;

  ForumComment({
    required this.id,
    required this.author,
    required this.text,
    required this.timestamp,
  });
}

class ForumPost {
  String id;
  String author;
  String authorId;
  String content;
  String category;
  DateTime timestamp;
  int likes;
  List<String> likedBy;
  List<ForumComment> comments;

  ForumPost({
    required this.id,
    required this.author,
    required this.authorId,
    required this.content,
    required this.category,
    required this.timestamp,
    this.likes = 0,
    required this.likedBy,
    required this.comments,
  });

  int get commentCount => comments.length;
}

// ==========================================
// 2. LOCAL DUMMY DATA STORE
// ==========================================

final List<ForumPost> _globalDummyPosts = [
  ForumPost(
    id: "1",
    author: "Siti Sarah",
    authorId: "user1",
    content: "Siapa tahu cara nak selesaikan Quadratic Equation guna formula?",
    category: "Academic",
    timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    likes: 5,
    likedBy: ["user2", "user3"],
    comments: [
      ForumComment(
        id: "c1",
        author: "Dr. Zulkifli",
        text: "Guna rumus -b ± sqrt(b^2 - 4ac) / 2a",
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ),
    ],
  ),
  ForumPost(
    id: "2",
    author: "Ali bin Ahmad",
    authorId: "user2",
    content: "Ada sesiapa nak buat study group untuk exam Biologi minggu depan?",
    category: "General",
    timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
    likes: 12,
    likedBy: [],
    comments: [],
  ),
  ForumPost(
    id: "3",
    author: "Mujahid",
    authorId: "user_current",
    content: "Welcome to the community forum! Feel free to discuss anything here.",
    category: "General",
    timestamp: DateTime.now().subtract(const Duration(days: 1)),
    likes: 8,
    likedBy: ["user1", "user2"],
    comments: [],
  ),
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

  // Local user info
  final String currentUserId = "user_current";
  final String currentUserName = "Mujahid";

  void _createNewPost() {
    if (_postController.text.trim().isEmpty) return;

    setState(() {
      _globalDummyPosts.insert(0, ForumPost(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        author: currentUserName,
        authorId: currentUserId,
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

  void _showAddPostSheet() {
    final theme = Theme.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 24, left: 24, right: 24,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("New Discussion", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded)),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _postController,
                maxLines: 5,
                style: TextStyle(color: theme.colorScheme.onSurface),
                decoration: InputDecoration(
                  hintText: "What's on your mind?",
                  hintStyle: TextStyle(color: theme.hintColor),
                  filled: true,
                  fillColor: theme.colorScheme.primary.withValues(alpha: 0.05),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),
              const SizedBox(height: 20),
              const Text("Select Category", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: _categories.where((c) => c != "All").map((cat) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      selectedColor: theme.colorScheme.primary,
                      labelStyle: TextStyle(
                        color: _selectedCategory == cat ? Colors.white : theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      onSelected: (selected) {
                        setModalState(() => _selectedCategory = cat);
                        setState(() => _selectedCategory = cat);
                      },
                    ),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _createNewPost,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 8,
                    shadowColor: theme.colorScheme.primary.withValues(alpha: 0.4),
                  ),
                  child: const Text("POST DISCUSSION", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Filter logic
    List<ForumPost> filteredPosts = _globalDummyPosts.where((post) {
      bool matchesCategory = _selectedCategory == "All" || post.category == _selectedCategory;
      bool matchesSearch = _searchQuery.isEmpty || 
          post.content.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          post.author.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text("COMMUNITY FORUM", style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1, fontSize: 18)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          _buildSearchAndPostHeader(theme),
          _buildModernCategorySelector(theme),
          Expanded(
            child: filteredPosts.isEmpty
                ? _buildEmptyState(theme)
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    physics: const BouncingScrollPhysics(),
                    itemCount: filteredPosts.length,
                    itemBuilder: (context, index) {
                      return _buildModernPostCard(context, filteredPosts[index]);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPostSheet,
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
        child: const Icon(Icons.edit_note_rounded, size: 28),
      ),
    );
  }

  Widget _buildSearchAndPostHeader(ThemeData theme) {
    return Container(
      color: theme.colorScheme.primary,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            onChanged: (val) => setState(() => _searchQuery = val),
            style: const TextStyle(color: Colors.black87),
            decoration: InputDecoration(
              hintText: "Search topics or students...",
              hintStyle: TextStyle(color: Colors.grey.shade500),
              prefixIcon: const Icon(Icons.search_rounded, color: Colors.grey),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: _showAddPostSheet,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_circle_outline_rounded, color: Colors.white70, size: 20),
                  const SizedBox(width: 10),
                  Text("What's on your mind?", style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernCategorySelector(ThemeData theme) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 10),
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
              padding: const EdgeInsets.symmetric(horizontal: 22),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? theme.colorScheme.primary.withValues(alpha: 0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: isSelected ? theme.colorScheme.primary : theme.dividerColor.withValues(alpha: 0.1)),
              ),
              child: Text(
                _categories[index],
                style: TextStyle(
                  color: isSelected ? theme.colorScheme.primary : theme.hintColor,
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
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: theme.colorScheme.primary.withValues(alpha: 0.04), blurRadius: 20, offset: const Offset(0, 10))
        ],
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
                      radius: 20,
                      child: Text(post.author.isNotEmpty ? post.author[0] : "?", style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(post.author, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                          Text(timeStr, style: TextStyle(color: theme.hintColor, fontSize: 11)),
                        ],
                      ),
                    ),
                    if (isAuthor)
                      IconButton(
                        icon: const Icon(Icons.delete_outline_rounded),
                        onPressed: () => _deletePost(post.id),
                      )
                    else
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(post.category, style: TextStyle(color: colorScheme.primary, fontSize: 10, fontWeight: FontWeight.w800)),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  post.content,
                  style: TextStyle(fontSize: 15, height: 1.6, color: colorScheme.onSurface.withValues(alpha: 0.85)),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.02),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Row(
              children: [
                _buildStatItem(
                  context,
                  isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  post.likes.toString(),
                  isLiked ? Colors.red : theme.hintColor,
                  onTap: () => _toggleLike(post),
                ),
                const SizedBox(width: 24),
                _buildStatItem(
                  context,
                  Icons.chat_bubble_outline_rounded,
                  post.commentCount.toString(),
                  theme.hintColor,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PostDetailsPage(post: post))),
                ),
                const Spacer(),
                Icon(Icons.share_rounded, size: 20, color: theme.hintColor.withValues(alpha: 0.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, IconData icon, String value, Color color, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(width: 6),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.forum_outlined, size: 80, color: theme.colorScheme.primary.withValues(alpha: 0.1)),
          const SizedBox(height: 16),
          Text("No discussions yet", style: TextStyle(color: theme.hintColor, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text("Be the first one to start a topic!", style: TextStyle(color: theme.hintColor, fontSize: 12)),
        ],
      ),
    );
  }
}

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
      appBar: AppBar(
        title: const Text("COMMUNITY REPLIES", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Original Post Reference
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
                Text(widget.post.author, style: TextStyle(fontWeight: FontWeight.w900, color: colorScheme.primary)),
                const SizedBox(height: 8),
                Text(widget.post.content, style: const TextStyle(fontSize: 16, height: 1.5)),
              ],
            ),
          ),
          Expanded(
            child: widget.post.comments.isEmpty 
              ? Center(child: Text("No replies yet", style: TextStyle(color: theme.hintColor)))
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: widget.post.comments.length,
                  itemBuilder: (context, index) {
                    var comment = widget.post.comments[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.05)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(comment.author, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                          const SizedBox(height: 6),
                          Text(comment.text, style: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.8))),
                        ],
                      ),
                    );
                  },
                ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 12, 30),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: "Write a reply...",
                      filled: true,
                      fillColor: theme.scaffoldBackgroundColor,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(Icons.send_rounded, color: colorScheme.primary),
                  onPressed: _addComment,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
