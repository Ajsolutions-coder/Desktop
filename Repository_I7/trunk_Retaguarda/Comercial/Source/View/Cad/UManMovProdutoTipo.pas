unit UManMovProdutoTipo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit;

type
  TFrmManMovProdutoTipo = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtMVPT_DESCRICAO: TcxDBTextEdit;
    dbedtCFOPG_ID: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManMovProdutoTipo: TFrmManMovProdutoTipo;

implementation

{$R *.dfm}

uses UDMMovProdutoTipo, UClassMovProdutoTipo, UClassGlobal;

procedure TFrmManMovProdutoTipo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and not(MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Tipo de Movimento?', mtConfirmation, mbYesNo, 0) = mrYes)) then
      Exit;

    UClassMovProdutoTipo.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovProdutoTipo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and not(MessageDlg('Deseja excluir o Tipo de Movimento de Estoque?', mtConfirmation, mbYesNo, 0) = mrYes)) then
        Exit;
    UClassMovProdutoTipo.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovProdutoTipo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassMovProdutoTipo.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtCFOPG_ID.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProdutoTipo.fdqryTB_MOV_PRODUTO_TIPO), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManMovProdutoTipo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtMVPT_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtMVPT_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
