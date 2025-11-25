inherited frmManMovProdutoConfig: TfrmManMovProdutoConfig
  Caption = 'Configura'#231#227'o Outras Movimenta'#231#245'es'
  ClientHeight = 161
  ClientWidth = 270
  ExplicitWidth = 276
  ExplicitHeight = 190
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 115
    Width = 270
    inherited btnFechar: TBitBtn
      Left = 137
    end
    inherited btnCancelar: TBitBtn
      Left = 12
    end
    inherited btnConfirmar: TBitBtn
      Left = 137
    end
  end
  inherited pnlDados: TPanel
    Width = 270
    Height = 115
    inherited pgcManutencao: TPageControl
      Width = 266
      Height = 111
      inherited tsDadosPrincipais: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 258
          Height = 83
          object pnlConfig1: TPanel
            Left = 2
            Top = 2
            Width = 254
            Height = 83
            Align = alTop
            Padding.Left = 3
            Padding.Top = 3
            Padding.Right = 3
            Padding.Bottom = 3
            TabOrder = 0
            ExplicitTop = 0
            ExplicitWidth = 617
            object grpMostrar: TGroupBox
              AlignWithMargins = True
              Left = 7
              Top = 7
              Width = 240
              Height = 69
              Align = alClient
              Caption = '| Configura'#231#227'o | '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 250
              object lbl11: TLabel
                Left = 10
                Top = 21
                Width = 57
                Height = 13
                Caption = 'Qual Pre'#231'o?'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object lbl12: TLabel
                Left = 118
                Top = 21
                Width = 79
                Height = 13
                Caption = 'Validar Estoque?'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clNavy
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                ParentFont = False
              end
              object dbcbbMVPC_QUAL_PRECO: TJvDBComboBox
                Left = 10
                Top = 37
                Width = 102
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'MVPC_QUAL_PRECO'
                DataSource = DMMovProduto.dsTB_MOV_PROD_CONF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'VENDA'
                  'CUSTO')
                ParentFont = False
                TabOrder = 0
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'V'
                  'C')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
              object dbcbbMVPC_VALIDAR_ESTOQUE: TJvDBComboBox
                Left = 118
                Top = 37
                Width = 79
                Height = 22
                Style = csOwnerDrawFixed
                DataField = 'MVPC_VALIDAR_ESTOQUE'
                DataSource = DMMovProduto.dsTB_MOV_PROD_CONF
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'Tahoma'
                Font.Style = []
                Items.Strings = (
                  'SIM'
                  'NAO')
                ParentFont = False
                TabOrder = 1
                UpdateFieldImmediatelly = True
                Values.Strings = (
                  'S'
                  'N')
                ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
                ListSettings.OutfilteredValueFont.Color = clRed
                ListSettings.OutfilteredValueFont.Height = -11
                ListSettings.OutfilteredValueFont.Name = 'Tahoma'
                ListSettings.OutfilteredValueFont.Style = []
              end
            end
          end
        end
      end
    end
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
