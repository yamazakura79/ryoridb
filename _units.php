<?php
declare(strict_types=1);

/**
 * Shared culinary unit conversion & dry-goods density helpers for ryoridb.
 *
 * Densities are expressed in grams per milliliter (g/mL), sourced from
 * King Arthur Baking & USDA FoodData Central standard US volume weights
 * (1 US cup = 236.58824 mL, 1 US tbsp = 14.78676 mL, 1 US tsp = 4.92892 mL).
 */

const RYORIDB_DEFAULT_DRY_DENSITY = 0.6000;

function ryoridb_us_volume_units(): array
{
    return [
        'cup'         => ['ml' => 236.58824, 'unit_id' => 2, 'us_code' => 'cup'],
        'cups'        => ['ml' => 236.58824, 'unit_id' => 2, 'us_code' => 'cup'],
        'c'           => ['ml' => 236.58824, 'unit_id' => 2, 'us_code' => 'cup'],
        'tsp'         => ['ml' => 4.92892,   'unit_id' => 3, 'us_code' => 'tsp'],
        'teaspoon'    => ['ml' => 4.92892,   'unit_id' => 3, 'us_code' => 'tsp'],
        'teaspoons'   => ['ml' => 4.92892,   'unit_id' => 3, 'us_code' => 'tsp'],
        'tbsp'        => ['ml' => 14.78676,  'unit_id' => 4, 'us_code' => 'tbsp'],
        'tablespoon'  => ['ml' => 14.78676,  'unit_id' => 4, 'us_code' => 'tbsp'],
        'tablespoons' => ['ml' => 14.78676,  'unit_id' => 4, 'us_code' => 'tbsp'],
    ];
}

function ryoridb_us_other_units(): array
{
    return [
        'lb'          => ['factor' => 453.59237,  'display' => 'g',  'unit_id' => 1],
        'lbs'         => ['factor' => 453.59237,  'display' => 'g',  'unit_id' => 1],
        'pound'       => ['factor' => 453.59237,  'display' => 'g',  'unit_id' => 1],
        'pounds'      => ['factor' => 453.59237,  'display' => 'g',  'unit_id' => 1],
        'oz'          => ['factor' => 28.34952,   'display' => 'g',  'unit_id' => 1],
        'ounce'       => ['factor' => 28.34952,   'display' => 'g',  'unit_id' => 1],
        'ounces'      => ['factor' => 28.34952,   'display' => 'g',  'unit_id' => 1],
        'floz'        => ['factor' => 29.57353,   'display' => 'mL', 'unit_id' => 2],
        'fluidounce'  => ['factor' => 29.57353,   'display' => 'mL', 'unit_id' => 2],
        'fluidounces' => ['factor' => 29.57353,   'display' => 'mL', 'unit_id' => 2],
        'pt'          => ['factor' => 473.17647,  'display' => 'mL', 'unit_id' => 2],
        'pint'        => ['factor' => 473.17647,  'display' => 'mL', 'unit_id' => 2],
        'pints'       => ['factor' => 473.17647,  'display' => 'mL', 'unit_id' => 2],
        'qt'          => ['factor' => 946.35295,  'display' => 'mL', 'unit_id' => 2],
        'quart'       => ['factor' => 946.35295,  'display' => 'mL', 'unit_id' => 2],
        'quarts'      => ['factor' => 946.35295,  'display' => 'mL', 'unit_id' => 2],
        'gal'         => ['factor' => 3785.41178, 'display' => 'mL', 'unit_id' => 2],
        'gallon'      => ['factor' => 3785.41178, 'display' => 'mL', 'unit_id' => 2],
        'gallons'     => ['factor' => 3785.41178, 'display' => 'mL', 'unit_id' => 2],
        'in'          => ['factor' => 2.54,       'display' => 'cm', 'unit_id' => 5],
        'inch'        => ['factor' => 2.54,       'display' => 'cm', 'unit_id' => 5],
        'inches'      => ['factor' => 2.54,       'display' => 'cm', 'unit_id' => 5],
    ];
}

