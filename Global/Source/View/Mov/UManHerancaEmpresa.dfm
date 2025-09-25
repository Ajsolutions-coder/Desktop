inherited frmManHerancaEmpresa: TfrmManHerancaEmpresa
  Caption = 'Processamento Heran'#231'a'
  ClientHeight = 353
  ExplicitWidth = 639
  ExplicitHeight = 382
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 307
    ExplicitTop = 307
    object lblStatus: TLabel [0]
      Left = 2
      Top = 2
      Width = 300
      Height = 42
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Layout = tlCenter
    end
  end
  inherited pnlDados: TPanel
    Height = 307
    ExplicitHeight = 307
    inherited pgcManutencao: TPageControl
      Height = 303
      ExplicitHeight = 303
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 275
        inherited pnlDadosPrincipais: TPanel
          Height = 275
          ExplicitHeight = 275
          object grp1: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 5
            Width = 611
            Height = 57
            Align = alTop
            Caption = 
              '| Escolha a empresa de destino, ou deixe o campo vazio para expo' +
              'rtar para todas as empresas |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object cbbEmpresa: TcxLookupComboBox
              Left = 10
              Top = 28
              ParentFont = False
              Properties.CharCase = ecUpperCase
              Properties.KeyFieldNames = 'EMP_FANTASIA'
              Properties.ListColumns = <
                item
                  FieldName = 'EMP_FANTASIA'
                end>
              Properties.ListOptions.ShowHeader = False
              Properties.ListSource = DMEmpresa.dsLISTA_EMPRESA
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clDefault
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 591
            end
          end
          object grp2: TGroupBox
            AlignWithMargins = True
            Left = 5
            Top = 68
            Width = 611
            Height = 202
            Align = alClient
            Caption = '| Op'#231#227'o |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object chkClientes: TcxCheckBox
              Left = 10
              Top = 47
              Caption = 'Clientes (Grupo)'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -12
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 1
              Width = 279
            end
            object chkVendedor: TcxCheckBox
              Left = 10
              Top = 72
              Caption = 'Vendedor'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -12
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 2
              Width = 279
            end
            object chkTransportador: TcxCheckBox
              Left = 10
              Top = 97
              Caption = 'Transportador'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -12
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 3
              Width = 279
            end
            object chkProdutos: TcxCheckBox
              Left = 10
              Top = 22
              Caption = 'Produtos (Grupo/Marca/Sub-Grupo/Liga'#231#227'o)'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -12
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 0
              Width = 279
            end
            object chkFornecedor: TcxCheckBox
              Left = 10
              Top = 122
              Caption = 'Fornecedor'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -12
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 4
              Width = 279
            end
            object chkTabelaPreco: TcxCheckBox
              Left = 10
              Top = 147
              Caption = 'Tabela de Pre'#231'o'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -12
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 5
              Width = 279
            end
            object chkFormaPgto: TcxCheckBox
              Left = 10
              Top = 172
              Caption = 'Forma de Pagamento'
              ParentFont = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clNavy
              Style.Font.Height = -12
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 6
              Width = 279
            end
            object gCliente: TcxProgressBar
              Left = 289
              Top = 47
              ParentFont = False
              Properties.BeginColor = 54056
              Properties.PeakValue = 20.000000000000000000
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 8
              Width = 312
            end
            object gVendedor: TcxProgressBar
              Left = 289
              Top = 72
              ParentFont = False
              Properties.BeginColor = 54056
              Properties.PeakValue = 20.000000000000000000
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 9
              Width = 312
            end
            object gTransportador: TcxProgressBar
              Left = 289
              Top = 97
              ParentFont = False
              Properties.BeginColor = 54056
              Properties.PeakValue = 20.000000000000000000
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 10
              Width = 312
            end
            object gFornecedor: TcxProgressBar
              Left = 289
              Top = 122
              ParentFont = False
              Properties.BeginColor = 54056
              Properties.PeakValue = 20.000000000000000000
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 11
              Width = 312
            end
            object gTabelaPreco: TcxProgressBar
              Left = 289
              Top = 147
              ParentFont = False
              Properties.BeginColor = 54056
              Properties.PeakValue = 20.000000000000000000
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 12
              Width = 312
            end
            object gFormaPgto: TcxProgressBar
              Left = 289
              Top = 172
              ParentFont = False
              Properties.BeginColor = 54056
              Properties.PeakValue = 20.000000000000000000
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 13
              Width = 312
            end
            object gProduto: TcxProgressBar
              Left = 289
              Top = 22
              ParentFont = False
              Properties.BeginColor = 54056
              Properties.PeakValue = 20.000000000000000000
              Properties.TransparentImage = False
              Style.Font.Charset = DEFAULT_CHARSET
              Style.Font.Color = clWindowText
              Style.Font.Height = -11
              Style.Font.Name = 'Tahoma'
              Style.Font.Style = []
              Style.IsFontAssigned = True
              TabOrder = 7
              Width = 312
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Left = 312
    Top = 408
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 192
    Top = 392
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 72
    Top = 400
    PixelsPerInch = 96
  end
end
