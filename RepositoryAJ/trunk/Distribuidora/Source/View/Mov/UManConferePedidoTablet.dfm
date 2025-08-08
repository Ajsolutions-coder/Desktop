inherited FrmManConferePedidoTablet: TFrmManConferePedidoTablet
  BorderIcons = [biMaximize]
  Caption = 'Manuten'#231#227'o de Confer'#234'ncia de Venda do Tablet'
  ClientHeight = 697
  ClientWidth = 1364
  OnClose = FormClose
  ExplicitLeft = -440
  ExplicitTop = -246
  ExplicitWidth = 1370
  ExplicitHeight = 726
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 651
    Width = 1364
    ExplicitTop = 651
    ExplicitWidth = 1364
    inherited btnFechar: TBitBtn
      Left = 1201
      Top = 10
      Width = 156
      ExplicitLeft = 1201
      ExplicitTop = 10
      ExplicitWidth = 156
    end
    inherited btnCancelar: TBitBtn
      Left = 953
      Top = 60
      Width = 201
      Height = 40
      Enabled = False
      Font.Height = -13
      Visible = False
      ExplicitLeft = 953
      ExplicitTop = 60
      ExplicitWidth = 201
      ExplicitHeight = 40
    end
    inherited btnConfirmar: TBitBtn
      Left = 1201
      Top = 10
      Width = 156
      ExplicitLeft = 1201
      ExplicitTop = 10
      ExplicitWidth = 156
    end
    object btnExcluirItemSel: TBitBtn
      Left = 887
      Top = 10
      Width = 156
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Excluir Qtde [F10]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        00000000000000000000010B1A26012B6697003EA3DE0043BDF90043BDF9003E
        A3DE012B6797010B1A2600000000000000000000000000000000000000000000
        000000000000023072A70046CBFF004FE5FF5693EFFF8FB7F4FF8DB8F4FF5592
        EFFF004EE4FF0047CCFF023072A7000000000000000000000000000000000000
        0000033F94D50042DFFF8AB5F4FFFFFFFFFFFFFFFFFFE7F4FCFFE9F4FCFFFFFF
        FFFFFFFFFFFF83B1F3FF0042DFFF033F94D50000000000000000000000000230
        72A70042DFFFD6E6FCFFFFFFFFFF5F98EBFF0044DDFF0043DCFF0043DCFF0045
        DDFF649AEDFFFFFFFFFFCEE1FAFF0040DFFF033072A700000000010B1A260045
        CBFF8EB6F4FFFFFFFFFF095EE2FF003DDBFF004BDEFF0058E1FF0058E1FF004B
        DDFF003CDAFF0F62E3FFFFFFFFFF82B0F3FF0047CCFF010B1A26022F6F97005F
        E8FFFFFFFFFF66A1EEFF0053E0FFF0F7FDFF6CA3EEFF0049DDFF0040DBFF86B3
        F1FFC5DBF8FF003CDAFF689EEDFFFFFFFFFF004EE4FF012B6897034EB5DE6EAA
        F2FFFFFFFFFF066CE4FF1170E7FFB8D6F7FFFFFFFFFF5899ECFF70A6EFFFFFFF
        FFFF86B3F1FF004BDDFF0044DDFFFFFFFFFF518FEEFF003EA4DE0963D8FAA8CF
        F7FFEDF5FCFF2381E9FF398EECFF1376E7FFA7CCF6FFFFFFFFFFFFFFFFFF70A5
        EDFF0040DBFF0058E1FF0042DCFFECF7FDFF8AB5F4FF0044BCFA146FE0FAB2D4
        F8FFF1F7FDFF4097EEFF53A0F0FF348EECFF8EBFF4FFFFFFFFFFFFFFFFFF5898
        ECFF0048DDFF0058E1FF0042DCFFECF7FDFF8AB5F4FF0044BCFA1768CDDE9AC9
        F6FFFFFFFFFF60ACF2FF64ACF1FFB4D8F8FFFFFFFFFF8EBFF4FFA8CCF6FFFFFF
        FFFF6CA3EEFF004BDDFF0044DDFFFFFFFFFF518FEEFF003EA4DE0B45929771B5
        F2FFFFFFFFFFBBDFFBFF78BDF7FFFFFFFFFFB3D6F8FF318DEBFF1073E7FFB9D7
        F8FFD8E8FAFF003BDBFF689DEDFFFFFFFFFF004EE4FF012B68970312262650A1
        F7FFD8EDFCFFFFFFFEFFA9D7FBFF77BCF5FF62ABF1FF509FF0FF378CECFF0D6E
        E5FF0051E0FF0F63E2FFFFFFFFFF82B0F3FF0047CCFF010B1A26000000000B4F
        A7A895CEF7FFFAFEFEFFFFFFFEFFBADDFAFF5EAAF2FF3C92EEFF1F7FE9FF066C
        E5FF6DA5EEFFFFFFFFFFCEE1FAFF0040DFFF033072A700000000000000000000
        0000166AD4D592CDF7FFD5EBFAFFFFFFFFFFFFFFFFFFF3F9FDFFF2F8FCFFFFFF
        FFFFFFFFFFFF83B0F2FF0041DFFF033F94D50000000000000000000000000000
        0000000000000C4FA6A74EA0F7FF6CB2F0FF93C3F3FFADD0F6FFA2C8F5FF66A3
        EFFF0058E3FF0049D1FF033273A7000000000000000000000000000000000000
        00000000000000000000031226260C4997971A6FD7DE1775E8FA0C6AE2FA0556
        C1DE07397B97020D1D2600000000000000000000000000000000}
      ParentFont = False
      TabOrder = 3
      OnClick = btnExcluirItemSelClick
    end
    object btnDadosFinalizar: TBitBtn
      Left = 730
      Top = 10
      Width = 156
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Conferente [F4]'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000B27C3EF8B9A087FEBBA082FEA68B
        75FE8C7468FE977F6FFE7F6453FE3C17029E0000000000000000000000000000
        000000000000000000000000000000000000CCA677FFE9F1F2FFC6CADCFF2E38
        A8FF444A92FFC7CAC5FFA19C99FF512406BC0000000000000000261002386329
        0592652A0693652A069364280693743101A2DFB47BFFABB8F1FF1B3CE9FF0015
        D9FF0919A4FFAEAEBBFFB7AEA5FF572906B800000000000000009C4005E7C651
        1CFFE55E3EFFEC5F44FFED6249FFEA6330FFC59879FF4E6DF6FF4969F7FF627A
        EBFF0527DAFF5764BCFFCAC0ADFF603007B80000000000000000A34407F0D256
        28FFF3624BFFFA7159FFFF8467FFE07339FFE9C18AFFACB7F5FFCDD0F1FFFDFA
        F3FF627AEEFF1639E0FF8885A6FF723D02B60000000000000000A44409EEDB59
        31FFF67357FFFE8D6BFFEF7953FFDD9D6DFFF9D9A3FFFFFFFFFFFFFFFFFFFFFF
        FFFFC3C9EDFF6180FFFF364ED2FF4E2920B60000000000000000672B0497D95C
        31FFFF8B6AFFFF855DFFE98D64FFFFF3D7FFFFD083FFFCF1DAFFFBEFD9FFF2E5
        D4FFECDEC8FFA29DC1FF7890FAFF1938D7FA0000477400000102000000005624
        0681C46132FA9E604FFF798BA0FF93B4D0FFBB8C5CFFF28132FFD46B17FD9553
        05B1814C059D7B44049D514064C65D7EFDFF1F45EEFF01109BF0000000000A15
        1A6B205284F91E78DCFF1973DFFF1568D3FF1A62C6FF3F485EEE130A05280000
        0000000000000000000000000000020549621A30C0E5071DC1F700101A570B4F
        84FF2F96FBFF369BFEFF3599F9FF3192F6FF2C85F1FF1568C9FF00131F460000
        0000000000000000000000000000000000000000000000001019022E48E52D88
        D6FF43AEFFFF41A8FBFF40A7FBFF3CA3FCFF369BFBFF2A83E6FF05304CA20000
        0000000000000000000000000000000000000000000000000000053C5DFD3087
        CBFF3E9FE6FF48AFFCFF47AFFCFF44ACFCFF3FA6FDFF3295F4FF083859B20000
        0000000000000000000000000000000000000000000000000000054468FE074C
        73FF105078FF4CB3FBFF4EB8FFFF49B1FEFF45ADFFFF3598F0FF04273D840000
        0000000000000000000000000000000000000000000000000000043D5CEC036D
        9CFF095A83FF3386BFFF46A7EAFF4AB0F9FF47AFFEFF2173B1FB000508140000
        0000000000000000000000000000000000000000000000000000010F19500359
        7FFC046E9BFF044F77FF0B4D75FF135985FF125581FF032D47D9000000000000
        000000000000000000000000000000000000000000000000000000000000010B
        113802324CD1054467FA054368FE033D5FF9022941C900050819000000000000
        0000000000000000000000000000000000000000000000000000}
      ParentFont = False
      TabOrder = 4
      Visible = False
      OnClick = btnDadosFinalizarClick
    end
    object btnEstornaPedido: TBitBtn
      Left = 1044
      Top = 10
      Width = 156
      Height = 30
      Anchors = [akRight, akBottom]
      Caption = 'Estornar Pedido [F6]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFA467698E5D598E5D598E5D598E5D598E5D598E
        5D598E5D598E5D598E5D598E5D598E5D5980504BFF00FFFF00FFFF00FFA46769
        FCEACEF3DABCF2D5B1F0D0A7EECB9EEDC793EDC28BE9BD81E9BD7FE9BD7FEFC4
        8180504BFF00FFFF00FFFF00FFA0675BFEEFDAF6E0C6F2DABCF2D5B2C1C18800
        7000007000BDB672E9BD82E9BD7FEFC48180504BFF00FFFF00FFFF00FFA0675B
        FFF4E5F7E5CF007000C4CA97007000C2C187C0BD80007000BDB66FEABF81EFC4
        8080504BFF00FFFF00FFFF00FFA7756BFFFBF0F8EADC007000007000C4C998F2
        D5B1F0D0A9BFBD80007000EBC28AEFC58380504BFF00FFFF00FFFF00FFA7756B
        FFFFFCFAF0E6007000007000007000F2DABAF2D5B1F0D0A7EECB9DEBC793F2C9
        8C80504BFF00FFFF00FFFF00FFBC8268FFFFFFFEF7F2FAEFE6F8EAD9F7E3CFF6
        E0C5007000007000007000EECC9EF3CE9780504BFF00FFFF00FFFF00FFBC8268
        FFFFFFFFFEFC007000CADABAF7EADAF6E3CFC5CE9F007000007000F0D0A6F6D3
        A080504BFF00FFFF00FFFF00FFD1926DFFFFFFFFFFFFCEE7CC007000CADAB8C9
        D7B0007000C6CC9E007000F4D8B1EBCFA480504BFF00FFFF00FFFF00FFD1926D
        FFFFFFFFFFFFFFFFFFCEE7CC007000007000C9D5B0F8E7D1FBEACEDECEB4B6AA
        9380504BFF00FFFF00FFFF00FFDA9D75FFFFFFFFFFFFFFFFFFFFFFFFFFFEFCFC
        F6EFFCF3E6EDD8C9A0675BA0675BA0675BA0675BFF00FFFF00FFFF00FFDA9D75
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFFFEF7DAC1BAA0675BE19E55E68F
        31B56D4DFF00FFFF00FFFF00FFE7AB79FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFDCC7C5A0675BF8B55CBF7A5CFF00FFFF00FFFF00FFFF00FFE7AB79
        FBF4F0FBF4EFFAF3EFFAF3EFF8F2EFF7F2EFF7F2EFD8C2C0A0675BC1836CFF00
        FFFF00FFFF00FFFF00FFFF00FFE7AB79CF8E68CF8E68CF8E68CF8E68CF8E68CF
        8E68CF8E68CF8E68A0675BFF00FFFF00FFFF00FFFF00FFFF00FF}
      ParentFont = False
      TabOrder = 5
      OnClick = btnEstornaPedidoClick
    end
  end
  inherited pnlDados: TPanel
    Width = 1364
    Height = 651
    ExplicitWidth = 1364
    ExplicitHeight = 651
    inherited pgcManutencao: TPageControl
      Width = 1360
      Height = 647
      ActivePage = nil
      ExplicitWidth = 1360
      ExplicitHeight = 647
      inherited tsDadosPrincipais: TTabSheet
        TabVisible = False
        ExplicitLeft = 4
        ExplicitTop = 6
        ExplicitWidth = 1352
        ExplicitHeight = 637
        inherited pnlDadosPrincipais: TPanel
          Width = 1352
          Height = 637
          ParentFont = False
          ExplicitWidth = 1352
          ExplicitHeight = 637
          object pnlCodBarras: TPanel
            Left = 2
            Top = 79
            Width = 1348
            Height = 64
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            DesignSize = (
              1348
              64)
            object lblX: TLabel
              Left = 282
              Top = 3
              Width = 33
              Height = 58
              Caption = 'X'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -48
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object edtCodBarras: TEdit
              Left = 321
              Top = 6
              Width = 1019
              Height = 53
              Alignment = taCenter
              Anchors = [akLeft, akTop, akRight]
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -37
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnEnter = edtCodBarrasEnter
              OnExit = edtCodBarrasExit
              OnKeyDown = edtCodBarrasKeyDown
              OnKeyPress = edtCodBarrasKeyPress
            end
            object edtQtd: TcxTextEdit
              Left = 8
              Top = 5
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
              Properties.AutoSelect = False
              Properties.HideSelection = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -37
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              StyleDisabled.Color = clWindow
              StyleDisabled.TextColor = clBackground
              StyleDisabled.TextStyle = [fsBold]
              TabOrder = 1
              Width = 268
            end
          end
          object pnlCabecalho: TPanel
            Left = 2
            Top = 2
            Width = 1348
            Height = 77
            Align = alTop
            BevelOuter = bvNone
            Caption = 'pnlCabecalho'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            ShowCaption = False
            TabOrder = 1
            object grpDadosPedido: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 1342
              Height = 71
              Align = alClient
              Caption = '| Dados Pedido Tablet |'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              object lbl9: TLabel
                Left = 355
                Top = 19
                Width = 99
                Height = 18
                Caption = 'N'#250'mero Pedido'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl2: TLabel
                Left = 491
                Top = 19
                Width = 139
                Height = 18
                Caption = 'Cliente (Raz'#227'o Social)'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl3: TLabel
                Left = 11
                Top = 19
                Width = 62
                Height = 18
                Caption = 'Vendedor'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -15
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbedtRECP_ID: TJvDBComboEdit
                Left = 355
                Top = 38
                Width = 130
                Height = 29
                DataField = 'RECP_ID'
                DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -17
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
                TabOrder = 1
              end
              object edtCliRazao: TcxTextEdit
                Left = 491
                Top = 38
                Enabled = False
                ParentFont = False
                Properties.AutoSelect = False
                Properties.HideSelection = False
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -17
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                StyleDisabled.Color = clWindow
                StyleDisabled.TextColor = clBackground
                TabOrder = 2
                Width = 846
              end
              object dbcbbRECP_VENDEDOR: TcxDBLookupComboBox
                Left = 11
                Top = 38
                DataBinding.DataField = 'RECP_VENDEDOR'
                DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
                ParentFont = False
                Properties.CharCase = ecUpperCase
                Properties.ImmediatePost = True
                Properties.KeyFieldNames = 'VDR_ID'
                Properties.ListColumns = <
                  item
                    FieldName = 'VDR_RSOCIAL_NOME'
                  end>
                Properties.ListOptions.ShowHeader = False
                Properties.ListSource = DMVendedor.dsPESQUISA_VENDEDOR
                Style.Font.Charset = DEFAULT_CHARSET
                Style.Font.Color = clWindowText
                Style.Font.Height = -17
                Style.Font.Name = 'Tahoma'
                Style.Font.Style = []
                Style.IsFontAssigned = True
                TabOrder = 0
                Width = 338
              end
            end
          end
          object grpItensPedido: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 146
            Width = 660
            Height = 428
            Align = alLeft
            Caption = '|Itens do Pedido |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            object cxgrd1: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 23
              Width = 650
              Height = 400
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvw1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                OnCustomDrawCell = cxgrdbtblvw1CustomDrawCell
                DataController.DataSource = DMRecepcaoPedido.dsLISTA_RECEPCAO_ITEM
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 2
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.NoDataToDisplayInfoText = 'N'#227'o h'#225' dados a serem exibidos.'
                OptionsView.CellAutoHeight = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                Styles.Header = cxstylCor4
                object gridItensDBTableView1cxgrdbtblvw1REPI_PRODUTO: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_PRODUTO'
                end
                object gridItensDBTableView1cxgrdbtblvw1PRD_DESCRICAO: TcxGridDBColumn
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 267
                end
                object gridItensDBTableView1cxgrdbtblvw1REPI_QUANTIDADE: TcxGridDBColumn
                  Caption = 'Qtde Pedida'
                  DataBinding.FieldName = 'REPI_QUANTIDADE'
                  Width = 86
                end
                object gridItensDBTableView1cxgrdbtblvw1REPI_QTDE_VENDIDA: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_QTDE_VENDIDA'
                  Width = 90
                end
                object gridItensDBTableView1cxgrdbtblvw1REPI_VALOR_UNITARIO: TcxGridDBColumn
                  DataBinding.FieldName = 'REPI_VALOR_UNITARIO'
                  Width = 92
                end
              end
              object cxgrdlvl1: TcxGridLevel
                GridView = cxgrdbtblvw1
              end
            end
          end
          object grpItensEnviados: TGroupBox
            AlignWithMargins = True
            Left = 671
            Top = 146
            Width = 676
            Height = 428
            Align = alClient
            Caption = '|Itens da Confer'#234'ncia |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            object cxgrdItens: TcxGrid
              AlignWithMargins = True
              Left = 5
              Top = 23
              Width = 666
              Height = 400
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              object cxgrdbtblvwItensDBTableView1: TcxGridDBTableView
                Navigator.Buttons.CustomButtons = <>
                DataController.DataSource = DMRecepcaoPedido.dsLISTA_PEDIDO_CONFERIDA
                DataController.Summary.DefaultGroupSummaryItems = <>
                DataController.Summary.FooterSummaryItems = <>
                DataController.Summary.SummaryGroups = <>
                OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 2
                OptionsData.CancelOnExit = False
                OptionsData.Deleting = False
                OptionsData.DeletingConfirmation = False
                OptionsData.Editing = False
                OptionsData.Inserting = False
                OptionsSelection.CellSelect = False
                OptionsView.NoDataToDisplayInfoText = 'N'#227'o h'#225' dados a serem exibidos.'
                OptionsView.CellAutoHeight = True
                OptionsView.GroupByBox = False
                OptionsView.Indicator = True
                Styles.Content = cxstylCor1
                Styles.ContentEven = cxstylCor2
                Styles.Header = cxstylCor4
                object cxgrdbclmnItensDBTableView1PEVI_PRODUTO: TcxGridDBColumn
                  Caption = 'C'#243'digo'
                  DataBinding.FieldName = 'REPI_PRODUTO'
                  Width = 84
                end
                object cxgrdbclmnItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn
                  Caption = 'Descri'#231#227'o'
                  DataBinding.FieldName = 'PRD_DESCRICAO'
                  Width = 364
                end
                object cxgrdbclmnItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn
                  Caption = 'Qtde Atendida'
                  DataBinding.FieldName = 'REPI_QTDE_VENDIDA'
                  Width = 90
                end
                object cxgrdbclmnItensDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn
                  Caption = 'Valor Unit'#225'rio'
                  DataBinding.FieldName = 'REPI_VALOR_UNITARIO'
                  Styles.Content = cxstylCor3
                  Width = 90
                end
              end
              object cxgrdlvlItensLevel1: TcxGridLevel
                GridView = cxgrdbtblvwItensDBTableView1
              end
            end
          end
          object pnlTotais: TPanel
            Left = 2
            Top = 577
            Width = 1348
            Height = 58
            Align = alBottom
            BevelInner = bvLowered
            Caption = 'pnlTotais'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            ShowCaption = False
            TabOrder = 4
            DesignSize = (
              1348
              58)
            object lbl15: TLabel
              Left = 1171
              Top = 2
              Width = 154
              Height = 18
              Anchors = [akTop, akRight]
              Caption = 'Total da Confer'#234'ncia'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lbl5: TLabel
              Left = 991
              Top = 3
              Width = 119
              Height = 18
              Anchors = [akTop, akRight]
              Caption = 'Total do Pedido '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object lblMensagem: TLabel
              Left = 2
              Top = 2
              Width = 966
              Height = 54
              Margins.Top = 0
              Margins.Bottom = 0
              Align = alLeft
              Alignment = taCenter
              AutoSize = False
              Color = clWhite
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -29
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Transparent = False
              Layout = tlCenter
            end
            object dbedtFC_TOTAL_CONFERIDO: TcxDBCurrencyEdit
              Left = 1171
              Top = 19
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'FC_TOTAL_CONFERIDO'
              DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.BorderStyle = ebsFlat
              Style.Color = 16758897
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -24
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = True
              Style.Shadow = False
              Style.TextColor = clBlack
              Style.IsFontAssigned = True
              StyleDisabled.Color = 16758897
              StyleDisabled.TextColor = clDefault
              TabOrder = 0
              Width = 171
            end
            object dbedtPDC_VALOR_TOTAL: TcxDBCurrencyEdit
              Left = 991
              Top = 19
              Anchors = [akTop, akRight]
              DataBinding.DataField = 'RECP_SUB_TOTAL'
              DataBinding.DataSource = DMRecepcaoPedido.dsTB_RECEPCAO_PEDIDO
              Enabled = False
              ParentFont = False
              Properties.DisplayFormat = ',0.00'
              Properties.ReadOnly = True
              Style.BorderColor = clWindowFrame
              Style.BorderStyle = ebsFlat
              Style.Color = 12713860
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clBlue
              Style.Font.Height = -24
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = [fsBold]
              Style.HotTrack = True
              Style.Shadow = False
              Style.TextColor = clBlack
              Style.IsFontAssigned = True
              StyleDisabled.Color = 12713860
              StyleDisabled.TextColor = clDefault
              TabOrder = 1
              Width = 174
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 40
    Top = 368
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
    inherited cxstylCor1: TcxStyle
      AssignedValues = [svColor, svFont]
      Font.Height = -15
    end
    inherited cxstylCor2: TcxStyle
      AssignedValues = [svColor, svFont]
      Font.Height = -15
    end
    inherited cxstylCor3: TcxStyle
      Font.Height = -15
    end
    object cxstylCor4: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxstyl1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 12713860
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
    object cxstyl2: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 16758897
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
end
