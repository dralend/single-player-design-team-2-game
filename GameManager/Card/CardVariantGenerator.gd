class_name CardVariantGenerator
extends RefCounted


static func create_variant(card_path: String, rarity: CardData.Rarity) -> CardData:
	var original_card: CardData = load(card_path) as CardData
	if original_card == null:
		return null
	var card: CardData = original_card.duplicate() as CardData
	card.rarity = rarity
	match rarity:
		CardData.Rarity.NORMAL:
			card.rare_ability = ""
			card.rare_description = ""
			card.mythic_ability = ""
			card.mythic_description = ""
		CardData.Rarity.RARE:
			card.up = mini(card.up + 1, 10)
			card.right = mini(card.right + 1, 10)
			card.down = mini(card.down + 1, 10)
			card.left = mini(card.left + 1, 10)
			card.mythic_ability = ""
			card.mythic_description = ""
		CardData.Rarity.MYTHIC:
			card.up = mini(card.up + 2, 10)
			card.right = mini(card.right + 2, 10)
			card.down = mini(card.down + 2, 10)
			card.left = mini(card.left + 2, 10)
			card.rare_ability = ""
			card.rare_description = ""
	return card
