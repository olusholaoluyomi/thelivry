import 'dart:convert';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:thelivry_mobile_app/generated/chat/queries.gql.dart';

// Type aliases to your generated types for brevity
typedef DM = Query$GetUserDeliveryDms$getUserDeliveryDms;
typedef ChatMessage = Query$GetMessageByDm$getMessageByDm;

class ChatDb {
  ChatDb(this.fileName);
  final String fileName;

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    final path = p.join(await getDatabasesPath(), fileName);
    _db = await openDatabase(
      path,
      version: 2,
      onCreate: (d, v) async {
        await d.execute('''
          CREATE TABLE dms(
            id TEXT PRIMARY KEY,
            type TEXT,
            createdAt TEXT,
            updatedAt TEXT,
            delivery TEXT,          -- JSON string
            participants TEXT,      -- JSON array string
            lastMessage TEXT        -- JSON string (ChatMessage)
          )
        ''');
        await d.execute(
            'CREATE INDEX IF NOT EXISTS idx_dms_updated ON dms(updatedAt DESC)');
        await d.execute('''
          CREATE TABLE messages(
            id TEXT PRIMARY KEY,
            dmId TEXT,
            message TEXT,
            attachment TEXT,        -- JSON string
            sender TEXT,            -- JSON string
            readIds TEXT,           -- JSON array string
            createdAt TEXT,
            updatedAt TEXT
          )
        ''');
        await d.execute(
            'CREATE INDEX IF NOT EXISTS idx_messages_dm ON messages(dmId, createdAt)');
      },
      onUpgrade: (d, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          // Add new columns introduced in v2
          await d.execute('ALTER TABLE dms ADD COLUMN lastMessage TEXT');
          await d.execute('ALTER TABLE messages ADD COLUMN readIds TEXT');
          // Recreate indexes defensively
          await d.execute(
              'CREATE INDEX IF NOT EXISTS idx_dms_updated ON dms(updatedAt DESC)');
          await d.execute(
              'CREATE INDEX IF NOT EXISTS idx_messages_dm ON messages(dmId, createdAt)');
        }
      },
    );
    return _db!;
  }

  Future<void> close() async {
    final d = _db;
    _db = null;
    if (d != null && d.isOpen) {
      await d.close();
    }
  }

  // ------- DM helpers -------
  Future<void> upsertDms(List<DM> dms) async {
    if (dms.isEmpty) return;
    final d = await db;
    final batch = d.batch();
    for (final dm in dms) {
      batch.insert(
        'dms',
        _dmToRow(dm),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<void> upsertDm(DM dm) async {
    final d = await db;
    await d.insert(
      'dms',
      _dmToRow(dm),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<DM>> getDms({required int limit, required int page}) async {
    final d = await db;
    final offset = ((page <= 1 ? 0 : (page - 1)) * limit);
    final rows = await d.query(
      'dms',
      orderBy: 'updatedAt DESC',
      limit: limit,
      offset: offset,
    );

    return rows.map(_rowToDm).toList();
  }

  // ------- Message helpers -------
  // Single message upsert (keep this for realtime inserts)
  Future<void> upsertMessage(String dmId, ChatMessage m) async {
    final d = await db;
    await d.insert(
      'messages',
      _messageToRow(dmId, m),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> upsertMessages(String dmId, List<ChatMessage> msgs) async {
    if (msgs.isEmpty) return;
    final d = await db;
    final batch = d.batch();
    for (final m in msgs) {
      batch.insert(
        'messages',
        _messageToRow(dmId, m),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  // Paged messages: newest-first in SQL, returned ascending for UI
  Future<List<ChatMessage>> getMessagesPage(
    String dmId, {
    required int limit,
    required int page, // 1-based
  }) async {
    final d = await db;
    final offset = ((page <= 1 ? 0 : (page - 1)) * limit);
    final rows = await d.query(
      'messages',
      where: 'dmId = ?',
      whereArgs: [dmId],
      orderBy: 'createdAt DESC',
      limit: limit,
      offset: offset,
    );
    final desc = rows.map(_rowToMessage).toList();
    return desc.reversed.toList(); // ascending for UI rendering
  }

  // Update the existing row for a message (no dmId needed)
  Future<int> updateMessageById(ChatMessage m) async {
    final d = await db;
    final values = <String, Object?>{
      'message': m.message,
      'attachment':
          m.attachment == null ? null : jsonEncode(m.attachment!.toJson()),
      'sender': jsonEncode(m.sender.toJson()),
      'readIds': m.readIds == null ? null : jsonEncode(m.readIds),
      'createdAt': m.createdAt.toString(),
      'updatedAt': m.updatedAt.toString(),
    };
    return d.update(
      'messages',
      values,
      where: 'id = ?',
      whereArgs: [m.id],
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  // ------- Row mappers -------
  Map<String, Object?> _dmToRow(DM dm) => {
        'id': dm.id,
        'type': dm.type,
        'createdAt': dm.createdAt.toString(),
        'updatedAt': dm.updatedAt.toString(),
        'delivery':
            dm.delivery == null ? null : jsonEncode(dm.delivery!.toJson()),
        'participants':
            jsonEncode(dm.participants.map((e) => e.toJson()).toList()),
        'lastMessage': dm.lastMessage == null
            ? null
            : jsonEncode(dm.lastMessage!.toJson()),
      };

  DM _rowToDm(Map<String, Object?> row) {
    final deliveryRaw = row['delivery'] as String?;
    final participantsRaw = row['participants'] as String?;
    final lastMessageRaw = row['lastMessage'] as String?;
    final lastMessageJson = (lastMessageRaw == null || lastMessageRaw == 'null')
        ? null
        : jsonDecode(lastMessageRaw);
    return DM.fromJson({
      'id': row['id'],
      'type': row['type'],
      'createdAt': row['createdAt'],
      'updatedAt': row['updatedAt'],
      'delivery': deliveryRaw == null ? null : jsonDecode(deliveryRaw),
      'participants':
          participantsRaw == null ? [] : (jsonDecode(participantsRaw) as List),
      'lastMessage': lastMessageJson,
    });
  }

  Map<String, Object?> _messageToRow(String dmId, ChatMessage m) => {
        'id': m.id,
        'dmId': dmId,
        'message': m.message,
        'attachment':
            m.attachment == null ? null : jsonEncode(m.attachment!.toJson()),
        'sender': jsonEncode(m.sender.toJson()),
        'readIds': m.readIds == null ? null : jsonEncode(m.readIds),
        'createdAt': m.createdAt.toString(),
        'updatedAt': m.updatedAt.toString(),
      };

  ChatMessage _rowToMessage(Map<String, Object?> row) {
    final attachmentRaw = row['attachment'] as String?;
    final senderRaw = row['sender'] as String?;
    final readIdsRaw = row['readIds'] as String?;
    return ChatMessage.fromJson({
      'id': row['id'],
      'message': row['message'],
      'attachment': attachmentRaw == null ? null : jsonDecode(attachmentRaw),
      'sender': senderRaw == null ? null : jsonDecode(senderRaw),
      'readIds': readIdsRaw == null ? [] : (jsonDecode(readIdsRaw) as List),
      'createdAt': row['createdAt'],
      'updatedAt': row['updatedAt'],
    });
  }
}
