inherited frmManGradeRadio: TfrmManGradeRadio
  Caption = 'Grade da Programa'#231#227'o'
  ClientHeight = 635
  ClientWidth = 1502
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1518
  ExplicitHeight = 674
  TextHeight = 13
  inherited pnlControles: TPanel
    Top = 575
    Width = 1502
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 575
    ExplicitWidth = 1502
    inherited btnCancelar: TcxButton
      Left = 1298
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1298
    end
    inherited btnConfirmar: TcxButton
      Left = 1197
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1197
    end
    inherited btnFechar: TcxButton
      Left = 1399
      LookAndFeel.SkinName = ''
      ExplicitLeft = 1399
    end
    inherited btn1: TBitBtn
      DoubleBuffered = True
    end
  end
  inherited pnlDados: TPanel
    Width = 1502
    Height = 575
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 1502
    ExplicitHeight = 575
    inherited pgcManutencao: TPageControl
      Width = 1498
      Height = 571
      ExplicitWidth = 1498
      ExplicitHeight = 571
      inherited tsDadosPrincipais: TTabSheet
        ExplicitWidth = 1490
        ExplicitHeight = 543
        inherited pnlDadosPrincipais: TPanel
          Width = 1490
          Height = 543
          StyleElements = [seFont, seClient, seBorder]
          ExplicitWidth = 1490
          ExplicitHeight = 543
          object pnlTopo: TPanel
            Left = 2
            Top = 2
            Width = 1486
            Height = 151
            Align = alTop
            TabOrder = 0
            object imgApresentador: TcxDBImage
              Left = 141
              Top = 1
              Align = alLeft
              TabOrder = 0
              Height = 149
              Width = 140
            end
            object imgPrograma: TcxDBImage
              Left = 1
              Top = 1
              Align = alLeft
              TabOrder = 1
              Height = 149
              Width = 140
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
