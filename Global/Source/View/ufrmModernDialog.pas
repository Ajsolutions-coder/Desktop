unit ufrmModernDialog;

{
  Modal customizado integrado com VCL Styles.

  USO BASICO (tudo via variavel):

    var
      vMsg    : string;
      vTipo   : TModernDialogType;
      vBtns   : TModernDialogButtons;
      vResult : TModalResult;
    begin
      vMsg  := 'Deseja realmente excluir?';
      vTipo := mdtQuestion;
      vBtns := mdbYesNo;

      vResult := TfrmModernDialog.Show(vMsg, vTipo, vBtns);

      if vResult = mrYes then
        // ...
    end;


  TIPOS DE MENSAGEM (icone):
    mdtInfo     - circulo azul com "i"  (informacao)
    mdtSuccess  - circulo verde com check (sucesso)
    mdtWarning  - circulo laranja com "!" (aviso/atencao)
    mdtError    - circulo vermelho com X (erro)
    mdtQuestion - circulo cinza com "?" (pergunta)

  COMBINACOES DE BOTOES:
    mdbOK           - so [OK]              -> retorna mrOk
    mdbOKCancel     - [OK] [Cancelar]      -> mrOk | mrCancel
    mdbYesNo        - [Sim] [Nao]          -> mrYes | mrNo
    mdbYesNoCancel  - [Sim] [Nao] [Cancel] -> mrYes | mrNo | mrCancel
}

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  System.UITypes, System.Math, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Themes;

type
  TModernDialogType    = (mdtInfo, mdtSuccess, mdtWarning, mdtError, mdtQuestion);
  TModernDialogButtons = (mdbOK, mdbOKCancel, mdbYesNo, mdbYesNoCancel);

  TfrmModernDialog = class(TForm)
    pbIcon: TPaintBox;
    lblMessage: TLabel;
    btn1: TButton;
    btn2: TButton;
    btn3: TButton;
    procedure pbIconPaint(Sender: TObject);
  private
    FDialogType: TModernDialogType;
    function GetIconColor: TColor;
    function GetBackgroundColor: TColor;
    procedure DrawInfoIcon(Canvas: TCanvas; const R: TRect; Color: TColor);
    procedure DrawSuccessIcon(Canvas: TCanvas; const R: TRect; Color: TColor);
    procedure DrawWarningIcon(Canvas: TCanvas; const R: TRect; Color: TColor);
    procedure DrawErrorIcon(Canvas: TCanvas; const R: TRect; Color: TColor);
    procedure DrawQuestionIcon(Canvas: TCanvas; const R: TRect; Color: TColor);
    procedure ConfigureDialog(AType: TModernDialogType; const AMessage: string;
      AButtons: TModernDialogButtons);
    procedure CenterButtons(AVisibleCount: Integer);
  public
    class function Show(const AMessage: string;
      AType: TModernDialogType = mdtInfo;
      AButtons: TModernDialogButtons = mdbOK): TModalResult;
  end;

implementation

{$R *.dfm}

const
  BTN_WIDTH = 95;
  BTN_GAP   = 10;

{ TfrmModernDialog }

procedure TfrmModernDialog.ConfigureDialog(AType: TModernDialogType;
  const AMessage: string; AButtons: TModernDialogButtons);
var
  vVisibleCount: Integer;
