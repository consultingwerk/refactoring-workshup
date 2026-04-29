&ANALYZE-SUSPEND _VERSION-NUMBER AB_v10r12 GUI ADM2
&ANALYZE-RESUME
/* Connected Databases
          sports2000       PROGRESS
*/

BLOCK-LEVEL ON ERROR UNDO, THROW.

&Scoped-define WINDOW-NAME wWin
{adecomm/appserv.i}
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DEFINITIONS wWin
/*------------------------------------------------------------------------

  File:

  Description: from cntnrwin.w - ADM SmartWindow Template

  Input Parameters:
      <none>

  Output Parameters:
      <none>

  History: New V9 Version - January 15, 1998

------------------------------------------------------------------------*/
/*          This .W file was created with the Progress AB.              */
/*----------------------------------------------------------------------*/

/* Create an unnamed pool to store all the widgets created
     by this procedure. This is a good default which assures
     that this procedure's triggers and internal procedures
     will execute in this procedure's storage, and that proper
     cleanup will occur on deletion of the procedure. */

CREATE WIDGET-POOL.

/* ***************************  Definitions  ************************** */

/* Parameters Definitions ---                                           */

/* Local Variable Definitions ---                                       */

{src/adm2/widgetprto.i}

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE SmartWindow
&Scoped-define DB-AWARE no

&Scoped-define ADM-CONTAINER WINDOW

&Scoped-define ADM-SUPPORTED-LINKS Data-Target,Data-Source,Page-Target,Update-Source,Update-Target,Filter-target,Filter-Source

/* Name of designated FRAME-NAME and/or first browse and/or first query */
&Scoped-define FRAME-NAME fMain
&Scoped-define BROWSE-NAME BROWSE-2

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES Customer

/* Definitions for BROWSE BROWSE-2                                      */
&Scoped-define FIELDS-IN-QUERY-BROWSE-2 Customer.CustNum Customer.Name ~
Customer.Address Customer.Address2 Customer.City Customer.State ~
Customer.Country Customer.EmailAddress Customer.Comments
&Scoped-define ENABLED-FIELDS-IN-QUERY-BROWSE-2
&Scoped-define QUERY-STRING-BROWSE-2 FOR EACH Customer NO-LOCK INDEXED-REPOSITION
&Scoped-define OPEN-QUERY-BROWSE-2 OPEN QUERY BROWSE-2 FOR EACH Customer NO-LOCK INDEXED-REPOSITION.
&Scoped-define TABLES-IN-QUERY-BROWSE-2 Customer
&Scoped-define FIRST-TABLE-IN-QUERY-BROWSE-2 Customer


/* Definitions for FRAME fMain                                          */
&Scoped-define OPEN-BROWSERS-IN-QUERY-fMain ~
    ~{&OPEN-QUERY-BROWSE-2}

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS BUTTON-Report VonDate BisDate BROWSE-2
&Scoped-Define DISPLAYED-OBJECTS VonDate BisDate

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME



/* ***********************  Control Definitions  ********************** */

/* Define the widget handle for the window                              */
DEFINE VARIABLE wWin AS WIDGET-HANDLE NO-UNDO.

/* Definitions of the field level widgets                               */
DEFINE BUTTON BUTTON-Report
     LABEL "Report erstellen"
     SIZE 19 BY 1.14.

DEFINE VARIABLE BisDate AS DATE FORMAT "99.99.9999":U
     LABEL "Bis"
     VIEW-AS FILL-IN
     SIZE 19 BY 1.14 NO-UNDO.

DEFINE VARIABLE VonDate AS DATE FORMAT "99.99.9999":U
     LABEL "Von"
     VIEW-AS FILL-IN
     SIZE 19 BY 1.14 NO-UNDO.

/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY BROWSE-2 FOR
      Customer SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE BROWSE-2
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS BROWSE-2 wWin _STRUCTURED
  QUERY BROWSE-2 NO-LOCK DISPLAY
      Customer.CustNum FORMAT ">>>>9":U
      Customer.Name FORMAT "x(30)":U
      Customer.Address FORMAT "x(35)":U
      Customer.Address2 FORMAT "x(35)":U
      Customer.City FORMAT "x(25)":U
      Customer.State FORMAT "x(20)":U
      Customer.Country FORMAT "x(20)":U
      Customer.EmailAddress FORMAT "x(50)":U
      Customer.Comments FORMAT "x(80)":U
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ROW-MARKERS SEPARATORS SIZE 287 BY 40.71 FIT-LAST-COLUMN.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME fMain
     BUTTON-Report AT ROW 1 COL 2 WIDGET-ID 2
     VonDate AT ROW 1 COL 30 COLON-ALIGNED WIDGET-ID 4
     BisDate AT ROW 1 COL 60 COLON-ALIGNED WIDGET-ID 6
     BROWSE-2 AT ROW 2.19 COL 1 WIDGET-ID 200
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY
         SIDE-LABELS NO-UNDERLINE THREE-D
         AT COLUMN 1 ROW 1
         SIZE 287.6 BY 42.71 WIDGET-ID 100.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: SmartWindow
   Allow: Basic,Browse,DB-Fields,Query,Smart,Window
   Container Links: Data-Target,Data-Source,Page-Target,Update-Source,Update-Target,Filter-target,Filter-Source
   Other Settings: APPSERVER
 */
