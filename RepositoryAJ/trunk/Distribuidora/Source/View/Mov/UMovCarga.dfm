inherited frmMovCarga: TfrmMovCarga
  Caption = 'Carga'
  ClientHeight = 671
  ClientWidth = 1244
  OnClose = FormClose
  ExplicitWidth = 1260
  ExplicitHeight = 710
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1244
    Height = 630
    ExplicitWidth = 1244
    ExplicitHeight = 630
    inherited pnlControles: TPanel
      Top = 565
      Width = 1234
      ExplicitTop = 565
      ExplicitWidth = 1234
      inherited btnIncluir: TcxButton
        Left = 112
        Width = 107
        LookAndFeel.SkinName = ''
        ExplicitLeft = 112
        ExplicitWidth = 107
      end
      inherited btnAlterar: TcxButton
        Left = 320
        Width = 107
        LookAndFeel.SkinName = ''
        ExplicitLeft = 320
        ExplicitWidth = 107
      end
      inherited btnVisualizar: TcxButton
        Width = 107
        LookAndFeel.SkinName = ''
        ExplicitWidth = 107
      end
      inherited btnExcluir: TcxButton
        Left = 219
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 219
      end
      inherited btnCancelar: TcxButton
        Left = 641
        Width = 107
        LookAndFeel.SkinName = ''
        ExplicitLeft = 641
        ExplicitWidth = 107
      end
      inherited btnImprimir: TcxButton
        Left = 748
        Width = 107
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 748
        ExplicitWidth = 107
      end
      inherited btnOpcoes: TcxButton
        Left = 855
        TabOrder = 7
        ExplicitLeft = 855
      end
      inherited btnSair: TcxButton
        Left = 955
        Width = 107
        LookAndFeel.SkinName = ''
        TabOrder = 6
        ExplicitLeft = 955
        ExplicitWidth = 107
      end
      inherited btn1: TBitBtn
        DoubleBuffered = True
        TabOrder = 5
      end
      object btnFaturar: TcxButton
        Left = 427
        Top = 2
        Width = 107
        Height = 53
        Align = alLeft
        Caption = 'Faturar [F9]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 59
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnFaturarClick
      end
      object btnAcerto: TcxButton
        Left = 534
        Top = 2
        Width = 107
        Height = 53
        Align = alLeft
        Caption = 'Acerto [F10]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 42
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 10
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnAcertoClick
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1234
      ExplicitWidth = 1234
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 172
        Width = 172
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1131
        ExplicitLeft = 1131
        ExplicitWidth = 77
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 458
        Width = 458
      end
      inherited btnConfigura: TcxButton
        Left = 1191
        LookAndFeel.SkinName = ''
        OnClick = btnConfiguraClick
        ExplicitLeft = 1191
      end
      inherited btnFiltrar: TcxButton
        Left = 1151
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 1151
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1234
      Height = 463
      ExplicitWidth = 1234
      ExplicitHeight = 463
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        OnFocusedRecordChanged = cxgrdCadastroDBTableView1FocusedRecordChanged
        DataController.DataSource = DMCarga.dsLISTA_CARGA
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0.00'
            Kind = skSum
            Column = cxgrdbclmnCadastroDBTableView1CARG_VALOR_TOTAL
          end
          item
            Kind = skCount
            Column = cxgrdCadastroDBTableView1CARG_STATUS
          end
          item
            Format = ',0.00'
            Kind = skSum
            Column = cxgrdbclmnCadastroDBTableView1CARG_PESO_BRUTO
          end
          item
            Format = ',0.00'
            Kind = skSum
            Column = cxgrdbclmnCadastroDBTableView1CARG_PESO_LIQUIDO
          end
          item
            Format = ',0.00'
            Kind = skSum
          end>
        object cxgrdCadastroDBTableView1CARG_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Images = DMBase.ilCirculosStatus
          Properties.Items = <
            item
              Description = 'ABERTA'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'FATURADA'
              ImageIndex = 1
              Value = 'F'
            end
            item
              Description = 'CANCELADA'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'PARCIALMENTE FATURADA'
              ImageIndex = 5
              Value = 'P'
            end
            item
              Description = 'ENTREGUE'
              ImageIndex = 3
              Value = 'E'
            end
            item
              Description = 'CONFERIDA'
              ImageIndex = 4
              Value = 'N'
            end>
          Properties.ShowDescriptions = False
          HeaderGlyphAlignmentHorz = taCenter
          Width = 46
        end
        object cxgrdbclmnCadastroDBTableView1CARG_ID: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_ID'
          Width = 70
        end
        object cxgrdbclmnCadastroDBTableView1CARG_DT_EMISSAO: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_DT_EMISSAO'
          Width = 78
        end
        object cxgrdCadastroDBTableView1CARG_DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_DESCRICAO'
          Width = 216
        end
        object cxgrdbclmnCadastroDBTableView1CARG_DT_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_DT_SAIDA'
          Width = 70
        end
        object cxgrdbclmnCadastroDBTableView1CARG_HORA_SAIDA: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_HORA_SAIDA'
          Width = 71
        end
        object cxgrdbclmnCadastroDBTableView1CARG_QTDE_PEDIDOS: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_QTDE_PEDIDOS'
          Width = 76
        end
        object cxgrdbclmnCadastroDBTableView1CARG_VOLUMES: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_VOLUMES'
        end
        object cxgrdbclmnCadastroDBTableView1CARG_PESO_BRUTO: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_PESO_BRUTO'
          Width = 70
        end
        object cxgrdbclmnCadastroDBTableView1CARG_PESO_LIQUIDO: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_PESO_LIQUIDO'
          Width = 72
        end
        object cxgrdbclmnCadastroDBTableView1CARG_VALOR_TOTAL: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_VALOR_TOTAL'
          HeaderGlyphAlignmentHorz = taRightJustify
          Styles.Content = cxstylCor3
          Width = 77
        end
        object cxgrdCadastroDBTableView1TRANSP_RSOCIAL_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'TRANSP_RSOCIAL_NOME'
          Width = 197
        end
        object cxgrdbclmnCadastroDBTableView1CARG_PLACA: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_PLACA'
          Width = 58
        end
        object cxgrdbclmnCadastroDBTableView1CARG_UF: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_UF'
          Width = 23
        end
        object cxgrdCadastroDBTableView1CARG_DT_FATURAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_DT_FATURAMENTO'
        end
        object cxgrdCadastroDBTableView1CARG_DT_LANCAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_DT_LANCAMENTO'
        end
        object cxgrdCadastroDBTableView1CARG_USUARIO: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_USUARIO'
        end
        object cxgrdCadastroDBTableView1CARG_TRANSPORTADOR: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_TRANSPORTADOR'
        end
        object cxgrdCadastroDBTableView1CARG_METRAGEM: TcxGridDBColumn
          DataBinding.FieldName = 'CARG_METRAGEM'
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 538
      Width = 1234
      ExplicitTop = 538
      ExplicitWidth = 1234
      inherited acttb1: TActionToolBar
        Width = 1232
        ExplicitWidth = 1232
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 514
      ExplicitTop = 514
      ExplicitWidth = 1234
      ExplicitHeight = 24
      Width = 1234
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1244
    Caption = 'Movimenta'#231#227'o de Cargas'
    ExplicitWidth = 1244
    object btnConfiguracao: TBitBtn
      AlignWithMargins = True
      Left = 1206
      Top = 5
      Width = 33
      Height = 31
      Hint = 'Configura'#231#245'es Pedido de Compra'
      Align = alRight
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
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439759768520000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
end
