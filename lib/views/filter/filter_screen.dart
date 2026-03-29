import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/l10n.dart';
import '../../core/widgets/premium_card.dart';
import '../../core/widgets/screen_section_label.dart';
import '../../providers/filter_provider.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FilterProvider>();
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.filter)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          ScreenSectionLabel(context.l10n.purpose),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: Text(context.l10n.forSale),
                  selected: provider.filter.purpose == 'Sale',
                  onSelected: (_) => provider.setPurpose('Sale'),
                ),
                ChoiceChip(
                  label: Text(context.l10n.forRent),
                  selected: provider.filter.purpose == 'Rent',
                  onSelected: (_) => provider.setPurpose('Rent'),
                ),
              ],
            ),
          ),
          ScreenSectionLabel(context.l10n.propertyType),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: Text(context.l10n.apartment),
                  selected: provider.filter.type == 'Apartment',
                  onSelected: (_) => provider.setType('Apartment'),
                ),
                ChoiceChip(
                  label: Text(context.l10n.villa),
                  selected: provider.filter.type == 'Villa',
                  onSelected: (_) => provider.setType('Villa'),
                ),
                ChoiceChip(
                  label: Text(context.l10n.land),
                  selected: provider.filter.type == 'Land',
                  onSelected: (_) => provider.setType('Land'),
                ),
                ChoiceChip(
                  label: Text(context.l10n.office),
                  selected: provider.filter.type == 'Office',
                  onSelected: (_) => provider.setType('Office'),
                ),
              ],
            ),
          ),
          ScreenSectionLabel(context.l10n.bedrooms),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [1, 2, 3, 4, 5]
                  .map(
                    (e) => ChoiceChip(
                      label: Text('$e'),
                      selected: provider.filter.bedrooms == e,
                      onSelected: (_) => provider.setBedrooms(e),
                    ),
                  )
                  .toList(),
            ),
          ),
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 16),
            padding: EdgeInsets.zero,
            child: SwitchListTile(
              value: provider.filter.furnished,
              onChanged: provider.setFurnished,
              title: Text(context.l10n.furnishedOnly),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.applyFilters),
          ),
        ],
      ),
    );
  }
}
