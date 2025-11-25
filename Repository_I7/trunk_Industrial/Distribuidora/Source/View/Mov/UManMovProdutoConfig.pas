unit UManMovProdutoConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManMovProdutoConfig = class(TFrmManPadrao)
    pnlConfig1: TPanel;
    grpMostrar: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    dbcbbMVPC_QUAL_PRECO: TJvDBComboBox;
    dbcbbMVPC_VALIDAR_ESTOQUE: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManMovProdutoConfig: TfrmManMovProdutoConfig;

implementation

uses
  UDMMovProduto, UClassMovimentoProduto, UClassGlobal;

{$R *.dfm}

procedure TfrmManMovProdutoConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassMovimentoProduto.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PROD_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManMovProdutoConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassMovimentoProduto.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PROD_CONF), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManMovProdutoConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassMovimentoProduto.IniciarCadastroConf();
    dbcbbMVPC_QUAL_PRECO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PROD_CONF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