begin
  FDialogType := AType;
  lblMessage.Caption := AMessage;

  // Caption da janela conforme o tipo
  case AType of
    mdtInfo:     Caption := 'Informação';
    mdtSuccess:  Caption := 'Sucesso';
    mdtWarning:  Caption := 'Atenção';
    mdtError:    Caption := 'Erro';
    mdtQuestion: Caption := 'Confirmação';
  end;

  // Reset visibilidade
  btn1.Visible := False;
  btn2.Visible := False;
  btn3.Visible := False;

  // Configuracao dos botoes conforme parametro
  case AButtons of
    mdbOK:
      begin
        btn1.Caption     := 'OK';
        btn1.ModalResult := mrOk;
        btn1.Default     := True;
        btn1.Cancel      := True;
        btn1.Visible     := True;
        vVisibleCount := 1;
      end;

    mdbOKCancel:
      begin
        btn1.Caption     := 'OK';
        btn1.ModalResult := mrOk;
        btn1.Default     := True;
        btn1.Cancel      := False;
        btn1.Visible     := True;

        btn2.Caption     := 'Cancelar';
        btn2.ModalResult := mrCancel;
        btn2.Default     := False;
        btn2.Cancel      := True;
        btn2.Visible     := True;

        vVisibleCount := 2;
      end;

    mdbYesNo:
      begin
        btn1.Caption     := 'Sim';
        btn1.ModalResult := mrYes;
        btn1.Default     := True;
        btn1.Cancel      := False;
        btn1.Visible     := True;

        btn2.Caption     := 'Não';
        btn2.ModalResult := mrNo;
        btn2.Default     := False;
        btn2.Cancel      := True;
        btn2.Visible     := True;

        vVisibleCount := 2;
      end;

    mdbYesNoCancel:
      begin
        btn1.Caption     := 'Sim';
        btn1.ModalResult := mrYes;
        btn1.Default     := True;
        btn1.Cancel      := False;
        btn1.Visible     := True;

        btn2.Caption     := 'Não';
        btn2.ModalResult := mrNo;
        btn2.Default     := False;
        btn2.Cancel      := False;
        btn2.Visible     := True;

        btn3.Caption     := 'Cancelar';
        btn3.ModalResult := mrCancel;
        btn3.Default     := False;
        btn3.Cancel      := True;
        btn3.Visible     := True;

        vVisibleCount := 3;
      end;
  else
    vVisibleCount := 1;
  end;

  CenterButtons(vVisibleCount);
end;

procedure TfrmModernDialog.CenterButtons(AVisibleCount: Integer);
var
  vTotalWidth, vStartLeft: Integer;
begin
  // Calcula largura total ocupada pelos botoes visiveis e centraliza
  vTotalWidth := (BTN_WIDTH * AVisibleCount) + (BTN_GAP * (AVisibleCount - 1));
  vStartLeft  := (ClientWidth - vTotalWidth) div 2;

  case AVisibleCount of
    1:
      begin
        btn1.Left := vStartLeft;
      end;
    2:
      begin
        btn1.Left := vStartLeft;
        btn2.Left := vStartLeft + BTN_WIDTH + BTN_GAP;
      end;
    3:
      begin
        btn1.Left := vStartLeft;
        btn2.Left := vStartLeft + BTN_WIDTH + BTN_GAP;
        btn3.Left := vStartLeft + (BTN_WIDTH + BTN_GAP) * 2;
      end;
  end;
end;

function TfrmModernDialog.GetBackgroundColor: TColor;
begin
  if TStyleManager.IsCustomStyleActive then
    Result := TStyleManager.ActiveStyle.GetStyleColor(scWindow)
  else
    Result := clBtnFace;
end;

function TfrmModernDialog.GetIconColor: TColor;
begin
  case FDialogType of
    mdtInfo:     Result := $00F5AE3D; // azul
    mdtSuccess:  Result := $0050B973; // verde
    mdtWarning:  Result := $002FA8E8; // laranja
    mdtError:    Result := $005454E5; // vermelho
    mdtQuestion: Result := $00B0B0B0; // cinza
  else
    Result := $00F5AE3D;
  end;
end;

procedure TfrmModernDialog.pbIconPaint(Sender: TObject);
var
  R: TRect;
  IconColor: TColor;
begin
  R := pbIcon.ClientRect;
  IconColor := GetIconColor;

  pbIcon.Canvas.Brush.Color := GetBackgroundColor;
  pbIcon.Canvas.FillRect(R);

  case FDialogType of
    mdtInfo:     DrawInfoIcon(pbIcon.Canvas, R, IconColor);
    mdtSuccess:  DrawSuccessIcon(pbIcon.Canvas, R, IconColor);
    mdtWarning:  DrawWarningIcon(pbIcon.Canvas, R, IconColor);
    mdtError:    DrawErrorIcon(pbIcon.Canvas, R, IconColor);
    mdtQuestion: DrawQuestionIcon(pbIcon.Canvas, R, IconColor);
  end;
end;

procedure TfrmModernDialog.DrawInfoIcon(Canvas: TCanvas; const R: TRect;
  Color: TColor);
var
  CX, CY, Rad: Integer;
begin
  CX := (R.Left + R.Right) div 2;
  CY := (R.Top + R.Bottom) div 2;
  Rad := Min(R.Width, R.Height) div 2 - 2;

  Canvas.Pen.Color   := Color;
  Canvas.Pen.Width   := 3;
  Canvas.Brush.Style := bsClear;
  Canvas.Ellipse(CX - Rad, CY - Rad, CX + Rad, CY + Rad);

  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := Color;
  Canvas.Pen.Style   := psClear;
  Canvas.Ellipse(CX - 3, CY - 16, CX + 3, CY - 10); // pingo
  Canvas.Rectangle(CX - 2, CY - 5, CX + 3, CY + 15); // corpo
  Canvas.Pen.Style := psSolid;