&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
IF SESSION:DISPLAY-TYPE = "GUI":U THEN
  CREATE WINDOW wWin ASSIGN
         HIDDEN             = YES
         TITLE              = "<insert SmartWindow title>"
         HEIGHT             = 42.71
         WIDTH              = 287.6
         MAX-HEIGHT         = 42.71
         MAX-WIDTH          = 287.6
         VIRTUAL-HEIGHT     = 42.71
         VIRTUAL-WIDTH      = 287.6
         RESIZE             = NO
         SCROLL-BARS        = NO
         STATUS-AREA        = NO
         BGCOLOR            = ?
         FGCOLOR            = ?
         THREE-D            = YES
         MESSAGE-AREA       = NO
         SENSITIVE          = YES.
ELSE {&WINDOW-NAME} = CURRENT-WINDOW.
/* END WINDOW DEFINITION                                                */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _INCLUDED-LIB wWin
/* ************************* Included-Libraries *********************** */

{src/adm2/containr.i}

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME




/* ***********  Runtime Attributes and AppBuilder Settings  *********** */

&ANALYZE-SUSPEND _RUN-TIME-ATTRIBUTES
/* SETTINGS FOR WINDOW wWin
  VISIBLE,,RUN-PERSISTENT                                               */
/* SETTINGS FOR FRAME fMain
   FRAME-NAME                                                           */
/* BROWSE-TAB BROWSE-2 BisDate fMain */
IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(wWin)
THEN wWin:HIDDEN = YES.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE BROWSE-2
/* Query rebuild information for BROWSE BROWSE-2
     _TblList          = "sports2000.Customer"
     _Options          = "NO-LOCK INDEXED-REPOSITION"
     _FldNameList[1]   = sports2000.Customer.CustNum
     _FldNameList[2]   = sports2000.Customer.Name
     _FldNameList[3]   = sports2000.Customer.Address
     _FldNameList[4]   = sports2000.Customer.Address2
     _FldNameList[5]   = sports2000.Customer.City
     _FldNameList[6]   = sports2000.Customer.State
     _FldNameList[7]   = sports2000.Customer.Country
     _FldNameList[8]   = sports2000.Customer.EmailAddress
     _FldNameList[9]   = sports2000.Customer.Comments
     _Query            is OPENED
*/  /* BROWSE BROWSE-2 */
&ANALYZE-RESUME





/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME wWin
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL wWin wWin
ON END-ERROR OF wWin /* <insert SmartWindow title> */
OR ENDKEY OF {&WINDOW-NAME} ANYWHERE DO:
  /* This case occurs when the user presses the "Esc" key.
     In a persistently run window, just ignore this.  If we did not, the
     application would exit. */
  IF THIS-PROCEDURE:PERSISTENT THEN RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL wWin wWin
