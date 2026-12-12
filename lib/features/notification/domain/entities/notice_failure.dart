/// Domain level failure. The UI only shows friendly, localised text for it,
/// never the raw error.
class NoticeFailure implements Exception {
  const NoticeFailure(this.message);
  final String message;

  @override
  String toString() => 'NoticeFailure($message)';
}
