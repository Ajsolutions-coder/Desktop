unit UManProdTabelaServ;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask,
  JvExMask, JvToolEdit, cxDBEdit;

type
  TFrmManProdTabelaServ = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPTS_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpServico: TGroupBox;
    lbl40: TLabel;
    lbl3: TLabel;
    lbl7: TLabel;
    dbedtPTS_TIPO_SERVICO: TJvDBComboEdit;
    edtDescricaoTipoServ: TcxTextEdit;
    dbedtPTS_VALOR: TJvDBCalcEdit;
    Label1: TLabel;
    dbedtPTS_SEQUENCIA: TcxDBTextEdit;
    btnAlterarTipoServ: TSpeedButton;
    btnIncluirtipoServ: TSpeedButton;
    procedure dbedtPTS_TIPO_SERVICOExit(Sender: TObject);
    procedure dbedtPTS_TIPO_SERVICOButtonClick(Sender: TObject);
    procedure dbedtPTS_TIPO_SERVICOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirtipoServClick(Sender: TObject);
    procedure btnAlterarTipoServClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosTipoServ();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManProdTabelaServ: TFrmManProdTabelaServ;

implementation

{$R *.dfm}

uses UDMProduto, UClassTipoServico, UClassGlobal, UntPesquisar, UDMTipoServico,
  UClassProduto, UManTipoServico;

{ TFrmManProdTabelaServ }

procedure TFrmManProdTabelaServ.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosTipoServ;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
    if (Acao = 'I') or (Acao = 'A') then
      dbedtPTS_TIPO_SERVICO.SetFocus;
  end
end;

procedure TFrmManProdTabelaServ.btnAlterarTipoServClick(Sender: TObject);
var
  vAberturaTipoServ: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMProduto.fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO.AsInteger > 0))then
    Exit;
  vAberturaTipoServ.pInteger01 := DMProduto.fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO.AsInteger;
  try
    FrmManTipoServico := TFrmManTipoServico.Create(Self, 'A', vAberturaTipoServ);
    FrmManTipoServico.ShowModal;
  finally
    FrmManTipoServico.Release;
    dbedtPTS_TIPO_SERVICO.SetFocus;
  end;
end;

procedure TFrmManProdTabelaServ.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Tabela Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroTabelaServ('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_UNIDADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdTabelaServ.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Tabela de Serviço do produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroTabelaServ('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PROD_TABELA_SERV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdTabelaServ.btnIncluirtipoServClick(Sender: TObject);
var
  vAberturaTipoServ: TParametro;
begin
  inherited;
  vAberturaTipoServ.pInteger01 := 0;
  try
    FrmManTipoServico := TFrmManTipoServico.Create(Self, 'I', vAberturaTipoServ);
    FrmManTipoServico.ShowModal;
  finally
    FrmManTipoServico.Release;
    dbedtPTS_TIPO_SERVICO.SetFocus;
  end;
end;

procedure TFrmManProdTabelaServ.CarregarDadosTipoServ;
var
  vTipoServico: TTipoServico;
begin
  edtDescricaoTipoServ.Clear;
  if (dbedtPTS_TIPO_SERVICO.Text = EmptyStr) then
    Exit;
  vTipoServico := UClassTipoServico.RetornaDadosTipoServico(DMProduto.fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A')then
    begin
      if (vTipoServico.TpsID = 0) then
      begin
        DMProduto.fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO.Clear;
        dbedtPTS_TIPO_SERVICO.SetFocus;
        raise Exception.Create('Tipo Serviço informado não cadastrado');
      end;
    end;
    edtDescricaoTipoServ.Text := vTipoServico.TpsDescricao;
  finally
    FreeAndNil(vTipoServico);
  end;
end;

procedure TFrmManProdTabelaServ.dbedtPTS_TIPO_SERVICOButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTipoServico.RetornarQueryPesquisa(), 600, 500);
  FrmPesquisar.Caption := Self.Caption + 'Tipo Serviço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMProduto.fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO.AsInteger := DMTipoServico.fdqryPESQUISA_TIPO_SERVICOTPS_ID.AsInteger;
      CarregarDadosTipoServ;
    end;
  finally
    FrmPesquisar.Release;
    UClassTipoServico.FecharQueryPesquisa;
  end;
end;

procedure TFrmManProdTabelaServ.dbedtPTS_TIPO_SERVICOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTipoServ;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdTabelaServ.dbedtPTS_TIPO_SERVICOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtPTS_TIPO_SERVICO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtPTS_TIPO_SERVICOButtonClick(Sender);
end;

procedure TFrmManProdTabelaServ.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroTabelaServ(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PROD_TABELA_SERVPTS_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMProduto.fdqryTB_PROD_TABELA_SERVPTS_PRODUTO.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_UNIDADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdTabelaServ.ValidarCampos(var mensagem: string): Boolean;
var
  vSequencia: Integer;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO SERVIÇO', DMProduto.fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPTS_TIPO_SERVICO.SetFocus;
    Result := False;
    Exit;
  end;
  vSequencia := UClassProduto.VerificarExistenciaTipoServico(DMProduto.fdqryTB_PROD_TABELA_SERVPTS_PRODUTO.AsInteger,
                                                             DMProduto.fdqryTB_PROD_TABELA_SERVPTS_TIPO_SERVICO.AsInteger,
                                                             DMProduto.fdqryTB_PROD_TABELA_SERVPTS_SEQUENCIA.AsInteger,
                                                             DMProduto.fdtrnsProduto);
  if (vSequencia > 0) then
  begin
    mensagem := 'Tipo de Serviço já informado no produto na sequencia : ' + IntToStr(vSequencia)+ '! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPTS_TIPO_SERVICO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
