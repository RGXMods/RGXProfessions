# RGXProfessions v0.4.18 - 2026-12-16

- Published to Wago Addons alongside CurseForge, WoWInterface and GitHub Releases.

## v0.4.17 - 2026-12-16

- Group Professions with the other RGX addons in the AddOns list. Its matching guide, options, and listing icon is unchanged.
- Publish release titles with a single separator.

## v0.4.16 - 2026-12-13

- Match the in-game guide and options icons to the CurseForge listing.

## v0.4.15 - 2026-12-10

Requires **RGX-Framework 2.20.0 or later**.

- The book saves a serializable position and persists its position after a resize, so reopening or `/reload` restores the same size and location. It no longer rebuilds the detail pane on every resize frame.
- Footer translations wrap inside their buttons, and the landing hint uses the existing localized text.
- Detail cards remain readable at the real minimum width, including four-digit craft counts. Materials to Max handles all six ranks at its minimum width, wraps long headers, and restores its saved position against the correct parent.
- Scrolling guide content now has one card owner and explicit inset anchors. Reagent rows reserve their icon width, body copy keeps readable body colour, and themed recipe cards no longer require a texture overlay.

## v0.4.14 - 2026-11-25

Requires **RGX-Framework 2.20.0 or later**.

- The book uses Forever's modern `C_TradeSkillUI` profession information to resolve the open window by numeric profession ID, so Tailoring resolves to 197 instead of falling back to the previous profession.
- Expansion-specific child professions fall back to their base profession ID when the guide has no separate child path. Legacy craft/trade-skill name lookups remain supported.

## v0.4.13 - 2026-11-25

Requires **RGX-Framework 2.20.0 or later**.

- The book re-resolves the open profession on trade-skill and craft data updates, so opening Tailoring after Enchanting switches to Tailoring even if the initial show event still reports the previous profession.
- A hidden stale adapter can no longer restore the previous profession while the newly opened window's data is unavailable.

## v0.4.11 - 2026-11-24

Requires **RGX-Framework 2.20.0 or later**.

- Live material counts, shared-reagent aggregation and bag/item-data notifications now use the framework inventory module. The guide keeps ownership of recipe choices, skill estimates and rank boundaries.
- Materials to Max and the in-book summary refresh from shared notifications rather than separate bag subscriptions or item-name retry timers.
- Unavailable inventory counts display as unknown instead of a definite zero or shortage, including recipe hover tooltips.
- A runtime compatibility handshake gives a clear update requirement when the installed framework is too old.

## v0.4.10 - 2026-11-24

Requires **RGX-Framework 2.19.0 or later**.

- Learned recipes no longer appear as available to train. The book and profession-window guide share learned, unlearned and unknown states; unavailable recipe data does not imply a recipe needs training.
- Recipe links match by their full recipe ID even when the guide and profession window use different names. Collapsed legacy categories retain observed knowledge, which is cleared when spells or professions change.
- Uncached materials show a loading label with their item ID instead of "Unknown". Item data is requested once per lookup, unavailable load requests are contained, and the existing item-data event refreshes the display.
- Current-step material requirements use the guide's estimated craft count and never become negative after completing a step.
- Restored the unstyled builder fallback when framework style support is unavailable. Corrected theme-test widget semantics without removing or weakening existing assertions.
- The documented framework minimum now matches the addon's dependency metadata.

## v0.4.9 - 2026-11-18

Requires **RGX-Framework 2.19.0 or later**.

- Releases reach CurseForge again: v0.4.6 to v0.4.8 were published on GitHub only, because the release step was not given the CurseForge key. This release carries everything from v0.4.6, v0.4.7 and v0.4.8 below to CurseForge and WoWInterface. No other changes.

## v0.4.8 - 2026-11-18

Requires **RGX-Framework 2.19.0 or later**.

- The Forever crafting guides (Alchemy, Blacksmithing, Cooking, Enchanting, Engineering, First Aid, Leatherworking and Tailoring) follow the current routes: 101 steps with new recipe choices, skill ranges, craft counts and where each recipe is learned. Recipe IDs, skill colours and materials come from the game's own data, and the guide notes' figures match the new routes.
- Tailoring now uses Double-stitched Woolen Shoulders at 116, Mageweave Bag twice, and Runecloth Cuffs for 250 to 292 before Earthenweave Crown; Alchemy runs Elixir of Minor Defense to 64, then Minor Fortitude, Wisdom, the mana potions, Catseye Draught, Stonescale Oil and Major Discolored Healing Potions.
- A new test checks every route: it runs from 1 to 300 without gaps, no step goes past the point its recipe turns gray, every recipe has materials and an icon.
- RGX Professions follows the RGX-Framework theme override (beta, off by default) live: the settings page, the book, Materials to Max and the guide on the profession window take the framework's colour and style as soon as they change, without a reload. With the override off it looks as before.
- The location card names the trainer or vendor nearest to where you are and pins it on the map, for every profession, including Alchemy, Herbalism, Mining, Skinning and Fishing. It updates when you change zone.
- Turning off the Guide switch now also turns off the options inside its card (opening and closing the book with the profession window, opening the guide with it, and selecting recipes from it).
- In WoW Classic and WoW Forever the book's header and skill bar sit inside the game's window frame.

## v0.4.7 - 2026-11-12

Requires **RGX-Framework 2.18.0 or later**.

