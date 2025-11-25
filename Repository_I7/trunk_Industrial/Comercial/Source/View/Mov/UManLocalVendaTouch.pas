unit UManLocalVendaTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmManLocalVendaTouch = class(TFrmManPadrao)
    btnViagem: TBitBtn;
    btnBalcão: TBitBtn;
    procedure btnViagemClick(Sender: TObject);
    procedure btnBalcãoClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManLocalVendaTouch: TfrmManLocalVendaTouch;

implementation

uses
  UClassOrcamento, UDMOrcamento;

{$R *.dfm}

procedure TfrmManLocalVendaTouch.btnBalcãoClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AlterarLocalPedidoProduto(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                            'B');
  btnConfirmarClick(Sender);
end;

procedure TfrmManLocalVendaTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManLocalVendaTouch.btnViagemClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AlterarLocalPedidoProduto(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                            'V');
  btnConfirmarClick(Sender);
end;

end.
