inherited FrmManEmpresa: TFrmManEmpresa
  Caption = 'Manuten'#231#227'o de Empresa'
  ClientHeight = 602
  ClientWidth = 732
  OnClose = FormClose
  ExplicitWidth = 748
  ExplicitHeight = 641
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 542
    Width = 732
    ExplicitTop = 542
    ExplicitWidth = 732
    object Label154: TLabel [0]
      Left = 111
      Top = 23
      Width = 51
      Height = 13
      Caption = 'Senha FTP'
      Visible = False
    end
    inherited btnCancelar: TcxButton
      Left = 427
      LookAndFeel.SkinName = ''
      ExplicitLeft = 427
    end
    inherited btnConfirmar: TcxButton
      Left = 528
      LookAndFeel.SkinName = ''
      ExplicitLeft = 528
    end
    inherited btnFechar: TcxButton
      Left = 629
      LookAndFeel.SkinName = ''
      TabOrder = 4
      ExplicitLeft = 629
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
      TabOrder = 2
    end
    object chckEMP_VALIDAR_LICENCA: TcxDBCheckBox
      Left = 7
      Top = 9
      Caption = 'Validar Licen'#231'a'
      DataBinding.DataField = 'EMP_VALIDAR_LICENCA'
      DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
      Enabled = False
      ParentFont = False
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'S'
      Properties.ValueUnchecked = 'N'
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clNavy
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.BorderColor = clWindowText
      StyleDisabled.TextColor = clBtnText
      TabOrder = 3
      Transparent = True
      OnClick = chckEMP_VALIDAR_LICENCAClick
    end
    object chckEMP_VALIDAR_LICENCA1: TcxDBCheckBox
      Left = 7
      Top = 36
      Caption = 'Empresa Principal'
      DataBinding.DataField = 'EMP_PRINCIPAL'
      DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
      ParentFont = False
      Properties.NullStyle = nssUnchecked
      Properties.ValueChecked = 'S'
      Properties.ValueUnchecked = 'N'
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clNavy
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.TransparentBorder = False
      Style.IsFontAssigned = True
      StyleDisabled.BorderColor = clWindowText
      StyleDisabled.TextColor = clBtnText
      TabOrder = 5
      Transparent = True
    end
  end
  inherited pnlDados: TPanel
    Width = 732
    Height = 542
    ExplicitWidth = 732
    ExplicitHeight = 542
    inherited pgcManutencao: TcxPageControl
      Width = 728
      Height = 538
      Align = alNone
      ParentFont = False
      Properties.ActivePage = tsConfNFe
      Properties.Images = DMBase.ilOpcoes
      Properties.MultiLine = True
      OnChange = pgcManutencaoChange
      ExplicitTop = 2
      ExplicitWidth = 728
      ExplicitHeight = 538
      ClientRectBottom = 538
      ClientRectRight = 728
      ClientRectTop = 48
      inherited tsDadosPrincipais: TcxTabSheet
        ImageIndex = 58
        ExplicitTop = 48
        ExplicitWidth = 728
        ExplicitHeight = 490
        inherited pnlDadosPrincipais: TPanel
          Width = 728
          Height = 490
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ExplicitTop = 0
          ExplicitWidth = 728
          ExplicitHeight = 490
          object grpEmpresa: TGroupBox
            Left = 5
            Top = 2
            Width = 718
            Height = 199
            Align = alTop
            Caption = '| Empresa |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            StyleElements = [seFont, seBorder]
            object Label1: TLabel
              Left = 11
              Top = 23
              Width = 33
              Height = 13
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 11
              Top = 109
              Width = 71
              Height = 13
              Caption = 'Nome Fantasia'
              FocusControl = dbedtEMP_FANTASIA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 11
              Top = 67
              Width = 60
              Height = 13
              Caption = 'Raz'#227'o Social'
              FocusControl = dbedtEMP_RAZAO_SOCIAL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label4: TLabel
              Left = 62
              Top = 22
              Width = 25
              Height = 13
              Caption = 'CNPJ'
              FocusControl = dbedtEMP_CNPJ
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 418
              Top = 22
              Width = 87
              Height = 13
              Caption = 'Inscri'#231#227'o Estadual'
              FocusControl = dbedtEMP_IE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label17: TLabel
              Left = 596
              Top = 68
              Width = 76
              Height = 13
              Caption = 'Data Institui'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label32: TLabel
              Left = 403
              Top = 151
              Width = 150
              Height = 13
              Caption = 'CRT - C'#243'digo Regime Tribut'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label33: TLabel
              Left = 321
              Top = 23
              Width = 59
              Height = 13
              Caption = 'Matriz / Filial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblMatriz: TLabel
              Left = 403
              Top = 106
              Width = 73
              Height = 13
              Caption = 'Empresa Matriz'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label65: TLabel
              Left = 11
              Top = 151
              Width = 79
              Height = 13
              Caption = 'Tipo da Empresa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblEnquadro: TLabel
              Left = 138
              Top = 151
              Width = 175
              Height = 13
              Caption = 'Classifica'#231#227'o de Contribuintes do IPI'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblHoraIni: TLabel
              Left = 138
              Top = 151
              Width = 53
              Height = 13
              Caption = 'Hora Inicial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblHoraFinal: TLabel
              Left = 227
              Top = 151
              Width = 48
              Height = 13
              Caption = 'Hora Final'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lblIntervalo: TLabel
              Left = 315
              Top = 151
              Width = 70
              Height = 13
              Caption = 'Intervalo Hora'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label137: TLabel
              Left = 227
              Top = 23
              Width = 31
              Height = 13
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object btnConsultarCNPJCPF: TSpeedButton
              Left = 196
              Top = 39
              Width = 25
              Height = 21
              Hint = 'Pesquisar Cliente'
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
              OnClick = btnConsultarCNPJCPFClick
            end
            object Label183: TLabel
              Left = 634
              Top = 22
              Width = 27
              Height = 13
              Caption = 'CNAE'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label166: TLabel
              Left = 529
              Top = 22
              Width = 95
              Height = 13
              Caption = 'Inscri'#231#227'o Municiapal'
              FocusControl = dbedtEMP_IE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtEMP_FANTASIA: TcxDBTextEdit
              Left = 11
              Top = 124
              DataBinding.DataField = 'EMP_FANTASIA'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 8
              OnKeyPress = dbedtEMP_FANTASIAKeyPress
              Width = 386
            end
            object dbedtEMP_RAZAO_SOCIAL: TcxDBTextEdit
              Left = 11
              Top = 83
              DataBinding.DataField = 'EMP_RAZAO_SOCIAL'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 7
              OnKeyPress = dbedtEMP_RAZAO_SOCIALKeyPress
              Width = 579
            end
            object dbedtEMP_CNPJ: TcxDBTextEdit
              Left = 62
              Top = 38
              DataBinding.DataField = 'EMP_CNPJ'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              OnExit = dbedtEMP_CNPJExit
              OnKeyPress = dbedtEMP_CNPJKeyPress
              Width = 134
            end
            object dbedtEMP_IE: TcxDBTextEdit
              Left = 418
              Top = 38
              DataBinding.DataField = 'EMP_IE'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 4
              OnKeyPress = dbedtEMP_IEKeyPress
              Width = 105
            end
            object dbedtEMP_ID: TcxDBTextEdit
              Left = 11
              Top = 39
              DataBinding.DataField = 'EMP_ID'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.ReadOnly = True
              Style.Color = clInactiveBorder
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 45
            end
            object dbedtEMP_DT_INSTITUICAO: TJvDBDateEdit
              Left = 596
              Top = 84
              Width = 99
              Height = 21
              DataField = 'EMP_DT_INSTITUICAO'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 9
            end
            object dbcbbEMP_CRT: TJvDBComboBox
              Left = 403
              Top = 167
              Width = 292
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'EMP_CRT'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                '1 - SIMPLES NACIONAL'
                '2 - SIMPLES NACIONAL - EXCESSO DE SUBLIMITE DA RECEITA BRUTA'
                '3 - TRIBUTA'#199#195'O NORMAL')
              ParentFont = False
              TabOrder = 16
              Values.Strings = (
                '1'
                '2'
                '3')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbEMPN_GERAL_FORMA_EMISSAOChange
            end
            object dbcbbEMP_TIPO: TJvDBComboBox
              Left = 321
              Top = 39
              Width = 91
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'EMP_TIPO'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'MATRIZ'
                'FILIAL')
              ParentFont = False
              TabOrder = 3
              Values.Strings = (
                'M'
                'F')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbEMP_TIPOChange
            end
            object dbcbbEMP_EMPRESA_MATRIZ: TcxDBLookupComboBox
              Left = 403
              Top = 122
              DataBinding.DataField = 'EMP_EMPRESA_MATRIZ'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'EMP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'EMP_FANTASIA'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMEmpresa.dsPESQUISA_EMPRESA
              TabOrder = 10
              OnExit = cbbEMP_CIDADEExit
              Width = 292
            end
            object dbcbbEMP_TIPO_EMPRESA: TJvDBComboBox
              Left = 11
              Top = 167
              Width = 121
              Height = 22
              Style = csOwnerDrawVariable
              DataField = 'EMP_TIPO_EMPRESA'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'COM'#201'RCIO'
                'HOTEL'
                'IND'#218'STRIA'
                'PETSHOP'
                'REPRESENTADA'
                'RESTAURANTE'
                'SEMIJOIAS')
              ParentFont = False
              TabOrder = 11
              Values.Strings = (
                'C'
                'H'
                'I'
                'P'
                'T'
                'R'
                'B')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbEMP_TIPO_EMPRESAChange
            end
            object dbcbbEMP_CLASSIFICACAO_IPI: TJvDBComboBox
              Left = 138
              Top = 167
              Width = 259
              Height = 22
              Style = csOwnerDrawVariable
              DataField = 'EMP_CLASSIFICACAO_IPI'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                '00 - Industrial - Transforma'#231#227'o'
                '01 - Industrial - Beneficiamento'
                '02 - Industrial - Montagem'
                '03 - Industrial - Acondicionamento ou Reacondicionamento'#9
                '04 - Industrial - Renova'#231#227'o ou Recondicionamento'
                '05 - Equiparado a industrial - Por op'#231#227'o'
                '06 - Equiparado a industrial - Importa'#231#227'o Direta'
                '07 - Equiparado a industrial - Por lei espec'#237'fica'
                
                  '08 - Equiparado a industrial - N'#227'o enquadrado nos c'#243'digos 05, 06' +
                  ' ou 07'
                '09 - Outros')
              ParentFont = False
              TabOrder = 12
              Values.Strings = (
                '00'
                '01'
                '02'
                '03'
                '04'
                '05'
                '06'
                '07'
                '08'
                '09')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbEMPN_GERAL_FORMA_EMISSAOChange
            end
            object dbedtEMP_HORA_INICIAL: TcxDBTimeEdit
              Left = 138
              Top = 167
              DataBinding.DataField = 'EMP_HORA_INICIAL'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.TimeFormat = tfHourMin
              Properties.ValidateOnEnter = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 13
              Width = 83
            end
            object dbedtEMP_HORA_FINAL: TcxDBTimeEdit
              Left = 227
              Top = 167
              DataBinding.DataField = 'EMP_HORA_FINAL'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.TimeFormat = tfHourMin
              Properties.ValidateOnEnter = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 14
              Width = 82
            end
            object edtEMP_HORA_INTERVALO: TJvDBSpinEdit
              Left = 315
              Top = 167
              Width = 82
              Height = 21
              DisplayFormat = '#0'
              Decimal = 0
              EditorEnabled = False
              Increment = 15.000000000000000000
              MaxValue = 1000.000000000000000000
              MinValue = 15.000000000000000000
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 15
              DataField = 'EMP_HORA_INTERVALO'
              DataSource = DMEmpresa.dsTB_EMPRESA
            end
            object dbcbbEMP_STATUS: TJvDBComboBox
              Left = 227
              Top = 39
              Width = 88
              Height = 22
              Style = csOwnerDrawVariable
              DataField = 'EMP_STATUS'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'ATIVO'
                'INATIVO')
              ParentFont = False
              TabOrder = 2
              Values.Strings = (
                'A'
                'I')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbEMP_TIPO_EMPRESAChange
            end
            object dbedtEMP_CNAE: TcxDBTextEdit
              Left = 634
              Top = 38
              DataBinding.DataField = 'EMP_CNAE'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 6
              OnKeyPress = dbedtEMP_IEKeyPress
              Width = 61
            end
            object dbedtEMP_INSC_MUNICIPAL: TcxDBTextEdit
              Left = 529
              Top = 38
              DataBinding.DataField = 'EMP_INSC_MUNICIPAL'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 5
              OnKeyPress = dbedtEMP_IEKeyPress
              Width = 99
            end
          end
          object grpEndereco: TGroupBox
            Left = 5
            Top = 201
            Width = 718
            Height = 152
            Align = alTop
            Caption = '| Endere'#231'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label6: TLabel
              Left = 114
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtEMP_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label7: TLabel
              Left = 11
              Top = 62
              Width = 65
              Height = 13
              Caption = 'Complemento'
              FocusControl = dbedtEMP_COMPLEMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label8: TLabel
              Left = 598
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtEMP_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 362
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtEMP_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label10: TLabel
              Left = 11
              Top = 104
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label11: TLabel
              Left = 11
              Top = 20
              Width = 19
              Height = 13
              Caption = 'CEP'
              FocusControl = dbedtEMP_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label18: TLabel
              Left = 535
              Top = 104
              Width = 13
              Height = 13
              Caption = 'UF'
              FocusControl = dbedtEMP_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbUF: TLabel
              Left = 535
              Top = 120
              Width = 31
              Height = 21
              Alignment = taCenter
              AutoSize = False
              Caption = 'UF'
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
            end
            object Label19: TLabel
              Left = 572
              Top = 104
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Municipio'
              FocusControl = dbedtEMP_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbCodMunicipio: TLabel
              Left = 572
              Top = 120
              Width = 123
              Height = 21
              AutoSize = False
              Caption = 'UF'
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
            end
            object dbedtEMP_ENDERECO: TcxDBTextEdit
              Left = 114
              Top = 36
              DataBinding.DataField = 'EMP_ENDERECO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              OnKeyPress = dbedtEMP_ENDERECOKeyPress
              Width = 478
            end
            object dbedtEMP_COMPLEMENTO: TcxDBTextEdit
              Left = 11
              Top = 78
              DataBinding.DataField = 'EMP_COMPLEMENTO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
              Width = 345
            end
            object dbedtEMP_NUMERO: TcxDBTextEdit
              Left = 598
              Top = 36
              DataBinding.DataField = 'EMP_NUMERO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              OnKeyPress = dbedtEMP_NUMEROKeyPress
              Width = 97
            end
            object dbedtEMP_BAIRRO: TcxDBTextEdit
              Left = 362
              Top = 78
              DataBinding.DataField = 'EMP_BAIRRO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 4
              OnKeyPress = dbedtEMP_BAIRROKeyPress
              Width = 333
            end
            object dbedtEMP_CEP: TcxDBTextEdit
              Left = 11
              Top = 36
              DataBinding.DataField = 'EMP_CEP'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              OnExit = dbedtEMP_CEPExit
              OnKeyPress = dbedtEMP_CEPKeyPress
              Width = 97
            end
            object cbbEMP_CIDADE: TcxDBLookupComboBox
              Left = 11
              Top = 120
              DataBinding.DataField = 'EMP_CIDADE'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'CID_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'CID_NOME'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMCidade.dsLISTA_CIDADE
              TabOrder = 5
              OnExit = cbbEMP_CIDADEExit
              Width = 518
            end
          end
          object grpContato: TGroupBox
            Left = 5
            Top = 353
            Width = 718
            Height = 132
            Align = alClient
            Caption = '| Contato |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label12: TLabel
              Left = 272
              Top = 62
              Width = 42
              Height = 13
              Caption = 'Telefone'
              FocusControl = dbedtEMP_TELEFONE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label13: TLabel
              Left = 415
              Top = 62
              Width = 18
              Height = 13
              Caption = 'Fax'
              FocusControl = dbedtEMP_FAX
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label14: TLabel
              Left = 558
              Top = 62
              Width = 33
              Height = 13
              Caption = 'Celular'
              FocusControl = dbedtEMP_CELULAR
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label15: TLabel
              Left = 11
              Top = 62
              Width = 24
              Height = 13
              Caption = 'Email'
              FocusControl = dbedtEMP_EMAIL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label16: TLabel
              Left = 11
              Top = 20
              Width = 61
              Height = 13
              Caption = 'Respons'#225'vel'
              FocusControl = dbedtEMP_CONTATO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label124: TLabel
              Left = 531
              Top = 20
              Width = 19
              Height = 13
              Caption = 'CPF'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbedtEMP_TELEFONE: TcxDBTextEdit
              Left = 272
              Top = 78
              DataBinding.DataField = 'EMP_TELEFONE'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              OnKeyPress = dbedtEMP_TELEFONEKeyPress
              Width = 137
            end
            object dbedtEMP_FAX: TcxDBTextEdit
              Left = 415
              Top = 78
              DataBinding.DataField = 'EMP_FAX'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 4
              OnKeyPress = dbedtEMP_FAXKeyPress
              Width = 137
            end
            object dbedtEMP_CELULAR: TcxDBTextEdit
              Left = 558
              Top = 78
              DataBinding.DataField = 'EMP_CELULAR'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 5
              OnKeyPress = dbedtEMP_CELULARKeyPress
              Width = 137
            end
            object dbedtEMP_EMAIL: TcxDBTextEdit
              Left = 11
              Top = 78
              DataBinding.DataField = 'EMP_EMAIL'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              TabOrder = 2
              Width = 255
            end
            object dbedtEMP_CONTATO: TcxDBTextEdit
              Left = 11
              Top = 36
              DataBinding.DataField = 'EMP_CONTATO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.IsFontAssigned = True
              TabOrder = 0
              OnKeyPress = dbedtEMP_CONTATOKeyPress
              Width = 514
            end
            object dbmskEMP_CPF_RESPONSAVEL: TcxDBMaskEdit
              Left = 531
              Top = 36
              DataBinding.DataField = 'EMP_CPF_RESPONSAVEL'
              DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
              Properties.AlwaysShowBlanksAndLiterals = True
              Properties.IgnoreMaskBlank = True
              Properties.EditMask = '000\.000\.000\-00;0;_'
              Style.TextStyle = []
              TabOrder = 1
              Width = 164
            end
          end
        end
      end
      object tsConfNFe: TcxTabSheet
        Caption = 'Documentos Fiscais'
        ImageIndex = 57
        object pnlConfNFe: TPanel
          Left = 0
          Top = 0
          Width = 728
          Height = 490
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlConfNFe'
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ShowCaption = False
          TabOrder = 0
          object grpWebService: TGroupBox
            Left = 5
            Top = 368
            Width = 718
            Height = 117
            Align = alBottom
            Caption = '| Web Service |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 2
            StyleElements = [seFont, seBorder]
            object Label26: TLabel
              Left = 10
              Top = 26
              Width = 33
              Height = 13
              Caption = 'Estado'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label27: TLabel
              Left = 10
              Top = 68
              Width = 99
              Height = 13
              Caption = 'Ambiente de Destino'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label125: TLabel
              Left = 80
              Top = 26
              Width = 44
              Height = 13
              Caption = 'SSL Type'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbEMPN_WS_AMBIENTE: TJvDBComboBox
              Left = 10
              Top = 84
              Width = 192
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'EMPN_WS_AMBIENTE'
              DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'PRODU'#199#195'O'
                'HOMOLOGA'#199#195'O')
              ParentFont = False
              TabOrder = 2
              Values.Strings = (
                '1'
                '2')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbEMPN_WS_UF: TJvDBComboBox
              Left = 10
              Top = 42
              Width = 64
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'EMPN_WS_UF'
              DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'AC'
                'AL'
                'AP'
                'AM'
                'BA'
                'CE'
                'DF'
                'ES'
                'GO'
                'MA'
                'MT'
                'MS'
                'MG'
                'PA'
                'PB'
                'PR'
                'PE'
                'PI'
                'RJ'
                'RN'
                'RS'
                'RO'
                'RR'
                'SC'
                'SP'
                'SE'
                'TO')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'AC'
                'AL'
                'AP'
                'AM'
                'BA'
                'CE'
                'DF'
                'ES'
                'GO'
                'MA'
                'MT'
                'MS'
                'MG'
                'PA'
                'PB'
                'PR'
                'PE'
                'PI'
                'RJ'
                'RN'
                'RS'
                'RO'
                'RR'
                'SC'
                'SP'
                'SE'
                'TO')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbEMPN_WS_SSL_TYPE: TJvDBComboBox
              Left = 80
              Top = 42
              Width = 122
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'EMPN_WS_SSL_TYPE'
              DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'LT_all'
                'LT_SSHv2'
                'LT_SSLv2'
                'LT_SSLv3'
                'LT_TLSv1'
                'LT_TLSv1_1'
                'LT_TLSv1_2'
                'LT_TLSv1_3')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'LT_all'
                'LT_SSHv2'
                'LT_SSLv2'
                'LT_SSLv3'
                'LT_TLSv1'
                'LT_TLSv1_1'
                'LT_TLSv1_2'
                'LT_TLSv1_3')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object pgc1: TcxPageControl
              Left = 216
              Top = 15
              Width = 497
              Height = 97
              Align = alRight
              TabOrder = 3
              Properties.ActivePage = tsProxy
              Properties.CustomButtons.Buttons = <>
              ClientRectBottom = 97
              ClientRectRight = 497
              ClientRectTop = 24
              object ts1: TcxTabSheet
                Caption = 'Configura'#231#227'o'
                ImageIndex = 1
                object pnl3: TPanel
                  Left = 0
                  Top = 0
                  Width = 497
                  Height = 73
                  Align = alClient
                  TabOrder = 0
                  object Label146: TLabel
                    Left = 20
                    Top = 14
                    Width = 30
                    Height = 13
                    Caption = 'SSLLib'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label147: TLabel
                    Left = 10
                    Top = 41
                    Width = 40
                    Height = 13
                    Caption = 'CryptLib'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label148: TLabel
                    Left = 262
                    Top = 14
                    Width = 34
                    Height = 13
                    Caption = 'HttpLib'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label149: TLabel
                    Left = 248
                    Top = 41
                    Width = 49
                    Height = 13
                    Caption = 'XmlSignLib'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbcbbEMPN_CERTIFICADO_SSLLIB: TJvDBComboBox
                    Left = 53
                    Top = 10
                    Width = 180
                    Height = 21
                    Style = csOwnerDrawVariable
                    Color = 13290239
                    DataField = 'EMPN_CERTIFICADO_SSLLIB'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'libNone '
                      'libOpenSSL'
                      'libCapicom'
                      'libCapicomDelphiSoap '
                      'libWinCrypt'
                      'libCustom')
                    ParentFont = False
                    TabOrder = 0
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
                  object dbcbbEMPN_CERTIFICADO_SSLCRYPTLIB: TJvDBComboBox
                    Left = 53
                    Top = 37
                    Width = 180
                    Height = 21
                    Style = csOwnerDrawVariable
                    Color = 13290239
                    DataField = 'EMPN_CERTIFICADO_SSLCRYPTLIB'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'cryNone'
                      'cryOpenSSL'
                      'cryCapicom'
                      'cryWinCrypt')
                    ParentFont = False
                    TabOrder = 1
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
                  object dbcbbEMPN_CERTIFICADO_SSLHTTPLIB: TJvDBComboBox
                    Left = 299
                    Top = 10
                    Width = 180
                    Height = 21
                    Style = csOwnerDrawVariable
                    Color = 13290239
                    DataField = 'EMPN_CERTIFICADO_SSLHTTPLIB'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'httpNone'
                      'httpWinINet'
                      'httpWinHttp'
                      'httpOpenSSL'
                      'httpIndy')
                    ParentFont = False
                    TabOrder = 2
                    Values.Strings = (
                      '0'
                      '1'
                      '2'
                      '3'
                      '4')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbcbbEMPN_CERTIFICADO_SSLXMLSIGNLIB: TJvDBComboBox
                    Left = 300
                    Top = 37
                    Width = 180
                    Height = 21
                    Style = csOwnerDrawVariable
                    Color = 13290239
                    DataField = 'EMPN_CERTIFICADO_SSLXMLSIGNLIB'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'xsNone'
                      'xsXmlSec'
                      'xsMsXml'
                      'xsMsXmlCapicom'
                      'xsLibXml2')
                    ParentFont = False
                    TabOrder = 3
                    Values.Strings = (
                      '0'
                      '1'
                      '2'
                      '3'
                      '4')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                end
              end
              object tsProxy: TcxTabSheet
                Caption = 'Proxy'
                ImageIndex = 0
                object pnl2: TPanel
                  Left = 0
                  Top = 0
                  Width = 497
                  Height = 73
                  Align = alClient
                  TabOrder = 0
                  object Label28: TLabel
                    Left = 24
                    Top = 13
                    Width = 22
                    Height = 13
                    Caption = 'Host'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label29: TLabel
                    Left = 253
                    Top = 13
                    Width = 26
                    Height = 13
                    Caption = 'Porta'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl2: TLabel
                    Left = 10
                    Top = 44
                    Width = 36
                    Height = 13
                    Caption = 'Usu'#225'rio'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label30: TLabel
                    Left = 249
                    Top = 44
                    Width = 30
                    Height = 13
                    Caption = 'Senha'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtEMPN_WS_PROXY_HOST: TcxDBTextEdit
                    Left = 52
                    Top = 9
                    DataBinding.DataField = 'EMPN_WS_PROXY_HOST'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 0
                    OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
                    Width = 191
                  end
                  object dbedtEMPN_WS_PROXY_PORTA: TcxDBTextEdit
                    Left = 285
                    Top = 9
                    DataBinding.DataField = 'EMPN_WS_PROXY_PORTA'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 1
                    OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
                    Width = 194
                  end
                  object dbedtEMPN_WS_PROXY_USUARIO: TcxDBTextEdit
                    Left = 52
                    Top = 40
                    DataBinding.DataField = 'EMPN_WS_PROXY_USUARIO'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 2
                    OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
                    Width = 191
                  end
                  object dbedtEMPN_WS_PROXY_SENHA: TcxDBTextEdit
                    Left = 285
                    Top = 40
                    DataBinding.DataField = 'EMPN_WS_PROXY_SENHA'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 3
                    OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
                    Width = 194
                  end
                end
              end
            end
          end
          object pgcConfiguraNFeMDFe: TcxPageControl
            Left = 5
            Top = 2
            Width = 718
            Height = 246
            Align = alTop
            TabOrder = 0
            Properties.ActivePage = tsNFCe
            Properties.CustomButtons.Buttons = <>
            ClientRectBottom = 246
            ClientRectRight = 718
            ClientRectTop = 24
            object tsNFe: TcxTabSheet
              Caption = 'NF-e'
              ImageIndex = 0
              object pnlTotalizadorMDFe: TPanel
                Left = 0
                Top = 0
                Width = 718
                Height = 222
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object grpGeral: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 5
                  Width = 544
                  Height = 212
                  Align = alClient
                  Caption = '| Geral |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object lbl41: TLabel
                    Left = 71
                    Top = 16
                    Width = 86
                    Height = 13
                    Caption = 'Forma de Emiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lblMotivoContigencia: TLabel
                    Left = 179
                    Top = 16
                    Width = 149
                    Height = 13
                    Caption = 'Motivo Entrada em Contig'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl44: TLabel
                    Left = 10
                    Top = 61
                    Width = 292
                    Height = 13
                    Caption = 'Caminho dos arquivos de Resposta (DANFeRetratoNovo.fr3)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label95: TLabel
                    Left = 423
                    Top = 106
                    Width = 97
                    Height = 13
                    Caption = 'Part. ICMS UF Dest.'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label117: TLabel
                    Left = 423
                    Top = 61
                    Width = 85
                    Height = 13
                    Caption = 'Nr Vias Impressas'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label138: TLabel
                    Left = 470
                    Top = 18
                    Width = 24
                    Height = 13
                    Caption = 'S'#233'rie'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lblMotivoContigencia1: TLabel
                    Left = 10
                    Top = 104
                    Width = 124
                    Height = 13
                    Caption = 'Mensagem rodap'#233' DANFE'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl18: TLabel
                    Left = 10
                    Top = 16
                    Width = 33
                    Height = 13
                    Caption = 'Vers'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbcbbEMPN_GERAL_FORMA_EMISSAO: TJvDBComboBox
                    Left = 71
                    Top = 32
                    Width = 102
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_GERAL_FORMA_EMISSAO'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'NORMAL'
                      'EPEC'
                      'FSDA'
                      'SVC-AN')
                    ParentFont = False
                    TabOrder = 1
                    Values.Strings = (
                      '1'
                      '4'
                      '5'
                      '6')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                    OnChange = dbcbbEMPN_GERAL_FORMA_EMISSAOChange
                  end
                  object dbedtEMPN_MOTIVO_CONT: TcxDBTextEdit
                    Left = 179
                    Top = 32
                    DataBinding.DataField = 'EMPN_MOTIVO_CONT'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 2
                    Width = 285
                  end
                  object cbbEMPN_GERAL_ARQUIVOS_RESPOSTA: TJvDBComboEdit
                    Left = 10
                    Top = 77
                    Width = 407
                    Height = 21
                    CharCase = ecUpperCase
                    DataField = 'EMPN_GERAL_ARQUIVOS_RESPOSTA'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ImageKind = ikEllipsis
                    ParentFont = False
                    TabOrder = 4
                    OnButtonClick = cbbEMPN_GERAL_ARQUIVOS_RESPOSTAButtonClick
                  end
                  object dbedtEMPN_ICMS_PARTILHA_UF_DEST: TJvDBCalcEdit
                    Left = 423
                    Top = 122
                    Width = 97
                    Height = 21
                    DisplayFormat = ',0.00'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 7
                    DecimalPlacesAlwaysShown = True
                    DataField = 'EMPN_ICMS_PARTILHA_UF_DEST'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  end
                  object dbedtEMPN_NFE_NR_VIAS: TJvDBCalcEdit
                    Left = 423
                    Top = 77
                    Width = 97
                    Height = 21
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
                    ParentFont = False
                    TabOrder = 5
                    DecimalPlacesAlwaysShown = True
                    DataField = 'EMPN_NFE_NR_VIAS'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  end
                  object dbedtEMPN_SERIE_NFE: TJvDBCalcEdit
                    Left = 470
                    Top = 34
                    Width = 50
                    Height = 21
                    Alignment = taCenter
                    Color = clCream
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    OnEnter = edtEMPN_SERIE_MDFEEnter
                    DataField = 'EMPN_SERIE_NFE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  end
                  object dbedtEMP_MENSAGEM_DANFE: TcxDBTextEdit
                    Left = 10
                    Top = 120
                    DataBinding.DataField = 'EMP_MENSAGEM_DANFE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMPRESA
                    ParentFont = False
                    TabOrder = 6
                    Width = 407
                  end
                  object dbcbbEMPN_VERSAO_NFE: TJvDBComboBox
                    Left = 10
                    Top = 32
                    Width = 55
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_VERSAO_NFE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      '2.00'
                      '3.00'
                      '3.10'
                      '4.00')
                    ParentFont = False
                    TabOrder = 0
                    Values.Strings = (
                      '2.00'
                      '3.00'
                      '3.10'
                      '4.00')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object chckEMPN_ASSINCRONO_SINCRONO: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 440
                    Top = 2
                    Caption = 'Envio Sincrono'
                    DataBinding.DataField = 'EMPN_ASSINCRONO_SINCRONO'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'A'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 8
                  end
                end
                object grpOpcoesNFE: TGroupBox
                  AlignWithMargins = True
                  Left = 552
                  Top = 5
                  Width = 161
                  Height = 212
                  Margins.Left = 0
                  Align = alRight
                  Caption = '| Op'#231#245'es |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  StyleElements = [seFont, seBorder]
                  object dbchkEMPN_CAMPOS_FAT_OBRIG: TcxDBCheckBox
                    Left = 2
                    Top = 15
                    Align = alTop
                    Caption = 'Campos Fat. Obrigat'#243'rio'
                    DataBinding.DataField = 'EMPN_CAMPOS_FAT_OBRIG'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -12
                    Style.Font.Name = 'Segoe UI'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 0
                    Transparent = True
                  end
                  object dbchkEMPN_GERAR_TAG_REPASSE_ICMS: TcxDBCheckBox
                    Left = 2
                    Top = 38
                    Margins.Top = 0
                    Margins.Bottom = 0
                    ParentCustomHint = False
                    Align = alTop
                    Caption = 'Gerar Tag Grupo Rep ICMS'
                    DataBinding.DataField = 'EMPN_GERAR_TAG_REPASSE_ICMS'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.MultiLine = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ReadOnly = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 1
                    Transparent = True
                    Width = 157
                  end
                  object dbchkEMPN_GERAL_SALVAR_RESPOSTA: TcxDBCheckBox
                    Left = 2
                    Top = 59
                    Align = alTop
                    Caption = 'Salvar Arq. Envio Resposta'
                    DataBinding.DataField = 'EMPN_GERAL_SALVAR_RESPOSTA'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 2
                    Transparent = True
                  end
                  object dbchkEMPN_NFE_PREVIEW: TcxDBCheckBox
                    Left = 2
                    Top = 80
                    Align = alTop
                    Caption = 'Preview de impress'#227'o'
                    DataBinding.DataField = 'EMPN_NFE_PREVIEW'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 3
                    Transparent = True
                  end
                  object chckEMPN_NFE_ESCOLHER_IMPRESSORA: TcxDBCheckBox
                    Left = 2
                    Top = 101
                    Align = alTop
                    Caption = 'Escolher Impressora'
                    DataBinding.DataField = 'EMPN_NFE_ESCOLHER_IMPRESSORA'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 4
                    Transparent = True
                  end
                  object chckEMPN_VENDER_ESTOQUE_NEGATIVO: TcxDBCheckBox
                    Left = 2
                    Top = 122
                    Align = alTop
                    Caption = 'Vender Item com Estoque Negativo'
                    DataBinding.DataField = 'EMPN_VENDER_ESTOQUE_NEGATIVO'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.MultiLine = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 5
                    Transparent = True
                    Width = 157
                  end
                end
              end
            end
            object tsMDFe: TcxTabSheet
              Caption = 'MDF-e'
              ImageIndex = 1
              object pnl1: TPanel
                Left = 0
                Top = 0
                Width = 718
                Height = 222
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object grp2: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 5
                  Width = 708
                  Height = 212
                  Align = alClient
                  Caption = '| Geral |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  StyleElements = [seFont, seBorder]
                  object lbl1: TLabel
                    Left = 10
                    Top = 21
                    Width = 86
                    Height = 13
                    Caption = 'Forma de Emiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lblMotivoContigenciaMDFe: TLabel
                    Left = 113
                    Top = 21
                    Width = 149
                    Height = 13
                    Caption = 'Motivo Entrada em Contig'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl8: TLabel
                    Left = 309
                    Top = 21
                    Width = 168
                    Height = 13
                    Caption = 'Caminho dos arquivos de Resposta'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl6: TLabel
                    Left = 10
                    Top = 63
                    Width = 34
                    Height = 13
                    Caption = 'Modelo'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl9: TLabel
                    Left = 56
                    Top = 63
                    Width = 24
                    Height = 13
                    Caption = 'S'#233'rie'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label115: TLabel
                    Left = 97
                    Top = 63
                    Width = 34
                    Height = 13
                    Caption = 'RNTRC'
                    Color = clBtnFace
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentColor = False
                    ParentFont = False
                  end
                  object Label116: TLabel
                    Left = 203
                    Top = 63
                    Width = 25
                    Height = 13
                    Caption = 'CIOT'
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
                    Left = 309
                    Top = 63
                    Width = 80
                    Height = 13
                    Caption = 'Tipo de Emitente'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object lbl21: TLabel
                    Left = 527
                    Top = 63
                    Width = 52
                    Height = 13
                    Caption = 'Tipo Carga'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbcbbEMPN_GERAL_FORMA_EMISSAO_MDFE: TJvDBComboBox
                    Left = 10
                    Top = 37
                    Width = 97
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_GERAL_FORMA_EMISSAO_MDFE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'NORMAL'
                      'EPEC'
                      'FSDA'
                      'SVC-AN')
                    ParentFont = False
                    TabOrder = 0
                    Values.Strings = (
                      '1'
                      '4'
                      '5'
                      '6')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbedtEMPN_MOTIVO_CONT_MDFE: TcxDBTextEdit
                    Left = 113
                    Top = 37
                    DataBinding.DataField = 'EMPN_MOTIVO_CONT_MDFE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 1
                    Width = 190
                  end
                  object cbbEMPN_GERAL_ARQ_RESPOSTA_MDFE: TJvDBComboEdit
                    Left = 309
                    Top = 37
                    Width = 374
                    Height = 21
                    CharCase = ecUpperCase
                    DataField = 'EMPN_GERAL_ARQ_RESPOSTA_MDFE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ImageKind = ikEllipsis
                    ParentFont = False
                    TabOrder = 2
                    OnButtonClick = cbbEMPN_GERAL_ARQ_RESPOSTA_MDFEButtonClick
                  end
                  object edtEMPN_MODELO_MDFE: TJvDBCalcEdit
                    Left = 10
                    Top = 79
                    Width = 40
                    Height = 21
                    Alignment = taCenter
                    Color = clCream
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 4
                    DecimalPlacesAlwaysShown = True
                    OnEnter = edtEMPN_MODELO_MDFEEnter
                    DataField = 'EMPN_MODELO_MDFE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  end
                  object edtEMPN_SERIE_MDFE: TJvDBCalcEdit
                    Left = 56
                    Top = 79
                    Width = 35
                    Height = 21
                    Alignment = taCenter
                    Color = clCream
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 5
                    DecimalPlacesAlwaysShown = True
                    OnEnter = edtEMPN_SERIE_MDFEEnter
                    DataField = 'EMPN_SERIE_MDFE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  end
                  object dbedtEMPN_RNTRC_MDFE: TcxDBTextEdit
                    Left = 97
                    Top = 79
                    DataBinding.DataField = 'EMPN_RNTRC_MDFE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.CharCase = ecUpperCase
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 6
                    Width = 100
                  end
                  object dbedtEMPN_CIOT_MDFE: TcxDBTextEdit
                    Left = 203
                    Top = 79
                    DataBinding.DataField = 'EMPN_CIOT_MDFE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.Alignment.Horz = taCenter
                    Properties.CharCase = ecUpperCase
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clWindowText
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    TabOrder = 7
                    Width = 100
                  end
                  object cxDBCheckBox1: TcxDBCheckBox
                    Left = 579
                    Top = 13
                    Caption = 'Salvar Arquivos'
                    DataBinding.DataField = 'EMPN_GERAL_SALVAR_RESPOSTA_MDFE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ReadOnly = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clNavy
                    TabOrder = 3
                    Transparent = True
                  end
                  object dbcbbEMPN_TIPO_EMITENTE_MDFE: TJvDBComboBox
                    Left = 309
                    Top = 79
                    Width = 212
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'EMPN_TIPO_EMITENTE_MDFE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'PRESTADOR DE SERVI'#199'O DE TRANSPORTE'
                      'N'#195'O PRESTADOR DE SERVI'#199'O DE TRANSPORTE')
                    ParentFont = False
                    TabOrder = 8
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
                      '1'
                      '2')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbcbbEMPN_TIPO_CARGA_MDFE: TJvDBComboBox
                    Left = 527
                    Top = 79
                    Width = 156
                    Height = 21
                    Style = csOwnerDrawFixed
                    DataField = 'EMPN_TIPO_CARGA_MDFE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'GRANEL S'#211'LIDO'
                      'GRANEL L'#205'QUIDO'
                      'FRIGORIFICADA'
                      'CONTEINERIZADA'
                      'CARGA GERAL'
                      'NEOGRANEL'
                      'PERIGOSA(GRANEL S'#211'LIDO)'
                      'PERIGOSA(GRANEL L'#205'QUIDO)'
                      'PERIGOSA(CARGA FRIGORIFICADA)'
                      'PERIGOSA(CONTEINERIZADA)'
                      'PERIGOSA(CARGA GERAL')
                    ParentFont = False
                    TabOrder = 9
                    UpdateFieldImmediatelly = True
                    Values.Strings = (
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
                      '11')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                end
              end
            end
            object tsCTe: TcxTabSheet
              Caption = 'CT-e'
              ImageIndex = 2
              object Panel2: TPanel
                Left = 0
                Top = 0
                Width = 718
                Height = 222
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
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
                TabOrder = 0
                object GroupBox7: TGroupBox
                  Left = 5
                  Top = 5
                  Width = 708
                  Height = 212
                  Align = alClient
                  Caption = '| Geral |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object Label109: TLabel
                    Left = 10
                    Top = 21
                    Width = 86
                    Height = 13
                    Caption = 'Forma de Emiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label110: TLabel
                    Left = 151
                    Top = 21
                    Width = 149
                    Height = 13
                    Caption = 'Motivo Entrada em Contig'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label111: TLabel
                    Left = 10
                    Top = 63
                    Width = 135
                    Height = 13
                    Caption = 'Salvar Arq. Envio e Reposta'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label112: TLabel
                    Left = 151
                    Top = 63
                    Width = 168
                    Height = 13
                    Caption = 'Caminho dos arquivos de Resposta'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label113: TLabel
                    Left = 531
                    Top = 21
                    Width = 34
                    Height = 13
                    Caption = 'Modelo'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label114: TLabel
                    Left = 607
                    Top = 21
                    Width = 24
                    Height = 13
                    Caption = 'S'#233'rie'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbcbbEMPN_GERAL_FORMA_EMISSAO_CTE: TJvDBComboBox
                    Left = 10
                    Top = 37
                    Width = 135
                    Height = 22
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_GERAL_FORMA_EMISSAO_CTE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Items.Strings = (
                      'NORMAL'
                      'EPEC'
                      'FSDA'
                      'SVC-AN')
                    ParentFont = False
                    TabOrder = 0
                    Values.Strings = (
                      '1'
                      '4'
                      '5'
                      '6')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbedtEMPN_MOTIVO_CONT_CTE: TcxDBTextEdit
                    Left = 151
                    Top = 37
                    DataBinding.DataField = 'EMPN_MOTIVO_CONT_CTE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 1
                    Width = 374
                  end
                  object dbcbbEMPN_GERAL_SALVAR_RESPOSTA_CTE: TJvDBComboBox
                    Left = 10
                    Top = 79
                    Width = 135
                    Height = 22
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_GERAL_SALVAR_RESPOSTA_CTE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    Items.Strings = (
                      'SIM'
                      'N'#195'O')
                    ParentFont = False
                    TabOrder = 4
                    Values.Strings = (
                      'S'
                      'N')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbedtEMPN_ARQ_RESPOSTA_CTE: TJvDBComboEdit
                    Left = 151
                    Top = 79
                    Width = 526
                    Height = 21
                    CharCase = ecUpperCase
                    DataField = 'EMPN_ARQ_RESPOSTA_CTE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ImageKind = ikEllipsis
                    ParentFont = False
                    TabOrder = 5
                    OnButtonClick = dbedtEMPN_ARQ_RESPOSTA_CTEButtonClick
                  end
                  object dbedtEMPN_MODELO_CTE: TJvDBCalcEdit
                    Left = 531
                    Top = 37
                    Width = 70
                    Height = 21
                    Alignment = taCenter
                    Color = clCream
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 2
                    DecimalPlacesAlwaysShown = True
                    OnEnter = edtEMPN_MODELO_MDFEEnter
                    DataField = 'EMPN_MODELO_CTE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  end
                  object dbedtEMPN_SERIE_CTE: TJvDBCalcEdit
                    Left = 607
                    Top = 37
                    Width = 70
                    Height = 21
                    Alignment = taCenter
                    Color = clCream
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    OnEnter = edtEMPN_SERIE_MDFEEnter
                    DataField = 'EMPN_SERIE_CTE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  end
                end
              end
            end
            object tsNFCe: TcxTabSheet
              Caption = 'NFC-e'
              ImageIndex = 4
              object Panel4: TPanel
                Left = 0
                Top = 0
                Width = 718
                Height = 222
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                ShowCaption = False
                TabOrder = 0
                object GroupBox8: TGroupBox
                  AlignWithMargins = True
                  Left = 5
                  Top = 5
                  Width = 541
                  Height = 212
                  Align = alClient
                  Caption = '| Geral |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  StyleElements = [seFont, seBorder]
                  object Label126: TLabel
                    Left = 132
                    Top = 14
                    Width = 86
                    Height = 13
                    Caption = 'Forma de Emiss'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label127: TLabel
                    Left = 235
                    Top = 12
                    Width = 149
                    Height = 13
                    Caption = 'Motivo Entrada em Contig'#234'ncia'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label128: TLabel
                    Left = 10
                    Top = 102
                    Width = 256
                    Height = 13
                    Caption = 'Caminho dos arquivos de Resposta (DANFeNFCe.fr3)'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label130: TLabel
                    Left = 10
                    Top = 57
                    Width = 20
                    Height = 13
                    Caption = 'CSC'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label131: TLabel
                    Left = 472
                    Top = 12
                    Width = 37
                    Height = 13
                    Caption = 'Id. CSC'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label132: TLabel
                    Left = 263
                    Top = 57
                    Width = 33
                    Height = 13
                    Caption = 'Estado'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label133: TLabel
                    Left = 308
                    Top = 57
                    Width = 44
                    Height = 13
                    Caption = 'SSL Type'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label134: TLabel
                    Left = 411
                    Top = 57
                    Width = 99
                    Height = 13
                    Caption = 'Ambiente de Destino'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label135: TLabel
                    Left = 415
                    Top = 102
                    Width = 71
                    Height = 13
                    Caption = 'Nat. Opera'#231#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object btnIncluirNatOp: TSpeedButton
                    Left = 472
                    Top = 118
                    Width = 25
                    Height = 21
                    Hint = 'Incluir Tabela de Pre'#231'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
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
                    OnClick = btnIncluirNatOpClick
                  end
                  object btnAlterarNatOp: TSpeedButton
                    Left = 498
                    Top = 118
                    Width = 25
                    Height = 21
                    Hint = 'Editar Tabela de Pre'#231'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = [fsBold]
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
                    OnClick = btnAlterarNatOpClick
                  end
                  object Label70: TLabel
                    Left = 10
                    Top = 14
                    Width = 33
                    Height = 13
                    Caption = 'Vers'#227'o'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label102: TLabel
                    Left = 71
                    Top = 14
                    Width = 43
                    Height = 13
                    Caption = 'QR Code'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbcbbEMPN_GERAL_FORMA_EMISSAO_NFCE: TJvDBComboBox
                    Left = 132
                    Top = 30
                    Width = 97
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_GERAL_FORMA_EMISSAO_NFCE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'NORMAL'
                      'OFF-LINE')
                    ParentFont = False
                    TabOrder = 2
                    Values.Strings = (
                      '1'
                      '9')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbedtEMPN_MOTIVO_CONT_NFCE: TcxDBTextEdit
                    Left = 235
                    Top = 29
                    DataBinding.DataField = 'EMPN_MOTIVO_CONT_NFCE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 3
                    Width = 231
                  end
                  object dbedtEMPN_GERAL_ARQ_RESPOSTA_NFCE: TJvDBComboEdit
                    Left = 10
                    Top = 118
                    Width = 399
                    Height = 21
                    CharCase = ecUpperCase
                    DataField = 'EMPN_GERAL_ARQ_RESPOSTA_NFCE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ImageKind = ikEllipsis
                    ParentFont = False
                    TabOrder = 9
                    OnButtonClick = dbedtEMPN_GERAL_ARQ_RESPOSTA_NFCEButtonClick
                  end
                  object dbedtEMPN_CSC_NFCE: TcxDBTextEdit
                    Left = 10
                    Top = 73
                    DataBinding.DataField = 'EMPN_CSC_NFCE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    TabOrder = 5
                    Width = 247
                  end
                  object dbcbbEMPN_WS_UF_NFCE: TJvDBComboBox
                    Left = 263
                    Top = 74
                    Width = 39
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_WS_UF_NFCE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'AC'
                      'AL'
                      'AP'
                      'AM'
                      'BA'
                      'CE'
                      'DF'
                      'ES'
                      'GO'
                      'MA'
                      'MT'
                      'MS'
                      'MG'
                      'PA'
                      'PB'
                      'PR'
                      'PE'
                      'PI'
                      'RJ'
                      'RN'
                      'RS'
                      'RO'
                      'RR'
                      'SC'
                      'SP'
                      'SE'
                      'TO')
                    ParentFont = False
                    TabOrder = 6
                    Values.Strings = (
                      'AC'
                      'AL'
                      'AP'
                      'AM'
                      'BA'
                      'CE'
                      'DF'
                      'ES'
                      'GO'
                      'MA'
                      'MT'
                      'MS'
                      'MG'
                      'PA'
                      'PB'
                      'PR'
                      'PE'
                      'PI'
                      'RJ'
                      'RN'
                      'RS'
                      'RO'
                      'RR'
                      'SC'
                      'SP'
                      'SE'
                      'TO')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbcbbEMPN_WS_SSL_TYPE_NFCE: TJvDBComboBox
                    Left = 308
                    Top = 74
                    Width = 97
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_WS_SSL_TYPE_NFCE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'LT_all'
                      'LT_SSHv2'
                      'LT_SSLv2'
                      'LT_SSLv3'
                      'LT_TLSv1'
                      'LT_TLSv1_1'
                      'LT_TLSv1_2'
                      'LT_TLSv1_3')
                    ParentFont = False
                    TabOrder = 7
                    Values.Strings = (
                      'LT_all'
                      'LT_SSHv2'
                      'LT_SSLv2'
                      'LT_SSLv3'
                      'LT_TLSv1'
                      'LT_TLSv1_1'
                      'LT_TLSv1_2'
                      'LT_TLSv1_3')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbcbbEMPN_WS_AMBIENTE_NFCE: TJvDBComboBox
                    Left = 411
                    Top = 74
                    Width = 112
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_WS_AMBIENTE_NFCE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      'PRODU'#199#195'O'
                      'HOMOLOGA'#199#195'O')
                    ParentFont = False
                    TabOrder = 8
                    Values.Strings = (
                      '1'
                      '2')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbedtEMPN_ID_CSC_NFCE: TcxDBTextEdit
                    Left = 472
                    Top = 29
                    DataBinding.DataField = 'EMPN_ID_CSC_NFCE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.CharCase = ecUpperCase
                    TabOrder = 4
                    Width = 51
                  end
                  object dbedtEMPN_COD_NAT_OPER_NFCE: TJvDBComboEdit
                    Left = 415
                    Top = 118
                    Width = 56
                    Height = 21
                    DataField = 'EMPN_COD_NAT_OPER_NFCE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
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
                    TabOrder = 10
                    OnButtonClick = dbedtEMPN_COD_NAT_OPER_NFCEButtonClick
                  end
                  object dbcbbEMPN_VERSAO_NFCE: TJvDBComboBox
                    Left = 10
                    Top = 30
                    Width = 55
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_VERSAO_NFCE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      '4.00')
                    ParentFont = False
                    TabOrder = 0
                    Values.Strings = (
                      '4.00')
                    ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                    ListSettings.OutfilteredValueFont.Color = clRed
                    ListSettings.OutfilteredValueFont.Height = -11
                    ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                    ListSettings.OutfilteredValueFont.Style = []
                  end
                  object dbcbbEMPN_VERSAO_QRCODE: TJvDBComboBox
                    Left = 71
                    Top = 30
                    Width = 55
                    Height = 21
                    Style = csOwnerDrawVariable
                    DataField = 'EMPN_VERSAO_QRCODE'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ItemHeight = 15
                    Items.Strings = (
                      '0.00'
                      '1.00'
                      '2.00'
                      '3.00')
                    ParentFont = False
                    TabOrder = 1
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
                end
                object grp3: TGroupBox
                  AlignWithMargins = True
                  Left = 552
                  Top = 5
                  Width = 161
                  Height = 212
                  Align = alRight
                  Caption = '| Op'#231#245'es |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 1
                  StyleElements = [seFont, seBorder]
                  object chckEMPN_GERAL_SALVAR_RESPOSTA_NFCE: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 18
                    Align = alTop
                    Caption = 'Salvar Arquivos'
                    DataBinding.DataField = 'EMPN_GERAL_SALVAR_RESPOSTA_NFCE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ReadOnly = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clNavy
                    TabOrder = 0
                    Transparent = True
                  end
                  object chckEMPN_NFCE_PREVIEW: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 41
                    Align = alTop
                    Caption = 'Preview imp.'
                    DataBinding.DataField = 'EMPN_NFCE_PREVIEW'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 1
                    Transparent = True
                  end
                  object chckEMPN_NFCE_ESCOLHER_IMPRESSORA: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 64
                    Align = alTop
                    Caption = 'Escolher Imp.'
                    DataBinding.DataField = 'EMPN_NFCE_ESCOLHER_IMPRESSORA'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 2
                    Transparent = True
                  end
                  object chckEMPN_CAMPOS_FAT_OBRIG_NFCE: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 87
                    Align = alTop
                    Caption = 'Campos Fat. Obrig.'
                    DataBinding.DataField = 'EMPN_CAMPOS_FAT_OBRIG_NFCE'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 3
                    Transparent = True
                  end
                  object chckEMPN_NFCE_CALC_PIS_COFINS: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 110
                    Align = alTop
                    Caption = 'Calc. PIS/COFINS'
                    DataBinding.DataField = 'EMPN_NFCE_CALC_PIS_COFINS'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.TransparentBorder = False
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 4
                    Transparent = True
                  end
                end
              end
            end
            object tsNFSe: TcxTabSheet
              Caption = 'NFS-e'
              ImageIndex = 6
              object pnl5: TPanel
                Left = 0
                Top = 0
                Width = 353
                Height = 222
                Align = alLeft
                TabOrder = 0
                DesignSize = (
                  353
                  222)
                object Label161: TLabel
                  Left = 10
                  Top = 6
                  Width = 168
                  Height = 13
                  Caption = 'Caminho dos arquivos de Resposta'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label162: TLabel
                  Left = 10
                  Top = 48
                  Width = 106
                  Height = 13
                  Caption = 'Caminho dos Schemas'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label163: TLabel
                  Left = 10
                  Top = 90
                  Width = 36
                  Height = 13
                  Caption = 'Usu'#225'rio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label164: TLabel
                  Left = 118
                  Top = 90
                  Width = 30
                  Height = 13
                  Caption = 'Senha'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label165: TLabel
                  Left = 226
                  Top = 90
                  Width = 67
                  Height = 13
                  Caption = 'Frase Secreta'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label176: TLabel
                  Left = 11
                  Top = 132
                  Width = 83
                  Height = 13
                  Caption = 'Chave de Acesso'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label177: TLabel
                  Left = 178
                  Top = 132
                  Width = 106
                  Height = 13
                  Caption = 'Chave de Autoriza'#231#227'o'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtEMPN_ARQUIVO_RESPOSTA_NFSE: TJvDBComboEdit
                  Left = 10
                  Top = 22
                  Width = 330
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'EMPN_ARQUIVO_RESPOSTA_NFSE'
                  DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ImageKind = ikEllipsis
                  Anchors = [akLeft, akTop, akRight]
                  ParentFont = False
                  TabOrder = 0
                  OnButtonClick = dbedtEMPN_ARQUIVO_RESPOSTA_NFSEButtonClick
                end
                object dbedtEMPN_ARQ_SCHEMA_NFSE: TJvDBComboEdit
                  Left = 10
                  Top = 64
                  Width = 330
                  Height = 21
                  CharCase = ecUpperCase
                  DataField = 'EMPN_ARQ_SCHEMA_NFSE'
                  DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ImageKind = ikEllipsis
                  ParentFont = False
                  TabOrder = 1
                  OnButtonClick = dbedtEMPN_ARQ_SCHEMA_NFSEButtonClick
                end
                object dbchkEMPN_SALVAR_RESPOSTA_NFSE: TcxDBCheckBox
                  AlignWithMargins = True
                  Left = 227
                  Top = 1
                  Caption = 'Salvar Arquivos'
                  DataBinding.DataField = 'EMPN_SALVAR_RESPOSTA_NFSE'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  Properties.ImmediatePost = True
                  Properties.NullStyle = nssUnchecked
                  Properties.ValueChecked = 'S'
                  Properties.ValueUnchecked = 'N'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clNavy
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.TransparentBorder = False
                  Style.IsFontAssigned = True
                  StyleDisabled.BorderColor = clWindowText
                  StyleDisabled.TextColor = clBtnText
                  TabOrder = 2
                end
                object dbedtEMPN_WS_USUARIO_NFSE: TcxDBTextEdit
                  Left = 10
                  Top = 106
                  Anchors = [akLeft, akTop, akRight]
                  DataBinding.DataField = 'EMPN_WS_USUARIO_NFSE'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 3
                  Width = 102
                end
                object dbedtEMPN_WS_FRASE_NFSE: TcxDBTextEdit
                  Left = 226
                  Top = 106
                  Anchors = [akLeft, akTop, akRight]
                  DataBinding.DataField = 'EMPN_WS_FRASE_NFSE'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 4
                  Width = 114
                end
                object dbedtEMPN_WS_SENHA_NFSE: TcxDBTextEdit
                  Left = 118
                  Top = 106
                  HelpType = htKeyword
                  DataBinding.DataField = 'EMPN_WS_SENHA_NFSE'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  Properties.EchoMode = eemPassword
                  TabOrder = 5
                  OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
                  Width = 102
                end
                object dbedtEMPN_WS_CHAVE_ACESSO_NFSE: TcxDBTextEdit
                  Left = 11
                  Top = 144
                  Anchors = [akLeft, akTop, akRight]
                  DataBinding.DataField = 'EMPN_WS_CHAVE_ACESSO_NFSE'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 6
                  Width = 161
                end
                object dbedtEMPN_WS_CHAVE_AUT_NFSE: TcxDBTextEdit
                  Left = 178
                  Top = 144
                  Anchors = [akLeft, akTop, akRight]
                  DataBinding.DataField = 'EMPN_WS_CHAVE_AUT_NFSE'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 7
                  Width = 162
                end
              end
              object pgcNFSe: TcxPageControl
                Left = 353
                Top = 0
                Width = 365
                Height = 222
                Align = alClient
                TabOrder = 1
                Properties.ActivePage = tsImp
                Properties.CustomButtons.Buttons = <>
                ClientRectBottom = 222
                ClientRectRight = 365
                ClientRectTop = 24
                object tsConfNFSe: TcxTabSheet
                  Caption = 'Configura'#231#245'es'
                  ImageIndex = 1
                  object Panel10: TPanel
                    Left = 0
                    Top = 0
                    Width = 365
                    Height = 198
                    Align = alClient
                    BevelInner = bvRaised
                    BevelOuter = bvLowered
                    Caption = 'pnlImpNFSe'
                    ShowCaption = False
                    TabOrder = 0
                    object lblArq: TLabel
                      Left = 10
                      Top = 47
                      Width = 52
                      Height = 13
                      Caption = 'Arquivo Ini'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object btnVerificarProvedor: TSpeedButton
                      Left = 296
                      Top = 21
                      Width = 25
                      Height = 21
                      Hint = 'Verificar se a cidade '#233' atendida pelo sistema'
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
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = btnVerificarProvedorClick
                    end
                    object Label174: TLabel
                      Left = 10
                      Top = 5
                      Width = 61
                      Height = 13
                      Caption = 'Tipo Emiss'#227'o'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label175: TLabel
                      Left = 117
                      Top = 5
                      Width = 82
                      Height = 13
                      Caption = 'Tipo Transmiss'#227'o'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object lblProv: TLabel
                      Left = 10
                      Top = 93
                      Width = 48
                      Height = 13
                      Caption = 'Provedor:'
                    end
                    object lblSchemas: TLabel
                      Left = 63
                      Top = 93
                      Width = 138
                      Height = 13
                      Caption = 'Provedor n'#227'o localizado'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clRed
                      Font.Height = -11
                      Font.Name = 'MS Sans Serif'
                      Font.Style = [fsBold]
                      ParentFont = False
                    end
                    object lblVer: TLabel
                      Left = 10
                      Top = 119
                      Width = 37
                      Height = 13
                      Caption = 'Vers'#227'o:'
                    end
                    object lblVersaoSchemas: TLabel
                      Left = 63
                      Top = 119
                      Width = 44
                      Height = 13
                      Caption = 'Vers'#227'o '
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clRed
                      Font.Height = -11
                      Font.Name = 'MS Sans Serif'
                      Font.Style = [fsBold]
                      ParentFont = False
                    end
                    object dbedtEMPN_ARQ_INI_NFSE: TJvDBComboEdit
                      Left = 10
                      Top = 63
                      Width = 311
                      Height = 21
                      CharCase = ecUpperCase
                      DataField = 'EMPN_ARQ_INI_NFSE'
                      DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ImageKind = ikEllipsis
                      ParentFont = False
                      TabOrder = 0
                      OnButtonClick = dbedtEMPN_ARQ_INI_NFSEButtonClick
                    end
                    object dbcbbEMPN_TIPO_NFSE: TJvDBComboBox
                      Left = 10
                      Top = 21
                      Width = 101
                      Height = 21
                      Style = csOwnerDrawVariable
                      DataField = 'EMPN_TIPO_NFSE'
                      DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        'NFSe (Depreciado)'
                        'NFSeX (Novo)')
                      ParentFont = False
                      TabOrder = 1
                      Values.Strings = (
                        'NFSe'
                        'NFSeX')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                    end
                    object dbcbbEMPN_TIPO_ENVIO: TJvDBComboBox
                      Left = 117
                      Top = 21
                      Width = 174
                      Height = 21
                      Style = csOwnerDrawVariable
                      DataField = 'EMPN_TIPO_ENVIO'
                      DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ItemHeight = 15
                      Items.Strings = (
                        'AUTMOM'#193'TICO'
                        'ASS'#205'NCRONO'
                        'S'#205'NCRONO'
                        'UNIT'#193'RIO'
                        'TESTE')
                      ParentFont = False
                      TabOrder = 2
                      Values.Strings = (
                        'AUT'
                        'ASS'
                        'SIN'
                        'UNI'
                        'TES')
                      ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                      ListSettings.OutfilteredValueFont.Color = clRed
                      ListSettings.OutfilteredValueFont.Height = -11
                      ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                      ListSettings.OutfilteredValueFont.Style = []
                    end
                    object cxdbchkEMPN_DESTACAR_VALOR_SS_SN: TcxDBCheckBox
                      AlignWithMargins = True
                      Left = 225
                      Top = 91
                      Hint = 'Destacar ISS mesmo sendo Simples Nacional'
                      Caption = 'Destacar ISS SN'
                      DataBinding.DataField = 'EMPN_DESTACAR_VALOR_ISS'
                      DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      ParentFont = False
                      Properties.ImmediatePost = True
                      Properties.NullStyle = nssUnchecked
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clNavy
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.TransparentBorder = False
                      Style.IsFontAssigned = True
                      StyleDisabled.BorderColor = clWindowText
                      StyleDisabled.TextColor = clBtnText
                      TabOrder = 3
                    end
                    object cxDBCheckBox11: TcxDBCheckBox
                      AlignWithMargins = True
                      Left = 131
                      Top = 116
                      Margins.Top = 0
                      Margins.Bottom = 1
                      ParentCustomHint = False
                      Caption = 'Gerar Grupos da Reforma Tribut'#225'ria'
                      DataBinding.DataField = 'EMPN_REFORMA_TRIBUTARIA_NFSE'
                      DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      ParentFont = False
                      ParentShowHint = False
                      Properties.ImmediatePost = True
                      Properties.MultiLine = True
                      Properties.NullStyle = nssUnchecked
                      Properties.ReadOnly = False
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      ShowHint = True
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clNavy
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.TransparentBorder = False
                      Style.IsFontAssigned = True
                      StyleDisabled.BorderColor = clWindowText
                      StyleDisabled.TextColor = clBtnText
                      TabOrder = 4
                      Width = 146
                    end
                  end
                end
                object tsImp: TcxTabSheet
                  Caption = 'Impress'#227'o'
                  ImageIndex = 0
                  object pnlImpNFSe: TPanel
                    Left = 0
                    Top = 0
                    Width = 365
                    Height = 198
                    Align = alClient
                    BevelInner = bvRaised
                    BevelOuter = bvLowered
                    Caption = 'pnlImpNFSe'
                    ShowCaption = False
                    TabOrder = 0
                    DesignSize = (
                      365
                      198)
                    object Label167: TLabel
                      Left = 10
                      Top = 5
                      Width = 149
                      Height = 13
                      Caption = 'Arquivo de Impress'#227'o (DANFE)'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label168: TLabel
                      Left = 267
                      Top = 95
                      Width = 37
                      Height = 13
                      Caption = 'Nr Vias:'
                      Color = clBtnFace
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentColor = False
                      ParentFont = False
                    end
                    object Label169: TLabel
                      Left = 10
                      Top = 47
                      Width = 48
                      Height = 13
                      Caption = 'Prefeitura'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object Label170: TLabel
                      Left = 170
                      Top = 47
                      Width = 74
                      Height = 13
                      Caption = 'Logo Prefeitura'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clNavy
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                    end
                    object dbedtEMPN_ARQ_REPORT_NFSE: TJvDBComboEdit
                      Left = 10
                      Top = 21
                      Width = 337
                      Height = 21
                      CharCase = ecUpperCase
                      DataField = 'EMPN_ARQ_REPORT_NFSE'
                      DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ImageKind = ikEllipsis
                      ParentFont = False
                      TabOrder = 0
                      OnButtonClick = dbedtEMPN_ARQ_REPORT_NFSEButtonClick
                    end
                    object dbchkEMPN_PREVIEW_NFSE: TcxDBCheckBox
                      AlignWithMargins = True
                      Left = 10
                      Top = 95
                      Caption = 'Preview Impress'#227'o'
                      DataBinding.DataField = 'EMPN_PREVIEW_NFSE'
                      DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      ParentFont = False
                      Properties.ImmediatePost = True
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clNavy
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.TransparentBorder = False
                      Style.IsFontAssigned = True
                      StyleDisabled.BorderColor = clWindowText
                      StyleDisabled.TextColor = clBtnText
                      TabOrder = 1
                      Transparent = True
                    end
                    object dbchkEMPN_DIALOG_NFSE: TcxDBCheckBox
                      AlignWithMargins = True
                      Left = 10
                      Top = 117
                      Caption = 'Dialog Impress'#227'o'
                      DataBinding.DataField = 'EMPN_DIALOG_NFSE'
                      DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      ParentFont = False
                      Properties.ImmediatePost = True
                      Properties.ValueChecked = 'S'
                      Properties.ValueUnchecked = 'N'
                      Style.Font.Charset = DEFAULT_CHARSET
                      Style.Font.Color = clNavy
                      Style.Font.Height = -11
                      Style.Font.Name = 'Tahoma'
                      Style.Font.Style = []
                      Style.TransparentBorder = False
                      Style.IsFontAssigned = True
                      StyleDisabled.BorderColor = clWindowText
                      StyleDisabled.TextColor = clBtnText
                      TabOrder = 2
                      Transparent = True
                    end
                    object dbedtEMPN_NR_VIAS_NFSE: TJvDBCalcEdit
                      Left = 310
                      Top = 92
                      Width = 37
                      Height = 21
                      Alignment = taCenter
                      DecimalPlaces = 0
                      DisplayFormat = '0'
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ParentFont = False
                      ShowButton = False
                      TabOrder = 3
                      DecimalPlacesAlwaysShown = True
                      DataField = 'EMPN_NR_VIAS_NFSE'
                      DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    end
                    object dbedtEMPN_PREFEITURA_NFSE: TcxDBTextEdit
                      Left = 10
                      Top = 63
                      Anchors = [akLeft, akTop, akRight]
                      DataBinding.DataField = 'EMPN_PREFEITURA_NFSE'
                      DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      ParentFont = False
                      Properties.CharCase = ecUpperCase
                      TabOrder = 4
                      Width = 181
                    end
                    object dbedtEMPN_PREFEITURA_LOGO: TJvDBComboEdit
                      Left = 189
                      Top = 63
                      Width = 159
                      Height = 23
                      AutoSize = False
                      CharCase = ecUpperCase
                      DataField = 'EMPN_PREFEITURA_LOGO'
                      DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                      Font.Charset = DEFAULT_CHARSET
                      Font.Color = clWindowText
                      Font.Height = -11
                      Font.Name = 'Tahoma'
                      Font.Style = []
                      ImageKind = ikEllipsis
                      ParentFont = False
                      TabOrder = 5
                      OnButtonClick = dbedtEMPN_PREFEITURA_LOGOButtonClick
                    end
                  end
                end
              end
            end
            object tsConfEmail: TcxTabSheet
              Caption = 'Configura'#231#245'es e-mail'
              ImageIndex = 3
              ExplicitTop = 0
              ExplicitWidth = 0
              ExplicitHeight = 0
              object Panel3: TPanel
                Left = 0
                Top = 0
                Width = 718
                Height = 222
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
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
                TabOrder = 0
                object Label118: TLabel
                  Left = 10
                  Top = 2
                  Width = 22
                  Height = 13
                  Caption = 'Host'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label119: TLabel
                  Left = 434
                  Top = 2
                  Width = 26
                  Height = 13
                  Caption = 'Porta'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label120: TLabel
                  Left = 8
                  Top = 41
                  Width = 36
                  Height = 13
                  Caption = 'Usu'#225'rio'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label121: TLabel
                  Left = 335
                  Top = 41
                  Width = 30
                  Height = 13
                  Caption = 'Senha'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label122: TLabel
                  Left = 8
                  Top = 79
                  Width = 39
                  Height = 13
                  Caption = 'Assunto'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtEMPN_EMAIL_HOST: TcxDBTextEdit
                  Left = 8
                  Top = 18
                  DataBinding.DataField = 'EMPN_EMAIL_HOST'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  TabOrder = 0
                  Width = 418
                end
                object dbedtEMPN_EMAIL_PORTA: TcxDBTextEdit
                  Left = 434
                  Top = 18
                  DataBinding.DataField = 'EMPN_EMAIL_PORTA'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 1
                  Width = 79
                end
                object dbedtEMPN_EMAIL_USUARIO: TcxDBTextEdit
                  Left = 8
                  Top = 57
                  DataBinding.DataField = 'EMPN_EMAIL_USUARIO'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  TabOrder = 2
                  Width = 321
                end
                object dbedtEMPN_EMAIL_SENHA: TcxDBTextEdit
                  Left = 335
                  Top = 57
                  DataBinding.DataField = 'EMPN_EMAIL_SENHA'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  Properties.EchoMode = eemPassword
                  TabOrder = 3
                  Width = 178
                end
                object dbedtEMPN_EMAIL_ASSUNTO: TcxDBTextEdit
                  Left = 8
                  Top = 95
                  DataBinding.DataField = 'EMPN_EMAIL_ASSUNTO'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  ParentFont = False
                  TabOrder = 4
                  Width = 505
                end
                object grpOpcoesEnvio: TGroupBox
                  AlignWithMargins = True
                  Left = 535
                  Top = 5
                  Width = 175
                  Height = 209
                  Margins.Top = 0
                  Align = alRight
                  Caption = '| Op'#231#245'es de Envio |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  Padding.Top = 5
                  ParentFont = False
                  TabOrder = 5
                  StyleElements = [seFont, seBorder]
                  object dbchkEMPN_EMAIL_SSL: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 20
                    Margins.Top = 0
                    Align = alTop
                    Caption = 'SSL - Conex'#227'o Segura'
                    DataBinding.DataField = 'EMPN_EMAIL_SSL'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 0
                    Transparent = True
                  end
                  object dbchkEMPN_EMAIL_THREAD: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 92
                    Margins.Top = 0
                    Align = alTop
                    Caption = 'Usar Thread'
                    DataBinding.DataField = 'EMPN_EMAIL_THREAD'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ReadOnly = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clBtnText
                    TabOrder = 3
                    Transparent = True
                  end
                  object dbchkEMPN_EMAIL_CONFIRMA: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 68
                    Margins.Top = 0
                    Align = alTop
                    Caption = 'Confirmacao Leitura'
                    DataBinding.DataField = 'EMPN_EMAIL_CONFIRMA'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ReadOnly = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clNavy
                    TabOrder = 2
                    Transparent = True
                  end
                  object dbchkEMPN_EMAIL_TSL: TcxDBCheckBox
                    AlignWithMargins = True
                    Left = 5
                    Top = 44
                    Margins.Top = 0
                    Align = alTop
                    Caption = 'TLS - Transporte Seguro'
                    DataBinding.DataField = 'EMPN_EMAIL_TSL'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.ImmediatePost = True
                    Properties.NullStyle = nssUnchecked
                    Properties.ReadOnly = False
                    Properties.ValueChecked = 'S'
                    Properties.ValueUnchecked = 'N'
                    Style.Font.Charset = DEFAULT_CHARSET
                    Style.Font.Color = clNavy
                    Style.Font.Height = -11
                    Style.Font.Name = 'Tahoma'
                    Style.Font.Style = []
                    Style.IsFontAssigned = True
                    StyleDisabled.BorderColor = clWindowText
                    StyleDisabled.TextColor = clNavy
                    TabOrder = 1
                    Transparent = True
                  end
                end
              end
            end
            object tsRespTecnico: TcxTabSheet
              Caption = 'Respons'#225'vel T'#233'cnico'
              ImageIndex = 5
              object Panel7: TPanel
                Left = 0
                Top = 0
                Width = 718
                Height = 222
                Align = alClient
                BevelInner = bvRaised
                BevelOuter = bvLowered
                Caption = 'pnlDadosContabilidade'
                Padding.Left = 3
                Padding.Right = 3
                Padding.Bottom = 3
                ShowCaption = False
                TabOrder = 0
                DesignSize = (
                  718
                  222)
                object Label144: TLabel
                  Left = 10
                  Top = 52
                  Width = 43
                  Height = 13
                  Caption = 'Id. CSRT'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label145: TLabel
                  Left = 202
                  Top = 52
                  Width = 226
                  Height = 13
                  Caption = 'CSRT - C'#243'digo Seguran'#231'a Respons'#225'vel T'#233'cnico'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label141: TLabel
                  Left = 10
                  Top = 7
                  Width = 130
                  Height = 13
                  Caption = 'Nome Respons'#225'vel T'#233'cnico'
                  FocusControl = dbedtEMRT_NOME
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label142: TLabel
                  Left = 540
                  Top = 7
                  Width = 25
                  Height = 13
                  Caption = 'CNPJ'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label157: TLabel
                  Left = 10
                  Top = 100
                  Width = 28
                  Height = 13
                  Caption = 'E-Mail'
                  FocusControl = dbedtEMRT_EMAIL
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object Label143: TLabel
                  Left = 540
                  Top = 100
                  Width = 42
                  Height = 13
                  Caption = 'Telefone'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clNavy
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = []
                  ParentFont = False
                end
                object dbedtEMRT_ID_CSRT: TcxDBTextEdit
                  Left = 10
                  Top = 71
                  Anchors = [akLeft, akTop, akRight]
                  DataBinding.DataField = 'EMRT_ID_CSRT'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_RESP_TECNICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 2
                  Width = 186
                end
                object dbedtEMRT_CSRT: TcxDBTextEdit
                  Left = 202
                  Top = 71
                  Anchors = [akLeft, akTop, akRight]
                  DataBinding.DataField = 'EMRT_CSRT'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_RESP_TECNICO
                  ParentFont = False
                  TabOrder = 3
                  Width = 507
                end
                object dbedtEMRT_NOME: TcxDBTextEdit
                  Left = 10
                  Top = 23
                  DataBinding.DataField = 'EMRT_NOME'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_RESP_TECNICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 0
                  Width = 524
                end
                object dbmskEMRT_CNPJ: TcxDBMaskEdit
                  Left = 540
                  Top = 23
                  DataBinding.DataField = 'EMRT_CNPJ'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_RESP_TECNICO
                  ParentFont = False
                  Properties.AlwaysShowBlanksAndLiterals = True
                  Properties.IgnoreMaskBlank = True
                  Properties.IncrementalSearch = False
                  Properties.EditMask = '00\.000\.000\\0000-00;0;_'
                  Style.Font.Charset = DEFAULT_CHARSET
                  Style.Font.Color = clWindowText
                  Style.Font.Height = -11
                  Style.Font.Name = 'Tahoma'
                  Style.Font.Style = []
                  Style.IsFontAssigned = True
                  TabOrder = 1
                  Width = 169
                end
                object dbedtEMRT_EMAIL: TcxDBTextEdit
                  Left = 10
                  Top = 116
                  DataBinding.DataField = 'EMRT_EMAIL'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_RESP_TECNICO
                  ParentFont = False
                  TabOrder = 4
                  Width = 524
                end
                object dbedtEMRT_TELEFONE: TcxDBTextEdit
                  Left = 540
                  Top = 116
                  DataBinding.DataField = 'EMRT_TELEFONE'
                  DataBinding.DataSource = DMEmpresa.dsTB_EMP_RESP_TECNICO
                  ParentFont = False
                  Properties.CharCase = ecUpperCase
                  TabOrder = 5
                  OnKeyPress = dbedtEMP_CELULARKeyPress
                  Width = 169
                end
              end
            end
            object cxTabSheet1: TcxTabSheet
              Caption = 'Certificado'
              ImageIndex = 7
              object pnl6: TPanel
                Left = 0
                Top = 0
                Width = 718
                Height = 222
                Align = alClient
                TabOrder = 0
                object grpCertificado: TGroupBox
                  AlignWithMargins = True
                  Left = 4
                  Top = 4
                  Width = 710
                  Height = 214
                  Align = alClient
                  Caption = '| Certificado |'
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'Tahoma'
                  Font.Style = [fsBold]
                  ParentFont = False
                  TabOrder = 0
                  object Label25: TLabel
                    Left = 341
                    Top = 21
                    Width = 96
                    Height = 13
                    Caption = 'Serial do Certificado'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label24: TLabel
                    Left = 546
                    Top = 21
                    Width = 30
                    Height = 13
                    Caption = 'Senha'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label23: TLabel
                    Left = 10
                    Top = 21
                    Width = 111
                    Height = 13
                    Caption = 'Caminho do Certificado'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object Label150: TLabel
                    Left = 621
                    Top = 21
                    Width = 40
                    Height = 13
                    Caption = 'TimeOut'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clNavy
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                  end
                  object dbedtEMPN_CERTIFICADO_CAMINHO: TJvDBComboEdit
                    Left = 10
                    Top = 37
                    Width = 325
                    Height = 21
                    CharCase = ecUpperCase
                    Color = 13290239
                    DataField = 'EMPN_CERTIFICADO_CAMINHO'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ImageKind = ikEllipsis
                    ParentFont = False
                    TabOrder = 0
                    OnButtonClick = dbedtEMPN_CERTIFICADO_CAMINHOButtonClick
                  end
                  object dbedtEMPN_CERTIFICADO_SENHA: TcxDBTextEdit
                    Left = 546
                    Top = 37
                    HelpType = htKeyword
                    DataBinding.DataField = 'EMPN_CERTIFICADO_SENHA'
                    DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    ParentFont = False
                    Properties.EchoMode = eemPassword
                    Style.Color = 13290239
                    TabOrder = 2
                    OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
                    Width = 69
                  end
                  object dbedtEMPN_CERTIFICADO_SERIAL: TJvDBComboEdit
                    Left = 341
                    Top = 37
                    Width = 199
                    Height = 21
                    CharCase = ecUpperCase
                    Color = 13290239
                    DataField = 'EMPN_CERTIFICADO_SERIAL'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ImageKind = ikEllipsis
                    ParentFont = False
                    TabOrder = 1
                    OnButtonClick = dbedtEMPN_CERTIFICADO_SERIALButtonClick
                  end
                  object dbedtEMPN_CERTIFICADO_TIMEOUT: TJvDBCalcEdit
                    Left = 621
                    Top = 37
                    Width = 69
                    Height = 21
                    Alignment = taCenter
                    Color = 13290239
                    DecimalPlaces = 0
                    DisplayFormat = '0'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'Tahoma'
                    Font.Style = []
                    ParentFont = False
                    ShowButton = False
                    TabOrder = 3
                    DecimalPlacesAlwaysShown = True
                    OnEnter = edtEMPN_SERIE_MDFEEnter
                    DataField = 'EMPN_CERTIFICADO_TIMEOUT'
                    DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
                  end
                end
              end
            end
          end
          object grpDiretorios: TGroupBox
            Left = 5
            Top = 248
            Width = 718
            Height = 113
            Align = alTop
            Caption = 'Diret'#243'rios'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object lbl42: TLabel
              Left = 351
              Top = 21
              Width = 52
              Height = 13
              Caption = 'Logomarca'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl45: TLabel
              Left = 10
              Top = 21
              Width = 106
              Height = 13
              Caption = 'Caminho dos Schemas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl46: TLabel
              Left = 10
              Top = 63
              Width = 120
              Height = 13
              Caption = 'Caminho XMLs Recebidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object cbbEMPN_GERAL_ARQUIVOS_SCHEMA: TJvDBComboEdit
              Left = 10
              Top = 36
              Width = 335
              Height = 21
              CharCase = ecUpperCase
              DataField = 'EMPN_GERAL_ARQUIVOS_SCHEMA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageKind = ikEllipsis
              ParentFont = False
              TabOrder = 0
              OnButtonClick = cbbEMPN_GERAL_ARQUIVOS_SCHEMAButtonClick
            end
            object dbedtEMPN_GERAL_LOGO: TJvDBComboEdit
              Left = 351
              Top = 37
              Width = 349
              Height = 21
              CharCase = ecUpperCase
              DataField = 'EMPN_GERAL_LOGO'
              DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageKind = ikEllipsis
              ParentFont = False
              TabOrder = 1
              OnButtonClick = dbedtEMPN_GERAL_LOGOButtonClick
            end
            object cbbEMPN_CAMINHO_XML_RECEBIDO: TJvDBComboEdit
              Left = 10
              Top = 79
              Width = 690
              Height = 21
              CharCase = ecUpperCase
              DataField = 'EMPN_CAMINHO_XML_RECEBIDO'
              DataSource = DMEmpresa.dsTB_EMP_CONF_NFE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageKind = ikEllipsis
              ParentFont = False
              TabOrder = 2
              OnButtonClick = cbbEMPN_CAMINHO_XML_RECEBIDOButtonClick
            end
          end
        end
      end
      object tsDadosContador: TcxTabSheet
        Caption = 'Contabilidade'
        ImageIndex = 60
        object pnlDadosContabilidade: TPanel
          Left = 0
          Top = 0
          Width = 728
          Height = 490
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlDadosContabilidade'
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ShowCaption = False
          TabOrder = 0
          object GroupBox1: TGroupBox
            Left = 5
            Top = 2
            Width = 718
            Height = 132
            Align = alTop
            Caption = '| Contador |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            StyleElements = [seFont, seBorder]
            object Label36: TLabel
              Left = 11
              Top = 22
              Width = 133
              Height = 13
              Caption = 'Nome Contador Respos'#225'vel'
              FocusControl = dbedtECON_NOME
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label37: TLabel
              Left = 189
              Top = 66
              Width = 140
              Height = 13
              Caption = 'CNPJ Escrit'#243'rio Contabilidade'
              FocusControl = dbedtECON_CNPJ
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label38: TLabel
              Left = 374
              Top = 66
              Width = 242
              Height = 13
              Caption = 'CRC - N'#250'mero Conselho Regional de Contabilidade'
              FocusControl = dbedtECON_CRC
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label34: TLabel
              Left = 11
              Top = 66
              Width = 131
              Height = 13
              Caption = 'CPF Contador Respons'#225'vel'
              FocusControl = dbedtECON_CPF
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtECON_NOME: TcxDBTextEdit
              Left = 11
              Top = 38
              DataBinding.DataField = 'ECON_NOME'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 0
              Width = 684
            end
            object dbedtECON_CNPJ: TcxDBTextEdit
              Left = 189
              Top = 82
              DataBinding.DataField = 'ECON_CNPJ'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 176
            end
            object dbedtECON_CRC: TcxDBTextEdit
              Left = 374
              Top = 82
              DataBinding.DataField = 'ECON_CRC'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              Width = 321
            end
            object dbedtECON_CPF: TcxDBTextEdit
              Left = 11
              Top = 82
              DataBinding.DataField = 'ECON_CPF'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 169
            end
            object chckECON_AUT_XML: TcxDBCheckBox
              Left = 10
              Top = 106
              AutoSize = False
              Caption = 
                'Autorizar contador a fazer o download de xml'#39's no portal naciona' +
                'l'
              DataBinding.DataField = 'ECON_AUT_XML'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 4
              Transparent = True
              Height = 21
              Width = 471
            end
          end
          object GroupBox2: TGroupBox
            Left = 5
            Top = 134
            Width = 718
            Height = 150
            Align = alTop
            Caption = '| Endere'#231'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label42: TLabel
              Left = 11
              Top = 20
              Width = 45
              Height = 13
              Caption = 'Endere'#231'o'
              FocusControl = dbedtECON_ENDERECO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label43: TLabel
              Left = 11
              Top = 62
              Width = 65
              Height = 13
              Caption = 'Complemento'
              FocusControl = dbedtECON_COMPLEMENTO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label44: TLabel
              Left = 543
              Top = 20
              Width = 37
              Height = 13
              Caption = 'N'#250'mero'
              FocusControl = dbedtECON_NUMERO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label45: TLabel
              Left = 362
              Top = 62
              Width = 28
              Height = 13
              Caption = 'Bairro'
              FocusControl = dbedtECON_BAIRRO
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label46: TLabel
              Left = 11
              Top = 104
              Width = 33
              Height = 13
              Caption = 'Cidade'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label47: TLabel
              Left = 543
              Top = 104
              Width = 19
              Height = 13
              Caption = 'CEP'
              FocusControl = dbedtECON_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label48: TLabel
              Left = 362
              Top = 104
              Width = 13
              Height = 13
              Caption = 'UF'
              FocusControl = dbedtECON_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label49: TLabel
              Left = 362
              Top = 120
              Width = 21
              Height = 21
              Alignment = taCenter
              AutoSize = False
              Caption = 'UF'
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
            end
            object Label50: TLabel
              Left = 393
              Top = 104
              Width = 79
              Height = 13
              Caption = 'C'#243'digo Municipio'
              FocusControl = dbedtECON_CEP
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label51: TLabel
              Left = 393
              Top = 120
              Width = 123
              Height = 21
              AutoSize = False
              Caption = 'UF'
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
            end
            object dbedtECON_ENDERECO: TcxDBTextEdit
              Left = 11
              Top = 36
              DataBinding.DataField = 'ECON_ENDERECO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 523
            end
            object dbedtECON_COMPLEMENTO: TcxDBTextEdit
              Left = 11
              Top = 78
              DataBinding.DataField = 'ECON_COMPLEMENTO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 343
            end
            object dbedtECON_NUMERO: TcxDBTextEdit
              Left = 543
              Top = 36
              DataBinding.DataField = 'ECON_NUMERO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 152
            end
            object dbedtECON_BAIRRO: TcxDBTextEdit
              Left = 362
              Top = 78
              DataBinding.DataField = 'ECON_BAIRRO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 3
              Width = 333
            end
            object dbedtECON_CEP: TcxDBTextEdit
              Left = 543
              Top = 120
              DataBinding.DataField = 'ECON_CEP'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 5
              Width = 152
            end
            object dbcbbECON_CIDADE: TcxDBLookupComboBox
              Left = 11
              Top = 120
              DataBinding.DataField = 'ECON_CIDADE'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'CID_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'CID_NOME'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMCidade.dsLISTA_CIDADE
              TabOrder = 4
              Width = 343
            end
          end
          object GroupBox3: TGroupBox
            Left = 5
            Top = 284
            Width = 718
            Height = 64
            Align = alTop
            Caption = '| Contato |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object Label52: TLabel
              Left = 369
              Top = 19
              Width = 42
              Height = 13
              Caption = 'Telefone'
              FocusControl = dbedtECON_TELEFONE
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label53: TLabel
              Left = 536
              Top = 19
              Width = 18
              Height = 13
              Caption = 'Fax'
              FocusControl = dbedtECON_FAX
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label55: TLabel
              Left = 11
              Top = 19
              Width = 24
              Height = 13
              Caption = 'Email'
              FocusControl = dbedtECON_EMAIL
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtECON_TELEFONE: TcxDBTextEdit
              Left = 369
              Top = 35
              DataBinding.DataField = 'ECON_TELEFONE'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 1
              Width = 159
            end
            object dbedtECON_FAX: TcxDBTextEdit
              Left = 536
              Top = 35
              DataBinding.DataField = 'ECON_FAX'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              Properties.CharCase = ecUpperCase
              TabOrder = 2
              Width = 159
            end
            object dbedtECON_EMAIL: TcxDBTextEdit
              Left = 11
              Top = 35
              DataBinding.DataField = 'ECON_EMAIL'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONTADOR
              ParentFont = False
              TabOrder = 0
              Width = 350
            end
          end
          object grp1: TGroupBox
            Left = 5
            Top = 348
            Width = 718
            Height = 107
            Align = alTop
            Caption = '| Documentos Fiscais |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object lbl3: TLabel
              Left = 11
              Top = 21
              Width = 262
              Height = 13
              Caption = 'Caminho dos Documentos Fiscais (SPED, SINTEGRA...)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label123: TLabel
              Left = 11
              Top = 64
              Width = 49
              Height = 13
              Caption = 'Gerar 61R'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label136: TLabel
              Left = 209
              Top = 64
              Width = 160
              Height = 13
              Caption = 'Informar CST/CSOSN Registro 54'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtEMP_CAMINHO_DOC_FISCAIS: TJvDBComboEdit
              Left = 11
              Top = 37
              Width = 684
              Height = 21
              CharCase = ecUpperCase
              DataField = 'EMP_CAMINHO_DOC_FISCAIS'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageKind = ikEllipsis
              ParentFont = False
              TabOrder = 0
              OnButtonClick = dbedtEMP_CAMINHO_DOC_FISCAISButtonClick
            end
            object dbcbbEMP_GERAR_61R: TJvDBComboBox
              Left = 11
              Top = 79
              Width = 192
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'EMP_GERAR_61R'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'GERAL'
                'TRIBUTADOS')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                'G'
                'T')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbEMP_GERAR_CST_CSON: TJvDBComboBox
              Left = 209
              Top = 79
              Width = 210
              Height = 21
              Style = csOwnerDrawVariable
              DataField = 'EMP_GERAR_CST_CSON'
              DataSource = DMEmpresa.dsTB_EMPRESA
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 15
              Items.Strings = (
                'NORMAL'
                'ENTRADA = CST / SA'#205'DA = CSOSN')
              ParentFont = False
              TabOrder = 2
              Values.Strings = (
                'N'
                'O')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
          end
        end
      end
      object tsConfiguracoesCadastros: TcxTabSheet
        Caption = 'Configura'#231#245'es Cadastros'
        ImageIndex = 28
        object pnlConfCadastros: TPanel
          Left = 0
          Top = 0
          Width = 728
          Height = 490
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlDadosContabilidade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          ShowCaption = False
          TabOrder = 0
          object lbl20: TLabel
            Left = 200
            Top = 442
            Width = 112
            Height = 13
            Caption = 'Provedor de Busca CEP'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object Label159: TLabel
            Left = 375
            Top = 442
            Width = 70
            Height = 13
            Caption = 'Token HubDev'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object grpEstoque: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 5
            Width = 712
            Height = 432
            Align = alTop
            Caption = '| Produtos|'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 0
            StyleElements = [seFont, seBorder]
            object Label39: TLabel
              Left = 444
              Top = 12
              Width = 98
              Height = 13
              Caption = 'Aumento Tablet (%)'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl12: TLabel
              Left = 548
              Top = 12
              Width = 58
              Height = 13
              Caption = 'Markup Min.'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl13: TLabel
              Left = 624
              Top = 12
              Width = 62
              Height = 13
              Caption = 'Markup M'#225'x.'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label103: TLabel
              Left = 13
              Top = 81
              Width = 123
              Height = 13
              Caption = 'Pasta Fotos dos Produtos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label151: TLabel
              Left = 472
              Top = 53
              Width = 62
              Height = 13
              Caption = 'Atacado (%)'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label152: TLabel
              Left = 548
              Top = 53
              Width = 53
              Height = 13
              Caption = 'Varejo (%)'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object Label153: TLabel
              Left = 624
              Top = 53
              Width = 66
              Height = 13
              Caption = 'Shopping (%)'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object dbchkEMPC_ESTOQUE_LOJA: TcxDBCheckBox
              Left = 13
              Top = 17
              AutoSize = False
              Caption = 'Controlar Estoque Loja'
              DataBinding.DataField = 'EMPC_ESTOQUE_LOJA'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 0
              Transparent = True
              Height = 21
              Width = 211
            end
            object dbchkEMPC_ESTOQUE_DEPOSITO: TcxDBCheckBox
              Left = 13
              Top = 37
              AutoSize = False
              Caption = 'Controlar Estoque Dep'#243'sito'
              DataBinding.DataField = 'EMPC_ESTOQUE_DEPOSITO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 1
              Transparent = True
              Height = 21
              Width = 211
            end
            object dbchkEMPC_VALIDAR_DADOS_FISCAIS: TcxDBCheckBox
              Left = 240
              Top = 17
              AutoSize = False
              Caption = 'Validar Dados Fiscais'
              DataBinding.DataField = 'EMPC_VALIDAR_DADOS_FISCAIS'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 3
              Transparent = True
              Height = 21
              Width = 178
            end
            object dbedtEMPC_AUMENTO_TABLET: TJvDBCalcEdit
              Left = 444
              Top = 28
              Width = 98
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 6
              DecimalPlacesAlwaysShown = True
              DataField = 'EMPC_AUMENTO_TABLET'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            end
            object grpPIS: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 189
              Width = 702
              Height = 106
              Align = alBottom
              Caption = '| PIS |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 14
              object Label22: TLabel
                Left = 602
                Top = 18
                Width = 61
                Height = 13
                Caption = 'Al'#237'quota (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label61: TLabel
                Left = 602
                Top = 60
                Width = 61
                Height = 13
                Caption = 'Al'#237'quota (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label31: TLabel
                Left = 11
                Top = 18
                Width = 225
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - PIS de Sa'#237'da'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label60: TLabel
                Left = 11
                Top = 60
                Width = 237
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - PIS de Entrada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtEMPC_PIS_ALIQ_SAI: TJvDBCalcEdit
                Left = 602
                Top = 34
                Width = 82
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
                DataField = 'EMPC_PIS_ALIQ_SAI'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              end
              object dbcbbEMPC_PIS_CST_SAI: TJvDBComboBox
                Left = 11
                Top = 34
                Width = 585
                Height = 22
                Style = csOwnerDrawVariable
                DataField = 'EMPC_PIS_CST_SAI'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                  '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                  
                    '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                    'RODUTO'
                  '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                  '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                  '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                  '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                  '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                  
                    '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA DE EXPORTA'#199#195'O'
                  
                    '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                    'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                  
                    '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                    #195'O'
                  '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                  '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                  '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                  '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                  '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                  '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                  '99 - OUTRAS OPERA'#199#213'ES')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '06'
                  '07'
                  '08'
                  '09'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '56'
                  '60'
                  '61'
                  '62'
                  '63'
                  '64'
                  '65'
                  '66'
                  '67'
                  '70'
                  '71'
                  '72'
                  '73'
                  '74'
                  '75'
                  '98'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbEMPC_PIS_CST_ENT: TJvDBComboBox
                Left = 11
                Top = 76
                Width = 585
                Height = 22
                Style = csOwnerDrawVariable
                DataField = 'EMPC_PIS_CST_ENT'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                  '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                  
                    '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                    'RODUTO'
                  '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                  '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                  '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                  '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                  '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                  
                    '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA DE EXPORTA'#199#195'O'
                  
                    '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                    'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                  
                    '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                    #195'O'
                  '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                  '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                  '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                  '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                  '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                  '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                  '99 - OUTRAS OPERA'#199#213'ES')
                ParentFont = False
                TabOrder = 2
                Values.Strings = (
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '06'
                  '07'
                  '08'
                  '09'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '56'
                  '60'
                  '61'
                  '62'
                  '63'
                  '64'
                  '65'
                  '66'
                  '67'
                  '70'
                  '71'
                  '72'
                  '73'
                  '74'
                  '75'
                  '98'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtEMPC_PIS_ALIQ_ENT: TJvDBCalcEdit
                Left = 602
                Top = 76
                Width = 82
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
                DataField = 'EMPC_PIS_ALIQ_ENT'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              end
            end
            object grpCONFINS: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 301
              Width = 702
              Height = 105
              Align = alBottom
              Caption = '| COFINS |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 15
              object Label63: TLabel
                Left = 602
                Top = 17
                Width = 64
                Height = 13
                Caption = 'Al'#237'quota  (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label66: TLabel
                Left = 602
                Top = 60
                Width = 61
                Height = 13
                Caption = 'Al'#237'quota (%)'
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentColor = False
                ParentFont = False
              end
              object Label62: TLabel
                Left = 11
                Top = 17
                Width = 247
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - COFINS de Sa'#237'da'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label64: TLabel
                Left = 11
                Top = 60
                Width = 259
                Height = 13
                Caption = 'CST - C'#243'digo Situa'#231#227'o Tribut'#225'ria - COFINS de Entrada'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtEMPC_COFINS_ALIQ_SAI: TJvDBCalcEdit
                Left = 602
                Top = 33
                Width = 82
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
                DataField = 'EMPC_COFINS_ALIQ_SAI'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              end
              object dbcbbEMPC_COFINS_CST_SAI: TJvDBComboBox
                Left = 11
                Top = 32
                Width = 585
                Height = 22
                Style = csOwnerDrawVariable
                DataField = 'EMPC_COFINS_CST_SAI'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                  '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                  
                    '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                    'RODUTO'
                  '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                  '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                  '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                  '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                  '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                  
                    '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA DE EXPORTA'#199#195'O'
                  
                    '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                    'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                  
                    '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                    #195'O'
                  '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                  '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                  '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                  '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                  '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                  '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                  '99 - OUTRAS OPERA'#199#213'ES')
                ParentFont = False
                TabOrder = 0
                Values.Strings = (
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '06'
                  '07'
                  '08'
                  '09'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '56'
                  '60'
                  '61'
                  '62'
                  '63'
                  '64'
                  '65'
                  '66'
                  '67'
                  '70'
                  '71'
                  '72'
                  '73'
                  '74'
                  '75'
                  '98'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbEMPC_COFINS_CST_ENT: TJvDBComboBox
                Left = 11
                Top = 76
                Width = 585
                Height = 22
                Style = csOwnerDrawVariable
                DataField = 'EMPC_COFINS_CST_ENT'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  '01 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA B'#193'SICA'
                  '02 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA DIFERENCIADA'
                  
                    '03 - OPERA'#199#195'O TRIBUT'#193'VEL COM AL'#205'QUOTA POR UNIDADE DE MEDIDA DE P' +
                    'RODUTO'
                  '04 - OPERA'#199#195'O TRIBUT'#193'VEL MONOF'#193'SICA - REVENDA A AL'#205'QUOTA ZERO'
                  '05 - OPERA'#199#195'O TRIBUT'#193'VEL POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '06 - OPERA'#199#195'O TRIBUT'#193'VEL A AL'#205'QUOTA ZERO'
                  '07 - OPERA'#199#195'O ISENTA DA CONTRIBUI'#199#195'O'
                  '08 - OPERA'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '09 - OPERA'#199#195'O COM SUSPENS'#195'O DA CONTRIBUI'#199#195'O'
                  '49 - OUTRAS OPERA'#199#213'ES DE SA'#205'DA'
                  
                    '50 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '51 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '52 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA EXCLUSIVAMENTE A' +
                    ' RECEITA DE EXPORTA'#199#195'O'
                  
                    '53 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '54 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '55 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS N'#195'O T' +
                    'RIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '56 - OPERA'#199#195'O COM DIREITO A CR'#201'DITO - VINCULADA A RECEITAS TRIBU' +
                    'TADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '60 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA TRIBUTADA NO MERCADO INTERNO'
                  
                    '61 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA N'#195'O-TRIBUTADA NO MERCADO INTERNO'
                  
                    '62 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA EXCLUSI' +
                    'VAMENTE A RECEITA DE EXPORTA'#199#195'O'
                  
                    '63 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO'
                  
                    '64 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '65 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199#195'O'
                  
                    '66 - CR'#201'DITO PRESUMIDO - OPERA'#199#195'O DE AQUISI'#199#195'O VINCULADA A RECEI' +
                    'TAS TRIBUTADAS E N'#195'O-TRIBUTADAS NO MERCADO INTERNO E DE EXPORTA'#199 +
                    #195'O'
                  '67 - CR'#201'DITO PRESUMIDO - OUTRAS OPERA'#199#213'ES'
                  '70 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM DIREITO A CR'#201'DITO'
                  '71 - OPERA'#199#195'O DE AQUISI'#199#195'O COM ISEN'#199#195'O'
                  '72 - OPERA'#199#195'O DE AQUISI'#199#195'O COM SUSPENS'#195'O'
                  '73 - OPERA'#199#195'O DE AQUISI'#199#195'O A AL'#205'QUOTA ZERO'
                  '74 - OPERA'#199#195'O DE AQUISI'#199#195'O SEM INCID'#202'NCIA DA CONTRIBUI'#199#195'O'
                  '75 - OPERA'#199#195'O DE AQUISI'#199#195'O POR SUBSTITUI'#199#195'O TRIBUT'#193'RIA'
                  '98 - OUTRAS OPERA'#199#213'ES DE ENTRADA'
                  '99 - OUTRAS OPERA'#199#213'ES')
                ParentFont = False
                TabOrder = 2
                Values.Strings = (
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '06'
                  '07'
                  '08'
                  '09'
                  '49'
                  '50'
                  '51'
                  '52'
                  '53'
                  '54'
                  '55'
                  '56'
                  '60'
                  '61'
                  '62'
                  '63'
                  '64'
                  '65'
                  '66'
                  '67'
                  '70'
                  '71'
                  '72'
                  '73'
                  '74'
                  '75'
                  '98'
                  '99')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtEMPC_COFINS_ALIQ_ENT: TJvDBCalcEdit
                Left = 602
                Top = 76
                Width = 82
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
                DataField = 'EMPC_COFINS_ALIQ_ENT'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              end
            end
            object grpIPI: TGroupBox
              AlignWithMargins = True
              Left = 5
              Top = 121
              Width = 702
              Height = 62
              Align = alBottom
              Caption = '| IPI |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 13
              object Label20: TLabel
                Left = 602
                Top = 18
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
              object Label21: TLabel
                Left = 11
                Top = 18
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
              object dbedtEMPC_IPI_ALIQ: TJvDBCalcEdit
                Left = 602
                Top = 33
                Width = 82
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
                DataField = 'EMPC_IPI_ALIQ'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              end
              object dbcbbEMPC_IPI_CST: TJvDBComboBox
                Left = 11
                Top = 33
                Width = 585
                Height = 22
                Style = csOwnerDrawVariable
                DataField = 'EMPC_IPI_CST'
                DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  '00 - ENTRADA COM RECUPERA'#199#195'O DE CR'#201'DITO'
                  '01 - ENTRADA TRIBUT'#193'VEL COM AL'#205'QUOTA ZERO'
                  '02 - ENTRADA ISENTA'
                  '03 - ENTRADA N'#195'O-TRIBUTADA'
                  '04 - ENTRADA IMUNE'
                  '05 - ENTRADA COM SUSPENS'#195'O'
                  '49 - OUTRAS ENTRADAS'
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
                  '00'
                  '01'
                  '02'
                  '03'
                  '04'
                  '05'
                  '49'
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
            end
            object dbedtEMPC_MARKUP_MINIMO: TJvDBCalcEdit
              Left = 548
              Top = 28
              Width = 70
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 7
              DecimalPlacesAlwaysShown = True
              TextHint = 'Markup M'#237'nimo'
              DataField = 'EMPC_MARKUP_MINIMO'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            end
            object dbedtEMPC_MARKUP_MAXIMO: TJvDBCalcEdit
              Left = 624
              Top = 28
              Width = 70
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 8
              DecimalPlacesAlwaysShown = True
              TextHint = 'Markup M'#225'ximo'
              DataField = 'EMPC_MARKUP_MAXIMO'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            end
            object dbedtEMPC_CAMINHO_FOTOS_PROD: TJvDBComboEdit
              Left = 13
              Top = 97
              Width = 684
              Height = 21
              CharCase = ecUpperCase
              DataField = 'EMPC_CAMINHO_FOTOS_PROD'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ImageKind = ikEllipsis
              ParentFont = False
              TabOrder = 12
              OnButtonClick = dbedtEMPC_CAMINHO_FOTOS_PRODButtonClick
            end
            object dbchkEMPC_INFORMAR_COD_PRODUTO: TcxDBCheckBox
              Left = 240
              Top = 37
              AutoSize = False
              Caption = 'Informar o C'#243'd. Produto'
              DataBinding.DataField = 'EMPC_INFORMAR_COD_PRODUTO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 4
              Transparent = True
              Height = 21
              Width = 178
            end
            object dbedtEMPC_PERC_ATACADO_SEMIJOIAS: TJvDBCalcEdit
              Left = 472
              Top = 69
              Width = 70
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 9
              DecimalPlacesAlwaysShown = True
              TextHint = 'Markup M'#225'ximo'
              DataField = 'EMPC_PERC_ATACADO_SEMIJOIAS'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            end
            object dbedtEMPC_PERC_VAREJO_SEMIJOIAS: TJvDBCalcEdit
              Left = 548
              Top = 69
              Width = 70
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 10
              DecimalPlacesAlwaysShown = True
              TextHint = 'Markup M'#225'ximo'
              DataField = 'EMPC_PERC_VAREJO_SEMIJOIAS'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            end
            object chckEMPC_DESC_ICMS_CUSTO_MEDIO: TcxDBCheckBox
              Left = 13
              Top = 57
              AutoSize = False
              Caption = 'Descontar Vlr do ICMS no Custo M'#233'dio'
              DataBinding.DataField = 'EMPC_DESC_ICMS_CUSTO_MEDIO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 2
              Transparent = True
              Height = 21
              Width = 211
            end
            object dbedtEMPC_PERC_SHOP_SEMIJOIAS: TJvDBCalcEdit
              Left = 624
              Top = 69
              Width = 70
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 11
              DecimalPlacesAlwaysShown = True
              TextHint = 'Markup M'#225'ximo'
              DataField = 'EMPC_PERC_SHOP_SEMIJOIAS'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            end
            object chckEMPC_USAR_PRECO_PRAZO: TcxDBCheckBox
              Left = 240
              Top = 57
              AutoSize = False
              Caption = 'Usar pre'#231'o a prazo no Produto?'
              DataBinding.DataField = 'EMPC_USAR_PRECO_PRAZO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 5
              Transparent = True
              Height = 21
              Width = 178
            end
            object chckEMPC_CLI_FOR_UNIFICADOS: TcxDBCheckBox
              Left = 2
              Top = 409
              Align = alBottom
              AutoSize = False
              Caption = 
                'Exclus'#227'o do Valor do ICMS da base de c'#225'lculo do PIS/COFINS de ac' +
                'ordo com julgamento do RE n'#186' 574.706 PR, finalizado em 15/03/201' +
                '7.'
              DataBinding.DataField = 'EMPC_EXLCUIR_ICMS_BC'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -12
              Style.Font.Name = 'Segoe UI'
              Style.Font.Style = []
              Style.TransparentBorder = True
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 16
              Transparent = True
              Height = 21
              Width = 708
            end
          end
          object dbchkEMPC_CLI_FOR_UNIFICADOS: TcxDBCheckBox
            Left = 8
            Top = 439
            AutoSize = False
            Caption = 'Unificar Clientes e Fornecedores'
            DataBinding.DataField = 'EMPC_CLI_FOR_UNIFICADOS'
            DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            ParentFont = False
            Properties.ReadOnly = False
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -12
            Style.Font.Name = 'Segoe UI'
            Style.Font.Style = []
            Style.TransparentBorder = True
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWindowText
            StyleDisabled.TextColor = clNavy
            TabOrder = 1
            Transparent = True
            Height = 21
            Width = 193
          end
          object dbcbbEMPC_BUSCA_CEP: TJvDBComboBox
            Left = 200
            Top = 458
            Width = 169
            Height = 22
            Style = csOwnerDrawVariable
            DataField = 'EMPC_BUSCA_CEP'
            DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            Items.Strings = (
              'BRASIL API'
              'CORREIOS'
              'CORREIOS SIGEP'
              'OPEN CEP'
              'REPUBLICA VIRTUAL'
              'VIA CEP')
            ParentFont = False
            TabOrder = 2
            Values.Strings = (
              '15'
              '8'
              '11'
              '14'
              '3'
              '10')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
            OnChange = dbcbbEMP_TIPO_EMPRESAChange
          end
          object dbedtEMPC_TOKEN_HUBDEV: TcxDBTextEdit
            Left = 375
            Top = 458
            DataBinding.DataField = 'EMPC_TOKEN_HUBDEV'
            DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            ParentFont = False
            Properties.CharCase = ecUpperCase
            TabOrder = 3
            OnKeyPress = dbedtEMP_TELEFONEKeyPress
            Width = 332
          end
        end
      end
      object tsConfFinanceiro: TcxTabSheet
        Caption = 'Configura'#231#245'es Financeiro'
        ImageIndex = 73
        object pnlConfFinanceiro: TPanel
          Left = 0
          Top = 0
          Width = 728
          Height = 490
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlDadosContabilidade'
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ShowCaption = False
          TabOrder = 0
          object Label139: TLabel
            Left = 8
            Top = 373
            Width = 116
            Height = 13
            Caption = 'Tipo do Plano de Contas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object grpPagamentos: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 173
            Width = 712
            Height = 114
            Align = alTop
            Caption = '| Pagamentos |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label41: TLabel
              Left = 13
              Top = 21
              Width = 27
              Height = 13
              Caption = 'Caixa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label54: TLabel
              Left = 130
              Top = 21
              Width = 76
              Height = 13
              Caption = 'Descri'#231#227'o Caixa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label40: TLabel
              Left = 130
              Top = 67
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label35: TLabel
              Left = 13
              Top = 67
              Width = 78
              Height = 13
              Caption = 'Plano de Contas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDescricaoCaixaPag: TcxTextEdit
              Left = 130
              Top = 37
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 297
            end
            object dbedtEMPC_PAG_CAIXA: TJvDBComboEdit
              Left = 13
              Top = 37
              Width = 111
              Height = 21
              DataField = 'EMPC_PAG_CAIXA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 1
              OnButtonClick = dbedtEMPC_PAG_CAIXAButtonClick
              OnExit = dbedtEMPC_PAG_CAIXAExit
            end
            object edtDescricaoPlanoPag: TcxTextEdit
              Left = 130
              Top = 86
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 5
              Width = 297
            end
            object edtPlanoContasPag: TJvComboEdit
              Left = 13
              Top = 86
              Width = 111
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 4
              Text = ''
            end
            object btnAplicarCaixaPag: TBitBtn
              Left = 430
              Top = 28
              Width = 151
              Height = 30
              Hint = 'Aplicar Caixa a todos Pagamentos que n'#227'o possui'
              Caption = 'Aplicar Caixa '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                DE010000424DDE01000000000000760000002800000024000000120000000100
                0400000000006801000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                3333333333333333333333330000333333333333333333333333F33333333333
                00003333344333333333333333388F3333333333000033334224333333333333
                338338F3333333330000333422224333333333333833338F3333333300003342
                222224333333333383333338F3333333000034222A22224333333338F338F333
                8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                0000333333333A222433333333333338F338F33300003333333333A222433333
                333333338F338F33000033333333333A222433333333333338F338F300003333
                33333333A222433333333333338F338F00003333333333333A22433333333333
                3338F38F000033333333333333A223333333333333338F830000333333333333
                333A333333333333333338330000333333333333333333333333333333333333
                0000}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              OnClick = btnAplicarCaixaPagClick
            end
            object btnAplicarPlanoPag: TBitBtn
              Left = 430
              Top = 74
              Width = 151
              Height = 30
              Hint = 'Aplicar Caixa a todos Pagamentos que n'#227'o possui'
              Caption = 'Aplicar Plano Contas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                DE010000424DDE01000000000000760000002800000024000000120000000100
                0400000000006801000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                3333333333333333333333330000333333333333333333333333F33333333333
                00003333344333333333333333388F3333333333000033334224333333333333
                338338F3333333330000333422224333333333333833338F3333333300003342
                222224333333333383333338F3333333000034222A22224333333338F338F333
                8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                0000333333333A222433333333333338F338F33300003333333333A222433333
                333333338F338F33000033333333333A222433333333333338F338F300003333
                33333333A222433333333333338F338F00003333333333333A22433333333333
                3338F38F000033333333333333A223333333333333338F830000333333333333
                333A333333333333333338330000333333333333333333333333333333333333
                0000}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 3
              OnClick = btnAplicarPlanoPagClick
            end
          end
          object grpRecebimentos: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 5
            Width = 712
            Height = 162
            Align = alTop
            Caption = '| Recebimentos |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            object Label56: TLabel
              Left = 13
              Top = 21
              Width = 27
              Height = 13
              Caption = 'Caixa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label57: TLabel
              Left = 130
              Top = 21
              Width = 76
              Height = 13
              Caption = 'Descri'#231#227'o Caixa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label58: TLabel
              Left = 130
              Top = 67
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label59: TLabel
              Left = 13
              Top = 67
              Width = 78
              Height = 13
              Caption = 'Plano de Contas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label67: TLabel
              Left = 153
              Top = 115
              Width = 134
              Height = 13
              Caption = 'Juros por dia de Atraso (%)'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl14: TLabel
              Left = 13
              Top = 115
              Width = 102
              Height = 13
              Caption = 'Multa por Atraso (%)'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lbl15: TLabel
              Left = 293
              Top = 115
              Width = 118
              Height = 13
              Caption = 'Valor Sal'#225'rio M'#237'nimo (R$)'
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object edtDescricaoPlanoContasRec: TcxTextEdit
              Left = 130
              Top = 83
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 5
              Width = 297
            end
            object edtPlanoContasRec: TJvComboEdit
              Left = 13
              Top = 83
              Width = 111
              Height = 21
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 4
              Text = ''
            end
            object edtDescricaoCaixaRec: TcxTextEdit
              Left = 130
              Top = 37
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 2
              Width = 297
            end
            object dbedtEMPC_REC_CAIXA: TJvDBComboEdit
              Left = 13
              Top = 37
              Width = 111
              Height = 21
              DataField = 'EMPC_REC_CAIXA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 1
              OnButtonClick = dbedtEMPC_REC_CAIXAButtonClick
              OnExit = dbedtEMPC_REC_CAIXAExit
            end
            object btnAplicarCaixaRec: TBitBtn
              Left = 430
              Top = 28
              Width = 151
              Height = 30
              Hint = 'Aplicar Caixa a todos Recebimentos que n'#227'o possui'
              Caption = 'Aplicar Caixa '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                DE010000424DDE01000000000000760000002800000024000000120000000100
                0400000000006801000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                3333333333333333333333330000333333333333333333333333F33333333333
                00003333344333333333333333388F3333333333000033334224333333333333
                338338F3333333330000333422224333333333333833338F3333333300003342
                222224333333333383333338F3333333000034222A22224333333338F338F333
                8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                0000333333333A222433333333333338F338F33300003333333333A222433333
                333333338F338F33000033333333333A222433333333333338F338F300003333
                33333333A222433333333333338F338F00003333333333333A22433333333333
                3338F38F000033333333333333A223333333333333338F830000333333333333
                333A333333333333333338330000333333333333333333333333333333333333
                0000}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 0
              OnClick = btnAplicarCaixaRecClick
            end
            object btnAplicarPlanoRec: TBitBtn
              Left = 430
              Top = 74
              Width = 151
              Height = 30
              Hint = 'Aplicar Caixa a todos Recebimentos que n'#227'o possui'
              Caption = 'Aplicar Plano Contas'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                DE010000424DDE01000000000000760000002800000024000000120000000100
                0400000000006801000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                3333333333333333333333330000333333333333333333333333F33333333333
                00003333344333333333333333388F3333333333000033334224333333333333
                338338F3333333330000333422224333333333333833338F3333333300003342
                222224333333333383333338F3333333000034222A22224333333338F338F333
                8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                0000333333333A222433333333333338F338F33300003333333333A222433333
                333333338F338F33000033333333333A222433333333333338F338F300003333
                33333333A222433333333333338F338F00003333333333333A22433333333333
                3338F38F000033333333333333A223333333333333338F830000333333333333
                333A333333333333333338330000333333333333333333333333333333333333
                0000}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 3
              OnClick = btnAplicarPlanoRecClick
            end
            object dbedtEMPC_REC_JUROS: TJvDBCalcEdit
              Left = 153
              Top = 131
              Width = 134
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 8
              DecimalPlacesAlwaysShown = True
              DataField = 'EMPC_REC_JUROS'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            end
            object dbedtEMPC_REC_MULTA: TJvDBCalcEdit
              Left = 13
              Top = 131
              Width = 134
              Height = 21
              Color = clCream
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 7
              DecimalPlacesAlwaysShown = True
              DataField = 'EMPC_REC_MULTA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            end
            object dbedtEMP_VALOR_SALARIO: TJvDBCalcEdit
              Left = 293
              Top = 131
              Width = 134
              Height = 21
              Color = 13434828
              DisplayFormat = ',0.00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 9
              DecimalPlacesAlwaysShown = True
              DataField = 'EMP_VALOR_SALARIO'
              DataSource = DMEmpresa.dsTB_EMPRESA
            end
            object btnNovoSalario: TBitBtn
              Left = 430
              Top = 122
              Width = 151
              Height = 30
              Hint = 'Aplicar Caixa a todos Recebimentos que n'#227'o possui'
              Caption = 'Aplicar Novo Sal'#225'rio'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              Glyph.Data = {
                DE010000424DDE01000000000000760000002800000024000000120000000100
                0400000000006801000000000000000000001000000000000000000000000000
                80000080000000808000800000008000800080800000C0C0C000808080000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
                3333333333333333333333330000333333333333333333333333F33333333333
                00003333344333333333333333388F3333333333000033334224333333333333
                338338F3333333330000333422224333333333333833338F3333333300003342
                222224333333333383333338F3333333000034222A22224333333338F338F333
                8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
                33333338F83338F338F33333000033A33333A222433333338333338F338F3333
                0000333333333A222433333333333338F338F33300003333333333A222433333
                333333338F338F33000033333333333A222433333333333338F338F300003333
                33333333A222433333333333338F338F00003333333333333A22433333333333
                3338F38F000033333333333333A223333333333333338F830000333333333333
                333A333333333333333338330000333333333333333333333333333333333333
                0000}
              NumGlyphs = 2
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 6
              OnClick = btnNovoSalarioClick
            end
          end
          object grpCaixaPadrao: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 293
            Width = 581
            Height = 70
            Caption = '| Configura'#231#245'es Caixa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            StyleElements = [seFont, seBorder]
            object Label68: TLabel
              Left = 13
              Top = 21
              Width = 64
              Height = 13
              Caption = 'Caixa Padr'#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label69: TLabel
              Left = 130
              Top = 21
              Width = 76
              Height = 13
              Caption = 'Descri'#231#227'o Caixa'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtCaixaPadrao: TcxTextEdit
              Left = 130
              Top = 37
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 1
              Width = 297
            end
            object dbedtEMPC_CAIXA_PADRAO: TJvDBComboEdit
              Left = 13
              Top = 37
              Width = 111
              Height = 21
              DataField = 'EMPC_CAIXA_PADRAO'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 0
              OnButtonClick = dbedtEMPC_CAIXA_PADRAOButtonClick
              OnExit = dbedtEMPC_CAIXA_PADRAOExit
            end
            object dbchkEMPC_VALIDAR_CAIXA: TcxDBCheckBox
              Left = 433
              Top = 37
              AutoSize = False
              Caption = 'Obrigar Informar Caixa'
              DataBinding.DataField = 'EMPC_VALIDAR_CAIXA'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 2
              Transparent = True
              Height = 20
              Width = 134
            end
          end
          object dbchkEMPC_OBRIGAR_PLANO_CONTAS: TcxDBCheckBox
            Left = 564
            Top = 389
            AutoSize = False
            Caption = 'Obrigar Plano de Contas'
            DataBinding.DataField = 'EMPC_OBRIGAR_PLANO_CONTAS'
            DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            ParentFont = False
            Properties.NullStyle = nssUnchecked
            Properties.ReadOnly = False
            Properties.ValueChecked = 'S'
            Properties.ValueUnchecked = 'N'
            Style.Font.Charset = DEFAULT_CHARSET
            Style.Font.Color = clNavy
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            StyleDisabled.BorderColor = clWindowText
            StyleDisabled.TextColor = clNavy
            TabOrder = 5
            Transparent = True
            Height = 21
            Width = 148
          end
          object dbcbbEMPC_TIPO_PLANO_CONTAS: TJvDBComboBox
            Left = 8
            Top = 389
            Width = 550
            Height = 21
            Style = csOwnerDrawVariable
            DataField = 'EMPC_TIPO_PLANO_CONTAS'
            DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'ATIVO/PASSIVO'
              'RECEITA/DESPESA'
              'PERSONALIZADO')
            ParentFont = False
            TabOrder = 4
            Values.Strings = (
              'A'
              'R'
              'P')
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
          end
          object GroupBox25: TGroupBox
            AlignWithMargins = True
            Left = 597
            Top = 293
            Width = 115
            Height = 70
            Margins.Top = 0
            Caption = '| Juros /  Multa |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object Label160: TLabel
              Left = 16
              Top = 21
              Width = 80
              Height = 13
              Caption = 'Dias de Car'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbedtEMPC_REC_CARENCIA_DIAS: TJvDBCalcEdit
              Left = 23
              Top = 37
              Width = 67
              Height = 21
              DecimalPlaceRound = True
              DecimalPlaces = 0
              DisplayFormat = '0'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              DecimalPlacesAlwaysShown = True
              DataField = 'EMPC_REC_CARENCIA_DIAS'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              EmptyIsNull = False
            end
          end
        end
      end
      object tsPlanoContas: TcxTabSheet
        Caption = 'Plano Contas'
        ImageIndex = 105
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 728
          Height = 490
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlDadosContabilidade'
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ShowCaption = False
          TabOrder = 0
          object GroupBox5: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 5
            Width = 712
            Height = 58
            Align = alTop
            Caption = '| Estoques |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            object Label75: TLabel
              Left = 10
              Top = 15
              Width = 84
              Height = 13
              Caption = 'Estoque Dep'#243'sito'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label76: TLabel
              Left = 174
              Top = 15
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label74: TLabel
              Left = 352
              Top = 15
              Width = 62
              Height = 13
              Caption = 'Estoque Loja'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label78: TLabel
              Left = 516
              Top = 15
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDescEstDep: TcxTextEdit
              Left = 174
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 172
            end
            object dbedtEMPC_CONTA_EST_DEP: TJvDBComboEdit
              Left = 10
              Top = 31
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_EST_DEP'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 1
              OnButtonClick = dbedtEMPC_CONTA_EST_DEPButtonClick
              OnExit = dbedtEMPC_CONTA_EST_DEPExit
            end
            object edtContaEstDep: TcxTextEdit
              Left = 79
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 2
              Width = 92
            end
            object edtDescEstLoja: TcxTextEdit
              Left = 516
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 172
            end
            object dbedtEMPC_CONTA_EST_LOJA: TJvDBComboEdit
              Left = 352
              Top = 31
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_EST_LOJA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 4
              OnButtonClick = dbedtEMPC_CONTA_EST_LOJAButtonClick
              OnExit = dbedtEMPC_CONTA_EST_LOJAExit
            end
            object edtContaEstLoja: TcxTextEdit
              Left = 421
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 5
              Width = 92
            end
          end
          object GroupBox4: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 69
            Width = 712
            Height = 59
            Align = alTop
            Caption = '| Custos |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 1
            object Label71: TLabel
              Left = 10
              Top = 15
              Width = 73
              Height = 13
              Caption = 'Custo Dep'#243'sito'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label72: TLabel
              Left = 174
              Top = 15
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label80: TLabel
              Left = 352
              Top = 15
              Width = 51
              Height = 13
              Caption = 'Custo Loja'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label81: TLabel
              Left = 516
              Top = 15
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDescCustoDep: TcxTextEdit
              Left = 174
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 172
            end
            object dbedtEMPC_CONTA_CUSTO_DEP: TJvDBComboEdit
              Left = 10
              Top = 31
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_CUSTO_DEP'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 1
              OnButtonClick = dbedtEMPC_CONTA_CUSTO_DEPButtonClick
              OnExit = dbedtEMPC_CONTA_CUSTO_DEPExit
            end
            object edtContaCustoDep: TcxTextEdit
              Left = 79
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 2
              Width = 92
            end
            object edtDescCustoLoja: TcxTextEdit
              Left = 516
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 172
            end
            object dbedtEMPC_CONTA_CUSTO_LOJA: TJvDBComboEdit
              Left = 352
              Top = 31
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_CUSTO_LOJA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 4
              OnButtonClick = dbedtEMPC_CONTA_CUSTO_LOJAButtonClick
              OnExit = dbedtEMPC_CONTA_CUSTO_LOJAExit
            end
            object edtContaCustoLoja: TcxTextEdit
              Left = 421
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 5
              Width = 92
            end
          end
          object GroupBox6: TGroupBox
            AlignWithMargins = True
            Left = 8
            Top = 134
            Width = 712
            Height = 348
            Align = alClient
            Caption = '| Financeiro |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 2
            object Label83: TLabel
              Left = 10
              Top = 57
              Width = 94
              Height = 13
              Caption = 'Cheques Recebidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label84: TLabel
              Left = 174
              Top = 57
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label86: TLabel
              Left = 10
              Top = 99
              Width = 112
              Height = 13
              Caption = 'Mora / Juros Recebidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label87: TLabel
              Left = 174
              Top = 99
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label89: TLabel
              Left = 10
              Top = 183
              Width = 71
              Height = 13
              Caption = 'Cr'#233'dito Cliente'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label90: TLabel
              Left = 174
              Top = 183
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label73: TLabel
              Left = 10
              Top = 15
              Width = 86
              Height = 13
              Caption = 'Contas '#224' Receber'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label77: TLabel
              Left = 174
              Top = 15
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label79: TLabel
              Left = 352
              Top = 57
              Width = 84
              Height = 13
              Caption = 'Cheques Emitidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label82: TLabel
              Left = 516
              Top = 57
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label85: TLabel
              Left = 352
              Top = 99
              Width = 92
              Height = 13
              Caption = 'Mora / Juros Pagos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label88: TLabel
              Left = 516
              Top = 99
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label91: TLabel
              Left = 352
              Top = 183
              Width = 93
              Height = 13
              Caption = 'Cr'#233'dito Fornecedor'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label92: TLabel
              Left = 516
              Top = 183
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label93: TLabel
              Left = 352
              Top = 15
              Width = 74
              Height = 13
              Caption = 'Contas '#224' Pagar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label94: TLabel
              Left = 516
              Top = 15
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label96: TLabel
              Left = 10
              Top = 225
              Width = 108
              Height = 13
              Caption = 'Res'#237'duo Recebimentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label97: TLabel
              Left = 174
              Top = 225
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label98: TLabel
              Left = 352
              Top = 225
              Width = 100
              Height = 13
              Caption = 'Res'#237'duo Pagamentos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label99: TLabel
              Left = 516
              Top = 225
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label100: TLabel
              Left = 10
              Top = 267
              Width = 114
              Height = 13
              Caption = 'Desp. / Desc. Banc'#225'rios'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label101: TLabel
              Left = 174
              Top = 267
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label104: TLabel
              Left = 10
              Top = 141
              Width = 108
              Height = 13
              Caption = 'Descontos Concedidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label105: TLabel
              Left = 174
              Top = 141
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label106: TLabel
              Left = 352
              Top = 141
              Width = 102
              Height = 13
              Caption = 'Descontos Recebidos'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label107: TLabel
              Left = 516
              Top = 141
              Width = 46
              Height = 13
              Caption = 'Descri'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtDescContaCheque: TcxTextEdit
              Left = 174
              Top = 73
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 0
              Width = 172
            end
            object dbedtEMPC_CONTA_CHEQUE_REC: TJvDBComboEdit
              Left = 10
              Top = 73
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_CHEQUE_REC'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 4
              OnButtonClick = dbedtEMPC_CONTA_CHEQUE_RECButtonClick
              OnExit = dbedtEMPC_CONTA_CHEQUE_RECExit
            end
            object edtCodContaCheque: TcxTextEdit
              Left = 79
              Top = 73
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 5
              Width = 92
            end
            object edtDescContaJuros: TcxTextEdit
              Left = 174
              Top = 115
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 6
              Width = 172
            end
            object dbedtEMPC_CONTA_MORA_JUROS: TJvDBComboEdit
              Left = 10
              Top = 115
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_MORA_JUROS'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 7
              OnButtonClick = dbedtEMPC_CONTA_MORA_JUROSButtonClick
              OnExit = dbedtEMPC_CONTA_MORA_JUROSExit
            end
            object edtCodContaJuros: TcxTextEdit
              Left = 79
              Top = 115
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 8
              Width = 92
            end
            object edtDescCreditoCliente: TcxTextEdit
              Left = 174
              Top = 199
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 18
              Width = 172
            end
            object dbedtEMPC_CONTA_CREDITO_CLI: TJvDBComboEdit
              Left = 10
              Top = 199
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_CREDITO_CLI'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 12
              OnButtonClick = dbedtEMPC_CONTA_CREDITO_CLIButtonClick
              OnExit = dbedtEMPC_CONTA_CREDITO_CLIExit
            end
            object edtCodCreditoCliente: TcxTextEdit
              Left = 79
              Top = 199
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 13
              Width = 92
            end
            object edtDescContasReceber: TcxTextEdit
              Left = 174
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 3
              Width = 172
            end
            object dbedtEMPC_REC_PLANO_CONTAS: TJvDBComboEdit
              Left = 10
              Top = 31
              Width = 66
              Height = 21
              DataField = 'EMPC_REC_PLANO_CONTAS'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 1
              OnButtonClick = dbedtEMPC_REC_PLANO_CONTASButtonClick
              OnExit = dbedtEMPC_REC_PLANO_CONTASExit
            end
            object edtCodContasReceber: TcxTextEdit
              Left = 79
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 2
              Width = 92
            end
            object edtDescContaChequeEmitidos: TcxTextEdit
              Left = 516
              Top = 73
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 23
              Width = 172
            end
            object dbedtEMPC_CONTA_CHEQUE_EMIT: TJvDBComboEdit
              Left = 352
              Top = 73
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_CHEQUE_EMIT'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 21
              OnButtonClick = dbedtEMPC_CONTA_CHEQUE_EMITButtonClick
              OnExit = dbedtEMPC_CONTA_CHEQUE_EMITExit
            end
            object edtCodContaChequesEmitidos: TcxTextEdit
              Left = 421
              Top = 73
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 22
              Width = 92
            end
            object edtDescMoraJurosPg: TcxTextEdit
              Left = 516
              Top = 115
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 26
              Width = 172
            end
            object dbedtEMPC_CONTA_MORA_JUROS_PG: TJvDBComboEdit
              Left = 352
              Top = 115
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_MORA_JUROS_PG'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 24
              OnButtonClick = dbedtEMPC_CONTA_MORA_JUROS_PGButtonClick
              OnExit = dbedtEMPC_CONTA_MORA_JUROS_PGExit
            end
            object edtCodContaMoraJurosPg: TcxTextEdit
              Left = 421
              Top = 115
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 25
              Width = 92
            end
            object edtDescCreditoFor: TcxTextEdit
              Left = 516
              Top = 199
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 32
              Width = 172
            end
            object dbedtEMPC_CONTA_CREDITO_FORN: TJvDBComboEdit
              Left = 352
              Top = 199
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_CREDITO_FORN'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 30
              OnButtonClick = dbedtEMPC_CONTA_CREDITO_FORNButtonClick
              OnExit = dbedtEMPC_CONTA_CREDITO_FORNExit
            end
            object edtCodContaCreditoFor: TcxTextEdit
              Left = 421
              Top = 199
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 31
              Width = 92
            end
            object edtDescContasPagar: TcxTextEdit
              Left = 516
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 20
              Width = 172
            end
            object dbedtEMPC_PAG_PLANO_CONTAS: TJvDBComboEdit
              Left = 352
              Top = 31
              Width = 66
              Height = 21
              DataField = 'EMPC_PAG_PLANO_CONTAS'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 17
              OnButtonClick = dbedtEMPC_PAG_PLANO_CONTASButtonClick
              OnExit = dbedtEMPC_PAG_PLANO_CONTASExit
            end
            object edtCodContasPagar: TcxTextEdit
              Left = 421
              Top = 31
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 19
              Width = 92
            end
            object edtDescContaResiduoRec: TcxTextEdit
              Left = 174
              Top = 241
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 16
              Width = 172
            end
            object dbedtEMPC_CONTA_RESIDUO_REC: TJvDBComboEdit
              Left = 10
              Top = 241
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_RESIDUO_REC'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 14
              OnButtonClick = dbedtEMPC_CONTA_RESIDUO_RECButtonClick
              OnExit = dbedtEMPC_CONTA_RESIDUO_RECExit
            end
            object edtCodContaResiduoRec: TcxTextEdit
              Left = 79
              Top = 241
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 15
              Width = 92
            end
            object edtDescContaResiduoPag: TcxTextEdit
              Left = 516
              Top = 241
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 33
              Width = 172
            end
            object dbedtEMPC_CONTA_RESIDUO_PAG: TJvDBComboEdit
              Left = 352
              Top = 241
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_RESIDUO_PAG'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 34
              OnButtonClick = dbedtEMPC_CONTA_RESIDUO_PAGButtonClick
              OnExit = dbedtEMPC_CONTA_RESIDUO_PAGExit
            end
            object edtCodContaResiduoPag: TcxTextEdit
              Left = 421
              Top = 241
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 35
              Width = 92
            end
            object edtDescContaDespBancario: TcxTextEdit
              Left = 174
              Top = 283
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 36
              Width = 172
            end
            object dbedtEMPC_CONTA_DESP_BANCARIA: TJvDBComboEdit
              Left = 10
              Top = 283
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_DESP_BANCARIA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 37
              OnButtonClick = dbedtEMPC_CONTA_DESP_BANCARIAButtonClick
              OnExit = dbedtEMPC_CONTA_DESP_BANCARIAExit
            end
            object edtCodContaDespBancaria: TcxTextEdit
              Left = 79
              Top = 283
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 38
              Width = 92
            end
            object edtDescContaDescConc: TcxTextEdit
              Left = 174
              Top = 157
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 11
              Width = 172
            end
            object dbedtEMPC_CONTA_DESC_CONCEDIDO: TJvDBComboEdit
              Left = 10
              Top = 157
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_DESC_CONCEDIDO'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 9
              OnButtonClick = dbedtEMPC_CONTA_DESC_CONCEDIDOButtonClick
              OnExit = dbedtEMPC_CONTA_DESC_CONCEDIDOExit
            end
            object edtCodContaDescConc: TcxTextEdit
              Left = 79
              Top = 157
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 10
              Width = 92
            end
            object edtDescContaDescRec: TcxTextEdit
              Left = 516
              Top = 157
              Enabled = False
              ParentFont = False
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              TabOrder = 29
              Width = 172
            end
            object dbedtEMPC_CONTA_DESC_REC: TJvDBComboEdit
              Left = 352
              Top = 157
              Width = 66
              Height = 21
              DataField = 'EMPC_CONTA_DESC_REC'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Glyph.Data = {
                36030000424D3603000000000000360000002800000010000000100000000100
                18000000000000030000120B0000120B00000000000000000000FF00FF4A667C
                BE9596FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FF6B9CC31E89E84B7AA3C89693FF00FFFF00FFFF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF4BB4FE51B5FF
                2089E94B7AA2C69592FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FF51B7FE51B3FF1D87E64E7AA0CA9792FF00FFFF
                00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                51B7FE4EB2FF1F89E64E7BA2B99497FF00FFFF00FFFF00FFFF00FFFF00FFFF00
                FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF52B8FE4BB1FF2787D95F6A76FF
                00FFB0857FC09F94C09F96BC988EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
                FF00FFFF00FF55BDFFB5D6EDBF9D92BB9B8CE7DAC2FFFFE3FFFFE5FDFADAD8C3
                B3B58D85FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFCEA795FD
                EEBEFFFFD8FFFFDAFFFFDBFFFFE6FFFFFBEADDDCAE837FFF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFC1A091FBDCA8FEF7D0FFFFDBFFFFE3FFFFF8FFFF
                FDFFFFFDC6A99CFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFC1A091FEE3ACF1
                C491FCF2CAFFFFDDFFFFE4FFFFF7FFFFF7FFFFE9EEE5CBB9948CFF00FFFF00FF
                FF00FFFF00FFFF00FFC2A191FFE6AEEEB581F7DCAEFEFDD8FFFFDFFFFFE3FFFF
                E4FFFFE0F3ECD2BB968EFF00FFFF00FFFF00FFFF00FFFF00FFBC978CFBE7B7F4
                C791F2C994F8E5B9FEFCD8FFFFDDFFFFDCFFFFE0E2D2BAB68E86FF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFD9C3A9FFFEE5F7DCB8F2C994F5D4A5FAE8BDFDF4
                C9FDFBD6B69089FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB58D85E8
                DEDDFFFEF2F9D8A3F4C48CF9D49FFDEAB8D0B49FB89086FF00FFFF00FFFF00FF
                FF00FFFF00FFFF00FFFF00FFFF00FFAD827FC9AA9EEFE0B7EFDFB2E7CEACB890
                86B89086FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
                00FFFF00FFBA968ABB988CB79188FF00FFFF00FFFF00FFFF00FF}
              ParentFont = False
              TabOrder = 27
              OnButtonClick = dbedtEMPC_CONTA_DESC_RECButtonClick
              OnExit = dbedtEMPC_CONTA_DESC_RECExit
            end
            object edtCodContaDescRec: TcxTextEdit
              Left = 421
              Top = 157
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 28
              Width = 92
            end
          end
        end
      end
      object tsHerdar: TcxTabSheet
        Caption = 'Replicar Dados'
        ImageIndex = 52
        object pnlReplicar: TPanel
          Left = 0
          Top = 0
          Width = 728
          Height = 490
          Align = alClient
          TabOrder = 0
          object grpCadastros: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 720
            Height = 116
            Align = alTop
            Caption = '| Herdar Cadastros |'
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentDoubleBuffered = False
            ParentFont = False
            TabOrder = 0
            StyleElements = [seFont, seBorder]
            object lbl4: TLabel
              Left = 10
              Top = 20
              Width = 85
              Height = 13
              Caption = 'Herdar Cadastros'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 130
              Top = 20
              Width = 96
              Height = 13
              Caption = 'Herdar da Empresa:'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbb1: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 114
              Height = 22
              Style = csOwnerDrawVariable
              DataField = 'EMPC_HERDA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              Items.Strings = (
                'N'#195'O'
                'SIM')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'N'
                'S')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbEMP_TIPOChange
            end
            object dbcbbEMPC_EMPRESA_HERDA: TcxDBLookupComboBox
              Left = 130
              Top = 36
              DataBinding.DataField = 'EMPC_EMPRESA_HERDA'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'EMP_ID'
              Properties.ListColumns = <
                item
                  FieldName = 'EMP_FANTASIA'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMEmpresa.dsPESQUISA_EMPRESA
              TabOrder = 1
              OnExit = cbbEMP_CIDADEExit
              Width = 572
            end
            object chckEMPC_HERDA_CLIENTE: TcxDBCheckBox
              Left = 10
              Top = 65
              Caption = 'Clientes'
              DataBinding.DataField = 'EMPC_HERDA_CLIENTE'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 2
              Transparent = True
            end
            object chckEMPC_HERDA_PRODUTO: TcxDBCheckBox
              Left = 10
              Top = 87
              Caption = 'Produtos'
              DataBinding.DataField = 'EMPC_HERDA_PRODUTO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 3
              Transparent = True
            end
            object chckEMPC_HERDA_VENDEDOR: TcxDBCheckBox
              Left = 161
              Top = 65
              Caption = 'Vendedores'
              DataBinding.DataField = 'EMPC_HERDA_VENDEDOR'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 4
              Transparent = True
            end
            object chckEMPC_HERDA_TRANSPORTADOR: TcxDBCheckBox
              Left = 161
              Top = 85
              Caption = 'Transporadores'
              DataBinding.DataField = 'EMPC_HERDA_TRANSPORTADOR'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 5
              Transparent = True
            end
            object chckEMPC_HERDA_FORNECEDOR: TcxDBCheckBox
              Left = 312
              Top = 65
              Caption = 'Fornecedores'
              DataBinding.DataField = 'EMPC_HERDA_FORNECEDOR'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 6
              Transparent = True
            end
            object chckEMPC_HERDA_TABELA: TcxDBCheckBox
              Left = 312
              Top = 87
              Caption = 'Tabela Pre'#231'o'
              DataBinding.DataField = 'EMPC_HERDA_TABELA'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 7
              Transparent = True
            end
            object chckEMPC_HERDA_FORMA_PAGTO: TcxDBCheckBox
              Left = 463
              Top = 65
              Caption = 'Forma Pagamento'
              DataBinding.DataField = 'EMPC_HERDA_FORMA_PAGTO'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ReadOnly = False
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clNavy
              TabOrder = 8
              Transparent = True
            end
          end
        end
      end
      object tsWhatsApp: TcxTabSheet
        Caption = 'WhatsApp'
        ImageIndex = 78
        object pnl4: TPanel
          Left = 0
          Top = 0
          Width = 728
          Height = 490
          Align = alClient
          BevelInner = bvRaised
          BevelOuter = bvLowered
          Caption = 'pnlDadosContabilidade'
          Padding.Left = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ShowCaption = False
          TabOrder = 0
          DesignSize = (
            728
            490)
          object lbl10: TLabel
            Left = 10
            Top = 13
            Width = 53
            Height = 13
            Caption = 'IP Servidor'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl11: TLabel
            Left = 191
            Top = 13
            Width = 26
            Height = 13
            Caption = 'Porta'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl16: TLabel
            Left = 10
            Top = 54
            Width = 238
            Height = 13
            Caption = 'Caminho dos arquivos de Relat'#243'rio Compartilhada'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object lbl17: TLabel
            Left = 26
            Top = 206
            Width = 125
            Height = 13
            Caption = 'Tipo de Servidor WhatsUP'
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            Visible = False
          end
          object dbedtEMPC_WHATSUP_IP: TcxDBTextEdit
            Left = 10
            Top = 29
            DataBinding.DataField = 'EMPC_WHATSUP_IP'
            DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            ParentFont = False
            TabOrder = 0
            OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
            Width = 175
          end
          object dbedtEMPC_WHATSUP_PORTA: TcxDBTextEdit
            Left = 191
            Top = 29
            DataBinding.DataField = 'EMPC_WHATSUP_PORTA'
            DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            ParentFont = False
            TabOrder = 1
            OnKeyPress = dbedtEMP_COMPLEMENTOKeyPress
            Width = 61
          end
          object dbedtEMPC_WHATSUP_PASTA: TJvDBComboEdit
            Left = 10
            Top = 70
            Width = 661
            Height = 21
            CharCase = ecUpperCase
            DataField = 'EMPC_WHATSUP_PASTA'
            DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ImageKind = ikEllipsis
            Anchors = [akLeft, akTop, akRight]
            ParentFont = False
            TabOrder = 2
          end
          object dbcbbEMPC_WHATSUP_TIPO: TJvDBComboBox
            Left = 26
            Top = 222
            Width = 310
            Height = 21
            Style = csOwnerDrawVariable
            DataField = 'EMPC_WHATSUP_TIPO'
            DataSource = DMEmpresa.dsTB_EMP_CONF_CADASTROS
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ItemHeight = 15
            Items.Strings = (
              'ANTIGO - TINJECT'
              'NOVO - NODEJS')
            ParentFont = False
            TabOrder = 3
            Values.Strings = (
              'A'
              'N')
            Visible = False
            ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
            ListSettings.OutfilteredValueFont.Color = clRed
            ListSettings.OutfilteredValueFont.Height = -11
            ListSettings.OutfilteredValueFont.Name = 'Tahoma'
            ListSettings.OutfilteredValueFont.Style = []
            OnChange = dbcbbEMP_TIPOChange
          end
        end
      end
      object tsiMendes: TcxTabSheet
        Caption = 'Configura'#231#245'es Zyon Sinc'
        ImageIndex = 118
        object Panel11: TPanel
          Left = 0
          Top = 0
          Width = 728
          Height = 490
          Align = alClient
          TabOrder = 0
          object grpConfiguracoesIMendes: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 4
            Width = 720
            Height = 71
            Align = alTop
            Caption = '| Configura'#231#245'es |'
            TabOrder = 0
            object Label108: TLabel
              Left = 10
              Top = 20
              Width = 29
              Height = 13
              Caption = 'Ativar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbEMPI_ATIVAR: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 54
              Height = 23
              Style = csOwnerDrawVariable
              DataField = 'EMPI_ATIVAR'
              DataSource = DMEmpresa.dsTB_EMP_CONF_IMENDES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 17
              Items.Strings = (
                'SIM'
                'NAO')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'S'
                'N')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
              OnChange = dbcbbEMPI_ATIVARChange
            end
            object pnlIMendes: TPanel
              Left = 72
              Top = 15
              Width = 646
              Height = 54
              Align = alRight
              BevelOuter = bvNone
              TabOrder = 1
              object Label129: TLabel
                Left = 6
                Top = 5
                Width = 45
                Height = 13
                Caption = 'Ambiente'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label140: TLabel
                Left = 125
                Top = 17
                Width = 25
                Height = 13
                Caption = 'Login'
                FocusControl = dbedtEMPI_CNPJ
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object Label155: TLabel
                Left = 117
                Top = 5
                Width = 25
                Height = 13
                Caption = 'CNPJ'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lblRegimeTrib: TLabel
                Left = 238
                Top = 5
                Width = 149
                Height = 13
                Caption = 'Regime de Tributa'#231#227'o NORMAL'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
                Visible = False
              end
              object btnConsultarServico: TcxButton
                AlignWithMargins = True
                Left = 498
                Top = 3
                Width = 145
                Height = 48
                Align = alRight
                Caption = 'Consultar Cadastro'
                OptionsImage.ImageIndex = 22
                OptionsImage.Images = DMBase.ilOpcoes
                TabOrder = 0
                OnClick = btnConsultarServicoClick
              end
              object dbcbbEMPI_AMBIENTE: TJvDBComboBox
                Left = 6
                Top = 21
                Width = 105
                Height = 23
                Style = csOwnerDrawVariable
                DataField = 'EMPI_AMBIENTE'
                DataSource = DMEmpresa.dsTB_EMP_CONF_IMENDES
                Enabled = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 17
                Items.Strings = (
                  'PRODU'#199#195'O'
                  'HOMOLOGA'#199#195'O')
                ParentFont = False
                TabOrder = 1
                Values.Strings = (
                  '0'
                  '1')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbedtEMPI_CNPJ: TcxDBTextEdit
                Left = 117
                Top = 21
                DataBinding.DataField = 'EMPI_CNPJ'
                DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_IMENDES
                ParentFont = False
                Properties.CharCase = ecUpperCase
                TabOrder = 2
                OnKeyPress = dbedtEMP_IEKeyPress
                Width = 113
              end
              object dbcbbEMPI_TIPO_REGIME_NORMAL: TJvDBComboBox
                Left = 236
                Top = 21
                Width = 161
                Height = 23
                Style = csOwnerDrawVariable
                DataField = 'EMPI_TIPO_REGIME_NORMAL'
                DataSource = DMEmpresa.dsTB_EMP_CONF_IMENDES
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ItemHeight = 17
                Items.Strings = (
                  'LUCRO REAL'
                  'LUCRO PRESUMIDO')
                ParentFont = False
                TabOrder = 3
                Values.Strings = (
                  '99'
                  '98')
                Visible = False
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
          end
          object grpOutrasIMendes: TGroupBox
            AlignWithMargins = True
            Left = 4
            Top = 81
            Width = 720
            Height = 144
            Align = alTop
            Caption = '| Outras Configura'#231#245'es |'
            TabOrder = 1
            StyleElements = [seFont, seBorder]
            object Label156: TLabel
              Left = 10
              Top = 20
              Width = 76
              Height = 13
              Caption = 'Regime Especial'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label158: TLabel
              Left = 10
              Top = 65
              Width = 264
              Height = 13
              Caption = 'Quantidade de produtos por consulta (500 por padr'#227'o)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label181: TLabel
              Left = 575
              Top = 65
              Width = 111
              Height = 13
              Caption = #218'lt. Consulta Alterados'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object dbcbbEMPI_REGIME_ESPECIAL: TJvDBComboBox
              Left = 10
              Top = 36
              Width = 689
              Height = 23
              Style = csOwnerDrawVariable
              DataField = 'EMPI_REGIME_ESPECIAL'
              DataSource = DMEmpresa.dsTB_EMP_CONF_IMENDES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 17
              Items.Strings = (
                'N'#195'O'
                'RESTAURANTES 3.2%'
                'A'#199'OUGUES (4%) '#8211' EXCLUSIVO PARA SP.'
                'CARNES (4.5%) '#8211' EXCLUSIVO PARA SP.'
                
                  'REDU'#199#195'O DA BC ICMS 61.11% (PRODUTOS ESPEC'#205'FICOS DA CESTA B'#193'SICA ' +
                  'COMO: ARROZ, FEIJ'#195'O, FARINHA DE MANDIOCA, '#211'LEO DE SOJA, CAF'#201' E S' +
                  'AL) - EXCLUSIVO PARA TO.'
                'PROTEGE GOI'#193'S 11% - EXCLUSIVO PARA GO.')
              ParentFont = False
              TabOrder = 0
              Values.Strings = (
                'N'
                'S'
                'SP62647'
                'SP62843'
                'TO291206'
                'GO482597')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object dbcbbEMPI_QTDE_REG: TJvDBComboBox
              Left = 10
              Top = 81
              Width = 559
              Height = 23
              Style = csOwnerDrawVariable
              DataField = 'EMPI_QTDE_REG'
              DataSource = DMEmpresa.dsTB_EMP_CONF_IMENDES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemHeight = 17
              Items.Strings = (
                '1'
                '10'
                '50'
                '150'
                '500'
                '750'
                '1000'
                '1500'
                '')
              ParentFont = False
              TabOrder = 1
              Values.Strings = (
                '1'
                '10'
                '50'
                '150'
                '500'
                '750'
                '1000'
                '1500'
                '')
              ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
              ListSettings.OutfilteredValueFont.Color = clRed
              ListSettings.OutfilteredValueFont.Height = -11
              ListSettings.OutfilteredValueFont.Name = 'Tahoma'
              ListSettings.OutfilteredValueFont.Style = []
            end
            object JvDBDateEdit1: TJvDBDateEdit
              Left = 575
              Top = 81
              Width = 124
              Height = 21
              DataField = 'EMPI_ULT_CONSULTA'
              DataSource = DMEmpresa.dsTB_EMP_CONF_IMENDES
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ShowNullDate = False
              TabOrder = 2
            end
            object chckEMPI_REDUCAO_BC_ICMS: TcxDBCheckBox
              Left = 10
              Top = 117
              AutoSize = False
              Caption = 
                'Produtos com Redu'#231#227'o (CST 20) alimentar com a Al'#237'quota L'#237'quida e' +
                ' o CST para 00.'
              DataBinding.DataField = 'EMPI_REDUCAO_BC_ICMS'
              DataBinding.DataSource = DMEmpresa.dsTB_EMP_CONF_IMENDES
              ParentFont = False
              Properties.NullStyle = nssUnchecked
              Properties.ValueChecked = 'S'
              Properties.ValueUnchecked = 'N'
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.TransparentBorder = False
              Style.IsFontAssigned = True
              StyleDisabled.BorderColor = clWindowText
              StyleDisabled.TextColor = clBtnText
              TabOrder = 3
              Transparent = True
              Height = 17
              Width = 487
            end
          end
          object Memo1: TMemo
            Left = 1
            Top = 228
            Width = 726
            Height = 261
            Cursor = crHandPoint
            Align = alClient
            Lines.Strings = (
              '')
            ScrollBars = ssVertical
            TabOrder = 2
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 616
    Top = 296
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 279
    Top = 367
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 488
    Top = 456
    PixelsPerInch = 96
  end
  object dlgOpen: TOpenDialog
    Left = 387
    Top = 381
  end
  object JvSelectDirectory1: TJvSelectDirectory
    Left = 442
    Top = 309
  end
end
