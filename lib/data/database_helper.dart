import 'package:hive_flutter/hive_flutter.dart';
import '../models/stitch.dart';
import '../models/pattern.dart';
import '../models/yarn_type.dart';
import '../models/user_progress.dart';

class DatabaseHelper {
  static const String stitchesBoxName = 'stitches';
  static const String patternsBoxName = 'patterns';
  static const String yarnTypesBoxName = 'yarn_types';
  static const String progressBoxName = 'user_progress';

  static Future<void> initDatabase() async {
    await Hive.initFlutter();

    // Open boxes
    await Hive.openBox(stitchesBoxName);
    await Hive.openBox(patternsBoxName);
    await Hive.openBox(yarnTypesBoxName);
    await Hive.openBox(progressBoxName);

    // Seed data if empty
    await _seedIfNeeded();
  }

  static Future<void> _seedIfNeeded() async {
    final stitchesBox = Hive.box(stitchesBoxName);
    final patternsBox = Hive.box(patternsBoxName);
    final yarnTypesBox = Hive.box(yarnTypesBoxName);
    final progressBox = Hive.box(progressBoxName);

    // 1. Seed Stitches (10 Sample Stitches)
    if (stitchesBox.isEmpty) {
      final sampleStitches = [
        Stitch(
          name: 'Chain Stitch (ch)',
          difficulty: 'Beginner',
          category: 'Basics',
          steps: [
            'Make a slipknot and place it on your crochet hook.',
            'Yarn over (wrap yarn from back to front over the hook).',
            'Pull the hook through the slipknot loop to form your first chain.',
            'Repeat to achieve the desired number of chains.'
          ],
          mediaReferences: ['assets/images/chain_stitch.png'],
        ),
        Stitch(
          name: 'Single Crochet (sc)',
          difficulty: 'Beginner',
          category: 'Basics',
          steps: [
            'Insert hook into the next stitch from front to back.',
            'Yarn over and pull the hook back through the stitch (2 loops on hook).',
            'Yarn over once more and pull through both loops on the hook.'
          ],
          mediaReferences: ['assets/images/single_crochet.png'],
        ),
        Stitch(
          name: 'Half Double Crochet (hdc)',
          difficulty: 'Intermediate',
          category: 'Basics',
          steps: [
            'Yarn over and insert the hook into the next stitch.',
            'Yarn over and pull through the stitch (3 loops on hook).',
            'Yarn over and pull through all 3 loops on the hook.'
          ],
          mediaReferences: ['assets/images/hdc.png'],
        ),
        Stitch(
          name: 'Double Crochet (dc)',
          difficulty: 'Intermediate',
          category: 'Basics',
          steps: [
            'Yarn over and insert the hook into the next stitch.',
            'Yarn over and pull through the stitch (3 loops on hook).',
            'Yarn over and pull through the first 2 loops (2 loops remaining).',
            'Yarn over and pull through the remaining 2 loops.'
          ],
          mediaReferences: ['assets/images/double_crochet.png'],
        ),
        Stitch(
          name: 'Treble Crochet (tr)',
          difficulty: 'Advanced',
          category: 'Decorative',
          steps: [
            'Yarn over twice and insert the hook into the next stitch.',
            'Yarn over and pull through (4 loops on hook).',
            'Yarn over and pull through 2 loops (3 remaining).',
            'Yarn over and pull through 2 loops (2 remaining).',
            'Yarn over and pull through the final 2 loops.'
          ],
          mediaReferences: ['assets/images/treble_crochet.png'],
        ),
        Stitch(
          name: 'Slip Stitch (sl st)',
          difficulty: 'Beginner',
          category: 'Basics',
          steps: [
            'Insert hook into the specified stitch.',
            'Yarn over and pull through both the stitch and the existing loop on hook.'
          ],
          mediaReferences: ['assets/images/slip_stitch.png'],
        ),
        Stitch(
          name: 'Magic Ring / Loop (mr)',
          difficulty: 'Beginner',
          category: 'Basics',
          steps: [
            'Wrap the yarn around your fingers to create a loop crossing over.',
            'Insert the hook under the loop, grab the yarn, and pull it under.',
            'Yarn over and pull through to make a securing chain.',
            'Work stitches directly into the ring and pull the tail to close tight.'
          ],
          mediaReferences: ['assets/images/magic_ring.png'],
        ),
        Stitch(
          name: 'Popcorn Stitch (pc)',
          difficulty: 'Advanced',
          category: 'Decorative',
          steps: [
            'Work 5 double crochets into the exact same stitch.',
            'Drop the loop from your hook and insert hook under both loops of the first double crochet.',
            'Grab the dropped loop and pull it through the first double crochet to cluster them.',
            'Chain 1 to secure the popcorn stitch.'
          ],
          mediaReferences: ['assets/images/popcorn_stitch.png'],
        ),
        Stitch(
          name: 'Shell Stitch',
          difficulty: 'Intermediate',
          category: 'Decorative',
          steps: [
            'Skip next 2 stitches.',
            'Work 5 double crochets in the next stitch.',
            'Skip next 2 stitches and single crochet in the next stitch to secure the shell.'
          ],
          mediaReferences: ['assets/images/shell_stitch.png'],
        ),
        Stitch(
          name: 'Waffle Stitch',
          difficulty: 'Intermediate',
          category: 'Texture',
          steps: [
            'Work a row of double crochets.',
            'In the next row, alternate working 1 regular double crochet and 2 front-post double crochets.',
            'Repeat this texture to achieve a beautifully thick waffle pattern.'
          ],
          mediaReferences: ['assets/images/waffle_stitch.png'],
        )
      ];

      for (var s in sampleStitches) {
        await stitchesBox.add(s.toMap());
      }
    }

    // 2. Seed Patterns (5 Sample Patterns)
    if (patternsBox.isEmpty) {
      final samplePatterns = [
        Pattern(
          name: 'Meadow Mist Jersey',
          category: 'Garment (Jersey)',
          difficulty: 'Intermediate',
          timeEstimate: '12-15 hours',
          yarnRequirements: 'Soft Organic Cotton (DK weight)',
          instructions: [
            'Cast on / Foundation Chain: Ch 84, join with slip stitch.',
            'Ribbed Hem: Work 6 rows of alternating front-post and back-post hdc.',
            'Body: Work in double crochet stitch for 42 rows to reach armholes.',
            'Sleeves: Create left and right sleeves by tapering dc rows up to cuffs.',
            'Assembly: Seam shoulders and attach sleeves using a tapestry needle.'
          ],
        ),
        Pattern(
          name: 'Heirloom Baby Blanket',
          category: 'Blanket',
          difficulty: 'Beginner Friendly',
          timeEstimate: '8-10 hours',
          yarnRequirements: 'Graceful Bamboo Blend',
          instructions: [
            'Foundation: Ch 120.',
            'Row 1-80: Work half double crochet (hdc) across each row, chain 2 and turn.',
            'Border: Work shell stitches all around the edge of the blanket for a soft finish.'
          ],
        ),
        Pattern(
          name: 'Classic Cable Cardigan',
          category: 'Garment (Sweater)',
          difficulty: 'Advanced',
          timeEstimate: '20-25 hours',
          yarnRequirements: 'Warm Alpaca/Wool Yarn',
          instructions: [
            'Back Panel: Ch 90, work in ribbing and then establish cable stitch sequences.',
            'Front Panels: Create left and right panels with cable stitch borders.',
            'Sleeves: Work in round using front-post stitches to mimic knit cables.',
            'Finishing: Block the pieces to match schematic and sew with invisible mattress stitch.'
          ],
        ),
        Pattern(
          name: 'Spring Rose Skirt',
          category: 'Garment (Skirt)',
          difficulty: 'Intermediate',
          timeEstimate: '15-18 hours',
          yarnRequirements: 'Fine Linen Thread',
          instructions: [
            'Waistband: Start from the waist working tight sc rows around elastic band.',
            'Skirt Flare: Work Shell Stitches, gradually increasing the hook size to widen flare.',
            'Lace Hem: Finish with trebles and picot stitches for an elegant drape.'
          ],
        ),
        Pattern(
          name: 'Cozy Cable Headband',
          category: 'Accessory',
          difficulty: 'Beginner',
          timeEstimate: '2-3 hours',
          yarnRequirements: 'Chunky Merino Wool',
          instructions: [
            'Foundation: Ch 15.',
            'Row 1-50: Alternate rows of front-post double crochet and back-post double crochet.',
            'Finishing: Twist the ends together and sew them clean with a simple slip stitch seam.'
          ],
        ),
      ];

      for (var p in samplePatterns) {
        await patternsBox.add(p.toMap());
      }
    }

    // 3. Seed Yarn Types
    if (yarnTypesBox.isEmpty) {
      final sampleYarns = [
        YarnType(
          name: 'Soft Organic Cotton',
          weight: 'DK (Double Knitting)',
          textureDescription: 'Smooth, durable, and highly breathable combed plant fibers.',
          feelTags: ['breathable', 'combed', 'lightweight', 'smooth'],
          suitableSeasons: ['Spring', 'Summer'],
          commonUses: ['Summer Jerseys', 'Baby Clothes', 'Table Runners'],
        ),
        YarnType(
          name: 'Graceful Bamboo Blend',
          weight: 'Sport Weight',
          textureDescription: 'Extra silky feel with a soft sheen and elegant drape.',
          feelTags: ['silky', 'cooling', 'luxurious', 'lustrous'],
          suitableSeasons: ['Spring', 'Autumn'],
          commonUses: ['Baby Blankets', 'Lace Shawls', 'Dresses'],
        ),
        YarnType(
          name: 'Warm Alpaca/Wool Yarn',
          weight: 'Chunky / Bulky',
          textureDescription: 'Highly insulating, fluffy, pillowy wool with a gentle squish.',
          feelTags: ['warm', 'fluffy', 'cozy', 'squishy'],
          suitableSeasons: ['Winter', 'Late Autumn'],
          commonUses: ['Cardigans', 'Winter Scarves', 'Thick Blankets'],
        ),
        YarnType(
          name: 'Fine Linen Thread',
          weight: 'Lace Weight',
          textureDescription: 'Crisp plant thread that softens beautifully after washing.',
          feelTags: ['crisp', 'breathable', 'structured', 'drape'],
          suitableSeasons: ['Summer'],
          commonUses: ['Lace Skirts', 'Market Bags', 'Coasters'],
        )
      ];

      for (var y in sampleYarns) {
        await yarnTypesBox.add(y.toMap());
      }
    }

    // 4. Seed User Progress if empty
    if (progressBox.isEmpty) {
      final defaultProgress = UserProgress(
        completedStitches: ['Chain Stitch (ch)', 'Single Crochet (sc)'],
        savedPatterns: ['Meadow Mist Jersey'],
        currentLesson: 'Double Crochet Stitch (dc)',
      );
      await progressBox.put('current', defaultProgress.toMap());
    }
  }

  // Helper getters
  static List<Stitch> getStitches() {
    final box = Hive.box(stitchesBoxName);
    return box.values.map((e) => Stitch.fromMap(Map<dynamic, dynamic>.from(e as Map))).toList();
  }

  static List<Pattern> getPatterns() {
    final box = Hive.box(patternsBoxName);
    return box.values.map((e) => Pattern.fromMap(Map<dynamic, dynamic>.from(e as Map))).toList();
  }

  static List<YarnType> getYarnTypes() {
    final box = Hive.box(yarnTypesBoxName);
    return box.values.map((e) => YarnType.fromMap(Map<dynamic, dynamic>.from(e as Map))).toList();
  }

  static UserProgress getProgress() {
    final box = Hive.box(progressBoxName);
    final data = box.get('current');
    if (data == null) {
      return UserProgress(
        completedStitches: [],
        savedPatterns: [],
        currentLesson: 'Chain Stitch (ch)',
      );
    }
    return UserProgress.fromMap(Map<dynamic, dynamic>.from(data as Map));
  }

  static Future<void> saveProgress(UserProgress progress) async {
    final box = Hive.box(progressBoxName);
    await box.put('current', progress.toMap());
  }
}
