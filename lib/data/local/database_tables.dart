// FILÉVA – Schéma SQLite (Drift) – version 1
// ------------------------------------------------------------
// Conventions
//  • Dates : DateTime UTC. Les "jours calendaires" (commande, essayage,
//    livraison) sont aussi stockés en texte 'YYYY-MM-DD' (…Day) pour que le
//    calendrier ne dépende jamais du fuseau horaire.
//  • Montants : entiers (unité mineure de la devise ; FCFA = 1 unité).
//  • Entités synchronisées : pas de contrainte FOREIGN KEY SQL (la synchro peut
//    appliquer un enfant avant son parent) ; l'intégrité est assurée par les
//    repositories + index. Les tables enfants non synchronisées (champs de
//    gabarit, valeurs de mesures) utilisent de vraies clés étrangères CASCADE.
//  • Les valeurs "énumérées" sont du texte ; les valeurs permises sont dans
//    les commentaires et validées dans la couche Domain.

import 'package:drift/drift.dart';

// ============================================================
// Colonnes communes à toutes les entités synchronisées
// ============================================================
mixin SyncColumns on Table {
  /// UUID v4 généré sur l'appareil.
  TextColumn get id => text().withLength(min: 1, max: 36)();

  /// Atelier propriétaire (= uid Firebase en V1 ; prépare les employés).
  TextColumn get workshopId => text()();

  DateTimeColumn get createdAt => dateTime()();

  /// Horodatage SERVEUR Firestore (null tant que jamais synchronisé).
  DateTimeColumn get updatedAt => dateTime().nullable()();

  /// Dernière modification locale (aide à la résolution de conflits).
  DateTimeColumn get localUpdatedAt => dateTime()();

  /// null = actif ; date = dans la corbeille (suppression douce).
  DateTimeColumn get deletedAt => dateTime().nullable()();

  IntColumn get version => integer().withDefault(const Constant(1))();

  /// Appareil auteur de la dernière modification.
  TextColumn get deviceId => text()();

  /// synced | pendingCreate | pendingUpdate | pendingDelete | conflict | error
  TextColumn get syncStatus =>
      text().withDefault(const Constant('pendingCreate'))();

  @override
  Set<Column> get primaryKey => {id};
}

// ============================================================
// 1. Profil de l'atelier (id = uid Firebase)
// ============================================================
class Profiles extends Table with SyncColumns {
  TextColumn get ownerName => text()();
  TextColumn get workshopName => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get logoLocalPath => text().nullable()();
  TextColumn get logoRemotePath => text().nullable()();
  TextColumn get currency => text().withDefault(const Constant('XAF'))();
  TextColumn get defaultUnit => text().withDefault(const Constant('cm'))(); // cm | in
}

