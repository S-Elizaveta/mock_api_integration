import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'models/post.dart';
import 'services/api_service.dart' show ApiService;
import 'widgets/widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: AppConstants.homePageTitle),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final ApiService _apiService = ApiService();
  late Future<List<Post>> _postsFuture;
  bool _simulateError = false;
  bool _showSuccessMessage = false;

  @override
  void initState() {
    super.initState();
    _postsFuture = _fetchPosts();
  }

  Future<List<Post>> _fetchPosts() async {
    await Future.delayed(AppConstants.loadingDelay);
    final posts = await _apiService.fetchPosts(simulateError: _simulateError);
    _showSuccessMessageTemporarily();
    return posts;
  }

  void _showSuccessMessageTemporarily() {
    if (!mounted) return;
    
    setState(() {
      _showSuccessMessage = true;
    });
    
    Future.delayed(AppConstants.successMessageDuration, () {
      if (mounted) {
        setState(() {
          _showSuccessMessage = false;
        });
      }
    });
  }

  Future<void> _refresh({bool simulateError = false}) async {
    setState(() {
      _simulateError = simulateError;
      _showSuccessMessage = false;
      _postsFuture = _fetchPosts();
    });
    await _postsFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PostsAppBar(
        title: widget.title,
        onRefresh: () => _refresh(),
        onTestError: () => _refresh(simulateError: true),
      ),
      body: Stack(
        children: [
          PostsBody(
            postsFuture: _postsFuture,
            onRefresh: () => _refresh(),
            onTestError: () => _refresh(simulateError: true),
            onPostTap: _showPostDetails,
          ),
          if (_showSuccessMessage) const SuccessBanner(),
        ],
      ),
    );
  }

  void _showPostDetails(Post post) {
    showDialog(
      context: context,
      builder: (context) => PostDetailsDialog(post: post),
    );
  }
}