end;

procedure TfrmModernDialog.DrawSuccessIcon(Canvas: TCanvas; const R: TRect;
  Color: TColor);
var
  CX, CY, Rad: Integer;
begin
  CX := (R.Left + R.Right) div 2;
  CY := (R.Top + R.Bottom) div 2;
  Rad := Min(R.Width, R.Height) div 2 - 2;

  Canvas.Pen.Color   := Color;
  Canvas.Pen.Width   := 3;
  Canvas.Brush.Style := bsClear;
  Canvas.Ellipse(CX - Rad, CY - Rad, CX + Rad, CY + Rad);

  Canvas.Pen.Width := 4;
  Canvas.MoveTo(CX - 12, CY + 2);
  Canvas.LineTo(CX - 3, CY + 11);
  Canvas.LineTo(CX + 13, CY - 8);
end;

procedure TfrmModernDialog.DrawWarningIcon(Canvas: TCanvas; const R: TRect;
  Color: TColor);
var
  CX, CY, Rad: Integer;
begin
  CX := (R.Left + R.Right) div 2;
  CY := (R.Top + R.Bottom) div 2;
  Rad := Min(R.Width, R.Height) div 2 - 2;

  Canvas.Pen.Color   := Color;
  Canvas.Pen.Width   := 3;
  Canvas.Brush.Style := bsClear;
  Canvas.Ellipse(CX - Rad, CY - Rad, CX + Rad, CY + Rad);

  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := Color;
  Canvas.Pen.Style   := psClear;
  Canvas.Rectangle(CX - 2, CY - 16, CX + 3, CY + 6);
  Canvas.Ellipse(CX - 3, CY + 10, CX + 3, CY + 16);
  Canvas.Pen.Style := psSolid;
end;

procedure TfrmModernDialog.DrawErrorIcon(Canvas: TCanvas; const R: TRect;
  Color: TColor);
var
  CX, CY, Rad: Integer;
begin
  CX := (R.Left + R.Right) div 2;
  CY := (R.Top + R.Bottom) div 2;
  Rad := Min(R.Width, R.Height) div 2 - 2;

  Canvas.Pen.Color   := Color;
  Canvas.Pen.Width   := 3;
  Canvas.Brush.Style := bsClear;
  Canvas.Ellipse(CX - Rad, CY - Rad, CX + Rad, CY + Rad);

  Canvas.Pen.Width := 4;
  Canvas.MoveTo(CX - 10, CY - 10);
  Canvas.LineTo(CX + 10, CY + 10);
  Canvas.MoveTo(CX + 10, CY - 10);
  Canvas.LineTo(CX - 10, CY + 10);
end;

procedure TfrmModernDialog.DrawQuestionIcon(Canvas: TCanvas; const R: TRect;
  Color: TColor);
var
  CX, CY, Rad: Integer;
begin
  CX := (R.Left + R.Right) div 2;
  CY := (R.Top + R.Bottom) div 2;
  Rad := Min(R.Width, R.Height) div 2 - 2;

  Canvas.Pen.Color   := Color;
  Canvas.Pen.Width   := 3;
  Canvas.Brush.Style := bsClear;
  Canvas.Ellipse(CX - Rad, CY - Rad, CX + Rad, CY + Rad);

  Canvas.Font.Name   := 'Segoe UI';
  Canvas.Font.Size   := 22;
  Canvas.Font.Style  := [fsBold];
  Canvas.Font.Color  := Color;
  Canvas.Brush.Style := bsClear;
  Canvas.TextOut(CX - 8, CY - 18, '?');
end;

// ============================================================
// Metodo principal
// ============================================================

class function TfrmModernDialog.Show(const AMessage: string;
  AType: TModernDialogType; AButtons: TModernDialogButtons): TModalResult;
var
  Dlg: TfrmModernDialog;
begin
  Dlg := TfrmModernDialog.Create(nil);
  try
    Dlg.ConfigureDialog(AType, AMessage, AButtons);
    Result := Dlg.ShowModal;
  finally
    Dlg.Free;
  end;
end;

end.
