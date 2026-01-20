inherited FrmMovFechamentoCaixa: TFrmMovFechamentoCaixa
  Caption = 'Fechamento Caixa Pr'#233'-Venda'
  ClientHeight = 591
  ClientWidth = 1149
  OnClose = FormClose
  ExplicitWidth = 1161
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1149
    Height = 550
    ExplicitWidth = 1145
    inherited pnlControles: TPanel
      Top = 458
      Width = 1139
      ExplicitTop = 457
      ExplicitWidth = 1135
      inherited btnIncluir: TcxButton
        Left = 509
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 509
      end
      inherited btnAlterar: TcxButton
        Left = 610
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 610
      end
      inherited btnVisualizar: TcxButton
        LookAndFeel.SkinName = ''
      end
      inherited btnExcluir: TcxButton
        Left = 711
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 711
      end
      inherited btnCancelar: TcxButton
        Left = 106
        LookAndFeel.SkinName = ''
        ExplicitLeft = 106
      end
      inherited btnImprimir: TcxButton
        Left = 207
        LookAndFeel.SkinName = ''
        ExplicitLeft = 207
      end
      inherited btnOpcoes: TcxButton
        Left = 308
        ExplicitLeft = 308
      end
      inherited btnSair: TcxButton
        Left = 408
        LookAndFeel.SkinName = ''
        ExplicitLeft = 408
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1139
      ExplicitWidth = 1135
      DesignSize = (
        1139
        46)
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 73
        Width = 77
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1036
        ExplicitLeft = 1032
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 359
        Width = 363
      end
      inherited btnConfigura: TcxButton
        Left = 1096
        LookAndFeel.SkinName = ''
        OnClick = btnConfiguraClick
        ExplicitLeft = 1092
      end
      inherited btnFiltrar: TcxButton
        Left = 1056
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 1052
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1139
      Height = 380
      ExplicitWidth = 1135
      ExplicitHeight = 379
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnCustomDrawCell = cxgrdCadastroDBTableView1CustomDrawCell
        DataController.DataSource = DMFechamentoCaixa.dsLISTA_FECHAMENTO_CAIXA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'FHC_ID'
            Column = cxgrdCadastroDBTableView1FHC_STATUS
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'FHC_VALOR_VENDA'
            Column = cxgrdCadastroDBTableView1FHC_VALOR_VENDA
          end
          item
            Format = ',0'
            Kind = skSum
            FieldName = 'FHC_QTDE_VENDA'
            Column = cxgrdCadastroDBTableView1FHC_QTDE_VENDA
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'FHC_VALOR_DINHEIRO'
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'FHC_VALOR_CARTAO'
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'FHC_VALOR_CHEQUE'
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = 'FHC_VALOR_PRAZO'
          end>
        object cxgrdCadastroDBTableView1FHC_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              Description = 'ATIVO'
              ImageIndex = 30
              Value = 'A'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 31
              Value = 'C'
            end>
          Properties.ShowDescriptions = False
          Width = 49
        end
        object cxgrdCadastroDBTableView1FHC_ID: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_ID'
        end
        object cxgrdCadastroDBTableView1FHC_DT_FECHAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_DT_FECHAMENTO'
          Width = 92
        end
        object cxgrdCadastroDBTableView1FHC_SISTEMA: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_SISTEMA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Items = <
            item
              Description = 'SIM'
              ImageIndex = 0
              Value = 'S'
            end
            item
              Description = 'N'#195'O'
              Value = 'N'
            end>
          Width = 57
        end
        object cxgrdCadastroDBTableView1FHC_QTDE_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_QTDE_VENDA'
          Styles.Content = cxstylCor3
          Width = 50
        end
        object cxgrdCadastroDBTableView1FHC_VALOR_VENDA: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_VALOR_VENDA'
          Styles.Content = cxstylCor3
          Width = 88
        end
        object cxgrdCadastroDBTableView1FHC_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_VALOR_TOTAL'
          Styles.Content = cxstylCor3
          Width = 87
        end
        object cxgrdCadastroDBTableView1FHC_VALOR_GAVETA: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_VALOR_GAVETA'
          Styles.Content = cxstylCor3
          Width = 87
        end
        object cxgrdCadastroDBTableView1FHC_VALOR_DIFERENCA: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_VALOR_DIFERENCA'
          Styles.Content = cxstylCor3
          Width = 85
        end
        object cxgrdCadastroDBTableView1FHC_ECF: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_ECF'
          Width = 50
        end
        object cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'ECF_DESCRICAO'
          Width = 185
        end
        object cxgrdCadastroDBTableView1FHC_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'FHC_USUARIO'
          Width = 53
        end
        object cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'USU_NOME'
          Width = 160
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 518
      Width = 1139
      ExplicitTop = 517
      ExplicitWidth = 1135
      inherited acttb1: TActionToolBar
        Width = 1137
        ActionManager = actnmngrLegenda
        ExplicitWidth = 1133
      end
    end
    object Panel1: TPanel
      Left = 5
      Top = 431
      Width = 1139
      Height = 27
      Align = alBottom
      TabOrder = 4
      ExplicitTop = 430
      ExplicitWidth = 1135
      object ActionToolBar1: TActionToolBar
        Left = 1
        Top = 1
        Width = 1137
        Height = 25
        ActionManager = actnmngrLegenda
        Align = alClient
        Caption = 'acttb1'
        Color = clMenuBar
        ColorMap.DisabledFontColor = 10461087
        ColorMap.HighlightColor = clWhite
        ColorMap.BtnSelectedFont = clBlack
        ColorMap.UnusedColor = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        Spacing = 0
        ExplicitWidth = 1133
      end
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1149
    Caption = 'Movimenta'#231#227'o de Fechamento de PDV'
    ExplicitWidth = 1145
    object btnConfiguracao: TBitBtn
      Left = 1089
      Top = 5
      Width = 33
      Height = 30
      Hint = 'Configura'#231#245'es Pedido de Compra'
      Anchors = [akRight, akBottom]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      Glyph.Data = {
        B6080000424DB608000000000000360400002800000030000000180000000100
        08000000000080040000120B0000120B000000010000A7000000004E0000FF00
        FF00A883740068774E0017B32D00EAD0D300005D8C0016C3F000ABC7A600699E
        5D0099999900008D000047DF7600BAEBF40067CCE1002ED86C0018843000A4A4
        A400CCCCCC0066FF990022AADA00F6F6F6003AB6E1003A612300038123008484
        840031C0550080C1C9004FED85004BC4F80058844900C6A4A1000FAE1F001FA5
        7D0012640A0037B5970018C7FA008B8566005ADEA9005FCFAE00D3CEB700D5D5
        D5001582510003A20A0035CE7A0007712A00C7F4FC00EEE4DE0022BB440076DD
        F90049EA7A001E7A2000AAE6F5003ECA860099999900FFFFFF0004821B0056C7
        EA0050C98D00BDBDBD001BA735007C7C7C008C8C8C0018AB4900ADADAD005CF7
        8E0031CA5C0028B5E7001A8D2400AAA1910000660000C4C4C400DAF4FF0050BC
        DC007FE0F90064D5F50017B53C00B5B5B5001FD9FF00DDDDDD000099000007A1
        23002AB18B0031B265006FD8C500EEEEEE0047E0FF00168D30000AA914002DC2
        E3002CB74B000B964F0000669900D6F8FF0043E07D00155B07006CFFA9003BD5
        70004BD68E0054EF89007ED9F00031B2DD00086F0B00ABF1FE001EB5EE005CF7
        9200005A0000086E3A0036B7EE008AE9FF0024C148002360130049C1EC0038BC
        890026C3610049E58300E6E6E60039DC760018AA220069E6FF0013861B002A85
        28001EBB3B001ACEFC00127F36000AA6150052F78C003DBBE9002AC454000066
        99008C796700049B0B0033CC6600CEF4FE006AA2640027ADE30045612900058E
        25001F875E0042D788001685260021943100B7F1FE00006600005CFC960019B4
        300021DBFF00D6FCFF0021C246002CB4EC004DD8960043DA84004ADE7B0050E0
        FD001EBEEE0036D46D001EC4F70021C2440051E47F001BA53900E1FCFF0021B5
        3A006BFFAD0032B5E300075E020042DE73001CAC2B0000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000010101010101
        4646010101010101010101010101010101010101010101011919010101010101
        0101010101010101010101010101464646464646010101010101010101010101
        0101010101011919191919190101010101010101010101010101010146460B50
        5046830B4646460101010101010101010101010119193E3E3E190A3E19191901
        01010101010101010101010146832B2B2B462B50500B38465C01010101010101
        01010101190A0A0A0A190A0A3E3E3E190A010101010101010101010146585858
        5846515B2D46895C1D5C00010101010101010101190A0A0A0A190A0A19193E3E
        123E3D010101010101010101462020202046525C066B6B5C6C5C18465C5C0101
        01010101191111111119403E3E19193E473E3E3D0A0A01010101010146910404
        0446235C995C5C9A43655C5C4A5C010101010101191111111119400A293E3E3B
        3B3B0A0A4F0A010101010101467A7A7A7A464C5C4B564E2468957F39495C0101
        01010101191111111119113E2912473B3B3B4712470A010101010101466E3030
        30463F8A5C77595C5C5C877F5C01010101010101194040404019110A3E4F3B3E
        3E3E3B470A010101010101014680809D531B5C5C67315C78769F5C95165C5C01
        010101011940404040123E3E554F3E3E11110A3B3B0A0A010101010146844294
        3A5CA05D2E64068C3CA65C68A3704B5C01010101194D4D403B0A3737374F3E3E
        11113E3B3B12290A01010101469B848484465C5C2E8E5C7C102A5C9C145C5C01
        01010101193B4D4D4D190A0A15153E3E3E3E3E3B4D0A0A010101010146756161
        61460F715C93345C5C5C4E7B5C01010101010101193B3B3B3B194D4D0A37553E
        3E3E473B0A01010101010101465E5E5E7546965C85855D8E6D77564E075C0101
        0101010119473B473B19470A37373715744F12474D0A01010101010146735E73
        7346545C855C5C0D670E5C5C925C010101010101194747474719120A370A0A15
        15120A0A470A010101010101461C1C1C7346265C5C2C355C5D5C72215C5C0101
        01010101191212124719120A0A4D4D0A370A40110A0A010101010101467E1C7E
        7E46908B9732625C485C75460101010101010101191212121219293B3B12470A
        370A3B1901010101010101014690691313466013416373275C961C4601010101
        010101011929292929194F4F291247470A471219010101010101010146907342
        8D461A0C41139063731C414601010101010101011929124D0A19404729292912
        4712291901010101010101014690331E08088679575A0C411390904601010101
        0101010119293E114F4F4D0A0A1147292929291901010101010101015F6A8282
        1F05372F280979445A9E134601010101010101013D3D40404F153737744D0A0A
        40124F19010101010101010101015F5F5F170345052F28028866464601010101
        0101010101013D3D3D3E11121537743B3E191919010101010101010101010101
        01016A5F6F03255F0101010101010101010101010101010101013D3D1911403D
        0101010101010101010101010101010101010101015FA4220101010101010101
        010101010101010101010101013D3D1901010101010101010101}
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      ExplicitLeft = 1085
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 64
    Top = 408
    PixelsPerInch = 96
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 400
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42999.364670717590000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 408
  end
  object actnmngrLegenda: TActionManager
    ActionBars = <
      item
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actAtivo
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = actTodos
                Caption = '&Todos'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Caption = '&Arquivo'
          end
          item
            Caption = '&Exportar'
          end
          item
            Items = <
              item
                Action = actAtivo
                Caption = '&Ativo'
                ImageIndex = 1
              end
              item
                Action = actTodos
                Caption = '&Todos'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 1
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 2
          end>
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
      end
      item
        Items = <
          item
            Action = actTodos
            Caption = '&Todos'
            ImageIndex = 32
          end
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
        ActionBar = acttb1
      end
      item
        Items = <
          item
            Action = actAtivo
            Caption = '&Ativo'
            ImageIndex = 30
          end
          item
            Action = actInativo
            Caption = '&Cancelado'
            ImageIndex = 31
          end>
        ActionBar = ActionToolBar1
      end>
    Images = DMBase.ilImagens
    Left = 752
    Top = 352
    StyleName = 'Platform Default'
    object actTodos: TAction
      Category = 'Legenda'
      Caption = 'Todos'
      ImageIndex = 32
      OnExecute = actTodosExecute
    end
    object actAtivo: TAction
      Category = 'Legenda'
      Caption = 'Ativo'
      ImageIndex = 30
      OnExecute = actAtivoExecute
    end
    object actInativo: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 31
      OnExecute = actInativoExecute
    end
  end
end
