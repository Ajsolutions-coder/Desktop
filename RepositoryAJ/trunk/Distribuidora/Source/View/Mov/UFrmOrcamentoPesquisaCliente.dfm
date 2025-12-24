object FrmOrcamentoPesquisaCliente: TFrmOrcamentoPesquisaCliente
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Pesquisa de Clientes.'
  ClientHeight = 771
  ClientWidth = 1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  TextHeight = 13
  object pnlPesquisa: TPanel
    Left = 0
    Top = 0
    Width = 1093
    Height = 771
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'pnlPesquisa'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ShowCaption = False
    TabOrder = 0
    ExplicitWidth = 1089
    ExplicitHeight = 770
    object edtFiltro: TEdit
      Left = 2
      Top = 2
      Width = 1089
      Height = 53
      Align = alTop
      Alignment = taCenter
      CharCase = ecUpperCase
      DoubleBuffered = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -37
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentDoubleBuffered = False
      ParentFont = False
      TabOrder = 0
      OnChange = edtFiltroChange
      OnKeyDown = edtFiltroKeyDown
      ExplicitWidth = 1085
    end
    object pnlControles: TPanel
      Left = 2
      Top = 720
      Width = 1089
      Height = 49
      Align = alBottom
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ShowCaption = False
      TabOrder = 1
      ExplicitTop = 719
      ExplicitWidth = 1085
      object Label6: TLabel
        AlignWithMargins = True
        Left = 263
        Top = 11
        Width = 274
        Height = 30
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Tecle [F8] para mudar o tipo da consulta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
        WordWrap = True
      end
      object lblTipoConsulta: TLabel
        AlignWithMargins = True
        Left = 543
        Top = 11
        Width = 84
        Height = 30
        AutoSize = False
        Caption = 'CONT'#201'M'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
      object btnSair: TBitBtn
        Left = 987
        Top = 2
        Width = 100
        Height = 45
        Align = alRight
        Caption = 'Sair [ESC]'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          B60D0000424DB60D000000000000360000002800000030000000180000000100
          180000000000800D0000120B0000120B00000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF824B4B4E1E
          1FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF808080767676FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FF824B4B824B4B8C4B4B914B4B4E1E1FFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FF949494949494848484868686767676FF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FF824B4B824B4B894B4B9C4B4CB64B4CBD4B4C9F4B4C4E1E
          1FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FF9494949494949797978B8B8B969696
          9999998C8C8C767676FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF824B4B824B4B9A4D4EAF4E4FC1
          4E4FC04D4EBF4C4DBF4C4D9F4B4C4E1E1F994B4B824B4B824B4B824B4B824B4B
          824B4B824B4B824B4B824B4BFF00FFFF00FFFF00FFFF00FFFF00FF9494949494
          948B8B8B9494949C9C9C9B9B9B9A9A9A9A9A9A8C8C8C7676769D9D9D94949494
          9494949494949494949494949494949494949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4BC55455C95455C75354C65253C55152C45051C24F50A04C4D4E1E
          1FFE8B8CFC9293FB9A9CFAA3A4F8AAABF7B1B1F7B5B6F7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF949494A0A0A0A2A2A2A1A1A1A0A0A09F9F9F9E9E9E
          9D9D9D8D8D8D767676D0D0D0D2D2D2D5D5D5D8D8D8DBDBDBDDDDDDDFDFDFDFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BCE5859CC5758CB5657CA
          5556C95455C75354C65253A34E4F4E1E1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C
          1EBC4C1EBC4CF7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494A6A6
          A6A5A5A5A4A4A4A3A3A3A2A2A2A1A1A1A0A0A08F8F8F76767699999993939393
          9393939393939393939393939393DFDFDF949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4BD15B5CD05A5BCF595ACE5859CC5758CB5657CA5556A550504E1E
          1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4CF7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF949494A9A9A9A8A8A8A7A7A7A6A6A6A5A5A5A4A4A4
          A3A3A3919191767676999999939393939393939393939393939393939393DFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BD55E5FD55E5FD45D5ED3
          5C5DD15B5CD05A5BCF595AA651524E1E1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C
          1EBC4C1EBC4CF7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494ACAC
          ACACACACABABABAAAAAAA9A9A9A8A8A8A7A7A792929276767698989893939393
          9393939393939393939393939393DFDFDF949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4BDA6364D96263D86062D75F60D55E5FD45D5ED35C5DA953544E1E
          1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4CF7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF949494B0B0B0AFAFAFAEAEAEADADADACACACABABAB
          AAAAAA949494767676989898939393939393939393939393939393939393DFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BDE6667DD6566DC6465DA
          6364D96263D86062D75F60AB55554E1E1F3F9E4C1EBC4C1EBC4C1EBC4C1EBC4C
          1EBC4C1EBC4CF7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494B3B3
          B3B2B2B2B1B1B1B0B0B0AFAFAFAEAEAEADADAD96969676767698989893939393
          9393939393939393939393939393DFDFDF949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4BE2696AE16869E06768DE6667E06D6EE69091DC6465AC56574E1E
          1F58A55B1EBC4C1EBC4C1EBC4C1EBC4C1EBC4C1EBC4CF7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF949494B6B6B6B5B5B5B4B4B4B3B3B3B7B7B7C9C9C9
          B1B1B1979797767676A6A6A6939393939393939393939393939393939393DFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BE76D6EE66C6DE56B6CE3
          6A6BEEA6A7FFFFFFEB9C9CAF58594E1E1FEECEAFB7EBAA5ED3775ED37745CA67
          45CA6745CA67F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494BABA
          BAB9B9B9B8B8B8B7B7B7D5D5D5FFFFFFD0D0D0999999767676DFDFDFDDDDDDB8
          B8B8B8B8B8ABABABABABABABABABDFDFDF949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4BEB7072EA6F70E96E6FE76D6EF2A9AAFFFFFFEB9596B15A5A4E1E
          1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3D9F6BDD9F6BDF7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF949494BDBDBDBCBCBCBBBBBBBABABAD8D8D8FFFFFF
          CDCDCD9B9B9B767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEE2E2E2E2E2E2DFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BEF7475EE7374ED7273EB
          7072EA6F70EF9091E76D6EB25B5C4E1E1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3
          FFFFD3FFFFD3F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494C0C0
          C0BFBFBFBEBEBEBDBDBDBCBCBCCCCCCCBABABA9C9C9C767676D9D9D9EEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDFDF949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4BF37778F37778F27677F07576EF7475EE7374ED7273B55D5D4E1E
          1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3FFFFD3FFFFD3F7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF949494C3C3C3C3C3C3C2C2C2C1C1C1C0C0C0BFBFBF
          BEBEBE9E9E9E767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BF87B7DF77A7BF6797AF4
          7879F37778F27677F07576B75F5F4E1E1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3
          FFFFD3FFFFD3F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494C7C7
          C7C6C6C6C5C5C5C4C4C4C3C3C3C2C2C2C1C1C1A0A0A0767676D9D9D9EEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDFDF949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4BFC7F80FB7E7FFA7D7EF87B7DF77A7BF6797AF47879B860624E1E
          1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3FFFFD3FFFFD3F7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF949494CACACAC9C9C9C8C8C8C7C7C7C6C6C6C5C5C5
          C4C4C4A1A1A1767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BFF8182FF8182FE8081FC
          7F80FC7F80FB7E7FFA7D7EBB63634E1E1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3
          FFFFD3FFFFD3F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494CCCC
          CCCCCCCCCBCBCBCACACACACACAC9C9C9C8C8C8A3A3A3767676D9D9D9EEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDFDF949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4BFF8182FF8182FF8182FF8182FF8182FE8081FE8081BD65654E1E
          1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3FFFFD3FFFFD3F7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF949494CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCBCBCB
          CBCBCBA5A5A5767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FF824B4BF77E7FFF8182FF8182FF
          8182FF8182FF8182FF8182BF66664E1E1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3
          FFFFD3FFFFD3F7B5B6824B4BFF00FFFF00FFFF00FFFF00FFFF00FF949494C7C7
          C7CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCA6A6A6767676D9D9D9EEEEEEEE
          EEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDFDF949494FF00FFFF00FFFF00FFFF00FF
          FF00FF824B4B824B4BAF5E5FD56F70FF8182FF8182FF8182FF8182BF66664E1E
          1FEECEAFFFFFD3FFFFD3FFFFD3FFFFD3FFFFD3FFFFD3F7B5B6824B4BFF00FFFF
          00FFFF00FFFF00FFFF00FF9494949494949C9C9CB4B4B4CCCCCCCCCCCCCCCCCC
          CCCCCCA6A6A6767676D9D9D9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEDFDF
          DF949494FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF824B4B824B4B91
          5152B66263EE7A7BFF8182BF66664E1E1F914B4B824B4B824B4B824B4B824B4B
          824B4B824B4B824B4B824B4BFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF9494949494949D9D9DA1A1A1C2C2C2CCCCCCA6A6A67676769A9A9A94949494
          9494949494949494949494949494949494949494FF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF824B4B824B4B9855559F58584E1E
          1FFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF949494949494
          8E8E8E939393767676FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FF824B4B4E1E1FFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF949494767676FF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
        Layout = blGlyphTop
        NumGlyphs = 2
        ParentFont = False
        Spacing = 2
        TabOrder = 0
        OnClick = btnSairClick
        ExplicitLeft = 983
      end
      object btnIncluirCliente: TBitBtn
        Left = 874
        Top = 2
        Width = 113
        Height = 45
        Align = alRight
        Caption = 'Incluir Cliente [F2]'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        Glyph.Data = {
          6A030000424D6A030000000000002A0100002800000018000000180000000100
          08000000000040020000120B0000120B00003D0000003D00000000000000FFFF
          FF00FF00FF00025C0400035D0500025C0500035C0700058F0D00058E0D00058C
          0D0006900F00068E0E0007921100089212000A9716000A9616000B9817000C97
          18000D9C1B000F9C1D000E9D1D000F9D1E00109E200011A0220013A1240014A3
          260015A4280016A72B0018A72C0018AA2F001AAC31001CAF35001CAC33001EB0
          370020B63B0021B53C0022B53E0024BA410025BD440025BA430028BD480029C1
          4B002AC24D002AC04B002DC752002DC653002DC5520030C9560033CC5A0033CA
          5A0034CC5C0036D0600038D3640037CF62003AD367003CD76B003DD86B003FD9
          6F0040DA700041DD730043E17700020202020202020202020202020202020202
          0202020202020202020202020202020202020202020202020202020202020202
          0202020202020202060606060202020202020202020202020202020202020203
          0108070706020202020202020202020202020202020202030108070706020202
          0202020202020202020202020202020301080707060202020202020202020202
          0202020202020205010807070602020202020202020202020202020202020204
          010A07070602020202020202020202020202020202020204010F0C0C06020202
          0202020202020202020606060606060401141010040606060606060202020202
          060134302C2926221B181511120E0C070707070602020202060134302C292622
          201C1916120E0C07070707060202020206013735312E2B27231F1D1A1713110D
          0B0908060202020206010101010101010124211E010101010101010602020202
          0206060606060604012825250406060606060602020202020202020202020206
          012D2A2A060202020202020202020202020202020202020601322F2F06020202
          0202020202020202020202020202020601363333060202020202020202020202
          02020202020202060139383C0602020202020202020202020202020202020206
          013A3B3C06020202020202020202020202020202020202060101010106020202
          0202020202020202020202020202020206060606020202020202020202020202
          0202020202020202020202020202020202020202020202020202020202020202
          0202020202020202020202020202}
        Layout = blGlyphTop
        ParentFont = False
        Spacing = 2
        TabOrder = 1
        OnClick = btnIncluirClienteClick
        ExplicitLeft = 870
      end
    end
    object pnlPesquisaCliente: TPanel
      Left = 2
      Top = 55
      Width = 1089
      Height = 305
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      ExplicitWidth = 1085
      ExplicitHeight = 304
      object cxgrdClientes: TcxGrid
        Left = 1
        Top = 1
        Width = 1087
        Height = 303
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnEnter = cxgrdClientesEnter
        ExplicitWidth = 1083
        ExplicitHeight = 302
        object cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView
          OnKeyDown = cxgrdbtblvwGrid1DBTableView1KeyDown
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnCustomDrawCell = cxgrdbtblvwGrid1DBTableView1CustomDrawCell
          OnFocusedRecordChanged = cxgrdbtblvwGrid1DBTableView1FocusedRecordChanged
          DataController.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.CellSelect = False
          OptionsView.GroupByBox = False
          Styles.Content = cxStyle3
          Styles.ContentEven = cxStyle4
          Styles.Inactive = cxStyle1
          Styles.Preview = cxStyle2
          Styles.Selection = cxStyle2
          object cxgrdbclmnGrid1DBTableView1CLI_ID: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_ID'
            Width = 70
          end
          object cxgrdbclmnGrid1DBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_RSOCIAL_NOME'
            Width = 372
          end
          object cxgrdbclmnGrid1DBTableView1CLI_CNPJ_CPF: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_CNPJ_CPF'
            Width = 174
          end
          object cxgrdbclmnGrid1DBTableView1CLI_IE_RG: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_IE_RG'
            Width = 166
          end
          object cxgrdbclmnGrid1DBTableView1CLI_CIDADE: TcxGridDBColumn
            Caption = 'Cidade'
            DataBinding.FieldName = 'CID_NOME'
            Width = 150
          end
          object cxgrdbtblvwGrid1DBTableView1EST_SIGLA: TcxGridDBColumn
            DataBinding.FieldName = 'EST_SIGLA'
            Width = 36
          end
          object gridItensDBTableViewGrid1DBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn
            DataBinding.FieldName = 'CLI_LIMITE_CREDITO'
            Visible = False
          end
          object gridItensDBTableViewGrid1DBTableView1VALOR_VENCIDO: TcxGridDBColumn
            DataBinding.FieldName = 'VALOR_VENCIDO'
            Visible = False
          end
          object gridItensDBTableViewGrid1DBTableView1DEBITO_CLIENTE: TcxGridDBColumn
            DataBinding.FieldName = 'DEBITO_CLIENTE'
            Visible = False
          end
          object cxgrdbclmnGrid1DBTableView1VEI_PLACA: TcxGridDBColumn
            DataBinding.FieldName = 'VEI_PLACA'
            Width = 95
          end
        end
        object cxgrdlvlGrid1Level1: TcxGridLevel
          GridView = cxgrdbtblvwGrid1DBTableView1
        end
      end
    end
    object pnlDadosCliente: TPanel
      Left = 2
      Top = 360
      Width = 1089
      Height = 360
      Align = alBottom
      TabOrder = 3
      ExplicitTop = 359
      ExplicitWidth = 1085
      object grpDadosCliente: TGroupBox
        Left = 1
        Top = 1
        Width = 1087
        Height = 358
        Align = alClient
        Caption = '| Dados do Cliente |'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 1083
        object lbl25: TLabel
          Left = 10
          Top = 14
          Width = 159
          Height = 18
          Caption = 'Nome Fantasia / Apelido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl23: TLabel
          Left = 615
          Top = 14
          Width = 74
          Height = 18
          Caption = 'CNPJ / CPF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl24: TLabel
          Left = 816
          Top = 14
          Width = 152
          Height = 18
          Caption = 'Inscri'#231#227'o Estadual / RG'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl26: TLabel
          Left = 10
          Top = 68
          Width = 60
          Height = 18
          Caption = 'Endere'#231'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl2: TLabel
          Left = 10
          Top = 233
          Width = 78
          Height = 18
          Caption = 'Observa'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl27: TLabel
          Left = 615
          Top = 68
          Width = 52
          Height = 18
          Caption = 'N'#250'mero'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl28: TLabel
          Left = 695
          Top = 68
          Width = 37
          Height = 18
          Caption = 'Bairro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl29: TLabel
          Left = 10
          Top = 123
          Width = 43
          Height = 18
          Caption = 'Cidade'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl30: TLabel
          Left = 327
          Top = 123
          Width = 18
          Height = 18
          Caption = 'UF'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl31: TLabel
          Left = 383
          Top = 123
          Width = 25
          Height = 18
          Caption = 'CEP'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label1: TLabel
          Left = 535
          Top = 123
          Width = 57
          Height = 18
          Caption = 'Telefone'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 742
          Top = 123
          Width = 42
          Height = 18
          Caption = 'Celular'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 10
          Top = 178
          Width = 132
          Height = 18
          Caption = 'Pessoa Autorizada 1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 513
          Top = 178
          Width = 132
          Height = 18
          Caption = 'Pessoa Autorizada 2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 513
          Top = 233
          Width = 69
          Height = 18
          Caption = 'Msg Alerta'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object lbl311: TLabel
          Left = 951
          Top = 120
          Width = 33
          Height = 18
          Caption = 'Placa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 951
          Top = 68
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
        object cxdbmCLI_OBSERVACAO: TcxDBMemo
          Left = 10
          Top = 253
          DataBinding.DataField = 'CLI_OBSERVACAO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 0
          Height = 99
          Width = 497
        end
        object dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit
          Left = 10
          Top = 35
          DataBinding.DataField = 'CLI_FANTASIA_APELIDO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 1
          Width = 599
        end
        object dbedtCLI_CNPJ_CPF: TcxDBTextEdit
          Left = 615
          Top = 35
          DataBinding.DataField = 'CLI_CNPJ_CPF'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 2
          Width = 195
        end
        object dbedtCLI_IE_RG: TcxDBTextEdit
          Left = 816
          Top = 35
          DataBinding.DataField = 'CLI_IE_RG'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 3
          Width = 262
        end
        object dbedtCLI_ENDERECO: TcxDBTextEdit
          Left = 10
          Top = 89
          DataBinding.DataField = 'CLI_ENDERECO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 4
          Width = 599
        end
        object dbedtCLI_NUMERO: TcxDBTextEdit
          Left = 615
          Top = 89
          DataBinding.DataField = 'CLI_NUMERO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 5
          Width = 74
        end
        object dbedtCLI_BAIRRO: TcxDBTextEdit
          Left = 695
          Top = 89
          DataBinding.DataField = 'CLI_BAIRRO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 6
          Width = 250
        end
        object dbedtCID_NOME: TcxDBTextEdit
          Left = 10
          Top = 144
          DataBinding.DataField = 'CID_NOME'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 7
          Width = 311
        end
        object dbedtEST_SIGLA: TcxDBTextEdit
          Left = 327
          Top = 144
          DataBinding.DataField = 'EST_SIGLA'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 8
          Width = 50
        end
        object dbedtCLI_CEP: TcxDBTextEdit
          Left = 383
          Top = 144
          DataBinding.DataField = 'CLI_CEP'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 9
          Width = 146
        end
        object dbedtCLI_TELEFONE: TcxDBTextEdit
          Left = 535
          Top = 144
          DataBinding.DataField = 'CLI_TELEFONE'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 10
          Width = 202
        end
        object dbedtCLI_CELULAR: TcxDBTextEdit
          Left = 743
          Top = 144
          DataBinding.DataField = 'CLI_CELULAR'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 11
          Width = 202
        end
        object dbedtCLI_COMPRADOR_AUTORIZADO_1: TcxDBTextEdit
          Left = 10
          Top = 199
          DataBinding.DataField = 'CLI_COMPRADOR_AUTORIZADO_1'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 12
          Width = 497
        end
        object dbedtCLI_COMPRADOR_AUTORIZADO_2: TcxDBTextEdit
          Left = 513
          Top = 199
          DataBinding.DataField = 'CLI_COMPRADOR_AUTORIZADO_2'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 13
          Width = 565
        end
        object mmoAlerta: TcxMemo
          Left = 513
          Top = 253
          Lines.Strings = (
            'MMOALERTA')
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.TextColor = clRed
          Style.IsFontAssigned = True
          TabOrder = 14
          Height = 99
          Width = 565
        end
        object dbedtCLI_CEP1: TcxDBTextEdit
          Left = 951
          Top = 144
          DataBinding.DataField = 'VEI_PLACA'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 15
          Width = 127
        end
        object dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit
          Left = 951
          Top = 89
          DataBinding.DataField = 'VDR_FANTASIA_APELIDO'
          DataBinding.DataSource = DMOrcamento.dsPESQUISA_CLIENTE
          ParentFont = False
          Properties.CharCase = ecUpperCase
          Style.Font.Charset = DEFAULT_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = 'Tahoma'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          StyleFocused.BorderColor = clWindowFrame
          StyleFocused.BorderStyle = ebs3D
          TabOrder = 16
          Width = 127
        end
      end
    end
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 696
    Top = 600
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 15395562
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 8404992
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clGray
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      TextColor = clYellow
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clGradientInactiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = []
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clCream
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
    end
  end
  object dxskncntrlr1: TdxSkinController
    Kind = lfOffice11
    NativeStyle = False
    SkinName = 'UserSkin'
    UseSkins = False
    Left = 64
    Top = 181
  end
  object tmrPesquisa: TTimer
    Interval = 3000
    OnTimer = tmrPesquisaTimer
    Left = 728
    Top = 128
  end
end
