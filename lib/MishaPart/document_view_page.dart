import 'package:flutter/material.dart';

class DocumentViewPage extends StatelessWidget {
  final String title;
  const DocumentViewPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bool isMathematics = title.toLowerCase().contains('mathematics');
    final bool isSejarah = title.toLowerCase().contains('sej');

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Column(
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: colorScheme.onSurface),
            ),
            Text(
              "Official Academic View",
              style: TextStyle(
                fontSize: 10,
                color: colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0.5,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        children: [
          _buildPageHeader(context, 1, "OFFICIAL QUESTION PAPER", "Typed"),
          _buildExamPaper(context, isMathematics, isSejarah),

          const SizedBox(height: 32),
          const Icon(
            Icons.verified_user_rounded,
            color: Colors.green,
            size: 30,
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'SECURE DOCUMENT • VERIFIED BY LEARNIFY',
              style: TextStyle(
                color: theme.hintColor,
                fontSize: 11,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.0,
              ),
            ),
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }

  Widget _buildPageHeader(BuildContext context, int num, String title, String tag) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        border: Border(bottom: BorderSide(color: theme.dividerColor.withOpacity(0.1))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: colorScheme.onSurface,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$num',
                  style: TextStyle(
                    fontSize: 10,
                    color: colorScheme.surface,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              tag.toUpperCase(),
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExamPaper(BuildContext context, bool isMathematics, bool isSejarah) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    String subHeader = "";
    if (isMathematics) {
      subHeader = "MATHEMATICS (LOGIC & CALCULUS)";
    } else if (isSejarah) {
      subHeader = "SEJARAH (HISTORY OF CIVILIZATIONS)";
    } else {
      subHeader = "GENERAL ASSESSMENT";
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(35),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Text(
              "SULIT",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 10,
                fontFamily: 'serif',
                color: colorScheme.onSurface,
              ),
            ),
          ),
          Center(
            child: Text(
              "LEMBAGA PEPERIKSAAN",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                fontFamily: 'serif',
                letterSpacing: 1.5,
                color: colorScheme.onSurface,
              ),
            ),
          ),
          Center(
            child: Text(
              "KEMENTERIAN PENDIDIKAN MALAYSIA",
              style: TextStyle(
                fontSize: 10,
                fontFamily: 'serif',
                color: theme.hintColor,
              ),
            ),
          ),
          const SizedBox(height: 25),

          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: colorScheme.onSurface.withOpacity(0.5)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      "NAME: ",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'serif',
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Expanded(
                      child: Divider(color: colorScheme.onSurface.withOpacity(0.5), thickness: 0.5),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      "INDEX: ",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'serif',
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Expanded(
                      child: Divider(color: colorScheme.onSurface.withOpacity(0.5), thickness: 0.5),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),
          Text(
            subHeader,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              fontFamily: 'serif',
              color: colorScheme.onSurface,
            ),
          ),
          Text(
            "CODE: 1103/2 • TIME: 2 HOURS 30 MINUTES",
            style: TextStyle(fontSize: 11, fontFamily: 'serif', color: colorScheme.onSurface.withOpacity(0.8)),
          ),
          Divider(thickness: 1, color: colorScheme.onSurface.withOpacity(0.5)),
          const SizedBox(height: 20),

          if (isMathematics) ...[
            _buildQuestion(context, 
              1,
              "Given the vector field F(x, y) = (x²y)i + (xy²)j, calculate the gradient ∇f at point (2, -1).",
            ),
            _buildQuestion(context, 
              2,
              "Using the logic of Multiple Integration, evaluate the double integral ∬(x² + y²) dA over the region R.",
            ),
            _buildQuestion(context, 
              3,
              "Find the Directional Derivative of f(x, y, z) in the direction of vector V.",
            ),
            _buildQuestion(context, 
              4,
              "Solve the matrix logic system using determinant properties and find A⁻¹.",
            ),
          ] else if (isSejarah) ...[
            _buildQuestion(context, 
              1,
              "Jelaskan ciri-ciri utama Tamadun Indus dan bagaimanakah sistem perancangan bandar mereka membuktikan tahap pemikiran yang logik?",
            ),
            _buildQuestion(context, 
              2,
              "Bincangkan sumbangan Tamadun Mesir Purba dalam bidang sains dan teknologi (astronomi & matematik).",
            ),
            _buildQuestion(context, 
              3,
              "Huraikan susun lapis masyarakat dalam Tamadun awal dan peranan setiap kelas sosial.",
            ),
            _buildQuestion(context, 
              4,
              "Analisikan pengaruh kepercayaan terhadap mandat syurga dalam sistem pemerintahan Tamadun China.",
            ),
          ] else ...[
            Text(
              "Standard examination protocols apply to this document section.",
              style: TextStyle(fontFamily: 'serif', color: colorScheme.onSurface),
            ),
          ],

          const SizedBox(height: 20),
          Center(
            child: Text(
              "[LIHAT HALAMAN SEBELAH]",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                fontFamily: 'serif',
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestion(BuildContext context, int num, String text) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$num. ",
            style: TextStyle(fontSize: 13, fontFamily: 'serif', color: colorScheme.onSurface),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                fontFamily: 'serif',
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
