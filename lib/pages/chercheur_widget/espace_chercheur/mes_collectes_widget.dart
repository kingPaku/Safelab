import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../auth/firebase_auth/auth_util.dart';

class MesCollectesWidget extends StatelessWidget {
  const MesCollectesWidget({super.key});

  static String routeName = 'mes_collectes';
  static String routePath = '/mesCollectes';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        title: Text(
          'Mes collectes',
          style: FlutterFlowTheme.of(context).titleLarge.override(
                font: GoogleFonts.manrope(
                  fontWeight: FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).titleLarge.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
              ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collectionGroup('research_submissions')
            .where('uid', isEqualTo: currentUserUid)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Erreur de chargement'));
          }
          final docs = snapshot.data?.docs ?? const [];
          if (docs.isEmpty) {
            return const Center(child: Text('Aucune collecte pour le moment'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final data = docs[index].data();
              final meta = data['meta'] as Map<String, dynamic>? ?? const {};
              final studyCode = meta['studyCode'] as String? ?? '-';
              final sampleType = meta['sampleType'] as String? ?? '-';
              final region = meta['region'] as String? ?? '-';
              final status = (data['status'] as String?) ?? 'pending';
              final ts = data['createdAt'];
              String created = '';
              if (ts is Timestamp) {
                final dt = ts.toDate();
                created = '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';
              }
              return Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: FlutterFlowTheme.of(context).alternate),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  title: Text(
                    'Étude: $studyCode • $sampleType',
                    style: FlutterFlowTheme.of(context).titleSmall,
                  ),
                  subtitle: Text(
                    'Région: $region • Statut: $status${created.isNotEmpty ? ' • $created' : ''}',
                    style: FlutterFlowTheme.of(context).labelMedium,
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
              );
            },
          );
        },
      ),
    );
  }
}


