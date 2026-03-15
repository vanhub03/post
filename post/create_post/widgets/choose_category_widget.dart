import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class ChooseCategoryWidget extends StatefulWidget {
  final CategoryModel? categorySelected;
  final List<CategorySectionModel> categorySections;
  final ValueChanged<CategoryModel> onCategorySelected;
  final String? languageCode;

  const ChooseCategoryWidget({
    super.key,
    required this.categorySelected,
    required this.categorySections,
    required this.onCategorySelected,
    this.languageCode,
  });

  @override
  State<ChooseCategoryWidget> createState() => _ChooseCategoryWidgetState();
}

class _ChooseCategoryWidgetState extends State<ChooseCategoryWidget> {
  final TextEditingController searchController = TextEditingController();
  String _searchQuery = '';
  CategoryModel? _tempSelected;
  Map<String, bool> _expandedGroups = {};
  Map<String, bool> _groupsBeforeSearch = {};

  @override
  void initState() {
    super.initState();
    _tempSelected = widget.categorySelected;

    searchController.addListener(() {
      final oldQuery = _searchQuery;
      final newQuery = searchController.text.trim().toLowerCase();

      if (oldQuery == newQuery) return;

      final wasSearching = oldQuery.isNotEmpty;
      final isSearching = newQuery.isNotEmpty;

      if (isSearching) {
        if (!wasSearching) {
          _groupsBeforeSearch = Map.from(_expandedGroups);
        }
        _expandedGroups.clear();
      } else if (wasSearching) {
        _expandedGroups = _groupsBeforeSearch;
      }

      setState(() {
        _searchQuery = newQuery;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final isSearching = _searchQuery.isNotEmpty;
    List<CategorySectionModel> filteredSections = widget.categorySections
        .map((section) {
          final filteredCats = section.categories?.where((cat) {
            final name = cat.getTranslatedName(widget.languageCode);
            return name.toLowerCase().contains(_searchQuery);
          }).toList();

          // Sort categories by name
          filteredCats?.sort((a, b) {
            final nameA =
                a.getTranslatedName(widget.languageCode).toLowerCase();
            final nameB =
                b.getTranslatedName(widget.languageCode).toLowerCase();
            return nameA.compareTo(nameB);
          });

          return CategorySectionModel(
            sectionId: section.sectionId,
            group: section.group,
            categories: filteredCats,
          );
        })
        .where((s) => s.categories?.isNotEmpty ?? false)
        .toList();

    // Sort sections by group name
    filteredSections.sort((a, b) {
      final nameA =
          (a.group?.getTranslatedName(widget.languageCode) ?? '').toLowerCase();
      final nameB =
          (b.group?.getTranslatedName(widget.languageCode) ?? '').toLowerCase();
      return nameA.compareTo(nameB);
    });

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFieldSearch(
            hintText: S.of(context).searchCategory,
            inputController: searchController,
          ),
          const SizedBox(height: AppProperties.itemSpaceMedium),
          Expanded(
            child: ListView.builder(
              itemCount: filteredSections.length,
              itemBuilder: (context, sectionIndex) {
                final section = filteredSections[sectionIndex];
                final groupName =
                    section.group?.getTranslatedName(widget.languageCode) ?? '';

                final isExpanded =
                    _expandedGroups[section.sectionId ?? ''] ?? isSearching;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildGroupTile(
                      context: context,
                      sectionId: section.sectionId,
                      groupName: groupName,
                      isExpanded: isExpanded,
                    ),
                    if (isExpanded)
                      Padding(
                        padding: const EdgeInsets.only(
                            left: AppProperties.itemSpaceLarge),
                        child: Column(
                          children: section.categories!.map((category) {
                            final isSelected = category.categoryId ==
                                _tempSelected?.categoryId;
                            final name =
                                category.getTranslatedName(widget.languageCode);

                            return _buildCategoryItem(
                              context: context,
                              category: category,
                              isSelected: isSelected,
                              name: name,
                              onTap: () {
                                setState(() {
                                  _tempSelected = category;
                                });
                              },
                            );
                          }).toList(),
                        ),
                      ),
                    const Divider(height: 1),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: AppProperties.itemSpaceMedium),
          _buildButtonApply(context),
          const SizedBox(height: AppProperties.itemSpaceMedium),
        ],
      ),
    );
  }

  Widget _buildGroupTile({
    required BuildContext context,
    required String? sectionId,
    required String groupName,
    required bool isExpanded,
  }) {
    return ListTile(
      onTap: () {
        setState(() {
          _expandedGroups[sectionId ?? ''] = !isExpanded;
        });
      },
      title: Text(
        groupName,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w600),
      ),
      trailing: Icon(
        isExpanded
            ? PhosphorIconsRegular.caretUp
            : PhosphorIconsRegular.caretDown,
      ),
    );
  }

  Widget _buildCategoryItem({
    required BuildContext context,
    required CategoryModel category,
    required bool isSelected,
    required String name,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: AppProperties.smallSpace),
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: AppProperties.itemSpaceMedium,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppProperties.smallSpace),
          color: isSelected
              ? context.appColors.primary.shade300
              : Theme.of(context).scaffoldBackgroundColor,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? context.appColors.surfaceWhite
                          : Theme.of(context).textTheme.bodyMedium?.color,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButtonApply(BuildContext context) {
    return ElevatedButton(
      onPressed: _tempSelected != null
          ? () => widget.onCategorySelected(_tempSelected!)
          : null,
      style: AppBtnStyle.elevated(
        context,
        isFullWidth: true,
        sizeType: SizeButtonType.medium,
      ),
      child: Text(S.of(context).apply),
    );
  }
}
