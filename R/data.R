#' Characters and their attributes
#'
#' Metadata describing the fictional characters in the game, including their
#' telephone numbers and personal attributes. Each character has a location,
#' an item they are wearing, and either a favourite sport or a favourite food.
#'
#' The data is used to generate the characters and the clues they give during
#' gameplay.
#'
#' @format A tibble with 24 rows and 7 variables:
#' \describe{
#'   \item{name}{Character's first name.}
#'   \item{location}{Key for the place the character hangs out: one of
#'   `"town"`, `"cafe"`, `"cinema"`, `"park"`, `"beach"` or `"leisure"`.}
#'   \item{number}{Character's telephone number, in the form `"555-1234"`.}
#'   \item{sports}{Key for the character's favourite sport, or `NA` if the
#'   character has a favourite food instead.}
#'   \item{food}{Key for the character's favourite food, or `NA` if the
#'   character has a favourite sport instead.}
#'   \item{wearing}{Key for the item of clothing or accessory the character
#'   is wearing.}
#'   \item{gives}{Which attribute (`"location"`, `"sports"`, `"food"` or
#'   `"wearing"`) the character reveals a clue about when dialled.}
#' }
#'
#' @details
#' `sports` and `food` are mutually exclusive: each character has a value in
#' exactly one of them. Characters at the town, cafe and cinema have a
#' favourite food; characters at the park, beach and leisure centre have a
#' favourite sport.
#'
#' Attribute values are short keys. Use [phrases] to convert them into
#' human-readable labels and emoji.
#'
#' @source Fictional data created for this package.
#'
#' @seealso [phrases] for display labels, [new_game()] to start a game.
#' @keywords datasets
"people_meta"

#' Game phrases and display labels
#'
#' Phrases used throughout the game for character dialogue, clues and
#' responses, together with human-readable labels and emoji for character
#' attributes.
#'
#' @format A tibble with 32 rows and 3 variables:
#' \describe{
#'   \item{key}{Internal identifier for the phrase or attribute value.}
#'   \item{en}{English text for the key: a line of dialogue, a clue template
#'   or a human-readable attribute label.}
#'   \item{emoji}{Emoji for the attribute value, or `NA` for dialogue and clue
#'   templates.}
#' }
#'
#' @details
#' The `key` column contains three kinds of entry:
#' \describe{
#'   \item{Dialogue}{General responses during gameplay: `"dud"`, `"rep"`,
#'   `"correct"` and `"wrong"`.}
#'   \item{Clue templates}{Opening phrases for clues, one per attribute:
#'   `"clue_wearing"`, `"clue_location"`, `"clue_food"` and
#'   `"clue_sports"`.}
#'   \item{Attribute values}{Labels and emoji for every location, food, sport
#'   and clothing key used in [people_meta].}
#' }
#'
#' Further language columns can be added alongside `en` in future.
#'
#' @source Fictional game dialogue and labels created for this package.
#'
#' @seealso [people_meta] for the character attributes these phrases describe.
#' @keywords datasets
"phrases"
