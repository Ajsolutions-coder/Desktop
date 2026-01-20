inherited FrmManConsultaProduto: TFrmManConsultaProduto
  Caption = 'Consulta de Produtos.'
  ClientHeight = 336
  ClientWidth = 906
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 922
  ExplicitHeight = 375
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 276
    Width = 906
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 276
    ExplicitWidth = 906
    inherited btnCancelar: TcxButton
      Left = 601
      Enabled = False
      LookAndFeel.SkinName = ''
      Visible = False
      ExplicitLeft = 601
    end
    inherited btnConfirmar: TcxButton
      Left = 702
      LookAndFeel.SkinName = ''
      ExplicitLeft = 702
    end
    inherited btnFechar: TcxButton
      Left = 803
      LookAndFeel.SkinName = ''
      ExplicitLeft = 803
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 906
    Height = 276
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 906
    ExplicitHeight = 276
    inherited pgcManutencao: TPageControl
      Width = 902
      Height = 272
      ExplicitWidth = 902
      ExplicitHeight = 272
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 894
        ExplicitHeight = 244
        inherited pnlDadosPrincipais: TPanel
          Width = 894
          Height = 244
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 894
          ExplicitHeight = 244
          object Label7: TLabel
            Left = 14
            Top = 8
            Width = 325
            Height = 18
            Caption = 'Insira o c'#243'digo para a busca [F4 - Abrir consulta] '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -15
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
          end
          object gpbInformacoesProduto: TGroupBox
            Left = 14
            Top = 104
            Width = 867
            Height = 145
            Caption = '| Dados do Produto |'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object Label4: TLabel
              Left = 11
              Top = 16
              Width = 43
              Height = 18
              Caption = 'C'#243'digo'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label19: TLabel
              Left = 156
              Top = 16
              Width = 138
              Height = 18
              Caption = 'Descri'#231#227'o do Produto'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label2: TLabel
              Left = 11
              Top = 79
              Width = 111
              Height = 18
              Caption = 'C'#243'digo de Barras'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label3: TLabel
              Left = 211
              Top = 79
              Width = 40
              Height = 18
              Caption = 'Marca'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label1: TLabel
              Left = 440
              Top = 79
              Width = 41
              Height = 18
              Caption = 'Status'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label5: TLabel
              Left = 548
              Top = 79
              Width = 137
              Height = 18
              Caption = 'Pre'#231'o de Venda (R$)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 711
              Top = 79
              Width = 52
              Height = 18
              Caption = 'Estoque'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -15
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object edtCodProduto: TcxTextEdit
              Left = 11
              Top = 40
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 0
              Width = 139
            end
            object edtNomeProduto: TcxTextEdit
              Left = 156
              Top = 40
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
              TabOrder = 1
              Width = 704
            end
            object edtCodBarras: TcxTextEdit
              Left = 11
              Top = 103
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
              Width = 194
            end
            object edtMarca: TcxTextEdit
              Left = 211
              Top = 103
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
              TabOrder = 3
              Width = 223
            end
            object edtStatus: TcxTextEdit
              Left = 440
              Top = 103
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 4
              Width = 102
            end
            object edtPrecoVenda: TcxTextEdit
              Left = 548
              Top = 103
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 5
              Width = 157
            end
            object edtEstoque: TcxTextEdit
              Left = 711
              Top = 103
              Enabled = False
              ParentFont = False
              Properties.Alignment.Horz = taCenter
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
              TabOrder = 6
              Width = 149
            end
          end
          object edtPesquisa: TEdit
            Left = 14
            Top = 32
            Width = 867
            Height = 53
            Alignment = taCenter
            CharCase = ecUpperCase
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -37
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            OnEnter = edtPesquisaEnter
            OnKeyDown = edtPesquisaKeyDown
            OnKeyPress = edtPesquisaKeyPress
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 352
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 56
    Top = 352
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    Left = 152
    Top = 352
    PixelsPerInch = 96
  end
end
