import 'package:flutter/material.dart';
import 'package:flutter_tex/flutter_tex.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:url_launcher/url_launcher.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TeXRenderingServer.start();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Markdown & TeX Renderer Comparison',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 1,
        ),
      ),
      home: const RendererComparisonPage(),
    );
  }
}

class RendererComparisonPage extends StatefulWidget {
  const RendererComparisonPage({super.key});

  @override
  State<RendererComparisonPage> createState() => _RendererComparisonPageState();
}

class _RendererComparisonPageState extends State<RendererComparisonPage> {
  final TextEditingController _controller = TextEditingController(
    text: '''
## ChatGPT Response

Welcome to ChatGPT! Below is an example of a response with Markdown and LaTeX code:

### Conclusion

Markdown and LaTeX can be powerful tools for formatting text and mathematical expressions in your Flutter app. If you have any questions or need further assistance, feel free to ask!

''',
  );
  final Uri _converterUri =
      Uri.parse('https://kreuzberg-dev.github.io/html-to-markdown/');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openConverter() async {
    final launched = await launchUrl(
      _converterUri,
      mode: LaunchMode.platformDefault,
      webOnlyWindowName: '_blank',
    );
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open converter link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWideScreen = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.compare, size: 28),
            SizedBox(width: 12),
            Text('Renderer Comparison Tool'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_new),
            tooltip: 'Open HTML → Markdown converter',
            onPressed: _openConverter,
          ),
        ],
        elevation: 2,
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Comparison panels
          Expanded(
            child: isWideScreen
                ? Row(
                    children: [
                      Expanded(
                        child: _buildRendererPanel(
                          context: context,
                          title: 'GPT Markdown',
                          subtitle: 'ChatGPT-style rendering',
                          color: Colors.blue,
                          child: _buildGptMarkdownView(),
                        ),
                      ),
                      VerticalDivider(
                        width: 1,
                        thickness: 1,
                        color: theme.dividerColor,
                      ),
                      Expanded(
                        child: _buildRendererPanel(
                          context: context,
                          title: 'Flutter TeX',
                          subtitle: 'LaTeX/TeX mathematical notation',
                          color: Colors.green,
                          child: _buildTeXView(),
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      Expanded(
                        child: _buildRendererPanel(
                          context: context,
                          title: 'GPT Markdown',
                          subtitle: 'ChatGPT-style rendering',
                          color: Colors.blue,
                          child: _buildGptMarkdownView(),
                        ),
                      ),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: theme.dividerColor,
                      ),
                      Expanded(
                        child: _buildRendererPanel(
                          context: context,
                          title: 'Flutter TeX',
                          subtitle: 'LaTeX/TeX mathematical notation',
                          color: Colors.green,
                          child: _buildTeXView(),
                        ),
                      ),
                    ],
                  ),
          ),

          // Divider
          Divider(height: 1, thickness: 2, color: theme.dividerColor),

          // Input section
          _buildInputSection(context),
        ],
      ),
    );
  }

  Widget _buildRendererPanel({
    required BuildContext context,
    required String title,
    required String subtitle,
    required Color color,
    required Widget child,
  }) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: color.withValues(alpha:0.1),
            border: Border(
              bottom: BorderSide(color: color.withValues(alpha:0.3), width: 2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.preview, size: 20, color: color),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.textTheme.bodySmall?.color?.withValues(alpha:0.7),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(padding: const EdgeInsets.all(20), child: child),
        ),
      ],
    );
  }

  Widget _buildGptMarkdownView() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return SingleChildScrollView(
          child: GptMarkdown(
            _controller.text,
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).textTheme.bodyLarge?.color,
            ),
          ),
        );
      },
    );
  }

  Widget _buildTeXView() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TeXWidget(
              math:   _controller.text,
              displayFormulaWidgetBuilder: (context, displayFormula) {
                return Center(
                  child: TeX2SVG(
                    math: displayFormula,
                    formulaWidgetBuilder: (context, svg) {
                      double displayFontSize = 50;
                      return SvgPicture.string(
                        svg,
                        colorFilter:
                            const ColorFilter.mode(Colors.red, BlendMode.srcIn),
                        height: displayFontSize,
                        width: displayFontSize,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                      );
                    },
                  ),
                );
              },
              inlineFormulaWidgetBuilder: (context, inlineFormula) {
                return TeX2SVG(
                  math: inlineFormula,
                  formulaWidgetBuilder: (context, svg) {
                    double displayFontSize = 16;
                    return SvgPicture.string(
                      svg,
                      colorFilter: const ColorFilter.mode(
                          Colors.purple, BlendMode.srcIn),
                      height: displayFontSize,
                      width: displayFontSize,
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                    );
                  },
                );
              },
              textWidgetBuilder: (context, text) {
                return TextSpan(
                  text: text,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 16,
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildInputSection(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Row(
              children: [
                Icon(
                  Icons.edit_note,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Live Editor',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(Icons.flash_on, size: 16, color: Colors.amber[700]),
                Text(
                  'Real-time preview',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withValues(alpha:0.6),
                  ),
                ),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 250, minHeight: 150),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: TextField(
                controller: _controller,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'monospace',
                  height: 1.5,
                ),
                decoration: InputDecoration(
                  hintText:
                      'Type markdown or TeX here...\n\nTry:\n- **bold** or *italic*\n- # Headings\n- \$math\$ expressions\n- Lists and more!',
                  hintStyle: TextStyle(
                    color: theme.textTheme.bodySmall?.color?.withValues(alpha:0.4),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: theme.colorScheme.outline.withValues(alpha:0.3),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: theme.colorScheme.primary,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: theme.colorScheme.surface,
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
