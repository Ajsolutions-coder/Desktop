inherited FrmManNCMTributo: TFrmManNCMTributo
  Caption = 'Manuten'#231#227'o de NCM - Tributos'
  ClientHeight = 611
  ClientWidth = 672
  ExplicitWidth = 678
  ExplicitHeight = 640
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 565
    Width = 672
    ExplicitTop = 565
    ExplicitWidth = 672
    inherited btnFechar: TBitBtn
      Left = 540
      ExplicitLeft = 540
    end
    inherited btnCancelar: TBitBtn
      Left = 411
      ExplicitLeft = 411
    end
    inherited btnConfirmar: TBitBtn
      Left = 539
      ExplicitLeft = 539
    end
  end
  inherited pnlDados: TPanel
    Width = 672
    Height = 565
    ExplicitWidth = 672
    ExplicitHeight = 565
    inherited pgcManutencao: TPageControl
      Width = 668
      Height = 561
      ExplicitWidth = 668
      ExplicitHeight = 561
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 660
        ExplicitHeight = 533
        inherited pnlDadosPrincipais: TPanel
          Width = 660
          Height = 533
          ParentFont = False
          ExplicitWidth = 660
          ExplicitHeight = 533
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
            Top = 158
            Width = 656
            Height = 257
            Align = alBottom
            BevelOuter = bvNone
            Caption = 'pnl1'
            ShowCaption = False
            TabOrder = 7
            object grpICMS: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 650
              Height = 177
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
              object grpIPI: TGroupBox
                AlignWithMargins = True
                Left = 5
                Top = 104
                Width = 640
                Height = 68
                Align = alBottom
                Caption = '| IPI |'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = [fsBold]
                ParentBackground = False
                ParentColor = False
                ParentFont = False
                TabOrder = 7
                object Label4: TLabel
                  Left = 11
                  Top = 17
                  Width = 184
                  Height = 13
                  Caption = 'CST Sa'#237'da - C'#243'digo Situa'#231#227'o Tribut'#225'ria'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label19: TLabel
                  Left = 570
                  Top = 17
                  Width = 61
                  Height = 13
                  Caption = 'Aliquota (%)'
                  Color = clBtnFace
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentColor = False
                  ParentFont = False
                end
                object dbcbbNCMT_IPI_CST: TJvDBComboBox
                  Left = 11
                  Top = 33
                  Width = 553
                  Height = 22
                  Style = csOwnerDrawVariable
                  DataField = 'NCMT_IPI_CST'
                  DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  Items.Strings = (
                    '50 - SA'#205'DA TRIBUTADA'
                    '51 - SA'#205'DA TRIBUT'#193'VEL COM AL'#205'QUOTA ZERO'
                    '52 - SA'#205'DA ISENTA'
                    '53 - SA'#205'DA N'#195'O-TRIBUTADA'
                    '54 - SA'#205'DA IMUNE'
                    '55 - SA'#205'DA COM SUSPENS'#195'O'
                    '99 - OUTRAS SA'#205'DAS')
                  ParentFont = False
                  TabOrder = 0
                  Values.Strings = (
                    '50'
                    '51'
                    '52'
                    '53'
                    '54'
                    '55'
                    '99')
                  ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                  ListSettings.OutfilteredValueFont.Color = clRed
                  ListSettings.OutfilteredValueFont.Height = -11
                  ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                  ListSettings.OutfilteredValueFont.Style = []
                end
                object dbedtNCMT_IPI_ALIQ: TJvDBCalcEdit
                  Left = 570
                  Top = 34
                  Width = 61
                  Height = 21
                  DisplayFormat = ',0.00'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 1
                  DecimalPlacesAlwaysShown = True
                  DataField = 'NCMT_IPI_ALIQ'
                  DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                end
              end
            end
            object grpICMSST: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 186
              Width = 650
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
            Top = 418
            Width = 650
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
            object pnl2: TPanel
              Left = 2
              Top = 15
              Width = 486
              Height = 93
              Align = alClient
              BevelOuter = bvNone
              TabOrder = 0
              ExplicitLeft = -4
              ExplicitTop = 14
              object btnAlterarNCM: TSpeedButton
                Left = 125
                Top = 6
                Width = 25
                Height = 21
                Hint = 'Editar Cliente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA46769A46769
                  A46769A46769A46769A46769A46769A46769A46769A46769A46769A46769A467
                  69FF00FFFF00FFFF00FF9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C
                  9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9CFF00FFFF00FFFF00FFA46769FCEACE
                  F0D8BADCC1A0C4AA89BFA480CFAF82DCB581E2B87EE7BC7EE9BD7FEFC481A467
                  69FF00FFFF00FFFF00FF9C9C9CEBEBEBDEDEDECCCCCCB8B8B8B2B2B2BABABABE
                  BEBEBFBFBFC1C1C1C2C2C2C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFEEFDA
                  F6E0C6302D2D212527374546998468AD926FC2A074DCB27AE7BC7EEFC481A467
                  69FF00FFFF00FFFF00FF959595F0F0F0E5E5E5656565585858777777989898A4
                  A4A4AEAEAEBBBBBBC1C1C1C6C6C69C9C9CFF00FFFF00FFFF00FFA0675BFFF4E5
                  F7E5CF9C8F800D46630362920B3B544B4741917B5EB5976CD1AB74E9BF7DA467
                  69FF00FFFF00FFFF00FF959595F5F5F5E9E9E9A4A4A46A6A6A7676766161617E
                  7E7E909090A5A5A5B4B4B4C1C1C19C9C9CFF00FFFF00FFFF00FFA7756BFFFBF0
                  F8EADCEEDDCA22576C165E82745D657D52545E3F39867258A78C66CEAA73A065
                  67FF00FFFF00FFFF00FF9F9F9FF9F9F9EFEFEFE4E4E47D7D7D7F7F7F82828281
                  81816666668888889D9D9DB2B2B2999999FF00FFFF00FFFF00FFA7756BFFFFFC
                  FAF0E6F8EADA8F9F9D62555DDD908CB879798E57575B3D377D6B519A815D925C
                  5EFF00FFFF00FFFF00FF9F9F9FFEFEFEF3F3F3EEEEEEACACAC949494C4C4C4AD
                  ADAD8B8B8B6363638080809393938F8F8FFF00FFFF00FFFF00FFBC8268FFFFFF
                  FEF7F2FAEFE6F0E5D56B5D62E9A4A1CF9090B27575875353583C357A69508153
                  54FF00FFFF00FFFF00FFA6A6A6FFFFFFF9F9F9F3F3F3E9E9E97E7E7ED1D1D1C0
                  C0C0A8A8A88686866161617F7F7F838383FF00FFFF00FFFF00FFBC8268FFFFFF
                  FFFEFCFCF6F0FAEFE6EBDCCE8C5E5DE2A1A1CE8F8FB476768652525C3F38764C
                  4EFF00FFFF00FFFF00FFA6A6A6FFFFFFFEFEFEF8F8F8F3F3F3E4E4E48D8D8DCF
                  CFCFBFBFBFA9A9A98585856464647B7B7BFF00FFFF00FFFF00FFD1926DFFFFFF
                  FFFFFFFFFEFCFEF7F0FAEFE5E1CEC0875958E1A1A1CC8E8EB07474865151633B
                  3CFF00FFFF00FFFF00FFB1B1B1FFFFFFFFFFFFFEFEFEF9F9F9F3F3F3DBDBDB88
                  8888CECECEBEBEBEA7A7A7848484696969FF00FFFF00FFFF00FFD1926DFFFFFF
                  FFFFFFFFFFFFFFFEFCFCF7F0FAEFE5D7C1B58A5B5BE6A6A6CA8B8BB675757E44
                  423E4145FF00FFFF00FFB1B1B1FFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F3F3F3D2
                  D2D28B8B8BD2D2D2BCBCBCAAAAAA7979795C5C5CFF00FFFF00FFDA9D75FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFEFCFCF6EFFCF3E6CFB5AA976666EFAAA98C6D731E79
                  9F0C98BD0C98BDFF00FFB8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF8F8F8F4
                  F4F4CBCBCB969696D7D7D7959595919191909090909090FF00FFDA9D75FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BA955F569E5D582D84A706BB
                  F0008EDE000F95000081B8B8B8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFC
                  FCFCD6D6D68D8D8D9292929E9E9E9F9F9F9191917474746A6A6AE7AB79FFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCC7C5A56B5FD1914F068FC10393
                  DE0320BA0318B2010B99BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFDBDBDB999999A3A3A38D8D8D928F92878787848484767676E7AB79FBF4F0
                  FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A56B5FC1836CFF00FF0263
                  BF2F45ED1031D3010A95BFBFBFF8F8F8F7F7F7F7F7F7F7F7F7F6F6F6F6F6F6F6
                  F6F6D7D7D7999999AAAAAAFF00FF888888BABABA9C9C9C757575E7AB79D1926D
                  D1926DD1926DD1926DD1926DD1926DD1926DD1926DA56B5FFF00FFFF00FFFF00
                  FF2732D00C19B4FF00FFBFBFBFB1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1B1
                  B1B1B1B1B1999999FF00FFFF00FFFF00FFAAAAAA8C8C8CFF00FF}
                NumGlyphs = 2
                ParentFont = False
                OnClick = btnAlterarNCMClick
              end
              object btnIncluirNCM: TSpeedButton
                Left = 100
                Top = 6
                Width = 25
                Height = 21
                Hint = 'Incluir Cliente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Glyph.Data = {
                  36060000424D3606000000000000360000002800000020000000100000000100
                  18000000000000060000120B0000120B00000000000000000000FF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                  6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70DA31B08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF808080686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70EAA1D08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF848484686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A70EA81C08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF838383686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A710AA1F08780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDF858585686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  08780E08780E08780E08780E08780E76F9A719B02C08780E08780E08780E0878
                  0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                  DFDF8C8C8C686868686868686868686868686868FF00FFFF00FFFF00FF08780E
                  76F9A755E38349DA7242D36837C8562AB94322B3371CB23016AF270FA81D0EA9
                  1B0DA21B08780EFF00FFFF00FF686868DFDFDFC4C4C4B9B9B9B2B2B2A7A7A799
                  99999292928F8F8F8A8A8A8383838383837F7F7F686868FF00FFFF00FF08780E
                  76F9A776F9A776F9A776F9A776F9A776F9A72CBB4876F9A776F9A776F9A776F9
                  A776F9A708780EFF00FFFF00FF686868DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
                  DFDF9B9B9BDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF686868FF00FFFF00FFFF00FF
                  08780E08780E08780E08780E08780E76F9A73CCB5D08780E08780E08780E0878
                  0E08780EFF00FFFF00FFFF00FFFF00FF686868686868686868686868686868DF
                  DFDFABABAB686868686868686868686868686868FF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A749D97208780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFB9B9B9686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A755E28208780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFC3C3C3686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A763F09708780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFD1D1D1686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FF08780E76F9A776F9A708780EFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF686868DF
                  DFDFDFDFDF686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FF08780E08780EFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF68
                  6868686868FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                  FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                  FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                  00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
                NumGlyphs = 2
                ParentFont = False
                OnClick = btnIncluirNCMClick
              end
              object dbedtNCMT_MSG_FISCAL: TJvDBComboEdit
                Left = 5
                Top = 6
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
                Left = 3
                Top = 30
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
                ExplicitLeft = 5
                ExplicitTop = 45
                ExplicitWidth = 478
                Height = 60
                Width = 480
              end
            end
            object pnl3: TPanel
              Left = 488
              Top = 15
              Width = 160
              Height = 93
              Align = alRight
              TabOrder = 1
              object grp1: TGroupBox
                Left = 1
                Top = 1
                Width = 158
                Height = 91
                Align = alClient
                Caption = '| Pre'#231'o Base RET |'
                TabOrder = 0
                ExplicitLeft = -8
                ExplicitTop = -8
                ExplicitWidth = 185
                ExplicitHeight = 105
                object dbedtNCMT_PRECO_BASE: TJvDBCalcEdit
                  Left = 10
                  Top = 44
                  Width = 138
                  Height = 21
                  DecimalPlaces = 6
                  DisplayFormat = ',0.00####'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  DecimalPlacesAlwaysShown = True
                  DataField = 'NCMT_PRECO_BASE'
                  DataSource = DMNCMGrupo.dsTB_NCM_TRIBUTO
                end
              end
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
            Top = 99
            Width = 656
            Height = 59
            ActivePage = tsSimplesNacional
            Align = alBottom
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            MultiLine = True
            ParentFont = False
            TabOrder = 6
            object tsSimplesNacional: TTabSheet
              Caption = 'tsSimplesNacional'
              ImageIndex = 1
              TabVisible = False
              object Panel2: TPanel
                Left = 0
                Top = 0
                Width = 648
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
                Width = 648
                Height = 49
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlTributacaoNormal'
                ParentBackground = False
                ShowCaption = False
                TabOrder = 0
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
                  Left = 9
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
    Left = 64
    Top = 328
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 80
    Top = 328
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 360
    PixelsPerInch = 96
  end
end
