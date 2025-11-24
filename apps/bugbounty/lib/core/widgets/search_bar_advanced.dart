import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SearchBarAdvanced extends StatefulWidget {
  final String? hintText;
  final Function(String) onSearch;
  final Function()? onClear;
  final List<String>? suggestions;
  final bool showSuggestions;
  final bool autoFocus;
  final TextEditingController? controller;

  const SearchBarAdvanced({
    super.key,
    this.hintText,
    required this.onSearch,
    this.onClear,
    this.suggestions,
    this.showSuggestions = true,
    this.autoFocus = false,
    this.controller,
  });

  @override
  State<SearchBarAdvanced> createState() => _SearchBarAdvancedState();
}

class _SearchBarAdvancedState extends State<SearchBarAdvanced> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode.addListener(() {
      setState(() {
        _showSuggestions = _focusNode.hasFocus && widget.showSuggestions;
      });
    });
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            autofocus: widget.autoFocus,
            decoration: InputDecoration(
              hintText: widget.hintText ?? 'Search...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        widget.onClear?.call();
                        setState(() {});
                      },
                    )
                  : IconButton(
                      icon: const Icon(Icons.filter_list),
                      onPressed: () {
                        // TODO: Show filter dialog
                      },
                    ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            onChanged: (value) {
              setState(() {});
              if (value.isNotEmpty) {
                widget.onSearch(value);
              }
            },
            onSubmitted: (value) {
              if (value.isNotEmpty) {
                widget.onSearch(value);
                _focusNode.unfocus();
              }
            },
            inputFormatters: [
              LengthLimitingTextInputFormatter(200),
            ],
          ),
        ),
        if (_showSuggestions && widget.suggestions != null && widget.suggestions!.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: widget.suggestions!.take(5).map((suggestion) {
                return ListTile(
                  leading: const Icon(Icons.history, size: 20),
                  title: Text(suggestion),
                  onTap: () {
                    _controller.text = suggestion;
                    widget.onSearch(suggestion);
                    _focusNode.unfocus();
                  },
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}

