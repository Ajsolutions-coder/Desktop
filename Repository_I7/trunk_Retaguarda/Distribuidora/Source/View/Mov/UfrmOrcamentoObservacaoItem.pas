unit UfrmOrcamentoObservacaoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, Vcl.DBCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMemo, cxDBEdit;

type
  TFrmManOrcamentoObservacaoItem = class(TFrmManPadrao)
    mmoObsItem: TMemo;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManOrcamentoObservacaoItem: TFrmManOrcamentoObservacaoItem;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassProduto, UManOrcamento;

procedure TFrmManOrcamentoObservacaoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrNo;
end;

procedure TFrmManOrcamentoObservacaoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  FrmManOrcamento.ParametroAbertura.pString01 := FrmManOrcamentoObservacaoItem.mmoObsItem.Text;
  ModalResult := mrOk;
end;

procedure TFrmManOrcamentoObservacaoItem.FormShow(Sender: TObject);
begin
  inherited;
  pnlDados.Enabled := True;
  mmoObsItem.Clear;
  mmoObsItem.SetFocus;
end;

end.
