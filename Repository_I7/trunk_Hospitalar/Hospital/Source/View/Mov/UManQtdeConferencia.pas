unit UManQtdeConferencia;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmManQtdeConferencia = class(TFrmManPadrao)
    Panel1: TPanel;
    pnlFoto: TPanel;
    pnlBotoes: TPanel;
    btnDiminui5: TBitBtn;
    btnDiminui3: TBitBtn;
    btnDiminui1: TBitBtn;
    lblDescricao: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnDiminui5Click(Sender: TObject);
    procedure btnDiminui3Click(Sender: TObject);
    procedure btnDiminui1Click(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AtualizaQuantidade(pQtde: Currency);
  public
    { Public declarations }
  end;

var
  frmManQtdeConferencia: TfrmManQtdeConferencia;
  vQtde: Currency;

implementation

uses
  UDMRecepcaoPedido, UClassRecepcaoPedido;

{$R *.dfm}

procedure TfrmManQtdeConferencia.AtualizaQuantidade(pQtde: Currency);
begin
  lblDescricao.Caption := DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDAREPI_PRODUTO.AsString +
                          sLineBreak +
                          DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDAPRD_DESCRICAO.AsString +
                          sLineBreak +
                          'Qtde: ' + FormatCurr('###0', pQtde);
  lblDescricao.Refresh;
end;

procedure TfrmManQtdeConferencia.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManQtdeConferencia.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  UClassRecepcaoPedido.AtualizaConferenciaItem(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger,
                                               DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger,
                                               DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDAREPI_PRODUTO.AsInteger,
                                               vQtde,
                                               DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDAREPI_QUANTIDADE.AsInteger,
                                               DMRecepcaoPedido.fdtrnsRecepcaoPedido);
  if (DMRecepcaoPedido.fdtrnsRecepcaoPedido.Active) then
    DMRecepcaoPedido.fdtrnsRecepcaoPedido.CommitRetaining;

  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_ITEM.Refresh;
  DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDA.Refresh;
  Self.Close;
end;

procedure TfrmManQtdeConferencia.btnDiminui1Click(Sender: TObject);
begin
  inherited;
  if (vQtde >= 1) then
  begin
    vQtde := vQtde - 1;
    AtualizaQuantidade(vQtde);
  end;
end;

procedure TfrmManQtdeConferencia.btnDiminui3Click(Sender: TObject);
begin
  inherited;
  if (vQtde >= 3) then
  begin
    vQtde := vQtde - 3;
    AtualizaQuantidade(vQtde);
  end;
end;

procedure TfrmManQtdeConferencia.btnDiminui5Click(Sender: TObject);
begin
  inherited;
  if (vQtde >= 5) then
  begin
    vQtde := vQtde - 5;
    AtualizaQuantidade(vQtde);
  end;
end;

procedure TfrmManQtdeConferencia.FormShow(Sender: TObject);
begin
  inherited;
  vQtde := DMRecepcaoPedido.fdqryLISTA_PEDIDO_CONFERIDAREPI_QTDE_VENDIDA.AsCurrency;
  AtualizaQuantidade(vQtde);
end;

end.
