inherited FrmMovBoleto: TFrmMovBoleto
  Caption = 'Boletos Emitidos'
  ClientHeight = 599
  ClientWidth = 1431
  OnClose = FormClose
  ExplicitWidth = 1443
  TextHeight = 13
  inherited pnlDados: TPanel
    Width = 1431
    Height = 558
    ExplicitWidth = 1427
    inherited pnlControles: TPanel
      Top = 493
      Width = 1421
      ExplicitTop = 492
      ExplicitWidth = 1417
      inherited btnIncluir: TcxButton
        Left = 125
        Width = 120
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 125
        ExplicitWidth = 120
      end
      inherited btnAlterar: TcxButton
        Left = 245
        Width = 120
        LookAndFeel.SkinName = ''
        TabOrder = 4
        ExplicitLeft = 131
        ExplicitTop = -6
        ExplicitWidth = 120
      end
      inherited btnVisualizar: TcxButton
        Width = 120
        LookAndFeel.SkinName = ''
        ExplicitWidth = 120
      end
      inherited btnExcluir: TcxButton
        Left = 1085
        Width = 120
        Enabled = False
        LookAndFeel.SkinName = ''
        TabOrder = 7
        Visible = False
        ExplicitLeft = 1085
        ExplicitWidth = 120
      end
      inherited btnCancelar: TcxButton
        Left = 725
        Width = 120
        LookAndFeel.SkinName = ''
        TabOrder = 6
        ExplicitLeft = 605
        ExplicitWidth = 120
      end
      inherited btnImprimir: TcxButton
        Left = 1205
        Width = 120
        Enabled = False
        LookAndFeel.SkinName = ''
        Visible = False
        ExplicitLeft = 1205
        ExplicitWidth = 120
      end
      inherited btnOpcoes: TcxButton
        Left = 965
        Width = 120
        TabOrder = 1
        ExplicitLeft = 965
        ExplicitWidth = 120
      end
      inherited btnSair: TcxButton
        Left = 1325
        Width = 109
        LookAndFeel.SkinName = ''
        TabOrder = 8
        ExplicitLeft = 1325
        ExplicitWidth = 109
      end
      inherited btn1: TBitBtn
        Width = 120
        TabOrder = 3
        ExplicitWidth = 120
      end
      object btnBaixarBoleta: TcxButton
        Left = 845
        Top = 2
        Width = 120
        Height = 53
        Align = alLeft
        Caption = 'Baixar [F12]'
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
        OnClick = btnBaixarBoletaClick
        ExplicitLeft = 725
      end
      object btnRemessa: TcxButton
        Left = 365
        Top = 2
        Width = 120
        Height = 53
        Align = alLeft
        Caption = 'Arq. Remessa [F7]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 44
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 10
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnRemessaClick
        ExplicitLeft = 245
      end
      object btnVoltarDesconto: TcxButton
        Left = 485
        Top = 2
        Width = 120
        Height = 53
        Align = alLeft
        Caption = 'Retorno Desc [F8]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 47
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        TabOrder = 11
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnCancelarClick
        ExplicitLeft = 365
      end
      object btnRetorno: TcxButton
        Left = 605
        Top = 2
        Width = 120
        Height = 53
        Align = alLeft
        Caption = 'Arq. Retorno [F9]'
        LookAndFeel.NativeStyle = True
        LookAndFeel.SkinName = ''
        OptionsImage.ImageIndex = 72
        OptionsImage.Images = DMBase.ilControles
        OptionsImage.Layout = blGlyphTop
        OptionsImage.Spacing = 3
        TabOrder = 12
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = btnRetornoClick
        ExplicitLeft = 485
      end
    end
    inherited pnlFiltro: TPanel
      Width = 1421
      ExplicitWidth = 1417
      DesignSize = (
        1421
        52)
      inherited lb1: TLabel
        Left = 28
        ExplicitLeft = 16
      end
      inherited cbbFiltro: TcxComboBox
        ExplicitWidth = 494
        Width = 498
      end
      inherited chkTodaParte: TcxCheckBox
        Left = 1320
        ExplicitLeft = 1316
        ExplicitWidth = 75
      end
      inherited edtPesquisaRapida: TcxTextEdit
        ExplicitWidth = 643
        Width = 647
      end
      inherited btnFiltrar: TcxButton
        Left = 1257
        LookAndFeel.SkinName = ''
        OnClick = btnFiltrarClick
        ExplicitLeft = 1253
      end
      inherited btnConfigura: TcxButton
        Left = 1339
        LookAndFeel.SkinName = ''
        OnClick = btnConfiguraClick
        ExplicitLeft = 1335
      end
    end
    inherited cxgrdCadastro: TcxGrid
      Width = 1421
      Height = 385
      ExplicitWidth = 1417
      ExplicitHeight = 384
      inherited cxgrdCadastroDBTableView1: TcxGridDBTableView
        DataController.DataSource = DMBoleto.dsLISTA_BOLETO
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'BOL_ID'
            Column = cxgrdbclmnCadastroDBTableView1BOL_STATUS
          end
          item
            Format = ',0.00'
            FieldName = 'BOL_VALOR_DOCUMENTO'
            Column = cxgrdbclmnCadastroDBTableView1BOL_VALOR_DOCUMENTO
          end>
        object cxgrdbclmnCadastroDBTableView1BOL_STATUS: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_STATUS'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = DMBase.ilImagens
          Properties.Items = <
            item
              Description = 'ABERTO'
              ImageIndex = 0
              Value = 'A'
            end
            item
              Description = 'CANCELADO'
              ImageIndex = 2
              Value = 'C'
            end
            item
              Description = 'BAIXADO'
              ImageIndex = 1
              Value = 'B'
            end
            item
              Description = 'ENVIADO'
              ImageIndex = 4
              Value = 'E'
            end
            item
              Description = 'DESCONTADO'
              ImageIndex = 6
              Value = 'T'
            end>
          Properties.ShowDescriptions = False
          Width = 46
        end
        object cxgrdCadastroDBTableView1BOL_ID: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_ID'
          Visible = False
          VisibleForEditForm = bTrue
        end
        object cxgrdbclmnCadastroDBTableView1BOL_RECEBIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_RECEBIMENTO'
          Width = 76
        end
        object cxgrdbclmnCadastroDBTableView1BOL_DOCUMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_DOCUMENTO'
          Width = 85
        end
        object cxgrdbclmnCadastroDBTableView1BOL_DT_DOCUMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_DT_DOCUMENTO'
          Width = 90
        end
        object cxgrdbclmnCadastroDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_DT_VENCIMENTO'
          Width = 82
        end
        object cxgrdCadastroDBTableView1BOL_DT_ANTECIPACAO: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_DT_ANTECIPACAO'
          Visible = False
          Width = 93
        end
        object cxgrdCadastroDBTableView1BOL_DT_RET_DESC: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_DT_RET_DESC'
          Visible = False
          Width = 96
        end
        object cxgrdbclmnCadastroDBTableView1BOL_VALOR_DOCUMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_VALOR_DOCUMENTO'
          Styles.Content = cxstylCor3
          Width = 94
        end
        object cxgrdbclmnCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn
          DataBinding.FieldName = 'REC_CLIENTE'
          Width = 73
        end
        object cxgrdbclmnCadastroDBTableView1BOL_SACADO_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_SACADO_NOME'
          Width = 320
        end
        object cxgrdbclmnCadastroDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_SACADO_CNPJ_CPF'
          Width = 106
        end
        object cxgrdbclmnCadastroDBTableView1BOL_REMESSA: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_REMESSA'
          Width = 64
        end
        object cxgrdCadastroDBTableView1BOL_DT_BAIXA: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_DT_BAIXA'
          Width = 81
        end
        object cxgrdCadastroDBTableView1BOL_CARTEIRA: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_CARTEIRA'
          Width = 49
        end
        object cxgrdCadastroDBTableView1BOL_BOLETO_CONF: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_BOLETO_CONF'
          Width = 43
        end
        object cxgrdCadastroDBTableView1BOL_NOSSO_NUMERO: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_NOSSO_NUMERO'
          Width = 169
        end
        object cxgrdCadastroDBTableView1BOL_PARCELA: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_PARCELA'
          Width = 38
        end
        object cxgrdCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_BANCO'
        end
        object cxgrdCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn
          DataBinding.FieldName = 'BOLC_BANCO_NOME'
          Width = 141
        end
        object cxgrdCadastroDBTableView1BOL_REMESSA_CANC: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_REMESSA_CANC'
          Width = 91
        end
        object cxgrdCadastroDBTableView1BOL_VALOR_MORA_JUROS: TcxGridDBColumn
          DataBinding.FieldName = 'BOL_VALOR_MORA_JUROS'
          Visible = False
        end
      end
    end
    inherited pnlButoon: TPanel
      Top = 466
      Width = 1421
      ExplicitTop = 465
      ExplicitWidth = 1417
      inherited acttb1: TActionToolBar
        Width = 1419
        ActionManager = actmgrLegenda
        ExplicitWidth = 1415
      end
    end
    inherited pgbStatus: TcxProgressBar
      Top = 442
      ExplicitTop = 441
      ExplicitWidth = 1417
      ExplicitHeight = 24
      Width = 1421
    end
  end
  inherited pnlTitulo: TPanel
    Width = 1431
    Caption = 'Movimenta'#231#227'o de Boletas Emitidos'
    ExplicitWidth = 1427
    object btnConfiguracao: TBitBtn
      AlignWithMargins = True
      Left = 1393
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
      ExplicitLeft = 1389
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
  inherited dxComponentPrinter: TdxComponentPrinter
    PixelsPerInch = 96
    inherited dxComponentPrinterLink1: TdxGridReportLink
      ReportDocument.CreationDate = 42790.439665555550000000
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  inherited ilOpcoes: TcxImageList
    FormatVersion = 1
  end
  object actmgrLegenda: TActionManager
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
                Action = act
                Caption = '&Aberto'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Enviado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Aberto'
            ImageIndex = 1
          end
          item
            Action = act3
            Caption = '&Enviado'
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
                Action = act
                Caption = '&Aberto'
                ImageIndex = 1
              end
              item
                Action = act3
                Caption = '&Enviado'
                ImageIndex = 2
              end>
            Caption = '&Legenda'
          end>
      end
      item
        Items = <
          item
            Action = act
            Caption = '&Aberto'
            ImageIndex = 0
          end
          item
            Action = act3
            Caption = '&Enviado'
            ImageIndex = 4
          end>
        ActionBar = acttb1
      end>
    Images = DMBase.ilImagens
    Left = 752
    Top = 352
    StyleName = 'Platform Default'
    object act: TAction
      Category = 'Legenda'
      Caption = 'Aberto'
      ImageIndex = 0
    end
    object act3: TAction
      Category = 'Legenda'
      Caption = 'Enviado'
      ImageIndex = 4
    end
    object act1: TAction
      Category = 'Legenda'
      Caption = 'Baixado'
      ImageIndex = 1
    end
    object act2: TAction
      Category = 'Legenda'
      Caption = 'Descontado'
      ImageIndex = 6
    end
    object act4: TAction
      Category = 'Legenda'
      Caption = 'Cancelado'
      ImageIndex = 2
    end
  end
end