function ryoridb_metric_scale(): array
{
    return [
        'kg' => ['factor' => 1000.0, 'display' => 'g',  'default_unit_id' => 1],
        'l'  => ['factor' => 1000.0, 'display' => 'mL', 'default_unit_id' => 2],
    ];
}

/**
 * Look up dry-good density (g/mL) from an ingredient name.
 * Returns null for liquids or unrecognized ingredients unless $fallbackDefault is true.
 */
function ryoridb_dry_density(string $ingredientName, bool $fallbackDefault = false): ?float
{
    $name = strtolower(trim(preg_replace('/\s+/', ' ', $ingredientName) ?? $ingredientName));
    if ($name === '') {
        return $fallbackDefault ? RYORIDB_DEFAULT_DRY_DENSITY : null;
    }

    // Explicit liquid guard: never convert oils, sauces, vinegars, broths, dairy liquids, etc. to grams
    // unless it's specifically a solid paste/fat like "cream cheese", "buttermilk powder", or "peanut butter".
    $solidExceptions = [
        'cream cheese', 'cream of tartar', 'powdered milk', 'milk powder',
        'buttermilk powder', 'coconut flour', 'coconut flakes', 'shredded coconut',
        'peanut butter', 'almond butter', 'cashew butter', 'unsalted butter', 'salted butter',
        'soybean flour', 'kinako', 'bouillon powder', 'dashi powder', 'mustard powder',
        'garlic powder', 'onion powder', 'ginger powder', 'curry powder', 'chili powder',
        'cocoa powder', 'baking powder', 'powdered sugar', 'powder gelatin', 'gelatin powder',
    ];
    $isSolidException = false;
    foreach ($solidExceptions as $ex) {
        if (str_contains($name, $ex)) {
            $isSolidException = true;
            break;
        }
    }

    if (!$isSolidException) {
        $liquidPattern = '/\b(water|broth|stock|oil|vinegar|sauce|wine|sake|mirin|milk|buttermilk|heavy cream|whipping cream|half[- ]and[- ]half|sour cream|cream|juice|jucie|extract|syrup|molasses|honey|mayo|mayonnaise|mustard|ketchup|catsup|dressing|yogurt|yoghurt|beer|cider|coffee|espresso|tea|liquor|brandy|rum|vodka|bourbon|whiskey|sherry|ponzu|dashi|tsuyu|liquid)\b/';
        if (preg_match($liquidPattern, $name) === 1) {
            return $fallbackDefault ? RYORIDB_DEFAULT_DRY_DENSITY : null;
        }
    }

    // Ordered most-specific to most-general (grams per mL)
    $densities = [
        // Flours & starches
        'cake flour'        => 0.4818, // 114 g / cup
        'pastry flour'      => 0.4480, // 106 g / cup
        'bread flour'       => 0.5368, // 127 g / cup
        'whole wheat flour' => 0.5072, // 120 g / cup
        'almond flour'      => 0.4058, // 96 g / cup
        'coconut flour'     => 0.5410, // 128 g / cup
        'rice flour'        => 0.6678, // 158 g / cup
        'mochiko'           => 0.6678,
        'rye flour'         => 0.4311, // 102 g / cup
        'kinako'            => 0.4400,
        'cornmeal'          => 0.6002, // 142 g / cup
        'polenta'           => 0.6002,
        'cornstarch'        => 0.5410, // 128 g / cup
        'corn starch'       => 0.5410,
        'katakuriko'        => 0.5410,
        'potato starch'     => 0.5410,
        'tapioca starch'    => 0.5072,
        'arrowroot'         => 0.5410,
        'flour'             => 0.5072, // 120 g / cup (all-purpose)

        // Sugars
        'powdered sugar'    => 0.4818, // 114 g / cup
        'confectioners'     => 0.4818,
        'icing sugar'       => 0.4818,
        'brown sugar'       => 0.9003, // 213 g / cup packed
        'turbinado'         => 0.8453,
        'demerara'          => 0.8453,
        'sugar'             => 0.8453, // 200 g / cup granulated

        // Solid fats, nut butters & dairy solids (checked before 'salt' so 'unsalted/salted butter' never hits 'salt')
        'unsalted butter'   => 0.9595, // 227 g / cup, 14.2 g / tbsp
        'salted butter'     => 0.9595,
        'peanut butter'     => 1.0905, // 258 g / cup
        'almond butter'     => 1.0567,
        'cashew butter'     => 1.0567,
        'butter'            => 0.9595,
        'margarine'         => 0.9595,
        'ghee'              => 0.8876,
        'shortening'        => 0.8665,
        'lard'              => 0.8665,
        'cream cheese'      => 0.9595,
        'parmesan'          => 0.4227, // 100 g / cup grated
        'pecorino'          => 0.4227,
        'cheese'            => 0.4776, // 113 g / cup shredded
        'tomato paste'      => 1.1074, // 16.4 g / tbsp
        'miso'              => 1.1412, // 17 g / tbsp
        'gochujang'         => 1.1412,
        'doubanjiang'       => 1.1412,
        'curry paste'       => 1.1000,
        'tahini'            => 1.0144,

        // Salts, leaveners & gelling agents
        'diamond crystal'   => 0.5750, // ~2.8 g / tsp
        'kosher salt'       => 0.6087, // ~3.0 g / tsp
        'flaky salt'        => 0.5072,
        'maldon'            => 0.5072,
        'sea salt'          => 1.0144, // ~5.0 g / tsp
        'table salt'        => 1.2173, // 6.0 g / tsp
        'baking powder'     => 0.9738, // 4.8 g / tsp
        'baking soda'       => 0.9333, // 4.6 g / tsp
        'cream of tartar'   => 0.6289, // 3.1 g / tsp
        'yeast'             => 0.6289, // 3.1 g / tsp
        'gelatin'           => 0.6289, // 3.1 g / tsp
        'agar'              => 0.5500,
        'hondashi'          => 0.7500,
        'dashi powder'      => 0.7500,
        'bouillon'          => 0.7500,
        'msg'               => 0.8115, // 4.0 g / tsp
        'ajinomoto'         => 0.8115,

        // Spices, peppers & dried herbs
        'peppercorn'        => 0.4869, // ~2.4 g / tsp
        'black pepper'      => 0.4565, // ~2.25 g / tsp
        'white pepper'      => 0.4869,
        'cayenne'           => 0.3652,
        'paprika'           => 0.4666, // 2.3 g / tsp
        'shichimi'          => 0.4600,
        'togarashi'         => 0.4600,
        'sansho'            => 0.4200,
        'chili powder'      => 0.5275, // 2.6 g / tsp
        'curry powder'      => 0.4261, // 2.1 g / tsp
        'garam masala'      => 0.4261,
        'cumin'             => 0.4261,
        'coriander'         => 0.3652,
        'turmeric'          => 0.6087, // 3.0 g / tsp
        'cinnamon'          => 0.5275, // 2.6 g / tsp
        'nutmeg'            => 0.4463,
        'ginger powder'     => 0.3652,
        'ground ginger'     => 0.3652,
        'garlic powder'     => 0.6289, // 3.1 g / tsp
        'onion powder'      => 0.4869, // 2.4 g / tsp
        'mustard powder'    => 0.4058,
        'cardamom'          => 0.4058,
        'allspice'          => 0.4058,
        'five spice'        => 0.4400,
        'matcha'            => 0.4500,
        'red pepper flakes' => 0.3652,
        'crushed red pepper'=> 0.3652,
        'furikake'          => 0.5000,
        'sesame seeds'      => 0.6087,
        'dried '            => 0.3043, // ~1.5 g / tsp
        'oregano'           => 0.2435,
        'basil'             => 0.2435,
        'thyme'             => 0.2840,
        'rosemary'          => 0.2435,
        'parsley'           => 0.2029,
        'sage'              => 0.2029,
        'dill'              => 0.2435,
        'marjoram'          => 0.2029,
        'tarragon'          => 0.2029,

        // Pasta, rice, grains & crumbs
        'panko'             => 0.2536, // 60 g / cup
        'breadcrumb'        => 0.4565, // 108 g / cup
        'bread crumb'       => 0.4565,
        'macaroni'          => 0.4438, // 105 g / cup uncooked
        'penne'             => 0.4227,
        'rotini'            => 0.4227,
        'fusilli'           => 0.4227,
        'orzo'              => 0.7608, // 180 g / cup
        'pasta'             => 0.4438,
        'rolled oats'       => 0.3804, // 90 g / cup
        'oats'              => 0.3804,
        'oatmeal'           => 0.3804,
        'quinoa'            => 0.7185, // 170 g / cup
        'couscous'          => 0.7312, // 173 g / cup
        'barley'            => 0.8453,
        'lentil'            => 0.8115,
        'chickpea'          => 0.8031,
        'rice'              => 0.8031, // 190 g / cup uncooked

        // Baking extras & nuts
        'cocoa'             => 0.3550, // 84 g / cup
        'chocolate chip'    => 0.7185, // 170 g / cup
        'coconut'           => 0.3593,
        'raisin'            => 0.6340,
        'cranberr'          => 0.5072,
        'walnut'            => 0.4818,
        'pecan'             => 0.4818,
        'almond'            => 0.6002,
        'peanut'            => 0.6171,
        'cashew'            => 0.5495,
        'pistachio'         => 0.5283,
        'pine nut'          => 0.5706,
        'powder'            => 0.5500, // Generic dry powder catch-all
    ];

    foreach ($densities as $needle => $density) {
        if (str_contains($name, $needle)) {
            return $density;
        }
    }

    // Word-boundary match for plain 'salt' so 'unsalted ...' never matches it
    if (preg_match('/\bsalt\b/', $name) === 1) {
        return 1.2173; // 6.0 g / tsp table salt
    }

    return $fallbackDefault ? RYORIDB_DEFAULT_DRY_DENSITY : null;
}

