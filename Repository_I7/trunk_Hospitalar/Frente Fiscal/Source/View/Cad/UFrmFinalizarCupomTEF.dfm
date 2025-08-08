object frmFinalizarCupomTEF: TfrmFinalizarCupomTEF
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Finaliza'#231#227'o de Cupom'
  ClientHeight = 645
  ClientWidth = 1194
  Color = clBtnFace
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlFinalizarCupom: TPanel
    Left = 0
    Top = 0
    Width = 1194
    Height = 645
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'pnlFinalizarCupom'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ShowCaption = False
    TabOrder = 0
    object pnlPgtoDigitacao: TPanel
      Left = 2
      Top = 73
      Width = 1190
      Height = 284
      Align = alTop
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 0
      object pnlResumo: TPanel
        AlignWithMargins = True
        Left = 7
        Top = 7
        Width = 540
        Height = 270
        Align = alLeft
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'pnlResumo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        DesignSize = (
          540
          270)
        object lbl2: TLabel
          Left = 15
          Top = 4
          Width = 85
          Height = 24
          Caption = 'Volumes'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl3: TLabel
          Left = 15
          Top = 92
          Width = 48
          Height = 24
          Caption = 'Total'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl4: TLabel
          Left = 15
          Top = 180
          Width = 50
          Height = 24
          Caption = 'Valor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label3: TLabel
          Left = 251
          Top = 4
          Width = 211
          Height = 24
          Caption = 'Desconto/Acr'#233'scimo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object edtVolumes: TEdit
          Left = 15
          Top = 30
          Width = 185
          Height = 56
          Alignment = taCenter
          Anchors = [akLeft, akTop, akRight]
          Color = 15329769
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -40
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
        end
        object edtTotalCupom: TEdit
          Left = 15
          Top = 118
          Width = 510
          Height = 56
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Color = 15329769
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -40
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
        end
        object edtValorFPG: TJvCalcEdit
          Left = 15
          Top = 206
          Width = 510
          Height = 56
          Flat = False
          ParentFlat = False
          ImeMode = imDisable
          DisplayFormat = ',0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -40
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ImageKind = ikDropDown
          Anchors = [akLeft, akTop, akRight]
          NumGlyphs = 2
          ParentFont = False
          ShowButton = False
          TabOrder = 2
          ZeroEmpty = False
          DecimalPlacesAlwaysShown = False
          OnChange = edtValorFPGChange
          OnEnter = edtValorFPGEnter
          OnExit = edtValorFPGExit
          OnKeyDown = edtValorFPGKeyDown
        end
        object edtDescAcre: TEdit
          Left = 251
          Top = 30
          Width = 274
          Height = 56
          Alignment = taRightJustify
          Anchors = [akLeft, akTop, akRight]
          Color = 15329769
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -40
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 3
        end
      end
      object pnlFormaPagto: TPanel
        AlignWithMargins = True
        Left = 553
        Top = 7
        Width = 630
        Height = 270
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'pnlFormaPagto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentFont = False
        TabOrder = 1
        object lbl1: TLabel
          AlignWithMargins = True
          Left = 8
          Top = 8
          Width = 614
          Height = 24
          Align = alTop
          Caption = 'Formas de Pagamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
          ExplicitWidth = 229
        end
        object cxgrdFormasPagamento: TcxGrid
          AlignWithMargins = True
          Left = 8
          Top = 38
          Width = 297
          Height = 224
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnEnter = cxgrdFormasPagamentoEnter
          object cxgrdbtblvwFormasPagamentoDBTableView1: TcxGridDBTableView
            OnKeyDown = cxgrdbtblvwFormasPagamentoDBTableView1KeyDown
            Navigator.Buttons.CustomButtons = <>
            DataController.DataModeController.DetailInSQLMode = True
            DataController.DataModeController.GridMode = True
            DataController.DataModeController.SmartRefresh = True
            DataController.DataSource = DMCupomFiscal.dsPESQUISA_FORMA_PGTO
            DataController.KeyFieldNames = 'FPG_ID'
            DataController.Options = [dcoAnsiSort, dcoSaveExpanding, dcoSortByDisplayText]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            DataController.Summary.Options = [soSelectedRecords]
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.IncSearch = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnGrouping = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnHorzSizing = False
            OptionsCustomize.ColumnMoving = False
            OptionsCustomize.ColumnSorting = False
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.HideFocusRectOnExit = False
            OptionsSelection.InvertSelect = False
            OptionsView.CellAutoHeight = True
            OptionsView.ColumnAutoWidth = True
            OptionsView.GroupByBox = False
            OptionsView.Header = False
            OptionsView.Indicator = True
            Styles.Inactive = cxStyle1
            Styles.Selection = cxStyle2
            Styles.Preview = cxStyle2
            object cxgrdbclmnFormasPagamentoDBTableView1PFPG_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'ECFF_DESCRICAO'
              PropertiesClassName = 'TcxTextEditProperties'
              Properties.CharCase = ecUpperCase
            end
          end
          object cxgrdlvlFormasPagamentoLevel1: TcxGridLevel
            GridView = cxgrdbtblvwFormasPagamentoDBTableView1
          end
        end
        object pnlMenuAjuda: TPanel
          AlignWithMargins = True
          Left = 311
          Top = 38
          Width = 311
          Height = 224
          Align = alRight
          BevelInner = bvLowered
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentBackground = False
          ParentFont = False
          TabOrder = 1
          Visible = False
          object pnlAcrescimoItem: TPanel
            Left = 2
            Top = 2
            Width = 307
            Height = 40
            Align = alTop
            TabOrder = 0
            object imgAcrescimoItem: TImage
              Left = 1
              Top = 1
              Width = 48
              Height = 38
              Align = alLeft
              Center = True
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
                000000200806000000737A7AF40000000467414D410000B18F0BFC6105000000
                097048597300000EC300000EC301C76FA86400000592494441545847D5966B4C
                53671CC6CF8CDB3297DDBE2C238B1FF6611FB66497646E4BB6444CCC325DDC25
                31D9620C3827080E90896027CCA950515040B988A24807DE26825407D416C4BB
                2854B4480B1468A1D802026DA1B7D3DBB3FFE9C56942A5ADFBE2933C39A76FDF
                F37F7FE739EFFB9EC33C33924AA5EFF5F4F42C5428145F04E38E8E8E2F5B5A5A
                16F078BCD77C259E4E4343436759969D221B9E649BCD66B05AAD06B3C9649C32
                EA277A7B7BAE5456567EE42B13BE8687EF372368B9E17438606759E82727D0A7
                54CAEBEBEB3FF0950A4F1A8D46C49576506187D309A7CB0517D9ED767B86E4C4
                9D3BE93F87C30E9BD50A8BD90CD5403FB5BBA0D3DD975754547CEC2B17BAFC00
                76BB9DEC83207310348207801307C1B539B87E361BD46A354C2693E7BFB1B131
                B9582C0E2F093F00EB01B0079504D7AE56AB206D6F875C21C7E8880EF7EEC9E4
                229128F439E107B0D17365ED6C50497036180CB82B93E1E6AD9B686DBD01B56A
                00B76F4BFF8E8C8C9CEB2B1D9C1E0250AC5E88E092F0FFE620B979E1A223AD8C
                9688888879BED2C1C90F404B0CD68710C125C1B539A80F07C049A7D39EA7922F
                792B07293F80C542005428D4243838AE1F27ADF629004C660BCC164B584970ED
                9CC20298D08E9FE32E76D99C9E14FC10A126C1292480B4AB450BD6D667FE70E6
                6ED3ADD6D12EC8744A4C9BCC8F41CC96C4A3109C42025829F9435C3D2672EEEF
                AA72EF959523B185EF8170B32E9808209C391112C0B2FAA496DA897A54F41E47
                99A202BF487E479B464E3B921BD3B4D59A694E58824D223C8004C9716D350E29
                0438A03884D8E6744887BBE1B6B9E8519868521244B049843307BE39172FA9D2
                9EC0411ABC54518A980B3C4835046075626A7A9AF679B3172298D5411021037C
                2D8C69A8D456D2DD97A258518435173641363C408F805E4C66079C162A6AA3AA
                F49B7B14E6599208089070256B51CEDD92E41D6D7BD6792CCD8BE3B7E6256E6F
                CFEB3FAC2AC37E1ABC509E8FEDD25C0895625C1CBC0689EA3244AA16D42945B8
                3E7CDBB347CCB63A02022C3B1FFFCF29D3299CD455E198F62F1CD50A70542740
                A58AA2EF2E4489A28000F228857CE474F2B1B52303BCF61424B6C621FAF20AAC
                90244237390E87D5FE1064A62402022C695C7DA66AE4302A070E40D05F8A8AFE
                FD28EF2B4659CF3E1CECD94B10792852E422BF2B0B3B64E9D8D291824DD204F0
                C8A9D2B588B9980CCDC4981780E645A0D5111060B924B6F6D8E84154A98A2118
                D847007B51DE9F8F03BDB9D8A7E0638FFC4F6477F2C0EFDC88ACCE0DC892FD46
                E7291E6F932522F95A1A34E363602DEC7FAB63862402027C2F8E3E57A62F40A9
                2617C5833B51A4CE46819A8F5CC56664DF4BF17857D74664D2C0A96DF1486B27
                4BBDC70D6D6B10772909C3E3A360CDAC6775782066482220C027D58B172DBF1C
                BB7E59D3AA04CEDF8A57AF8B14FE98147529AAAF64700B0ABA7928ECE521E946
                1CF26F1D466D77034ECA85E4B33821AF43636F33F44603A6A74C989A228069D3
                8C49040408A498ABB18D47C6B6A354998E923E1E32A4A9508F8FD01AA4978B6F
                F971E7A0096EB5B27497EC23938E969E833E52FD1B91CBBB118D8C8C3453E9E0
                0092DBE225C7C7F938A2DA82F2C17464DED9E4BEA351D88C7AA3656272D23AE9
                B75E6FD53F6683556FF09A3ECB7C365A8D46A35DA9543604FD4594264D12D7E8
                77A16A681B4E3FD8C14DC2071947B3A344C2FAAF6A6A844BAA6B6B97D6CEE6EA
                EAA5D59CE9BCAEAEEE3B8140F019959EE31D61663DE7F39CACCED4A6266B0184
                A3D96832E5A3B03F5DC314336F797AFDEFDACACC25BFCAF099B7994CE65D6623
                F3E9DAEB2BE535EC6E9C9CDC893396DD4897FF6A7AA360FE4FCC66E67D2687FA
                EC66DEA46BE6919F7847C1892BD2C0BCC81430AF13440493C1BCF3E9E9CF7F8E
                BAB92A23FA6A74FA2A3A2E6C5CBCFEF9DC973F64B298F99EC1739857E8BA1718
                78127BD6C430FF025DB34DCE9C38F4E10000000049454E44AE426082}
              Transparent = True
            end
            object lblAcrescimoItem: TLabel
              Left = 49
              Top = 1
              Width = 182
              Height = 38
              Align = alLeft
              Caption = 'Acr'#233'scimo Item [F11]'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -19
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
              ExplicitHeight = 22
            end
          end
          object pnlDescontoItem: TPanel
            Left = 2
            Top = 122
            Width = 307
            Height = 40
            Align = alTop
            TabOrder = 1
            object imgDescontoItem: TImage
              Left = 1
              Top = 1
              Width = 48
              Height = 38
              Align = alLeft
              Center = True
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
                000000200806000000737A7AF40000000467414D410000B18F0BFC6105000000
                097048597300000EC300000EC301C76FA86400000538494441545847D596796C
                545514C62F2D50A820D68240238222D092B288159B6A02A64149A15870A82CD6
                5291125113E316484830C1484281F03F24C604628C68E00F9560A174A12DEDD0
                E9743AD38569CB74A60B05DACEFA667D9FE74CDF1881613A331813BFE4CBBB79
                CB39BF7BEEB9EF3DF1BF504545C51C83C190DDDEDEFE4A5B5B5BD678E6FB6A6B
                6B579F3B776E9112E2F1A4D56ABFF6783C235EAFF79E87CCC7074DD78376BBDD
                41DB6CD6E1DB83837D0D0DF5472844E258A4384500DF2006C9B20CBFCF0F97D3
                893E8B190683FE1885891F42ABD11CE4C08140003EBF1F7E328F3951483C96F9
                BACF078FDB0D499270EFEE5D98CDBDC1FBF53A1D43248C458C51548120803FE0
                879712709270102C86A02581CFEB81D53A8A9EEEEEB1F372003D466319858BBD
                121AA5023C7B0E1E848850093EE727BB5C2EB4EA74301A8DB414160C0DDD06C5
                2AEBECEC4C524247A7100027A6460335E2F895A019F335E34D236AAAAB5179B5
                12F5F5756833E851575755A2848E4E1AAD024089DD0C408EB6120102F1F9E839
                EA0987C30EA7D381EAEAAAA34AE8E8A4D18CF50027962437689BC5548980DF47
                C07CBF3B784EAD567FAB848E4EA125E0D973774B04104B2542BB832BC16A6A6A
                3AAC848E4E21009EBD4B72911588582AC1E7C8AC98011AFF01E0A4CE76B90880
                C60F562238CB089508A9B9B9394680C61B41009EBDC3E9A2466208AE8402A154
                E2EFE5885009564B4B4BAC008D41009EBDC3E1240867DC9560B5B6B6C607E070
                B860B73B6077381EAB127103D869F636BB3D08114F25428A1B80935BAD36586D
                B6FB40C62A218D5B89906206D076747CC50FBAFC0138BD3E38F9534B632920C3
                43E7254AE0A46A8C5789D022B4840338B36FDFFCD3859B337F28C8CB38F56E41
                C6A982828CEFB76C4CFF2E7BE98B3517CE970DD367B5BFAB1B969B3761E932A2
                9FBE72FDDD5DE8EB6CC7F09D215A0A49598E47F744808083006176C1E4B31BD7
                5F317CF9D960FDC77B06EAF67E3850BBA764E05AC97B03953B0BFB2EEF28B493
                714955803F366FC46FF96FE1C2DAD7F053C6229C4A9B8B9FF796C249C924B727
                624F84FA201CC09433395906CBA71F41BF7B17F4BB8AD0FAFE4EE828A9B6700B
                D49BF25093BB06D539AFE24A663A2ECE4EC5850481F342E047F29975EB60A577
                84448922ED0EFE9F60358703B8B87AA566B068073A0BDF41E796B7D1919F87F6
                377361783D07BA95CBD0BCE039343E351DF51313514749D9D709A2868E7F6ED8
                4000B404548148BB83FB200810E64D38F5D2A2173A3C6B7370277B1586B256E0
                F6F20C0C2E791E030BD2D0933A1DBAC902AD4913A09F9A087DF224E89F988436
                721303ACCBC528257550325B84F784971AF851000927E7A5155F4B7BE660754A
                F2FECA59D3C84FEEAF9C9DB2BF3C75C617553BB7FDDE75F2040C278E437FBC8C
                7C8CC6C7D046D61E3D02CDAFBFC04A496DEC08EF09EE83470144D40D53FFE7DC
                3EC3D4C5F7680B0ED3161CA131DB4AE7EDD4E12323A3181DB5867D4F8440B80F
                58317F0D1B1AD487F9413F25E475F411008F03F47A7DF85333BEE827977F4EA3
                D7C5CB573F30592CEA5B66CBF51E93E53A1F6F99CD0D2672AFD9DC688ED2BDBD
                BD6A93C9A4292F2FFF4409FDB020C4047202B68A44AC1113B1544C3EBD2967FA
                A16D9BD20E6DCD9B73203F7FF601956A56E9F6ED338B8A8A5255BB554FAB54D1
                99EF2F2D2D9D595C5C3C454977BFF0B298449E21BF24D29029D2E51562358D73
                E54C91272F14EBC96FC8F344969C2A96C8C9622E814E6360E5F1C717CF5C5E2F
                9268D6D3B058CC94978967E555622141A5134886BC5C2CA6E37CBA3E07CB448A
                9C2DA6D23313FF5588FF5642FC05491658B445880A2A0000000049454E44AE42
                6082}
              Transparent = True
            end
            object lblDescontoItem: TLabel
              Left = 49
              Top = 1
              Width = 163
              Height = 38
              Align = alLeft
              Caption = 'Desconto Item [F7]'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -19
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
              ExplicitHeight = 22
            end
          end
          object Panel1: TPanel
            Left = 2
            Top = 82
            Width = 307
            Height = 40
            Align = alTop
            TabOrder = 2
            object Image1: TImage
              Left = 1
              Top = 1
              Width = 48
              Height = 38
              Align = alLeft
              Center = True
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
                000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
                097048597300000EC300000EC301C76FA8640000001374455874536F66747761
                72650050686F746F5363617065807591BF00000860494441545847AD57095454
                E71536D5DAD89E9E9AA4312EAC42DD174405590CA218179AC6BA54EA127BD478
                345571A911111C1101111550F6DD615887C561589D819155867D950E228A1084
                B0EF8B9AAFF77F4E727A8E5A1BF03BE79EFFFDEFDD7BBFEFDEFBBF396F268C11
                BF26D39C3871E21793274FDE3269D2A495B4FF887BF2BE01E003E5E5842953A6
                E8CF9E3DFBC6B265CB0A0C0D0D9F1918188C181919BDA4EB1E7D7DFD87F3E7CF
                17ABA8A81C24D74F98FF7FC78E171F4C9B36CD525757B7C3D4D414EBD7AFE7CC
                CCCCEC67FB694F823067CE1C0975660E0B7C2F22A64E9DBA67E9D2A523262626
                1C01550CAAFE3563CF56AF5E0D636363686868A453E81F5F651807E6CD9B3783
                92C9F5F4F440AD077501CB972F7FABE9E8E860C58A1558B4681166CE9CF94F65
                9AB1435353D35C4B4B6B70C992255C62EA044814162C5880850B17FE6C347FEE
                1EF36122D8B5AAAA6A3CAD9395A9C6067575F5C364601D30355D8FD526A674AD
                CFE60C12C71909C4E2C58BA9F59FC3C4D40C9F9BACE104CD9A35AB80C636BE31
                CC9D3BF7B48A8A2A5807CCD7ADC0263303AC20010686C6D0D75F05BD95FA5865
                60043D7D431819E863EB6623181BE8425B7B0E1B41858585C54C65AAB1812AB1
                FCE4D3E9D8B06619CA93CEA33CD50956C7FE0663C357E360C2747575B0EDCBB5
                08F73A83B6521FB8F3764145550DD367CC28A3B7639A32D5D84033B550D3D0C2
                85A31B30587E15C38A4074D7085098E60EBEA715BC9C4F2039C2110D257C8C3C
                89061E87A0447416062B1743537B9EECD0A143BF55A61A1BB4B5176AA9AB6BD4
                7AD86E464F210F6D052EE8A9F2C3C8E328BC68129189B975F05104BA2A7CD15D
                7A0375A9FF82F95A1D7CA6AA69A74C333E2CD6FAC3C1148FBF0C76E69E46738E
                2D5AE5CE682FB985AE4A22ACF227621F6ECFEEB7E6F2D072EF04ECBF3528A250
                F55719C609207A6243C2F68C0ED937782A3D8EEF33ADF02CF7225AF31D89D489
                5BD99EDD6F4C3F8EB68C836895FCFD5B65F8FBC113C192BD8D095FBE6C48FE1A
                4F520FA1918434659C4293EC34B7B23DBBDF22DD8786F84D352DE1133E53868E
                1FC9B5B5BF91C9D22CAA6376F436C4AE435DFC36D427ECC2E3C4BD64FBB895ED
                1FC56F45B378034AC527A589C59DE36F7F5E5EDE94DCF29AED858A46716655F3
                803455802ABE3E6A05BA504499A156B899CC9C6C131491A67818AA0379C41EA4
                E514A2B8AE4321AF7AE220AF7EB85099EE972121AB785D5699222DAFBAFE85BC
                F67B488A6B1129AB447AA2372A430D511DA0869AE03F71F620481BD5815A288E
                DE8DD8943488F214C8A96E20112DC8ADAC6B96E4575C0E4BCCFEFFBF174292A5
                4B4459C5CD99E5F510659741985E08A1AC18D1B232A4C86B515E988182F89390
                0BCC51C037437EF80E944A5C71BFB80C3159D588CBA295FCE3324B70B7B00699
                158F2194DC7755A67F377CE3A496C28C228426672324311BA1A9F711995E04E1
                BD5224E73FC0D3966E3434FD808A2A05CA2AAA51A3A8476B5B2F8A144D88CD2A
                476C6619F917424071FCA46C1253821071468D7B54F2A74A8AFF01FA80F011A6
                09F82979F08D952040740FFCE45C444A0B1073AF849257A08EC85FBE788981C1
                61F4F50F616464148343C39095D77102624868B8A400B79372B8F8A0844CF8C7
                CBFABD8592354A96B78377DDFF63EFE8B482C0847BF08A4E85FF9D0C2E51F8DD
                7C445357A2328A51F8EF06BC78F11CA3A3A3443E42629EA3ADAB078979559C48
                E61796964FDDCB22E274F8C5491148226E8625BEFBB7C1C92B7C995BE89D4E4F
                22F7884AA62E481124CE44684A2E222472AE3269510DFA0707313A3C82A1A121
                3C1F1DA1AEB4D21929218145E423079FFC19A94F8C84F2A4C05F24832BFF8EBF
                92E6ED70F28DDCE62A10C1353401EE6189D48534AA2203C1892422358F3B0F09
                396568A78A47887C6060805B4B6B1B10C604DE957362834934ABDE93E2DD0462
                F85021EEE162092F38F84325D59BE1E01B6175832F824B702CAEF3EFE0664412
                BC63EEBE1221CEE20E6594548EA696360C0F0EA0BFAF0F832422A7BC16C134AA
                DBC9395CC798BFB7F02E9126511E11159384AB417135E7AF05A92AA9DE0C3B0F
                BEBF4B701C1CFCA2E01C1803268689F012A671B364678275A3BEF1198648401F
                0918E8EF87445E093F220D106580DE22AE7216C7C8AF501EE7A058D87B87F7DA
                BA05B1FF106F878D6B508AA37F34EC3C05B8EC1BC105BEAA20919B2513E22594
                4051FF942AEF434F4F0FFA7A7B21CE2CC2ADA854EE39F373172472E25911977D
                2260EF158E4B5E02D8B8F9FD5949F53AF69F71FEFD2927EF02DB5B7C720CC245
                CF502EF84A8010D7A82B374245DC3CDD48CC8387F5D4FE5E747575A1A7BB1BB1
                D23C12CACE8D98F3635D64712C9E772B94F205C3C63D04679C7DD81F9737E388
                95D54796F6B72AADC9F9AC8B2FCEBB0651F06D521F0647BF486AA590E6184BC9
                E35155FB882AEF41474727BABB3A119D9A0DC78018EEEC303F07F2BF44711728
                DEDA351067AFF9E11CE53D7EF9E65125DDEBE0F178BF3A64EDE873CE351856D7
                29C8C50FD6B4DAB80783E7C1C725EF30D8512B59650F48404F7717DADBDBD1D5
                D909616A26789E61B0A78AED8898F9B3B873D70328973F6CA8AB96F6EEED7B2D
                AD0C94746F86DEC68D2ABB8F9EF33D76C9BDF53B26C02D04B6D4C20B1E025CA4
                C4ECFA2ACDF5D19346F4D2FC3B3B3BD04B9D10CBEE73244CE0453A3F3C32E66B
                4DC59C74F4F8F1B0CDD582AFFE7164A792E69DF8506FED66D3EDDF585ED87FE6
                D29D23B6CEA5C7ECDC9E9E74F0E8B274F0187009128E36B7B4FE3830D04FE4BD
                DCDB20CD2D7A79FA8AEFF06927AFBE93F6377F3876E186E2B0B553F6BE53363E
                E616FBF74F53539BADCCFD8B3091EC63328DA5ABD6EA996ED9F9C5DAAD7BB61C
                38FEDDAE88888803D1D19127683D13131375E4EA4DCFAF37EE3CB063C35F779B
                1B6DF86A8D9AB6F6028A9B4EF63BB2B760C284FF00B7C63094AEB6D290000000
                0049454E44AE426082}
              Transparent = True
            end
            object Label4: TLabel
              Left = 49
              Top = 1
              Width = 198
              Height = 38
              Align = alLeft
              Caption = 'Dados Cliente [Ctrl+F5]'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -19
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
              ExplicitHeight = 22
            end
          end
          object pnlCancelaCupom: TPanel
            Left = 2
            Top = 42
            Width = 307
            Height = 40
            Align = alTop
            TabOrder = 3
            object imgCancelarCupom: TImage
              Left = 1
              Top = 1
              Width = 48
              Height = 38
              Align = alLeft
              Center = True
              Picture.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
                000000200806000000737A7AF40000000467414D410000B18F0BFC6105000000
                097048597300000EC300000EC301C76FA8640000001374455874536F66747761
                72650050686F746F5363617065807591BF00000894494441545847DD97595493
                671AC7B1537BDA634F97D33AA31D2F7A9C0BABA3D5DA19C79D325366AC56711C
                A8E7145A9445169511914DC188EC4B495964096A4056012108842D0924242464
                230B59482010C0080450141C403AFF79D1CCDD5C48BC9BFF39CFC945CEF77B9F
                ED7D9EEF73F87FD0EAFD3B0EADCDF6F9F1F70941A187F3E353FC38413E5FDAFE
                7B7D518037C29392DECF70DCB521C83F726B198572218B9A77834DA3C53454D4
                D1040C66138FC95108DBBB2C622E7F4EDEA347495EC9CFB6C75F5F71AEAEBF65
                E56657AB18D55A89483E6E92F560C060C6D8E818C62C5618CD0F6118188152DB
                0F559F0926A3199CBC823AF2E81B2F09AF29F79D3BD7DF2FABD68F4D4C62C26A
                C5937F2DC2FAE8291E4C4CC3424CA931A24BDC03BE88985801994C8D96DAC6A9
                9AB4F4A2ECCC5B2185212107CF7CE9B0DA86B34B6FD7DF2E623E999C8679D482
                E1D107989C7E82D18793181D9B84466F8254A925191880B8470759AF11DC4A06
                A4EC0EE8062C6016570ADC3EFCF07D1BCB3E55FC94913B490E9B7DB68041F308
                462C6398989AC1E8F8340647C65E1C2E51E888035A687426B0194DA86F646140
                DF8FC6C2F2728258F592648F5C5DDFA126529347FA8C987B368F51CB38543D4A
                F490A8F5CA5E48A42A88585CB436B0C0696C83B45304563D1B3577CA21266561
                A4A5536CA495C96AB57EA650A842E8B9F9D71AE2AEB1242D2C98C562080532F4
                09BA20E24BD02B57C3A01B805167248D497E0D43E450D207ED7C30ABEAC0BEDF
                BA1416783169EB175BF76CD9B2E52D1BFAD5F4646ECE55AFD519EA0BE9CFDAAA
                2AD1D525419F4A031D49EBD0F00398861E4043BABE7F701826F3281E5AA7F070
                78186A2E17350D6CA4A5E7811A7C71D6D7E5D8DDBF383B5FDBB871E3CAFA60C6
                6ADD64E81FA071B85D33127270874008AE508A76622CBE18ADBC6E30DB05600B
                6510AB0D18181D8748A503BDAC1679F432A4A466222CFCEA442A35A3F8CA9588
                D304F9E64BF22B4A6E30AC350D0D534C0AD5C89399A7181E9B82D2300845FF08
                04BD0360C9F46074F6A0B25D860A62651C290A5BBB51402BC5DDC60ED4DC6B46
                496EBEB199CDFE392139F9B00DFBEAEAEDED7D776878F8924AA5354E4ECF606A
                660EEAFE610849B422ED20DA150630BB35A8E12B51D1214751AB18F4966E24DF
                AA05FD5E2B584C160A0A4B35F5CD2DB99191918E36ECAB8B42A97CCB681AF135
                6974EA471356CCCCCDC33C3E052969BA4E851E9DAA7EB44A752F1C282719286A
                230E10277268E5B85D78178DED2254545513079AF303030377D8B02B93D16874
                33F619C56363568C4C4C81D7A341B3B007F7585DA868E1A349A446BDB0F745FA
                97A3A7377723B3A401A90595E0F3846037B799AAEBEAF28E1C39B2D1865C9948
                FA9D870607B916B319456C099CA3F2B1C52F019BFD93B1C93B1E01D41294B608
                50DC2AC44DA600798D7CE494DC07352D07AC2E393A8592F192B28AAC75EBD6AD
                B52157268158FCC751B3B941A9D22D25D6F0B03D380B9FFB27608D5B341CFE7A
                096FFFE33282B3CA50DE26C4AD4601680D9DB859C30225351F1C3290FA94AAA7
                3772F3D2086ACD4BE20AD5D4D4B449A2D4D6762B7A97EE72E5F0CDAA42492307
                6EB105587534029FF9C623A5B88EDC0639CA49198A491F14932C64A66683C3EB
                42074F3873EEDCB92882B26F193118659F7408A555456DA225A6580351AFE1C5
                55BC471AEC32AD12DF46504949927085743E832747195B8A6A5637726E56A0B0
                8281FA5BB7ADEEC78F7B11947DBBE04E6AEA9A569EA834FD7E17A8F502E8CD16
                0C3DB4C240A66001838577BF8B82837308B605A6BEE8855A1E69509E02850565
                A82EAD7C2C96C84491D191CE369C5D5AD52D91A59001F3FC06A9B165DC0A2B99
                097DC401518F1A87A2F3482F846067D04FA8E9908223EF035F3500114F04A554
                3EAED6EB6B0282823EB7B1EC9352AE0C14487B27B2EAB8A8E44A51C797A1998C
                E29C9A369C4AA66383670CF26A599069C98B0959C95D0A2D14BDFD3068FB1E89
                A5E22A1717974F6D28FBD4CEE31DEF37F66B624A9BF1A7081ABE0ACD40401A9D
                DC8028AC3E16018F942298C872E24B14A86DE6E05E131B4AB51E5AB56EAABA86
                91B77EFDFA8F6D28FB545E55B57770609055C711FE7228F60E0E8466E287C45B
                70F8269CF440348A99ED64338EA0850C1E460B072C01D99A830FA0E8963DCACA
                C8882508FBAEE07F954CCDD9A4ECE9B933A4D13C6392DAA6D2EE202E23175FFB
                5F81C78528C4252621263E199151D7101D9B84EC1CDA2F4D2D9CE7F20EEE6076
                46C6F20DF8D54B929DA224256DE07038F7F83CEE7C6B5323723333101E16B114
                E8EBB3E0FEBDFBDCF1A3C71EFFF96F4726F6EF3B38FC875DFB0D8E5F7DADFC67
                70B03A874613272626FE68C3D8AF84ACAC8FE8747A6B4951E10C353D7D3CD0CF
                CF72E4E8F1074E071D4777EFD933BC77DF7ED3EEBD7B0D5BB77FA1DEBC6DBB74
                D7EE7D5D5E5E3EDDE7CF9F379EF6F4BC60C3D8AFE0E0E077AE445FABBB1E9FB0
                1897903816733DF67154F4D5679742C3162F045F7C1E127269292C2C7C899A4E
                7D7EA7A878212E36EE495858D8F4891327E60EEC3D101A1F1FBFD6DFDFFFD721
                21216BDCDCDC565E0E7777F7F7C2C32F97C5C4C5E37A6CC21235336B31FF267D
                21FFE6EDF9D2B2BBF31C4EC7BC56A79F9F9D9D5D989C9C5C6C6E6A5ABC1E731D
                47BF3DBA70F8F0E1AB414141CEBEBEBE4EDEDEDE9B4956DE23C8579F8ACB1E9F
                3973E6E3F3818101A1A1A10A12F96C4A5AFABF7369B7B06C64D3A183DB09A3B1
                1FB3B373B0582C60D4321075F9F2E3EF5C4F303D3C3C0248F4DFFBF9F9FD9DD8
                AEB367CF7E44A15056F4C5B48A40D67879797DE2E9EEBEFBDCB900EFC8F0C8D4
                A4C4A4CAE4E494F69CEC5C717575B582C7E52AD40A653797C36652D3526E04F8
                F9059E3E7DFA9B80005F2712C07E1F1F9F1DC4362C977399F912FDEA5AE5E8E8
                F826C9C65BAEE41BC1C5D1F10392DA75274FBA7CFAC3C9939B7D4F9DDA76DAC3
                63BBABEBB12D4E4E4EBF3B74E8D006775FDFF5CB4E7B7B07FDC6D3D3F383E583
                49E4FFE3A5D4C1E13F1040CF86DFBD38F10000000049454E44AE426082}
              Transparent = True
            end
            object lblCancelarCupom: TLabel
              Left = 49
              Top = 1
              Width = 180
              Height = 38
              Align = alLeft
              Caption = 'Cancelar Cupom [F2]'
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -19
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              Layout = tlCenter
              WordWrap = True
              ExplicitHeight = 22
            end
          end
        end
      end
    end
    object pnlPgtoMostra: TPanel
      Left = 2
      Top = 357
      Width = 1190
      Height = 284
      Align = alTop
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 1
      object Panel2: TPanel
        AlignWithMargins = True
        Left = 7
        Top = 7
        Width = 540
        Height = 270
        Align = alLeft
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'pnl2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        ShowCaption = False
        TabOrder = 0
        object lbl5: TLabel
          Left = 15
          Top = 92
          Width = 49
          Height = 24
          Caption = 'Falta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl6: TLabel
          Left = 13
          Top = 180
          Width = 58
          Height = 24
          Caption = 'Troco'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbl7: TLabel
          Left = 13
          Top = 4
          Width = 108
          Height = 24
          Caption = 'Valor Pago'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object dbedtFC_TOTAL_PAGO: TcxDBCurrencyEdit
          Left = 13
          Top = 30
          DataBinding.DataField = 'FC_TOTAL_PAGO'
          DataBinding.DataSource = DMCupomFiscal.dsTB_CUPOM_FISCAL
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -40
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.TextColor = clNavy
          TabOrder = 0
          Width = 512
        end
        object dbedtFC_VALOR_FALTA: TcxDBCurrencyEdit
          Left = 15
          Top = 118
          DataBinding.DataField = 'FC_VALOR_FALTA'
          DataBinding.DataSource = DMCupomFiscal.dsTB_CUPOM_FISCAL
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -40
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.TextColor = clNavy
          TabOrder = 1
          Width = 512
        end
        object dbedtFC_VALOR_TROCO: TcxDBCurrencyEdit
          Left = 13
          Top = 206
          DataBinding.DataField = 'FC_VALOR_TROCO'
          DataBinding.DataSource = DMCupomFiscal.dsTB_CUPOM_FISCAL
          Enabled = False
          ParentFont = False
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = ',0.00'
          Properties.EditFormat = ',0.00'
          Properties.ReadOnly = True
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clNavy
          Style.Font.Height = -40
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextStyle = [fsBold]
          Style.IsFontAssigned = True
          StyleDisabled.TextColor = clNavy
          TabOrder = 2
          Width = 512
        end
      end
      object pnlCupom: TPanel
        AlignWithMargins = True
        Left = 553
        Top = 7
        Width = 630
        Height = 270
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'pnlCupom'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Padding.Left = 3
        Padding.Top = 3
        Padding.Right = 3
        Padding.Bottom = 3
        ParentFont = False
        ShowCaption = False
        TabOrder = 1
        object cxgrdPgtoEfetuados: TcxGrid
          Left = 5
          Top = 5
          Width = 620
          Height = 161
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object cxgrdPgtoEfetuadosDBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            FilterBox.Visible = fvNever
            DataController.DataSource = DMCupomFiscal.dsLISTA_PGTO_EFETUADOS
            DataController.Filter.Options = [fcoCaseInsensitive]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = ',0'
                Kind = skCount
                FieldName = 'PEV_ID'
              end
              item
                Format = ',0.00'
                Kind = skSum
                FieldName = 'PEV_VALOR_TOTAL'
              end>
            DataController.Summary.SummaryGroups = <>
            FilterRow.ApplyChanges = fracImmediately
            OptionsData.CancelOnExit = False
            OptionsData.Deleting = False
            OptionsData.DeletingConfirmation = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.CellSelect = False
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            Styles.Inactive = cxStyle1
            Styles.Selection = cxStyle2
            Styles.Preview = cxStyle2
            object cxgrdPgtoEfetuadosDBTableView1CFPG_ORDEM: TcxGridDBColumn
              DataBinding.FieldName = 'CFPG_ORDEM'
              Width = 50
            end
            object cxgrdPgtoEfetuadosDBTableView1ECFF_DESCRICAO: TcxGridDBColumn
              DataBinding.FieldName = 'ECFF_DESCRICAO'
              Width = 392
            end
            object cxgrdPgtoEfetuadosDBTableView1CFPG_VALOR_TRANSACAO: TcxGridDBColumn
              Caption = 'Valor Pago (R$)'
              DataBinding.FieldName = 'CFPG_VALOR_TRANSACAO'
              Width = 145
            end
          end
          object cxgrdPgtoEfetuadosLevel1: TcxGridLevel
            GridView = cxgrdPgtoEfetuadosDBTableView1
          end
        end
        object pMensagem: TPanel
          Left = 5
          Top = 166
          Width = 620
          Height = 99
          Align = alBottom
          BevelOuter = bvLowered
          BevelWidth = 2
          BorderStyle = bsSingle
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          Visible = False
          object lMensagemOperador: TLabel
            Left = 2
            Top = 2
            Width = 612
            Height = 91
            Align = alClient
            Alignment = taCenter
            Caption = 'lMensagemOperador'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -19
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
            WordWrap = True
            ExplicitWidth = 197
            ExplicitHeight = 23
          end
          object Label10: TLabel
            Left = 2
            Top = 4
            Width = 138
            Height = 13
            Caption = '| Mensagem Operador |'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
        end
      end
    end
    object pnlBotoes: TPanel
      Left = 2
      Top = 2
      Width = 1190
      Height = 71
      Align = alTop
      Padding.Left = 3
      Padding.Top = 3
      Padding.Right = 3
      Padding.Bottom = 3
      TabOrder = 2
      DesignSize = (
        1190
        71)
      object lblMenuFiscal: TLabel
        Left = 74
        Top = 36
        Width = 144
        Height = 16
        Anchors = [akTop, akRight]
        Caption = '[Ctrl+F12]: Menu Fiscal'
        Color = clBtnFace
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object imgF1_MenuFiscal: TImage
        Left = 4
        Top = 4
        Width = 65
        Height = 63
        Cursor = crHandPoint
        Align = alLeft
        Picture.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000030
          0000003008060000005702F9870000000467414D410000B18F0BFC6105000000
          097048597300000AE900000AE901FD75CED30000000774494D4507D3081B0A2E
          24D5853755000011B3494441546843ED59695095679A4DD774E5CF4C55FF9D54
          A6663AFD2395EE44B318C77427DA66E9CEAA715FA226EE49D4183720A8414001
          1101D95715917DDF514040B880EC9B6C172EF7B2EF9BB25FE0CC793EEE1532A6
          925ED2DD3553FD543DF5DD05F8CE79DFF39EE7793E9EF867FC7F89D6D6D6A76B
          6B6BB75455555D6446575454E49494949415171797DDBB772FAFB0B0303E2F2F
          CF293F3F7F575151D133FC959FCDFFE63F307A7A7A9E6A6A6AFAA6A6A64640CE
          949696A2A1A1012D2D2DE8ECEC44575797722539E5F3B2B23264666622313171
          F6F6EDDBB5E9E9E9D62A95EA57863FF7F78BB6B6B65FAAD56A3FAEF038571D24
          82E9E969CCCECE42AFD7636A6A0A939393181B1BC3E8E8A8920F1F3E7C948383
          830A2121131111319D909010C1D7CF1BFEFCDF2E78F327EBEBEB2D097C8C2B8F
          898909CCCDCD29A08580BC971C1F1F57D208FCC18307181E1EC6D0D010FAFBFB
          1FE5C0C000DADBDB919D9D8DC0C0C0A9A8A82897B0B0B07F33DCEEA70DAEFAB3
          A269EA7B4E801981CB6A4BEA4940F2E1C810DA5BB468ACAF415D7505EA998D75
          3568D56AD0D7D385A1C101F4F7F529BB26129394D71A8D0624007F7FFFA6B8B8
          B8570DB7FD698237798BE007743A1D2466666614D0F3B29951809514AA101D9F
          02F788BBB08FAE82458C06DF44EB601AA5837944236C22ABE01E9D8FA4F46C54
          9715A14DD78C9EEE6E747474808BA3A49C97ACAC2C787B7B8F91CC56C3EDFFBA
          E8EEEEDE205AEFEDEDFD8E5C844477673B6EA726C3354A05CBE41E98A64EC134
          651C2649E33891388AAFE31FE048EC30BE8C1AC2FE88217C1636846D41033818
          DC0297986214E4E542A751A39DE0E5E0CB020911BA143C3C3CF42121215F1860
          FC65C13FF6366D7042B42A07D4B8EA533CA0793999F08CCE8555FA282CEF4CC3
          327D02166963387B7B0CA753476196FC1027131FE058FC308EC40C91C4200E84
          0F604F681F7606F56153403FB65CEF806B5C296ACA8BD0A2D3A2B9B91972B6E4
          2A8EE6E2E2A20F0808D86180F3E7050FD9B35C89415979012FC0258706FA1019
          130BFB5B5DB8903D0BDBEC29252F644EC03A7312561942641C676E8DC12CE521
          4E2924464862189F470D605F583F3E0BEEC38EC01E6C09E8C147FEDD3810A841
          AEAA009AC6063436362A0E2557D60D3838388C5FBD7A758501D69F163CA44FCA
          81D56AB58A54C412057C4F67076E46C4C336731CF63933B8943385CBB97A38E4
          4CE3E2DD499CCF18C3B7A9C3308DEFC3D1880E7C49A9EC0FD4622F7377602BF6
          0477624F482F76CB2EDCECC3B6C06E6CBCD68D8FFC3AB1C6B71DB7B28BA0AEAF
          059D0E62CF4284160B3B3B3B2D0FF72F0CF07E3CC42A2B2B2BE704BCD8A21018
          ECEF4560643CECB8DA0EB93370CC9BC6957C5E73276199D207CB381D7C325A91
          54DC83C2DA21A8756368EF9C4457F734B4AD1328AD1D418CAA0B96918DD8E051
          8BED011DD8CE5DD84C02EBFCBAF0A17707DEF5E499CA2D43035D4B08B0402A24
          BCBCBC6427FC0DF07E38E8CBBFA474C6C4B71F79FAD828A263E3609B354EF07A
          38E5EBE1923F0BB7023D6C923BD14C80E30F818951609C39CAD7922323A0FF83
          850BB44FE6003FE355AB9BC6D9903AACF15063F3F52EACBFDA858F7CDA15027F
          74D7A1B8B41CB5F7EF8396AD24D5004B4BCB199E891FB75732F7932D94032B7E
          2FABAFE28115CD8B6C1C55D3043F03CFA259E60CCC6F16637A0C2C56F3C9BAF5
          28E5BD9060FD62D10268FFF47CA0B79B9FF3B57B8206EFBBD661BD3F25E4D389
          F73DDBF0A66B1B3EBBD604F5FD72545654A0BCBC5C21C142870B172E241B607E
          7FD0019E624F332EAB2F6D8054D1F6561DDD4685F33CB0A279A73C3DDCEECDC0
          BB08F02281537E2A4C4FCC03E666617A0A6069C01C7356CFF793F3DFC94EB0F8
          829E00DA3F789C30441287BC4BB0D64B3B4FC0AB0DEFB8B76285530BFC6FD7E1
          7E65B9E2469262AD67CE9C99E179586280FB7870F5CDD9452AB291F23F46E9DC
          4E4D8165DA286CA87D2170C548A004F02C24017F15E6A659DC981255752DB811
          93898B3E31B0F389E3EB6C74F58C5286F33B61DC05D62CB0FE21A3A0076F3B94
          61ADEF0281DFBBE8B0FA8A160D355528A57C04BC90707777878585859B01EEE3
          41F065525004FC08F7BEB3BD151E31F9389731059BCC29D8DFE50EA866E05A30
          03AFE2597891C0E9C062A207C253F2B1F3B40FB65B47E0734F150E5F2DC7E7BE
          A5D8669F8695071C5154AEC303CA49764108B083601566B6CDE1B533698A0BBD
          EF3D4F6035092C73D0C13F4D8D8A5216BC8202B00D477C7C3C4C4C4CBA56AF5E
          FD7303E48560D17A3A272767C6D8740981A2825C56D85E1298C0853B13B8983D
          49DB9C863377C19D24DC0BF5B04D6EC357EEE938EA9307AB8476D8658CC22E6B
          02E7F9F316E963304F7980FD576B70C2251E9394D86202ECE330C0D7CB4D12F0
          91773BDEE31978C78D04AEE8F0DBCB5A6CF2D1405D5B01B6DC2036A52E9C3A75
          6A8E527ABC2E70F5B70A53012E9577646418B189A96C0F2661C1EA6A9D310E9B
          AC4965178C245C48C259C5F759A38A9D3AF073F9FE027FCE327D1C6759D0CC59
          95BF8AE8C651929CA08CFEF70E34348E638559B2424024F4B65B0B7E4F02AF3B
          6AF1BC6D332AEFD7E1EEDD6CA54712123636363033333B6180BD10D498BDE85F
          7A756975BBBB3AE015938B53C913ACAAA3384740B2AAB6047789201D72F40A11
          29648E2A3D2E0978EE900D2BB215C94A5B713A95D538790C0782B4708F2DC718
          0FF377CE000F73D4AD46ACB4CEC58762A31EED78DBB505AB9C75F89D633396D8
          6910A1D222373B0B191919B873E70E5C5D5D45468106D80BC19E27468A471FEF
          20ED83A6A11E97E3AA712A69943278A8F43842C29A2404A41011C01779B8ED78
          95F7D24E18C1CBCF4B2BF155542FF67A1462A05FAFD40321202E243B30426BFD
          C43A16EF3AD5B090490D68C55B24B0D2594B0935E3455B0D6CE29B51C8A68F13
          9C92ACC83876ECD83D03EC85A07DE64AD51302EC405153550EABD8261C4F7800
          D3A40724318AB3EC6F049C9510E1B9901D31A6484C6473EEF6384E73C74C1286
          B13FA88505EB3E7AFAA6947A20B54056BF9BE08728A5C0B84AAC304DC2475E2D
          F88045CC7880DF70D2E2358766BC64DB84AF42B4282FCA474A4A0A929393957A
          70E4C811AD01F642F080940901012F7D79555909CEC66A71346E042713461412
          DF7045A5D394D5152296CC73D4B9BCFE969F499A240CE2E08D26D8C7374255DD
          8F291E5CCE388F6A401FF321C904C557E295C301F8C04DADE85F91CF22FDFFF7
          250D77A0099F0568505D7A4FE668A52F0A0A0AC2A14387060CB017223737B75C
          2AB08097AC2E2FC1E9182D0EB38BFC3A6E182748423A4B53B6C942440EA79031
          A679CA18490EC32CB40133043DC996E281B4115C75012FAB3F4AE0DAE6711CB2
          09C7F2A321F8D0AD1E6B7D3A14FBFC0357FFCD45F2596EAFC152DB46EC0ED0A1
          B2381F3131314ADEB87103070F1E1C34C05E089EF2BCEAEA6A654695A1A28655
          D022BA095F7018917EFE280713698B8D444CB82392B233CA35F1218EC5F4E1B0
          57AED217096849D1BC802FAFEA8189633496ED77C71F6D72B0CEA7191FB30BFD
          9004DEF558E43E94CF0ACA67D9C526FCE67C238E5242C50539888C8C54D2D7D7
          17FBF7EF6F31C05E88CCCCCC78699A04BC14B386DAFBB08FBD8FBDE143F82272
          1087A2071F11911D1132C717E5319E95C391BD38E8928931AEB4C845F42E294D
          DC21DB08BC752E0D1BBC9BB0F16AA7D2FFAC95F6C1B8FA24B052DC87AB2FF279
          C5AE09CF59A96197DC8AACF45B080F0F57D2D9D919FBF6ED2B36C05E88F4F474
          27F1592120A35D73931ABE0985D815CA7130BC1F072306E68970B23A1C3DBF2B
          8BF32B1958C2BAB1CF3943E938C56524C52E07B90B663E2AACF76CC2E6806EA5
          FB5CE3DB810FBCE83C1EAD8A751AB52FABFF2A57FF25CAE757166A2494762326
          2A021C2F111A1A0A2B2B2BECDDBB37D4007B216851BB929292948750F284A0B9
          5983DB9939D8CA197677481FF686F6633FA729190B3F2799CF4946081953DEEF
          0BEE22814C4CB00B1D14DD8B7C98A32464EE5780B52420E0D712BCD8E6BBC6CA
          4BE75949E918B5FF32577FE90535FEEB2C27338D0E41749E9B376F223838582C
          14BB77EF3637C05E08AEFE33DCA2599947659C6B625694DCC31721ADD8C1E9E9
          D3604E52242233AD9091D17071EE0F23D1A01E6C732A808577064C2E47E39443
          144E32CD5D53B0F55236096895A64DC02B6D8348C765A170ADA07444FB2FDA34
          E2396B35BBD466D455958073B19262A1BB76EDC2CE9D3B5719607F277E161B1B
          5BCB7A00B55AAD8C75F5B5D5F048ACC0C6805E7CC2E969C7CD5EEC0AEAC5A792
          9C6B65B635A610DC49021B7D1AF18E6D3E565B6561E5B93B78C3E20E565AE6E0
          1DC76ADA651B07970E05BCE85E8A96807F241DFB79E92CE1EAFF27573FBCB017
          B1D111B87EFD3AAE5DBB062727276CD9B2A57FCF9E3D4F1A307F37D8ED594BC7
          2704A42AD7318B0BF2B1E57A27B3075BA9DF6D37BAB1FD468F4268710AB94DFE
          ADF836420BBF94767825B6C033A1850BD0C2C1A5052E6CF4DE74AA9B970D752F
          96B9CAA07B295A8BA5F39C55030FB11A6DDA46F8F9F929C9C11E274E9CC0279F
          7C72D500F7F1484B4B7B865B352D762A046426BDCF8AEC9D5C890F7C39805FED
          C6A66B5D9C63991C05B75CEF7E949B99EF39572320A9199DAD404B33D0AA0574
          9AF96B7D9D1E2F9BDFC13B046E94CD62F0E23A4B299DE7CF37E0E9D3F5882BED
          5356DFC7C747B14E998BB9FA7394CF6B06B8DF1F3CED1152F184807126AD2A2D
          C2C1A0667C48FD7EECD78175B440B1C1C5299FBD694FB2D175D0341270FD77B3
          A26202CF1F4F9C3FB0CE2D8F8117DDBF705E4DE769C0F66B2D68AC2987A7A787
          3CA55348B08D1602B984F8C38FE5E3E2E29EE72F4D494DA8ACAC5466D28AF232
          DC2B2CA1F5B5E103EF0EA5F4CB10BE867A96143F5FC3F7ABECCAE01B55CFAD87
          42A2B909A01B2BD7FBD57AFCFA582256F2B0FECE8907D641F318F8672D1BF092
          8D9A6D76277CBC3D49603E39CC63E3C68DB35CFDB70C307F3878DA5DA464CBEA
          CB282764CA391965E657281AFE031B2F39888B533E5FEDC0C2E79085B32E69F8
          E67232BE714C829943125FA7C0D44D8517CDEF72D5354AA112AF7FD9AED1209B
          79F0BFA6F3A8DBFA7033E01A3C383EBAB9B929040E1C3880CD9B37471BE0FD78
          F0C4FF2BFBEE46BA12B7BE026CB521EE5452780FD945552CFDF46ED7790F37E6
          DBEEA2ED66BC7EBE182F9BA5E3A553A9587A32054B4EA4E005E652F31C2CB7AD
          55C08B558ADBC88115CD8B6C64E535ED03080DB9A90097BE5FAEE6E6E658BB76
          6DCFA64D9BFEDD00EF4F0B1EE6571D1D1DC7A40797A15AC639367CCA03D98A8A
          4AEC09A40C1CE79D44AAA8E42A6A7B159B31294A6F50E3AF732CFC2D75FEDA25
          B607B4C8658AD3B0CBE4AA8B553E67DD80FFE081DD41CD8B6C02AEF92BC04532
          92E7CF9FC7C71F7FACA7F6DF33C0FAF382D6B5E5D2A54B7A212104E41F11F25F
          953B7732505B5984C06C0DDE72D162D9A5F919568A9154D3D7A42839CCB7C4CB
          EDE71B33B1C8170D1E2F454AAAEC2BFC3CBAA41F0DD5C5F07073852B415FB972
          45493B3B3BAC5FBF7E96E08F19E0FC65410FFEC2D6D656CFC3AD1090D14E08A5
          72C0C8CECC407D4D2589E8B0D97F7E867DC1468325ECE3971A7209575BBACA67
          D9983DC3DE460AD43A6F2D228BFB149F0F0F0D22606765C58DE0ADADAD05FC1C
          C15B1A60FC75412D6E3D77EEDCB8544421909A9A0AE99BC46EE59CDC4E494635
          DB8E9A3A35628BDAE090DA8E63E1F260B7057B99C7C25A7139AD1349E5BD68D2
          B6D0960B107CF3065C0C80A5C3942A2B57B14B6A5EBF6DDBB6AF0DB7FF698224
          569C3D7B566B6F6F0FD90D2120D7E8E868A54F0F0B0B4348701022C343919A18
          8FEC8C5BC8CB4E872A2B0D596929888F8EC4B5ABBE70737551742E69042F49A9
          4A9789356BD6F472E5DF37DCF6A70DEAF217DC5E7F333333BDDC54800B01E9D3
          A5DD95714F1A2E69BCA4F44B0B2045488A9154520F0F0FC55916CBE5F2E5CB38
          7AF428D6AD5B37BB61C386685E9F32DCEE6F1774876567CE9C493A7EFCF88CE8
          55401A0948FD90C64B9E1E480B20DF19C1CBA341A345CAEF7DF9E5978AD659A4
          72B66FDFFEA6E1CFFFFDC2C2C2E205131313D7C3870FB773D09E33353595C7E0
          8A83D082155DCB0A5FBC78519E692AFAE63C8BAD5BB78A3D8A54FC085C9EB2FD
          63FF6BFFE9A79FFECBC99327971F3972E46B9209204815AB670335DDC6E1A39D
          DF37B20DC8DFB1634730D384A057F2BBEF6F89FF19FFA7E28927FE0768BEB1AE
          D50B5BD30000000049454E44AE426082}
        Stretch = True
        Transparent = True
        ExplicitLeft = 244
        ExplicitTop = 13
      end
      object Label6: TLabel
        Left = 144
        Top = 19
        Width = 4
        Height = 16
        Anchors = [akTop, akRight]
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object Label7: TLabel
        Left = 74
        Top = 19
        Width = 123
        Height = 16
        Anchors = [akTop, akRight]
        Caption = '[F1]: Ajuda Sistema'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object pMensagemOperador: TPanel
        Left = 224
        Top = 4
        Width = 962
        Height = 63
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 0
        object lMensagemCliente: TLabel
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 956
          Height = 57
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Color = clWindow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGreen
          Font.Height = -37
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          WordWrap = True
          ExplicitLeft = -143
          ExplicitTop = -47
          ExplicitWidth = 1105
          ExplicitHeight = 110
        end
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 1136
    Top = 728
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 15395562
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8404992
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clGray
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clYellow
    end
  end
end
