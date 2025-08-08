unit UFrmManOrdemProducaoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmManOrdemProducaoConf = class(TFrmManPadrao)
    pnlConfig1: TPanel;
    grpImpressaoConfig: TGroupBox;
    lbl5: TLabel;
    dbcbbOPC_FINALIZAR: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManOrdemProducaoConf: TfrmManOrdemProducaoConf;

implementation

uses
  UClassOrdemProducao, UDMOrdemProducao, UClassGlobal;

{$R *.dfm}

procedure TfrmManOrdemProducaoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração da Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassOrdemProducao.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrdemProducaoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração da Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassOrdemProducao.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManOrdemProducaoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemProducao.IniciarCadastroConf();
    dbcbbOPC_FINALIZAR.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO_CONF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