/**
 * Convert a submitted ingredient quantity & unit to canonical metric storage.
 *
 * For US volume units (cup, tbsp, tsp):
 *   - 'auto': converts recognized dry goods to grams (g) while keeping unit_id 2/3/4
 *             so recipe.php displays the original US volume (cup/tbsp/tsp) in furigana!
 *   - 'dry':  forces conversion to grams (g) using exact density or default dry density.
 *   - 'liquid': forces conversion to milliliters (mL).
 */
function ryoridb_convert_ingredient(
    string $name,
    float $qty,
    string $display,
    ?int $unitVal,
    string $mode = 'auto'
): array {
    $key = strtolower(rtrim(str_replace(' ', '', $display), '.'));
    $volUnits   = ryoridb_us_volume_units();
    $otherUnits = ryoridb_us_other_units();
    $metricMap  = ryoridb_metric_scale();

    if (isset($volUnits[$key])) {
        $ml = $qty * $volUnits[$key]['ml'];
        $defaultUnitId = $volUnits[$key]['unit_id'];

        $density = null;
        if ($mode === 'dry') {
            $density = ryoridb_dry_density($name, true);
        } elseif ($mode !== 'liquid') {
            $density = ryoridb_dry_density($name, false);
        }

        if ($density !== null) {
            $qty     = round($ml * $density, 3);
            $display = 'g';
        } else {
            $qty     = round($ml, 3);
            $display = 'mL';
        }

        if ($unitVal === null) {
            $unitVal = $defaultUnitId;
        }
    } elseif (isset($otherUnits[$key])) {
        $qty     = round($qty * $otherUnits[$key]['factor'], 3);
        $display = $otherUnits[$key]['display'];
        if ($unitVal === null) {
            $unitVal = $otherUnits[$key]['unit_id'];
        }
    } elseif (isset($metricMap[$key])) {
        $qty     = round($qty * $metricMap[$key]['factor'], 3);
        $display = $metricMap[$key]['display'];
        if ($unitVal === null) {
            $unitVal = $metricMap[$key]['default_unit_id'];
        }
    } elseif ($key === 'ml' && $mode === 'dry') {
        // Allow explicitly converting an existing mL dry row to g when editing
        $density = ryoridb_dry_density($name, true);
        $qty     = round($qty * $density, 3);
        $display = 'g';
    } elseif ($key === 'g' && $mode === 'liquid' && in_array($unitVal, [2, 3, 4], true)) {
        // Allow reverting a dry-gram row with volume furigana back to mL
        $density = ryoridb_dry_density($name, true);
        $qty     = round($qty / $density, 3);
        $display = 'mL';
    }

    return [
        'qty'     => $qty,
        'display' => $display,
        'unit_id' => $unitVal,
    ];
}

