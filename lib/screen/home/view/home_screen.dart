import 'package:flutter/material.dart';
import 'package:veida_labs/screen/home/viewmodel/home_controller.dart';

import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_links.dart';
import '../../../utils/app_strings.dart';
import '../../../widgets/resource_tile.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeController _controller;
  late final TextEditingController _textEditingController;

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
    _textEditingController = TextEditingController(text: AppStrings.searchHint);
    _controller.updateQuery(_textEditingController.text);

    // Auto-generate an answer 3 seconds after screen launch.
    Future<void>.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _onSubmit();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 16),

                  /// Title
                  const Text(
                    AppStrings.homeTitle,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  /// Subtitle
                  const Text(
                    AppStrings.homeSubtitle,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// AI Image
                  Image.asset(
                    AppAssets.logo,
                    height: 260,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 24),

                  /// Search Bar + send button.
                  _SearchBar(
                    controller: _textEditingController,
                    isLoading: _controller.isLoading,
                    onChanged: _controller.updateQuery,
                    onSubmitted: (_) => _onSubmit(),
                    onSendPressed: _onSubmit,
                  ),

                  const SizedBox(height: 24),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        /// Jiji Says Card
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            AppStrings.jijiSays,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        _JijiSaysCard(
                          answer: _controller.answer,
                          isLoading: _controller.isLoading,
                          hasAnimatedOnce: _controller.hasAnimatedAnswerOnce,
                        ),

                        const SizedBox(height: 16),

                        /// PowerPoint Card
                        const ResourceTile(
                          icon: AppAssets.ppt,
                          title: AppStrings.pptTitle,
                          subtitle: AppStrings.pptSubtitle,
                          buttonText: AppStrings.pptButton,
                          buttonColor: AppColors.accentTeal,
                          url: AppLinks.ragPresentationUrl,
                        ),

                        const SizedBox(height: 12),

                        /// YouTube Card
                        const ResourceTile(
                          icon: AppAssets.youtube,
                          title: AppStrings.ytTitle,
                          subtitle: AppStrings.ytSubtitle,
                          buttonText: AppStrings.ytButton,
                          buttonColor: AppColors.accentBlue,
                          url: AppLinks.ragYoutubeUrl,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _onSubmit() {
    FocusScope.of(context).unfocus();
    _controller.submitQuery();
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.isLoading,
    required this.onChanged,
    required this.onSubmitted,
    required this.onSendPressed,
  });

  final TextEditingController controller;
  final bool isLoading;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onSendPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Explain RAG',
                border: InputBorder.none,
              ),
              textInputAction: TextInputAction.send,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: isLoading ? null : onSendPressed,
            child: AnimatedScale(
              scale: isLoading ? 0.8 : 1.0,
              duration: const Duration(milliseconds: 150),
              child: isLoading
                  ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Image.asset(
                      AppAssets.send,
                      height: 24,
                      width: 24,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JijiSaysCard extends StatelessWidget {
  const _JijiSaysCard({
    required this.answer,
    required this.isLoading,
    required this.hasAnimatedOnce,
  });

  final String answer;
  final bool isLoading;
  final bool hasAnimatedOnce;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: isLoading
            ? const Row(
                key: ValueKey('thinking'),
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  SizedBox(width: 12),
                  Text(
                    AppStrings.thinking,
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              )
            : AnimatedOpacity(
                key: ValueKey('answer-${hasAnimatedOnce ? 1 : 0}'),
                duration: const Duration(milliseconds: 250),
                opacity: hasAnimatedOnce ? 1 : 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      AppStrings.defaultRagAnswer,
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 12),
                    Text(AppStrings.bulletRetrieve),
                    Text(AppStrings.bulletGenerate),
                    Text(AppStrings.bulletEnhance),
                  ],
                ),
              ),
      ),
    );
  }
}
