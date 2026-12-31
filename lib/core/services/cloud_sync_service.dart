class CloudBackupStatus {
  final bool isSignedIn;
  final String? userEmail;
  final DateTime? lastBackupAt;

  const CloudBackupStatus({
    this.isSignedIn = false,
    this.userEmail,
    this.lastBackupAt,
  });
}

/// Optional Firebase-ready auth & cloud backup service.
/// Users can stay in offline guest mode with zero compulsory registration.
class CloudSyncService {
  CloudSyncService._();

  static final CloudSyncService instance = CloudSyncService._();

  CloudBackupStatus _status = const CloudBackupStatus();
  CloudBackupStatus get status => _status;

  Future<CloudBackupStatus> signInWithEmail(String email) async {
    _status = CloudBackupStatus(
      isSignedIn: true,
      userEmail: email.trim(),
      lastBackupAt: _status.lastBackupAt,
    );
    return _status;
  }

  Future<CloudBackupStatus> signOut() async {
    _status = const CloudBackupStatus();
    return _status;
  }

  Future<CloudBackupStatus> backupNow() async {
    if (!_status.isSignedIn) return _status;
    _status = CloudBackupStatus(
      isSignedIn: true,
      userEmail: _status.userEmail,
      lastBackupAt: DateTime.now(),
    );
    return _status;
  }
}
