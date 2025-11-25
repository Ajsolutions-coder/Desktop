unit UfrmOrcamentoAjustaPrecoVendaItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalc;

type
  TFrmManOrcamentoAjustaPrecoVendaItem = class(TFrmManPadrao)
    edtValor: TcxCalcEdit;
    lblProduto: TLabel;
    lblPreco: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    vValor : Currency;
  end;

var
  FrmManOrcamentoAjustaPrecoVendaItem: TFrmManOrcamentoAjustaPrecoVendaItem;

implementation

{$R *.dfm}

uses UDMOrcamento;

procedure TFrmManOrcamentoAjustaPrecoVendaItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManOrcamentoAjustaPrecoVendaItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vValor := edtValor.Value;
  ModalResult := mrOk;
end;

procedure TFrmManOrcamentoAjustaPrecoVendaItem.FormShow(Sender: TObject);
begin
  inherited;
  vValor := 0;
  lblProduto.Caption := DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMPRD_DESCRICAO.AsString;
  lblPreco.Caption := FormatFloat(',0.00', DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_VALOR_UNITARIO.AsCurrency);
  edtValor.SetFocus;
end;

end.