ON WINDOW-CLOSE OF wWin /* <insert SmartWindow title> */
DO:
  /* This ADM code must be left here in order for the SmartWindow
     and its descendents to terminate properly on exit. */
  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN NO-APPLY.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME BUTTON-Report
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL BUTTON-Report wWin
ON CHOOSE OF BUTTON-Report IN FRAME fMain /* Report erstellen */
DO:
    DEFINE VARIABLE daBisDate  AS DATE    NO-UNDO.
    DEFINE VARIABLE daVonDate  AS DATE    NO-UNDO.
    DEFINE VARIABLE iCustNum   AS INTEGER NO-UNDO.
    DEFINE VARIABLE deOrderSum AS DECIMAL NO-UNDO.
    DEFINE VARIABLE deTotalSum AS DECIMAL NO-UNDO.

    ASSIGN
        iCustNum  = Customer.CustNum
        daVonDate = DATE(VonDate:SCREEN-VALUE IN FRAME fMain)
        daBisDate = DATE(BisDate:SCREEN-VALUE IN FRAME fMain).

    OUTPUT TO VALUE(SUBSTITUTE ("&1/orders.txt":u, SESSION:TEMP-DIRECTORY)).

    PUT UNFORMATTED "Order Report for Customer: ":u iCustNum SKIP.
    PUT UNFORMATTED "Date Range: ":u STRING(daVonDate, "99.99.9999":u) " - ":u STRING(daBisDate, "99.99.9999":u) SKIP(1).

    deTotalSum = 0.

    FOR EACH Order NO-LOCK WHERE Order.CustNum = iCustNum
                             AND Order.OrderDate >= daVonDate
                             AND Order.OrderDate <= daBisDate:

        deOrderSum = 0.

        PUT UNFORMATTED "Order: ":u Order.OrderNum " Date: ":u STRING(Order.OrderDate, "99.99.9999":u) SKIP.

        PUT UNFORMATTED
            "  ":u FORMAT "x(2)":u
            "Line":u FORMAT "x(4)":u SPACE(1)
            "Item":u FORMAT "x(4)":u SPACE(1)
            "Qty":u FORMAT "x(5)":u SPACE(1)
            "Price":u FORMAT "x(5)":u SPACE(1)
            "Line Total":u FORMAT "x(10)":u SKIP.

        PUT UNFORMATTED
            "  ":u FORMAT "x(2)":u
            "----":u FORMAT "x(4)":u SPACE(1)
            "----":u FORMAT "x(4)":u SPACE(1)
            "---":u FORMAT "x(5)":u SPACE(1)
            "-----":u FORMAT "x(5)":u SPACE(1)
            "----------":u FORMAT "x(9)":u SKIP.

        FOR EACH OrderLine NO-LOCK WHERE OrderLine.OrderNum = Order.OrderNum:

            deOrderSum = deOrderSum + (OrderLine.Qty * OrderLine.Price).

            PUT UNFORMATTED
                "  ":u FORMAT "x(2)":u
                OrderLine.LineNum FORMAT ">>>9":u SPACE(1)
                OrderLine.ItemNum FORMAT ">>>9":u SPACE(1)
                OrderLine.Qty FORMAT ">>9":u SPACE(1)
                OrderLine.Price FORMAT ">>>9.99":u SPACE(1)
                (OrderLine.Qty * OrderLine.Price) FORMAT ">>>>>9.99":u SKIP.

        END.

        PUT UNFORMATTED " Order Sum: ":u deOrderSum FORMAT ">>>>>>>9.99":u SKIP(1).

        deTotalSum = deTotalSum + deOrderSum.

    END.

    PUT UNFORMATTED "Total Sum: ":u deTotalSum SKIP.

    OUTPUT CLOSE.

    MESSAGE "Report generated: orders.txt":u VIEW-AS ALERT-BOX.
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define BROWSE-NAME BROWSE-2
&UNDEFINE SELF-NAME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _MAIN-BLOCK wWin


/* ***************************  Main Block  *************************** */

/* Include custom  Main Block code for SmartWindows. */
{src/adm2/windowmn.i}

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE disable_UI wWin  _DEFAULT-DISABLE
PROCEDURE disable_UI :
/*------------------------------------------------------------------------------
  Purpose:     DISABLE the User Interface
  Parameters:  <none>
  Notes:       Here we clean-up the user-interface by deleting
               dynamic widgets we have created and/or hide
               frames.  This procedure is usually called when
               we are ready to "clean-up" after running.
------------------------------------------------------------------------------*/
  /* Delete the WINDOW we created */
  IF SESSION:DISPLAY-TYPE = "GUI":U AND VALID-HANDLE(wWin)
  THEN DELETE WIDGET wWin.
  IF THIS-PROCEDURE:PERSISTENT THEN DELETE PROCEDURE THIS-PROCEDURE.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE enable_UI wWin  _DEFAULT-ENABLE
PROCEDURE enable_UI :
/*------------------------------------------------------------------------------
  Purpose:     ENABLE the User Interface
  Parameters:  <none>
  Notes:       Here we display/view/enable the widgets in the
               user-interface.  In addition, OPEN all queries
               associated with each FRAME and BROWSE.
               These statements here are based on the "Other
               Settings" section of the widget Property Sheets.
------------------------------------------------------------------------------*/
  DISPLAY VonDate BisDate
      WITH FRAME fMain IN WINDOW wWin.
  ENABLE BUTTON-Report VonDate BisDate BROWSE-2
      WITH FRAME fMain IN WINDOW wWin.
  {&OPEN-BROWSERS-IN-QUERY-fMain}
  VIEW wWin.
END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE exitObject wWin
PROCEDURE exitObject :
/*------------------------------------------------------------------------------
  Purpose:  Window-specific override of this procedure which destroys
            its contents and itself.
    Notes:
------------------------------------------------------------------------------*/

  APPLY "CLOSE":U TO THIS-PROCEDURE.
  RETURN.

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE initializeObject wWin
PROCEDURE initializeObject :
/*------------------------------------------------------------------------------
  Purpose:     Super Override
  Parameters:
  Notes:
------------------------------------------------------------------------------*/

  /* Code placed here will execute PRIOR to standard behavior. */

  RUN SUPER.

  ASSIGN
    VonDate = TODAY - 7
    BisDate = TODAY.

  DISPLAY VonDate BisDate WITH FRAME fMain IN WINDOW wWin.
  /* Code placed here will execute AFTER standard behavior.    */

END PROCEDURE.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

