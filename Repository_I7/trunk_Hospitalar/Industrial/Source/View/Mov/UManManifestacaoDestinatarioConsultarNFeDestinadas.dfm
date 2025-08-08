inherited FrmManManifestacaoDestinatarioConsNFe: TFrmManManifestacaoDestinatarioConsNFe
  Caption = 'Manifesta'#231#227'o do Destinat'#225'rio - Consultar NF-e Destinada'
  ClientHeight = 342
  ClientWidth = 593
  ExplicitWidth = 599
  ExplicitHeight = 371
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 296
    Width = 593
    inherited btnFechar: TBitBtn
      Left = 461
    end
    inherited btnCancelar: TBitBtn
      Left = 333
      ExplicitLeft = 333
    end
    inherited btnConfirmar: TBitBtn
      Left = 460
    end
  end
  inherited pnlDados: TPanel
    Width = 593
    Height = 296
    inherited pgcManutencao: TPageControl
      Width = 589
      Height = 292
      ExplicitWidth = 651
      ExplicitHeight = 414
      inherited tsDadosPrincipais: TTabSheet
        Caption = 'Consultar NF-e Destidnadas'
        ParentFont = False
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 621
        ExplicitHeight = 362
        inherited pnlDadosPrincipais: TPanel
          Width = 581
          Height = 264
          Padding.Left = 3
          Padding.Top = 3
          Padding.Right = 3
          Padding.Bottom = 3
          ParentFont = False
          object grp1: TGroupBox
            Left = 5
            Top = 5
            Width = 571
            Height = 94
            Align = alTop
            Caption = '| Indicador de Notas Fiscais|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 0
            ExplicitLeft = 16
            ExplicitTop = 15
            ExplicitWidth = 577
            object rg1: TRadioGroup
              Left = 5
              Top = 15
              Width = 561
              Height = 74
              Align = alClient
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemIndex = 0
              Items.Strings = (
                'Todas as NF'#39'es'
                
                  'Somente as NF'#39'es que n'#227'o tiveram Manifesta'#231#227'o Final do Destinat'#225 +
                  'rio'
                
                  'Somente as NF'#39'es que n'#227'o tiveram Manifesta'#231#227'o Final do Destinat'#225 +
                  'rio e sem Ci'#234'ncia da Emiss'#227'o')
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = -15
              ExplicitTop = 24
              ExplicitWidth = 592
              ExplicitHeight = 81
            end
          end
          object grp2: TGroupBox
            Left = 5
            Top = 99
            Width = 571
            Height = 74
            Align = alTop
            Caption = '| Indicador do Emissor das Notas Fiscais|'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            Padding.Left = 3
            Padding.Right = 3
            Padding.Bottom = 3
            ParentFont = False
            TabOrder = 1
            ExplicitLeft = 16
            ExplicitTop = 115
            ExplicitWidth = 577
            object rg2: TRadioGroup
              Left = 5
              Top = 15
              Width = 561
              Height = 54
              Align = alClient
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ItemIndex = 0
              Items.Strings = (
                'Todas os Emitentes / Remetentes'
                
                  'Somente as NF'#39'es emitidas por emissores / remetentes que n'#227'o ten' +
                  'ham a mesma raiz do CNPJ do destinat'#225'rio')
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 567
              ExplicitHeight = 74
            end
          end
          object grp3: TGroupBox
            Left = 5
            Top = 173
            Width = 571
            Height = 86
            Align = alClient
            Caption = '| Formas de Pesquisa|'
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
            ExplicitLeft = 16
            ExplicitTop = 215
            ExplicitWidth = 577
            ExplicitHeight = 94
            object rg3: TRadioGroup
              Left = 5
              Top = 15
              Width = 561
              Height = 66
              Align = alClient
              Color = clBtnFace
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ItemIndex = 0
              Items.Strings = (
                'Pesquisar a partir do '#250'ltima nota consultada'
                
                  'Pesquisar todas as notas recepcionadas pela SEFAZ nos '#250'ltimos 15' +
                  ' dias')
              ParentColor = False
              ParentFont = False
              TabOrder = 0
              ExplicitWidth = 567
              ExplicitHeight = 74
            end
          end
        end
      end
    end
  end
  inherited ACBrEnterTab: TACBrEnterTab
    Top = 376
  end
  inherited cxstylrpstryCores: TcxStyleRepository
    PixelsPerInch = 96
  end
end