/**
 * Format a cooking volume value nicely with common kitchen fractions (1/4, 1/3, 1/2, 2/3, 3/4).
 */
function ryoridb_format_us_volume(float $val, float $roundInc): string
{
    if ($val <= 0) {
        return '0';
    }
    $whole = (int)floor($val);
    $frac  = $val - $whole;

    $candidates = [
        [0.0,       ''],
        [0.25,      '1/4'],
        [1.0 / 3.0, '1/3'],
        [0.5,       '1/2'],
        [2.0 / 3.0, '2/3'],
        [0.75,      '3/4'],
        [1.0,       '__NEXT__'],
    ];

    // If increment is 0.5 (e.g. tbsp), keep quarters/thirds only when very small (< 1)
    if ($roundInc >= 0.5 && $whole >= 1) {
        $candidates = [
            [0.0,  ''],
            [0.5,  '1/2'],
            [1.0,  '__NEXT__'],
        ];
    }

    $bestDiff = INF;
    $bestLabel = '';
    foreach ($candidates as [$target, $label]) {
        $diff = abs($frac - $target);
        if ($diff < $bestDiff) {
            $bestDiff = $diff;
            $bestLabel = $label;
        }
    }

    if ($bestLabel === '__NEXT__') {
        $whole++;
        $bestLabel = '';
    }

    if ($whole === 0 && $bestLabel === '') {
        // Tiny pinch (< 0.125 tsp/cup) — show rounded decimal instead of 0
        $small = rtrim(rtrim(number_format($val, 2, '.', ''), '0'), '.');
        return $small === '0' ? '< 1/8' : $small;
    }

    if ($whole > 0 && $bestLabel !== '') {
        return $whole . ' ' . $bestLabel;
    }
    return $bestLabel !== '' ? $bestLabel : (string)$whole;
}

