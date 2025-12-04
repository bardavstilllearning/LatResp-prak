import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/space_api.dart';
import 'package:intl/intl.dart';

class DetailPage extends StatefulWidget {
  final String type;
  final int id;

  const DetailPage({super.key, required this.type, required this.id});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final SpaceApi _api = SpaceApi();
  bool _isLoading = true;
  dynamic _item;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    setState(() => _isLoading = true);

    try {
      dynamic data;

      if (widget.type == 'articles') {
        data = await _api.fetchArticleDetail(widget.id);
      } else if (widget.type == 'blogs') {
        data = await _api.fetchBlogDetail(widget.id);
      } else {
        data = await _api.fetchReportDetail(widget.id);
      }

      setState(() {
        _item = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tidak dapat membuka URL'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat("MMMM d, y").format(date);
    } catch (e) {
      return dateStr;
    }
  }

  String _getTitle() {
    if (widget.type == 'articles') return 'News Detail';
    if (widget.type == 'blogs') return 'Blog Detail';
    return 'Report Detail';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(_getTitle()),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _launchURL(_item.url),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 2,
        icon: const Icon(Icons.open_in_new),
        label: const Text("See more"),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _item == null
          ? const Center(child: Text('Data tidak ditemukan'))
          : Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                        _item.imageUrl,
                        width: double.infinity,
                        height: 250,
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, _, __) => Container(
                          height: 250,
                          color: Colors.grey[300],
                          child: const Icon(
                            Icons.image,
                            size: 80,
                            color: Colors.grey,
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _item.title,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              _item.newsSite,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade700,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              _formatDate(_item.publishedAt),
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                              ),
                            ),

                            const SizedBox(height: 24),

                            Text(
                              _item.summary,
                              style: TextStyle(
                                fontSize: 16,
                                height: 1.6,
                                color: Colors.grey.shade800,
                              ),
                            ),

                            const SizedBox(height: 120),
                          ],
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