// ============================================================
// 2. Clients
// ============================================================
@TableIndex(name: 'idx_clients_name', columns: {#fullName})
@TableIndex(name: 'idx_clients_deleted', columns: {#deletedAt})
class Clients extends Table with SyncColumns {
  TextColumn get fullName => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get whatsapp => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get notes => text().nullable()();

  /// Facultatif : 'YYYY-MM-DD'.
  TextColumn get birthDay => text().nullable()();

  /// Facultatif : photo ajoutée par le professionnel s'il le souhaite (≤ 5 Mo).
  TextColumn get photoLocalPath => text().nullable()();
  TextColumn get photoRemotePath => text().nullable()(); // users/{uid}/clients/{id}.jpg
  /// pendingUpload | uploaded | failed (null = pas de photo)
  TextColumn get photoUploadStatus => text().nullable()();
}

// ============================================================
// 3. Catégories et types de vêtements
//    Catégories = 3 lignes fixes semées au 1er lancement avec des id
//    déterministes ('cat_women', 'cat_men', 'cat_child') : aucun doublon
//    possible entre appareils.
// ============================================================
class GarmentCategories extends Table with SyncColumns {
  TextColumn get key => text()(); // women | men | child
  TextColumn get label => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

@TableIndex(name: 'idx_garment_types_cat', columns: {#categoryId})
class GarmentTypes extends Table with SyncColumns {
  TextColumn get categoryId => text()();
  TextColumn get name => text()(); // « Robe », « Kaba », « Boubou », libre
  TextColumn get childGender => text().nullable()(); // boy | girl (catégorie enfant)
  BoolColumn get isCustom => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

// ============================================================
// 4. Gabarits de mesures (le professionnel crée ses propres champs)
// ============================================================
@TableIndex(name: 'idx_templates_type', columns: {#garmentTypeId})
class MeasurementTemplates extends Table with SyncColumns {
  TextColumn get garmentTypeId => text()();
  TextColumn get name => text()();
  TextColumn get unit => text().withDefault(const Constant('cm'))(); // cm | in
  TextColumn get note => text().nullable()();
  TextColumn get schemaImageLocalPath => text().nullable()();
  TextColumn get schemaImageRemotePath => text().nullable()();
  BoolColumn get isReusableModel => boolean().withDefault(const Constant(true))();
  TextColumn get duplicatedFromId => text().nullable()();
}

/// Enfant du gabarit : synchronisé À L'INTÉRIEUR du document du gabarit
/// (tableau `fields`). Pas de colonnes de synchro propres.
class MeasurementTemplateFields extends Table {
  TextColumn get id => text().withLength(min: 1, max: 36)();
  TextColumn get templateId =>
      text().references(MeasurementTemplates, #id, onDelete: KeyAction.cascade)();
  TextColumn get label => text()(); // libre, Unicode complet : « Carrure dos »
  TextColumn get abbreviation => text().nullable()(); // CD, PTR, TT, LR…
  TextColumn get symbol => text().nullable()(); // ↔ ↕ Ø ✂
  TextColumn get unit => text().nullable()(); // surcharge de l'unité du gabarit
  TextColumn get note => text().nullable()();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

// ============================================================
// 5. Mesures d'un client (avec copie figée des libellés)
// ============================================================
@TableIndex(name: 'idx_cm_client', columns: {#clientId, #takenAt})
@TableIndex(name: 'idx_cm_order', columns: {#orderId})
class ClientMeasurements extends Table with SyncColumns {
  TextColumn get clientId => text()();
  TextColumn get garmentTypeId => text()();
  TextColumn get templateId => text().nullable()(); // le gabarit peut disparaître
  TextColumn get orderId => text().nullable()();
  DateTimeColumn get takenAt => dateTime()();

  // Snapshot : modifier/supprimer le gabarit ne touche jamais l'historique.
  TextColumn get templateNameSnapshot => text()();
  TextColumn get garmentLabelSnapshot => text()();
  TextColumn get unitSnapshot => text()();

  TextColumn get notes => text().nullable()();

  /// En cas de vrai conflit : la copie « perdante » est conservée et pointe
  /// vers la mesure d'origine (l'utilisateur est averti, rien n'est écrasé).
  TextColumn get conflictOfId => text().nullable()();
}

/// Enfant de la mesure : synchronisé dans le tableau `values` du document.
class ClientMeasurementValues extends Table {
  TextColumn get id => text().withLength(min: 1, max: 36)();
  TextColumn get measurementId =>
      text().references(ClientMeasurements, #id, onDelete: KeyAction.cascade)();
  TextColumn get fieldId => text().nullable()();

  // Libellés figés au moment de la saisie
  TextColumn get labelSnapshot => text()();
  TextColumn get abbreviationSnapshot => text().nullable()();
  TextColumn get symbolSnapshot => text().nullable()();
  TextColumn get unitSnapshot => text().nullable()();

  RealColumn get value => real().nullable()();
  TextColumn get valueText => text().nullable()(); // ex. « 92/94 », « ajusté »
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

// ============================================================
// 6. Commandes / réservations
// ============================================================
@TableIndex(name: 'idx_orders_client', columns: {#clientId})
@TableIndex(name: 'idx_orders_delivery', columns: {#deliveryDay})
@TableIndex(name: 'idx_orders_orderday', columns: {#orderDay})
@TableIndex(name: 'idx_orders_status', columns: {#status})
@TableIndex(name: 'idx_orders_deleted', columns: {#deletedAt})
class Orders extends Table with SyncColumns {
  TextColumn get clientId => text()();
  TextColumn get garmentTypeId => text()();
  TextColumn get garmentLabelSnapshot => text()(); // « Robe » même si le type est supprimé
  TextColumn get categoryKey => text()(); // women | men | child (stats)
  TextColumn get measurementId => text().nullable()();

  /// pending | inProgress | fitting | ready | delivered | cancelled
  TextColumn get status => text().withDefault(const Constant('pending'))();

  IntColumn get totalAmount => integer().withDefault(const Constant(0))();
  TextColumn get currency => text().withDefault(const Constant('XAF'))();

  TextColumn get orderDay => text()(); // 'YYYY-MM-DD' (jour de commande/réception)
  TextColumn get deliveryDay => text().nullable()(); // 'YYYY-MM-DD'
  TextColumn get deliveryTime => text().nullable()(); // 'HH:mm'
  TextColumn get fabricName => text().nullable()(); // facultatif : nom du tissu
  TextColumn get color => text().nullable()(); // facultatif : couleur
  TextColumn get notes => text().nullable()();
}

@TableIndex(name: 'idx_fittings_order', columns: {#orderId})
@TableIndex(name: 'idx_fittings_day', columns: {#fittingDay})
class OrderFittings extends Table with SyncColumns {
  TextColumn get orderId => text()();
  TextColumn get fittingDay => text()(); // 'YYYY-MM-DD'
  TextColumn get fittingTime => text().nullable()(); // 'HH:mm'
  TextColumn get note => text().nullable()();
  DateTimeColumn get doneAt => dateTime().nullable()();
}

@TableIndex(name: 'idx_media_order', columns: {#orderId})
@TableIndex(name: 'idx_media_upload', columns: {#uploadStatus})
class OrderMedia extends Table with SyncColumns {
  TextColumn get orderId => text()();
  TextColumn get kind => text()(); // photo | video
  TextColumn get mimeType => text().nullable()();
  TextColumn get localPath => text().nullable()(); // null si pas encore téléchargé
  TextColumn get remotePath => text().nullable()(); // users/{uid}/media/{id}.ext
  IntColumn get sizeBytes => integer().nullable()();
  IntColumn get durationMs => integer().nullable()(); // vidéo (max 30 000)
  IntColumn get width => integer().nullable()();
  IntColumn get height => integer().nullable()();

  /// pendingUpload | uploading | uploaded | failed | remoteOnly (à télécharger)
  TextColumn get uploadStatus =>
      text().withDefault(const Constant('pendingUpload'))();
  IntColumn get uploadAttempts => integer().withDefault(const Constant(0))();
  TextColumn get lastUploadError => text().nullable()();
}

// ============================================================
// 7. Paiements : AJOUT SEULEMENT (jamais modifiés, jamais supprimés seuls)
//    reste à payer = totalAmount − Σ(advance, balance) + Σ(reversal)
//    Une erreur se corrige par une ligne 'reversal' qui référence la ligne fautive.
// ============================================================
@TableIndex(name: 'idx_payments_order', columns: {#orderId})
@TableIndex(name: 'idx_payments_paidat', columns: {#paidAt})
class Payments extends Table with SyncColumns {
  TextColumn get orderId => text()();
  TextColumn get kind => text()(); // advance | balance | reversal
  IntColumn get amount => integer()(); // toujours > 0
  TextColumn get currency => text().withDefault(const Constant('XAF'))();
  DateTimeColumn get paidAt => dateTime()();
  TextColumn get reversesPaymentId => text().nullable()();
  TextColumn get note => text().nullable()();
}

// ============================================================
// TABLES LOCALES UNIQUEMENT (jamais répliquées)
// ============================================================

/// Outbox : opérations en attente d'envoi.
@TableIndex(name: 'idx_queue_entity', columns: {#entityType, #entityId})
class SyncQueue extends Table {
  IntColumn get seq => integer().autoIncrement()(); // ordre strict d'arrivée
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get operation => text()(); // create | update | delete | restore | purge
  TextColumn get payload => text()(); // JSON (champs modifiés pour la fusion)
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get nextAttemptAt => dateTime().nullable()(); // backoff exponentiel
  DateTimeColumn get createdAt => dateTime()();
}

/// Curseur de pull PAR collection + état de la synchro initiale.
class SyncState extends Table {
  TextColumn get collection => text()();
  DateTimeColumn get lastPulledAt => dateTime().nullable()();
  TextColumn get lastDocId => text().nullable()(); // départage les égalités d'horodatage
  BoolColumn get initialSyncDone => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {collection};
}

/// Rappels programmés localement (dérivés des commandes/essayages ; reconstruits).
@TableIndex(name: 'idx_notif_fire', columns: {#fireAt})
class NotificationSchedule extends Table {
  TextColumn get id => text()(); // '{kind}:{refId}:{offset}'
  TextColumn get kind => text()(); // fitting | delivery
  TextColumn get orderId => text()();
  TextColumn get refId => text()(); // id de l'essayage ou de la commande
  DateTimeColumn get fireAt => dateTime()();
  IntColumn get platformId => integer()(); // id pour flutter_local_notifications
  TextColumn get title => text()();
  TextColumn get body => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Préférences locales (langue, thème, unité, délai de rappel, deviceId, verrouillage…).
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

/// Journal de synchro pour le débogage (purgé à 14 jours).
class SyncLog extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get at => dateTime()();
  TextColumn get level => text()(); // info | warn | error
  TextColumn get message => text()();
}

/// Liste à passer à @DriftDatabase(tables: [...]).
const filevaTables = [
  Profiles,
  Clients,
  GarmentCategories,
  GarmentTypes,
  MeasurementTemplates,
  MeasurementTemplateFields,
  ClientMeasurements,
  ClientMeasurementValues,
  Orders,
  OrderFittings,
  OrderMedia,
  Payments,
  SyncQueue,
  SyncState,
  NotificationSchedule,
  Settings,
  SyncLog,
];
