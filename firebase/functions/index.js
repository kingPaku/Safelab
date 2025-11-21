const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

const db = admin.firestore();

// Déclencheur: quand une soumission chercheur passe à "accepted",
// répliquer un enregistrement minimal dans uploads d'un labo pour déclencher la chaîne d'agrégation.
exports.onResearchSubmissionAccepted = functions
  .region("europe-west1")
  .firestore.document("orgs/{orgId}/research_submissions/{sid}")
  .onUpdate(async (change, context) => {
    const before = change.before.data() || {};
    const after = change.after.data() || {};
    if (before.status === "accepted" || after.status !== "accepted") {
      return null;
    }

    const orgId = context.params.orgId;
    const labId = after.labId || "lab-centrale"; // TODO: ajuster selon UI
    const uploadsRef = db.collection(`orgs/${orgId}/labs/${labId}/uploads`);

    await uploadsRef.add({
      encCount: after.encPayload && after.encPayload.encCount,
      algo: (after.encPayload && after.encPayload.algo) || "paillier",
      version: (after.encPayload && after.encPayload.version) || "1",
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      source: { type: "research_submission", sid: context.params.sid },
    });

    return null;
  });