/**
 * Compute US furigana text for recipe.php, properly converting dry grams back into
 * original US volume units (cup / tbsp / tsp) when unit_id is a volume unit.
 */
function ryoridb_format_us_furigana(
    float $scaledMetric,
    string $metricDisplay,
    string $ingredientName,
    ?string $usCode,
    ?float $toUsFactor,
    ?float $roundInc
): ?string {
    $usCode = trim((string)($usCode ?? ''));
    if ($usCode === '' || $toUsFactor === null || $toUsFactor <= 0) {
        return null;
    }

    $isVolumeCode = in_array(strtolower($usCode), ['cup', 'tsp', 'tbsp'], true);
    $isGramDisplay = strtolower(trim($metricDisplay)) === 'g';

    if ($isGramDisplay && $isVolumeCode) {
        $density = ryoridb_dry_density($ingredientName, true);
        $mlEquiv = $scaledMetric / $density;
        $rawUs   = $mlEquiv * $toUsFactor;
    } else {
        $rawUs = $scaledMetric * $toUsFactor;
    }

    $inc = ($roundInc !== null && $roundInc > 0) ? $roundInc : 0.25;
    if ($isVolumeCode) {
        return ryoridb_format_us_volume($rawUs, $inc) . ' ' . $usCode;
    }

    $rounded = round(round($rawUs / $inc) * $inc, 2);
    $formatted = rtrim(rtrim(number_format($rounded, 2, '.', ''), '0'), '.');
    return $formatted . ' ' . $usCode;
}
