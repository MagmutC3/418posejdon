import '../../core/domain/models.dart';

/// Matches owner-given fish names to the fish on one video frame.
///
/// Camera tracks are numbered per frame, not real identities, so the k-th
/// detected fish of a species gets the k-th name of that species from the
/// stock list. With identical-looking fish this is a best effort, not a
/// recognised individual.
Map<String, String> fishNamesForFrame(
  List<VideoFrameDetection> detections,
  List<TankInhabitant> inhabitants,
) {
  final namesBySpecies = <String, List<String?>>{};
  for (final inh in inhabitants) {
    final list = namesBySpecies.putIfAbsent(inh.speciesId, () => []);
    for (var i = 0; i < inh.quantity; i++) {
      list.add(inh.nameAt(i));
    }
  }
  final seen = <String, int>{};
  final out = <String, String>{};
  for (final d in detections) {
    final k = seen.update(d.speciesId, (v) => v + 1, ifAbsent: () => 0);
    final names = namesBySpecies[d.speciesId];
    final name = names != null && k < names.length ? names[k] : null;
    if (name != null) out[d.trackId] = name;
  }
  return out;
}

/// The stock entry and index within it that the k-th detected fish of its
/// species maps to (same matching as [fishNamesForFrame]), or null when the
/// species is not in the stock list or more fish are seen than recorded.
(TankInhabitant, int)? stockSlotFor(
  VideoFrameDetection detection,
  List<VideoFrameDetection> detections,
  List<TankInhabitant> inhabitants,
) {
  var k = 0;
  for (final d in detections) {
    if (d.trackId == detection.trackId) break;
    if (d.speciesId == detection.speciesId) k++;
  }
  for (final inh in inhabitants.where((i) => i.speciesId == detection.speciesId)) {
    if (k < inh.quantity) return (inh, k);
    k -= inh.quantity;
  }
  return null;
}
