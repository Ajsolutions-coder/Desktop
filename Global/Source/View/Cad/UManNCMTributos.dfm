inherited FrmManNCMTributo: TFrmManNCMTributo
  Caption = 'Manuten'#231#227'o de NCM - Tributos'
  ClientHeight = 549
  ClientWidth = 670
  ExplicitWidth = 682
  ExplicitHeight = 587
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 489
    Width = 670
    ExplicitTop = 473
    ExplicitWidth = 666
    inherited btnCancelar: TcxButton
      Left = 365
      LookAndFeel.SkinName = ''
      ExplicitLeft = 361
    end
    inherited btnConfirmar: TcxButton
      Left = 466
      LookAndFeel.SkinName = ''
      ExplicitLeft = 462
    end
    inherited btnFechar: TcxButton
      Left = 567
      LookAndFeel.SkinName = ''
      ExplicitLeft = 563
    end
  end
  inherited pnlDados: TPanel
    Width = 670
    Height = 489
    ExplicitWidth = 666
    ExplicitHeight = 473
    inherited pgcManutencao: TPageControl
      Width = 666
      Height = 485
      ExplicitWidth = 662
      ExplicitHeight = 469
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 658
        ExplicitHeight = 457
        inherited pnlDadosPrincipais: TPanel
          Width = 658
          Height = 457
          ParentFont = False
          ExplicitWidth = 654
          ExplicitHeight = 441
          object lbl1: TLabel
            Left = 10
            Top = 9
            Width = 13
            Height = 13
            Caption = 'UF'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 360
            Top = 9
            Width = 127
            Height = 13
            Caption = 'Caracter'#237'stica Destinat'#225'rio'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 516
            Top = 9
            Width = 107
            Height = 13
            Caption = 'Caracter'#237'stica Produto'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label8: TLabel
            Left = 59
            Top = 9
            Width = 27
            Height = 13
            Caption = 'CFOP'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label51: TLabel
            Left = 10
            Top = 51
            Width = 34
            Height = 13
            Caption = 'Origem'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label5: TLabel
            Left = 141
            Top = 9
            Width = 74
            Height = 13
            Caption = 'Grupo de CFOP'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object dbcbbNCMT_ESTADO: TcxDBLookupComboBox
            Left = 10
            Top = 25
            DataBinding.DataField = 'NCMT_ESTADO'
            DataBinding.DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
            ParentFont = False
            Properties.CharCase = ecUpperCase
            Properties.KeyFieldNames = 'EST_ID'
            Properties.ListColumns = <
              item
                FieldName = 'EST_SIGLA'
              end>
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = DMCidade.dsLISTA_ESTADO
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.HotTrack = False
            Style.IsFontAssigned = True
            TabOrder = 0
            OnExit = dbcbbNCMT_ESTADOExit
            Width = 43
          end
          object pnl1: TPanel
            Left = 2
            Top = 151
            Width = 654
            Height = 188
            Align = alBottom
            BevelOuter = bvNone
            Caption = 'pnl1'
            ShowCaption = False
            TabOrder = 7
            ExplicitTop = 135
            ExplicitWidth = 650
            object grpICMS: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 648
              Height = 108
              Align = alClient
              Caption = '| ICMS |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 644
              object lbl12: TLabel
                Left = 303
                Top = 20
                Width = 47
                Height = 13
                Caption = 'ICMS (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl18: TLabel
                Left = 389
                Top = 20
                Width = 65
                Height = 13
                Caption = 'Red. BC. (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl5: TLabel
                Left = 10
                Top = 20
                Width = 102
                Height = 13
                Caption = 'Modalidade BC. ICMS'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label3: TLabel
                Left = 561
                Top = 20
                Width = 41
                Height = 13
                Caption = 'FCP (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label78: TLabel
                Left = 475
                Top = 20
                Width = 74
                Height = 13
                Caption = 'Diferimento(%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label76: TLabel
                Left = 10
                Top = 60
                Width = 98
                Height = 13
                Caption = 'Motivo Desonera'#231#227'o'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label77: TLabel
                Left = 503
                Top = 60
                Width = 108
                Height = 13
                Caption = 'C'#243'digo Beneficio Fiscal'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object dbcbbNCMT_ICMS_MOD_BC: TJvDBComboBox
                Left = 10
                Top = 36
                Width = 287
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'NCMT_ICMS_MOD_BC'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  ' 0 - MARGEM VALOR AGREGADO (%)'
                  ' 1 - PAUTA (VALOR)'
                  ' 2 - PRE'#199'O TABELADO M'#193'X. (VALOR)'
                  ' 3 - VALOR DA OPERA'#199#195'O')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '0'
                  '1'
                  '2'
                  '3')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtNCMT_ICMS_ALIQ: TJvDBCalcEdit
                Left = 303
                Top = 36
                Width = 80
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                DataField = 'NCMT_ICMS_ALIQ'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
              end
              object dbedtNCMT_ICMS_RED_BC: TJvDBCalcEdit
                Left = 389
                Top = 36
                Width = 80
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                DataField = 'NCMT_ICMS_RED_BC'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
              end
              object dbedtNCMT_FCP_ALIQ: TJvDBCalcEdit
                Left = 561
                Top = 36
                Width = 80
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 4
                DecimalPlacesAlwaysShown = True
                DataField = 'NCMT_FCP_ALIQ'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
              end
              object dbedtNCMT_DIF_ALIQ: TJvDBCalcEdit
                Left = 475
                Top = 36
                Width = 80
                Height = 21
                Hint = 'Percentual diferimento CST 51'
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 3
                DecimalPlacesAlwaysShown = True
                DataField = 'NCMT_DIF_ALIQ'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
              end
              object dbcbbNCMT_MOT_DESON: TJvDBComboBox
                Left = 10
                Top = 76
                Width = 487
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'NCMT_MOT_DESON'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  '0 - N'#194'O POSSUI'
                  '1 - T'#193'XI'
                  '2 - DEFICIENTE F'#205'SICO'
                  '3 - PRODUTOR AGROPECU'#193'RIO;'
                  '4 - FROTISTA/LOCADORA'
                  '5 - DIPLOM'#193'TICO/CONSULAR'
                  '6 - AMAZ'#212'NIA E '#193'REAS DE LIVRE COM'#201'RCIO'
                  '7 - SUFRAMA'
                  '8 - VENDA A '#211'RG'#195'O P'#218'BLICO'
                  '9 - OUTROS'
                  '10 - DEFICIENTE CONDUTOR'
                  '11 - DEFICIENTE N'#195'O CONDUTOR'
                  '12 - ORG'#195'O FOMENTO'
                  '90 - SOLICITA'#199#195'O FISCO')
                ParentFont = False
                TabOrder = 5
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '0'
                  '1'
                  '2'
                  '3'
                  '4'
                  '5'
                  '6'
                  '7'
                  '8'
                  '9'
                  '10'
                  '11'
                  '12'
                  '90')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtNCMT_COD_BENEF: TcxDBTextEdit
                Left = 503
                Top = 76
                DataBinding.DataField = 'NCMT_COD_BENEF'
                DataBinding.DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                ParentFont = False
                Properties.Alignment.Horz = taCenter
                Properties.CharCase = ecUpperCase
                Properties.MaxLength = 14
                Properties.ReadOnly = False
                TabOrder = 6
                Width = 138
              end
            end
            object grpICMSST: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 117
              Width = 648
              Height = 68
              Align = alBottom
              Caption = '| ICMS ST |'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              ParentFont = False
              TabOrder = 1
              ExplicitWidth = 644
              object lbl6: TLabel
                Left = 13
                Top = 20
                Width = 117
                Height = 13
                Caption = 'Modalidade BC. ICMS ST'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 279
                Top = 20
                Width = 62
                Height = 13
                Caption = 'ICMS ST (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl4: TLabel
                Left = 475
                Top = 20
                Width = 76
                Height = 13
                Caption = 'Red. BC ST (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object lbl7: TLabel
                Left = 364
                Top = 20
                Width = 43
                Height = 13
                Caption = 'MVA (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label6: TLabel
                Left = 558
                Top = 20
                Width = 56
                Height = 13
                Caption = 'FCP ST (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object btnMvaAjustado: TSpeedButton
                Left = 443
                Top = 35
                Width = 25
                Height = 22
                Hint = 'Editar Cliente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000C40E0000C40E00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FF046209035F09035606014F04014C0401
                  4C04014C04014C04014C04014C04014C04013D03FF00FFFF00FFFF00FF078216
                  0C9C23099A1D07961505920F03900B038F0A038F0A03900A03900A038F0A0396
                  0B027407013D03FF00FFFF00FF0D982513B53A0FAF2D0CAC2309AB1C06A71504
                  A50E03A50C03A50C03A50C03A40C03AC0D03960A014C04FF00FFFF00FF10A02D
                  1CB44916AD3911A92F7BCF88FFFFFF4DBB58059F10039E0CDFF2E0FFFFFFFFFF
                  FF75C279014D04FF00FFFF00FF11A12F28B85B1FB24C18AD3D12AA35E0F4E4C1
                  E8C708A41A76CB7EFFFFFF4AB9509DDCA0FFFFFF014C04FF00FFFF00FF11A12F
                  3EC2702DBA5F1FB54E18AD427ED191FFFFFF50C0639FDBA7FFFFFF4BB9539DDB
                  A0FFFFFF487E4BFF00FFFF00FF11A12F5CCC88FFFFFFFFFFFFFFFFFF59C678E1
                  F4E6C3EACB7BD08AFFFFFF4DBB5A9DDDA2FFFFFF014D04FF00FFFF00FF11A12F
                  DBF4E5E7F7ED2AB85BE2F5E9C5EBD259C67BFFFFFF54C36EC2E9C9FFFFFFFFFF
                  FF9DD5A2025405FF00FFFF00FF11A12FEEFAF3E8F8ED2FBB5FC7EDD4E2F5E81C
                  B24EC5EBD1C4EBCF13AC370FA92D0DAC2709991B035F09FF00FFFF00FF11A12F
                  E0F6E8E9F8EF3DC06BE5F6EBC8EDD523B5555ECA83FFFFFF59C67915AD3B12AF
                  350D9E25056B0CFF00FFFF00FF11A12F93DEB1FFFFFFFFFFFFFFFFFF6DD0902C
                  BA5D2BB85CC7ECD4E2F5E819B04817B14210A12F06760FFF00FFFF00FF11A130
                  99E1B590DDAD78D59A6CD0915DCB864CC6783FC16D2CBA5D20B5531DB2511CB5
                  4F15A93D088414FF00FFFF00FF11A12F79D79F99E1B69DE2B893DEB183DAA56D
                  D3954FC97E35BF6824B75920B5551FB85818AD43098E16FF00FFFF00FFFF00FF
                  22A94037B55539B55637B55433B2502AAF4921AA401AA63913A43112A13212A4
                  310C9A23FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                ParentFont = False
                OnClick = btnMvaAjustadoClick
              end
              object dbcbbNCMT_ICMS_ST_MOD_BC: TJvDBComboBox
                Left = 13
                Top = 36
                Width = 260
                Height = 21
                Style = csOwnerDrawVariable
                DataField = 'NCMT_ICMS_ST_MOD_BC'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = '2'
                Font.Style = []
                ItemHeight = 15
                Items.Strings = (
                  '0 '#8211' PRE'#199'O TABELADO OU M'#193'XIMO SUGERIDO'
                  '1 - LISTA NEGATIVA (VALOR)'
                  '2 - LISTA POSITIVA (VALOR)'
                  '3 - LISTA NEUTRA (VALOR)'
                  '4 - MARGEM VALOR AGREGADO (%)'
                  '5 - PAUTA (VALOR)')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  '0'
                  '1'
                  '2'
                  '3'
                  '4'
                  '5')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtNCMT_ICMS_ST_ALIQ: TJvDBCalcEdit
                Left = 279
                Top = 36
                Width = 78
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 1
                DecimalPlacesAlwaysShown = True
                DataField = 'NCMT_ICMS_ST_ALIQ'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
              end
              object dbedtNCMT_ICMS_ST_RED_BC: TJvDBCalcEdit
                Left = 474
                Top = 36
                Width = 78
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 3
                DecimalPlacesAlwaysShown = True
                DataField = 'NCMT_ICMS_ST_RED_BC'
                DataSource = DMNCMGrupo.dsLISTA_NCM_TRIBUTO
              end
              object dbedtNCMT_ICMS_ST_MVA: TJvDBCalcEdit
                Left = 364
                Top = 36
                Width = 78
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 2
                DecimalPlacesAlwaysShown = True
                DataField = 'NCMT_ICMS_ST_MVA'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
              end
              object dbedtNCMT_FCP_ST_ALIQ: TJvDBCalcEdit
                Left = 558
                Top = 36
                Width = 78
                Height = 21
                DisplayFormat = ',0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowButton = False
                TabOrder = 4
                DecimalPlacesAlwaysShown = True
                DataField = 'NCMT_FCP_ST_ALIQ'
                DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
              end
            end
          end
          object dbcbbNCMT_TIPO_DEST: TJvDBComboBox
            Left = 360
            Top = 25
            Width = 150
            Height = 22
            Style = csOwnerDrawVariable
            DataField = 'NCMT_TIPO_DEST'
            DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '2'
            Font.Style = []
            Items.Strings = (
              'TODOS'
              'CONSUMIDOR FINAL'
              'SIMPLES NACIONAL'
              'MICRO EMPREENDEDOR'
              'IND'#218'STRIA'
              'PRODUTOR RURAL')
            ParentFont = False
            TabOrder = 3
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'T'
              'C'
              'S'
              'M'
              'I'
              'P')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbcbbNCMT_TIPO_PROD: TJvDBComboBox
            Left = 516
            Top = 25
            Width = 130
            Height = 22
            Style = csOwnerDrawVariable
            DataField = 'NCMT_TIPO_PROD'
            DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = '2'
            Font.Style = []
            Items.Strings = (
              'INDUSTRIALIZADOS'
              'COMERCIALIZADOS')
            ParentFont = False
            TabOrder = 4
            UpdateFieldImmediatelly = True
            Values.Strings = (
              'I'
              'C')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object dbedtNCMT_CFOP: TJvDBComboEdit
            Left = 59
            Top = 25
            Width = 76
            Height = 21
            DataField = 'NCMT_CFOP'
            DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Glyph.Data = {
              36060000424D3606000000000000360000002800000020000000100000000100
              18000000000000060000120B0000120B00000000000000000000FF00FF314B62
              AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
              325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
              106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
              379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
              00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
              00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
              9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
              A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
              FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
              DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
              FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
              D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
              F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
              C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
              FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
              DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
              B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
              FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
              D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
              C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
              BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
              F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
              A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
              E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
              6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
              9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
              FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
              FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
              00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
            NumGlyphs = 2
            ParentFont = False
            TabOrder = 1
            OnButtonClick = dbedtNCMT_CFOPButtonClick
            OnExit = dbedtNCMT_CFOPExit
          end
          object GroupBox1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 342
            Width = 648
            Height = 110
            Align = alBottom
            Caption = '| Mensagem Fiscal |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 8
            ExplicitTop = 326
            ExplicitWidth = 644
            object btnAlterarNCM: TSpeedButton
              Left = 125
              Top = 19
              Width = 25
              Height = 21
              Hint = 'Editar Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                00000000000000000000000000000000001F421C11FF30140DEC190A06B30304
                075F0000001B0000000500000000000000000000000000000000000000000000
                00000000000000000000000000000000001E663C2BE7B9C7D2FF7889A2FF2441
                82FF051033AF0000002100000005000000000000000000000000000000000000
                0002000000090000000E0000000F0000002041261BAE879AB2FFC8E3F5FF1F66
                B6FF2B6BA8FF051236AD0000001F000000040000000000000000000000000000
                00088C6657C0C38C7AFFC38C79FFCBA395FFA89894FF488BC3FFDEFEFDFF51B4
                E3FF1F68B7FF3173AEFF061538AA0000001C0000000400000000000000000000
                000CC5917EFFFDFBFAFFFCF8F6FFFAF7F5FFECEAE9FF7CA3BFFF479FD2FFDEFE
                FDFF59BFE9FF216BB9FF367BB3FF07173AA70000001A00000004000000000000
                000CC79481FFFEFBFAFFF9F0EAFFF8F0EAFFF7F0EBFFE8E4E1FF7EA4BFFF4BA5
                D5FFDEFEFDFF61CAEFFF246FBCFF3B83B9FF081A3DA300000018000000000000
                000BC99786FFFEFCFBFFF9F2EDFFF9F2EDFFF9F0EBFFF8F2EDFFEBE7E5FF82A7
                C2FF4EAAD7FFDEFEFDFF68D4F4FF2875BEFF3F8BBEFF091B3F9E000000000000
                000ACB9C8BFFFEFDFCFFFAF3EFFFFAF4EEFFFAF3EEFFFAF1ECFFF8F2EEFFEDE9
                E7FF85ABC7FF51AEDAFFDEFEFDFF6EDDF8FF2C7BC2FF18448BFF000000000000
                0009CFA08DFFFEFEFDFFFBF5F1FFFBF5F0FFFBF4F0FFFAF3EFFFFAF3EFFFF8F4
                EFFFEFECE9FF89AECAFF54B1DCFFDEFEFDFF4FA6D4FF102C4E93000000000000
                0009D0A393FFFEFEFDFFFAF5F3FFFBF6F2FFFBF5F1FFFBF5F0FFFBF5F0FFFAF4
                EFFFFAF6F1FFF3EFEDFF83A0B8FF357FBCFF173A598F0000000C000000000000
                0008D3A897FFFEFEFEFFFBF6F4FFFBF6F4FFFCF6F3FFFCF6F3FFFCF4F2FFFBF5
                F1FFFBF5F0FFFAF6F3FFE2CCC4FF000000160000000600000001000000000000
                0007D3AB9AFFFFFEFEFFFCF8F6FFFCF7F5FFFCF7F5FFFBF6F4FFFBF6F4FFFCF6
                F3FFFCF6F2FFFBF6F1FFD1A494FF0000000C0000000000000000000000000000
                0006D8AE9DFFFFFFFEFFFDF9F7FFFDF9F7FFFCF8F7FFFCF8F6FFFCF7F5FFFBF7
                F5FFFBF7F4FFFCF7F3FFD3A897FF0000000B0000000000000000000000000000
                0006D8B0A0FFFFFFFFFFFDFAF9FFFDFAF8FFFDFAF8FFFDF9F7FFFCF8F7FFFBF8
                F6FFFBF7F6FFFCF7F5FFD4AC9BFF0000000A0000000000000000000000000000
                0005D9B3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFEFFFEFEFEFFFFFE
                FEFFFEFEFEFFFEFEFEFFD7AE9EFF000000090000000000000000000000000000
                0003A3867AC0DBB5A5FFDAB5A4FFDAB5A4FFDAB4A4FFD9B3A3FFD9B3A3FFD9B3
                A2FFD9B2A2FFD8B2A2FFA08377C2000000060000000000000000}
              ParentFont = False
              OnClick = btnAlterarNCMClick
            end
            object btnIncluirNCM: TSpeedButton
              Left = 100
              Top = 19
              Width = 25
              Height = 21
              Hint = 'Incluir Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36040000424D3604000000000000360000002800000010000000100000000100
                2000000000000004000000000000000000000000000000000000000000000000
                0000000000020000000A170D0738542D1894814626D193502AEA924F2AE87F45
                25D0522C17931209053000000009000000010000000000000000000000000000
                00030201011159311B97A96239FAC58957FFD6A36DFFDDAF75FFDDAF74FFD6A4
                6BFFC58956FFA46137F53C2112730000000F0000000300000000000000020201
                0110744226B9BC7C4DFFDDAE77FFDEB076FFE2B782FFE3BB87FFE3BC86FFE1B7
                82FFDEAF74FFDBAB72FFBD7E4EFF6F3E24B50000001000000002000000085C36
                2095BE8053FFE0B37CFFDFB076FFDEB177FFB78254FFAA7144FFAB7245FFBC88
                59FFDFB279FFDFB277FFDEB077FFC08253FF55321D920000000A190F0932B070
                47FADFB27DFFDFB27AFFE0B37BFFE0B57DFFA56B3FFFF5EFEAFFF8F3EEFFAB72
                45FFE2B67EFFE0B47CFFE0B47BFFDEB079FFB3734AFB130B072F613C2795CD9B
                6FFFE2B780FFE5BD89FFE7C291FFE8C393FFA56B3FFFF1E6DEFFF9F5F1FFAA71
                44FFE8C494FFE8C393FFE5BF8CFFE1B77FFFD09C6EFF5434218B935E3DD2DCB3
                83FFE3B781FFBA8659FFA97043FFAB7245FFAC7346FFF5EDE6FFFAF6F3FFAD75
                47FFB0784AFFB17A4BFFC29162FFE4B983FFDEB17EFF8E5B3BD0B0744CF2E3BF
                8FFFE4BB84FFA56B3FFFF3EBE6FFFAF6F3FFF6EFE8FFF7F0EAFFFBF7F5FFFAF7
                F4FFFAF7F3FFFAF6F2FFAB7245FFE5BD87FFE5BE8BFFAB714CEEAE764FECE9C9
                A0FFE5BE89FFA56B3FFFE0D2CAFFE1D3CCFFE3D5CFFFF2EAE4FFF8F3EFFFEADF
                D9FFE6DAD4FFE9DED9FFAA7144FFE7C08CFFEACA9DFFAE764FEE9A6A49D0E9CD
                ACFFEAC796FFB78456FFA56B3FFFA56B3FFFA56B3FFFF1EAE5FFFAF6F3FFA56B
                3FFFA56B3FFFA56B3FFFB78457FFEACA99FFEBD1ADFF996A49D46E4E3697DDBB
                9DFFEED3A9FFEECFA2FFEED2A5FFF0D6A9FFA56B3FFFF0EAE7FFFDFCFBFFA56B
                3FFFF1D6AAFFF0D5A8FFEED2A5FFEFD4A7FFE0C2A2FF6246318F1C140E2BC794
                6CFCF5E8CCFFEFD6ABFFF1D8AEFFF2DAB0FFA56B3FFFDECFC9FFDFD1CBFFA56B
                3FFFF3DCB2FFF1DBB0FFF1D8ADFFF7EACDFFC69470FA1A120D2E000000036F52
                3C92D7B08CFFF8EFD3FFF3E0B9FFF3DFB7FFB98A5FFFA56B3FFFA56B3FFFBA8A
                5FFFF4E1B9FFF4E2BDFFFAF1D5FFD9B390FF664B368C00000006000000010202
                0107906C4EB8D9B38FFFF7EDD3FFF8EED0FFF7EBC9FFF6E8C4FFF6E8C5FFF7EC
                CAFFF8EED0FFF4E8CDFFD7AF8BFF88664AB30202010B00000001000000000000
                00010202010770543F8FCFA078FCE2C4A2FFEBD7B8FFF4E9CDFFF4EACEFFECD8
                B9FFE3C5A3FFC59973F24C392A67000000060000000100000000000000000000
                000000000001000000022019122C6C543E89A47E5FCCC59770F1C19570EEA47E
                60CD6C543F8B16110D2200000003000000010000000000000000}
              ParentFont = False
              OnClick = btnIncluirNCMClick
            end
            object dbedtNCMT_MSG_FISCAL: TJvDBComboEdit
              Left = 5
              Top = 19
              Width = 94
              Height = 21
              DataField = 'NCMT_MSG_FISCAL'
              DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36060000424D3606000000000000360000002800000020000000100000000100
                18000000000000060000120B0000120B00000000000000000000FF00FF314B62
                AC7D7EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF777777BDBDBDFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF5084B20F6FE1
                325F8CB87E7AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFABABAB9797978B8B8BC1C1C1FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF32A0FE37A1FF
                106FE2325F8BB67D79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFB8B8B8BCBCBC9898988A8A8AC0C0C0FF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF37A4FE
                379FFF0E6DDE355F89BB7F79FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFBBBBBBBCBCBC9595958B8B8BC2C2C2FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                37A4FE359EFF0F6FDE35608BA67B7FFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFBBBBBBBABABA9696968C8C8CBABABAFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FF38A5FE329DFF156DCE444F5BFF00FF9C6B65AF887BAF887EAA8075FF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBCBCBCB9B9B99494947E7E7EFF
                00FF979797AAAAAAABABABA5A5A5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF3BABFFA1CAE7AD8679A98373E0CFB1FFFFDAFFFFDDFCF8CFCCB2
                9FA1746BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFBEBEBED1D1D1A8A8A8A3
                A3A3D4D4D4F1F1F1F2F2F2EBEBEBC5C5C59D9D9DFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC0917DFCE9ACFFFFCCFFFFCFFFFFD0FFFFDEFFFF
                FAE3D3D1996965FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB1B1B1DD
                DDDDEBEBEBECECECEDEDEDF2F2F2FDFDFDE3E3E3969696FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFB08978FAD192FEF4C2FFFFD0FFFFDAFFFFF6FFFF
                FCFFFFFCB69384FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D1
                D1D1E7E7E7EDEDEDF1F1F1FBFBFBFEFEFEFEFEFEB1B1B1FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFB08978FEDA97EDB478FBEEBBFFFFD3FFFFDCFFFFF4FFFF
                F4FFFFE2E9DDBCA67B73FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D5D5D5C1
                C1C1E3E3E3EEEEEEF1F1F1FBFBFBFBFBFBF4F4F4DCDCDCA2A2A2FF00FFFF00FF
                FF00FFFF00FFFF00FFB18A78FFDE99E9A167F4D199FEFCCCFFFFD5FFFFDAFFFF
                DCFFFFD7EFE6C5A97E75FF00FFFF00FFFF00FFFF00FFFF00FFA9A9A9D6D6D6B7
                B7B7D2D2D2EBEBEBEFEFEFF1F1F1F1F1F1EFEFEFE2E2E2A4A4A4FF00FFFF00FF
                FF00FFFF00FFFF00FFAA7F73FAE0A4F0B778EEBA7BF6DDA6FEFBCCFFFFD3FFFF
                D1FFFFD7D9C5A7A3756CFF00FFFF00FFFF00FFFF00FFFF00FFA4A4A4D9D9D9C2
                C2C2C3C3C3D8D8D8EBEBEBEEEEEEEDEDEDEFEFEFCECECE9E9E9EFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFCEB293FFFEDDF4D1A5EEBA7BF2C78FF8E1ABFCF0
                BAFCFACAA3776FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1C1C1F2
                F2F2D7D7D7C3C3C3CDCDCDDBDBDBE3E3E3E9E9E99F9F9FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFA1746BE1D4D3FFFEEEF7CC8CF0B473F7C788FCE3
                A5C2A088A5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF9D9D9DE2
                E2E2F8F8F8CECECEC0C0C0CCCCCCDADADAB7B7B79F9F9FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FF986865BA9587EAD7A4EAD59EE0C097A577
                6CA5776CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF96
                9696B3B3B3D3D3D3D0D0D0C9C9C99F9F9F9F9F9FFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA77E70A98073A4786EFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFA2A2A2A3A3A39F9F9FFF00FFFF00FFFF00FFFF00FF}
              NumGlyphs = 2
              ParentFont = False
              TabOrder = 0
              OnButtonClick = dbedtNCMT_MSG_FISCALButtonClick
              OnExit = dbedtNCMT_MSG_FISCALExit
            end
            object mmoMensagem: TcxMemo
              AlignWithMargins = True
              Left = 5
              Top = 45
              Align = alBottom
              Enabled = False
              Lines.Strings = (
                '')
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.TextColor = clBlack
              TabOrder = 1
              ExplicitWidth = 634
              Height = 60
              Width = 638
            end
          end
          object dbcbbPRDT_ICMS_ORIGEM: TJvDBComboBox
            Left = 10
            Top = 67
            Width = 636
            Height = 22
            Style = csOwnerDrawVariable
            DataField = 'NCMT_ICMS_ORIGEM'
            DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              '0 - NACIONAL, EXCETO AS INDICADAS NOS C'#211'DIGOS 3, 4, 5 E 8.'
              
                '1 - ESTRANGEIRA - IMPORTA'#199#195'O DIRETA, EXCETO A INDICADA NO C'#211'DIGO' +
                ' 6.'
              
                '2 - ESTRANGEIRA - ADQUIRIDA NO MERCADO INTERNO, EXCETO A INDICAD' +
                'A NO C'#211'DIGO 7.'
              
                '3 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O SUPER' +
                'IOR A 40% E INFERIOR OU IGUAL A 70%.'
              
                '4 - NACIONAL, CUJA PRODU'#199#195'O TENHA SIDO FEITA EM CONFORMIDADE COM' +
                ' OS PROCESSOS PRODUTIVOS B'#193'SICOS DE QUE TRATAM AS LEGISLA'#199#213'ES CI' +
                'TADAS NOS AJUSTES.'
              
                '5 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O INFER' +
                'IOR OU IGUAL A 40%.'
              
                '6 - ESTRANGEIRA - IMPORTA'#199#195'O DIRETA, SEM SIMILAR NACIONAL, CONST' +
                'ANTE EM LISTA DA CAMEX E G'#193'S NATURAL.'
              
                '7 - ESTRANGEIRA - ADQUIRIDA NO MERCADO INTERNO, SEM SIMILAR NACI' +
                'ONAL, CONSTANTE EM LISTA DA CAMEX E G'#193'S NATURAL.'
              
                '8 - NACIONAL, MERCADORIA OU BEM COM CONTE'#218'DO DE IMPORTA'#199#195'O SUPER' +
                'IOR A 70%.')
            ParentFont = False
            TabOrder = 5
            Values.Strings = (
              '0'
              '1'
              '2'
              '3'
              '4'
              '5'
              '6'
              '7'
              '8')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object edtGrupoCFOP: TcxTextEdit
            Left = 141
            Top = 25
            Enabled = False
            ParentFont = False
            Properties.AutoSelect = False
            Properties.HideSelection = False
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = [fsBold]
            Style.IsFontAssigned = True
            StyleDisabled.Color = clWindow
            StyleDisabled.TextColor = clBackground
            TabOrder = 2
            Width = 213
          end
          object pgcICMS: TPageControl
            Left = 2
            Top = 92
            Width = 654
            Height = 59
            ActivePage = tsRegimeNormal
            Align = alBottom
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MultiLine = True
            ParentFont = False
            TabOrder = 6
            ExplicitTop = 76
            ExplicitWidth = 650
            object tsSimplesNacional: TTabSheet
              Caption = 'tsSimplesNacional'
              ImageIndex = 1
              TabVisible = False
              object Panel2: TPanel
                Left = 0
                Top = 0
                Width = 646
                Height = 49
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlTributacaoNormal'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentBackground = False
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object Label61: TLabel
                  Left = 9
                  Top = 4
                  Width = 245
                  Height = 13
                  Caption = 'CSOSN - C'#243'digo Situa'#231#227'o Optante Simples Nacional'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbcbbNCMT_ICMS_CSOSN: TJvDBComboBox
                  Left = 9
                  Top = 20
                  Width = 631
                  Height = 21
                  Style = csOwnerDrawFixed
                  DataField = 'NCMT_ICMS_CSOSN'
                  DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = '2'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    '101 - TRIBUTADA PELO SIMPLES NACIONAL COM PERMISS'#195'O DE CR'#201'DITO.'
                    '102 - TRIBUTADA PELO SIMPLES NACIONAL SEM PERMISS'#195'O DE CR'#201'DITO.'
                    
                      '103 - ISEN'#199#195'O DO ICMS NO SIMPLES NACIONAL PARA FAIXA DE RECEITA ' +
                      'BRUTA.'
                    
                      '201 - TRIBUTADA PELO SIMPLES NACIONAL COM PERMISS'#195'O DE CR'#201'DITO E' +
                      ' COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                    
                      '202 - TRIBUTADA PELO SIMPLES NACIONAL SEM PERMISS'#195'O DE CR'#201'DITO E' +
                      ' COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                    
                      '203 - ISEN'#199#195'O DO ICMS NO SIMPLES NACIONAL PARA FAIXA DE RECEITA ' +
                      'BRUTA E COM COBRAN'#199'A DO ICMS POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA.'
                    '300 - IMUNE.'
                    '400 - N'#195'O TRIBUTADA PELO SIMPLES NACIONAL.'
                    
                      '500 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA (SU' +
                      'BSTITU'#205'DO) OU POR ANTECIPA'#199#195'O.'
                    '900 - OUTROS.')
                  ParentFont = False
                  TabOrder = 0
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    '101'
                    '102'
                    '103'
                    '201'
                    '202'
                    '203'
                    '300'
                    '400'
                    '500'
                    '900')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                  OnChange = dbcbbNCMT_ICMS_CSOSNChange
                end
              end
            end
            object tsRegimeNormal: TTabSheet
              Caption = 'tsRegimeNormal'
              TabVisible = False
              object pnlTributacaoNormal: TPanel
                Left = 0
                Top = 0
                Width = 646
                Height = 49
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlTributacaoNormal'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
                ExplicitWidth = 642
                object Label57: TLabel
                  Left = 9
                  Top = 4
                  Width = 155
                  Height = 13
                  Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbcbbNCMT_ICMS_CST: TJvDBComboBox
                  Left = 8
                  Top = 20
                  Width = 632
                  Height = 21
                  Style = csOwnerDrawFixed
                  DataField = 'NCMT_ICMS_CST'
                  DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = '2'
                  Font.Style = []
                  ItemHeight = 15
                  Items.Strings = (
                    '00 - TRIBUTADA INTEGRALMENTE '
                    '10 - TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST TRIBUT'#193'RIA '
                    '20 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO '
                    '30 - ISENTA OU N'#195'O TRIBUTADA E COM COBRAN'#199'A DO ICMS POR ST '
                    '40 - ISENTA '
                    '41 - N'#195'O TRIBUTADA '
                    '50 - SUSPENS'#195'O '
                    '51 - DIFERIMENTO '
                    '60 - ICMS COBRADO ANTERIORMENTE POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA '
                    '70 - COM REDU'#199#195'O DE BASE DE C'#193'LCULO E COBRAN'#199'A DO ICMS POR ST '
                    '90 - OUTRAS  ')
                  ParentFont = False
                  TabOrder = 0
                  UpdateFieldImmediatelly = True
                  Values.Strings = (
                    '00'
                    '10'
                    '20'
                    '30'
                    '40'
                    '41'
                    '50'
                    '51'
                    '60'
                    '70'
                    '90')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                  OnChange = dbcbbNCMT_ICMS_CSTChange
                end
              end
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 440
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 440
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 440
    PixelsPerInch = 96
  end
end
