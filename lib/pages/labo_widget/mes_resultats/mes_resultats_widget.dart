import '/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MesResultatsWidget extends StatefulWidget {
  const MesResultatsWidget({super.key});

  static String routeName = 'mes_resultats';
  static String routePath = '/mesResultats';

  @override
  State<MesResultatsWidget> createState() => _MesResultatsWidgetState();
}

class _MesResultatsWidgetState extends State<MesResultatsWidget> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        automaticallyImplyLeading: true,
        title: Text(
          'Mes résultats',
          style: FlutterFlowTheme.of(context).titleLarge.override(
                font: GoogleFonts.manrope(
                  fontWeight: FontWeight.w600,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
                letterSpacing: 0.0,
                fontWeight: FontWeight.w600,
                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
              ),
        ),
        centerTitle: true,
        elevation: 0.0,
      ),
      body: SafeArea(
        top: true,
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Historique des résultats',
                style: FlutterFlowTheme.of(context).titleMedium.override(
                      font: GoogleFonts.manrope(
                        fontWeight: FlutterFlowTheme.of(context).titleMedium.fontWeight,
                        fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FlutterFlowTheme.of(context).titleMedium.fontWeight,
                      fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
              ),
              SizedBox(height: 12.0),
              Expanded(
                child: ListView.separated(
                  itemCount: 0,
                  separatorBuilder: (_, __) => SizedBox(height: 8.0),
                  itemBuilder: (context, index) {
                    return Container();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