- The options page is laid out as two columns of cards (Chat and Minimap, then Guide), sized to their rows, with no lone tab row above them. Rows fill each card and the page lays itself out again once the client has sized it.
- The chat prefix is no longer an option: it is the branded RGX prefix and the settings page no longer offers a box for it.
- Fixed an error when clicking Materials to Max (the lock icon tint was applied to the button instead of its texture).
- Every chat line the addon prints (slash commands, errors, notes) now goes through the shared RGX chat, so it carries the one standard prefix and obeys the Chat switch. The "[RGXProf]" tag that was written into the message strings is gone.
- The minimum framework version is now 2.18.0, which the card header switches need.

## v0.4.6 - 2026-11-12

Requires **RGX-Framework 2.18.0 or later**.

- The options page follows the RGX standard: Chat and Guide have a header switch that turns the whole card on or off, with tick boxes inside. Minimap has no header switch; "Show minimap button" is a tick box in its card. The Addons menu entry is always on and is no longer an option.
- New options: open the book when a profession window opens, and close it when the profession window closes. The guide already opens to the profession whose window is open.
- The book now tracks your live skill on its own. Before, it only refreshed after the trade-window guide had been built, so with that guide off a skill-up did not update an open book.

## v0.4.5 - 2026-11-11

Requires **RGX-Framework 2.17.0 or later**.

- Fixed the options page failing to build at login ("attempt to call a nil value" in OptionsWindow.lua): it called the strings table as a function.
- The interface style follows the choice made on the RGX-Framework settings page (Theme tab) while "Apply the framework theme to addons" is on; the addon's colours stay its own in every style. Otherwise it keeps RGX Material Round.
- Chat messages use the framework's shared chat voice ("icon - [Professions] message"), following the chat output, login message and chat prefix settings.
- The options page opens with the framework's shared General card (minimap button, Addons menu, chat output, login message, chat prefix), the same as the other RGX addons.

## v0.4.4 - 2026-11-11

Requires **RGX-Framework 2.17.7 or later**.

- The window header titles no longer show a stray `|r` before "Professions" or the profession name.
- The options panel is built in the RGX Material Round style, with "RGX Mods" and "by DonnieDice" in its header like the other RGX addons.

## v0.4.3 - 2026-11-11

Requires **RGX-Framework 2.16.0 or later**.

- Recipe icons use the crafted item for all 92 item-producing spells in the Forever guides, including Light Armor Kit and the Forever-only recipes. Enchants retain their spell icons.
- Item-only steps no longer mistake an item class ID for an icon when the icon is unavailable.

## v0.4.2 - 2026-11-10

Requires **RGX-Framework 2.16.0 or later**.

- Leatherworking and Herbalism show their own profession icons.
- The Brilliant Smallfish recipe shows the fish instead of a rune.
- Recipe slots no longer show a question-mark placeholder.
- Removed third-party credits and source references; the addon is built in-house.

## v0.4.1 - 2026-11-09

Requires **RGX-Framework 2.16.0 or later**.

- "Recipe location" (the card that was "Where to get it") is translated in all twelve client languages.

## v0.4.0 - 2026-11-09

Requires **RGX-Framework 2.16.0 or later**.

- The title reads "RGX | Professions" everywhere (guide, settings, chat prefix, Addons menu); the pipe no longer prints a stray "r".
- Grey on grey: titles and highlights use a light grey instead of pink, and the red stays as the outline.
- Right click goes back: from a profession page to the profession list.
- The guide opens to the profession whose window is open (setting "Open to the profession window", on by default), and switches when a profession window opens while the guide is up.
- The window opens at 820x470 and grows to fit a taller page, keeping its top edge in place; a window you resize yourself is left alone.
- Step list: finished steps are dimmed, the step you are on is bright, and each range keeps its skill-up colour.
- "Where to get it" is now "Recipe location".
- Settings page: new "Minimap and Addons menu" card (minimap icon and a switch for the Addons menu entry), a "Guide" card, and a chat option to turn the loaded message at login off. Chat messages use the branded prefix unless you set your own.

## v0.3.4 - 2026-11-09

Requires **RGX-Framework 2.15.2 or later**.

- Settings live in the game's options panel now: one page of framework cards with the minimap toggle, guide auto-open, recipe clicks, chat output and chat prefix. The gear in the header, `/prof settings` and the minimap menu all open that page instead of a separate window.
- Chat messages use a configurable prefix (default "RGX Professions") and can be turned off entirely.
- The Materials to Max lock button shows its state: accent-tinted locked icon, dimmed unlocked icon, and a titled tooltip ("Locked" / "Unlocked") that explains what clicking does.

## v0.3.3 - 2026-11-09

Requires **RGX-Framework 2.15.2 or later**.

- Brand logo is the in-game gold/purple mark that the window header shows; the derived cyan/pink and square-plus variants are gone.
- The package ships the WoW Forever data set only (Interface 16001). Cataclysm and Mists trees are excluded; Classic NPC tables stay because Forever uses them.
- New guide page, Materials to Max overlay and settings window from v0.3.2 are unchanged.
- Release pipeline runs from tags through the shared RGX workflow; CurseForge packages tagged commits.

## v0.3.2 - 2026-11-07

Requires **RGX-Framework 2.15.2 or later**.

- New guide page with a "next up" card, live material counts, item tooltips and click-to-pin.
- Compact, resizable, scalable Materials to Max overlay with a lock.
- Settings window (gear in the book) with a minimap icon on/off switch.
- Recipe and reagent icons use the spell and item APIs WoW Forever provides.
- Built on the framework's RGX Material Round style in RGXProfessions' own colours.
