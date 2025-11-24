import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class OSINTToolsPage extends StatelessWidget {
  final String? query;
  final String? tool;

  const OSINTToolsPage({
    super.key,
    this.query,
    this.tool,
  });

  @override
  Widget build(BuildContext context) {
    final tools = [
      {
        'name': 'Shodan',
        'description': 'Search engine for Internet-connected devices',
        'icon': Icons.cloud,
        'color': Colors.blue,
        'url': 'https://www.shodan.io',
      },
      {
        'name': 'Censys',
        'description': 'Internet-wide scanning and search',
        'icon': Icons.search,
        'color': Colors.green,
        'url': 'https://search.censys.io',
      },
      {
        'name': 'VirusTotal',
        'description': 'Analyze suspicious files and URLs',
        'icon': Icons.security,
        'color': Colors.red,
        'url': 'https://www.virustotal.com',
      },
      {
        'name': 'Have I Been Pwned',
        'description': 'Check if email has been breached',
        'icon': Icons.email,
        'color': Colors.orange,
        'url': 'https://haveibeenpwned.com',
      },
      {
        'name': 'Whois',
        'description': 'Domain and IP whois lookup',
        'icon': Icons.info,
        'color': Colors.purple,
        'url': 'https://whois.net',
      },
      {
        'name': 'DNS Dumpster',
        'description': 'DNS recon and research',
        'icon': Icons.dns,
        'color': Colors.teal,
        'url': 'https://dnsdumpster.com',
      },
      {
        'name': 'Wayback Machine',
        'description': 'Historical web page archive',
        'icon': Icons.history,
        'color': Colors.brown,
        'url': 'https://web.archive.org',
      },
      {
        'name': 'Hunter.io',
        'description': 'Email finder and verifier',
        'icon': Icons.find_in_page,
        'color': Colors.indigo,
        'url': 'https://hunter.io',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('OSINT Tools'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tools.length,
        itemBuilder: (context, index) {
          final tool = tools[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: (tool['color'] as Color).withOpacity(0.1),
                child: Icon(
                  tool['icon'] as IconData,
                  color: tool['color'] as Color,
                ),
              ),
              title: Text(
                tool['name'] as String,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(tool['description'] as String),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.open_in_new),
                onPressed: () async {
                  final url = Uri.parse(tool['url'] as String);
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

