unit UManVendedorTabelaServ;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, JvBaseEdits,
  JvDBControls, cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  Vcl.Buttons, cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons;

type
  TfrmManVendedorTabelaServ = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtVTS_VENDEDOR: TcxDBTextEdit;
    dbedtVDR_RSOCIAL_NOME: TcxDBTextEdit;
    grpServico: TGroupBox;
    lbl40: TLabel;
    lbl3: TLabel;
    lbl7: TLabel;
    lbl4: TLabel;
    btnAlterarTipoServ: TSpeedButton;
    btnIncluirtipoServ: TSpeedButton;
    dbedtVTS_TIPO_SERVICO: TJvDBComboEdit;
    edtDescricaoTipoServ: TcxTextEdit;
    dbedtVTS_VALOR: TJvDBCalcEdit;
    dbedtVTS_SEQUENCIA: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnAlterarTipoServClick(Sender: TObject);
    procedure btnIncluirtipoServClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtVTS_TIPO_SERVICOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtVTS_TIPO_SERVICOButtonClick(Sender: TObject);
    procedure dbedtVTS_TIPO_SERVICOExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosTipoServ();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: string);

  public
    { Public declarations }
  end;

var
  frmManVendedorTabelaServ: TfrmManVendedorTabelaServ;

implementation

{$R *.dfm}

uses UClassGlobal, UClassVendedor, UDMVendedor, UClassTipoServico,
  UManTipoServico, UntPesquisar, UDMTipoServico;

procedure TfrmManVendedorTabelaServ.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosTipoServ;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
    if (Acao = 'I') or (Acao = 'A') then
      dbedtVTS_TIPO_SERVICO.SetFocus;
  end
end;

procedure TfrmManVendedorTabelaServ.btnAlterarTipoServClick(Sender: TObject);
var
  vAberturaTipoServ: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO.AsInteger > 0))then
    Exit;
  vAberturaTipoServ.pInteger01 := DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO.AsInteger;
  try
    FrmManTipoServico := TFrmManTipoServico.Create(Self, 'A', vAberturaTipoServ);
    FrmManTipoServico.ShowModal;
  finally
    FrmManTipoServico.Release;
    dbedtVTS_TIPO_SERVICO.SetFocus;
  end;
end;

procedure TfrmManVendedorTabelaServ.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Tabela Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassVendedor.FinalizarCadastroTabelaServ('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VEND_TABELA_SERV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVendedorTabelaServ.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Tabela de Serviço do Vendedor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassVendedor.FinalizarCadastroTabelaServ('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManVendedorTabelaServ.btnIncluirtipoServClick(Sender: TObject);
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
    dbedtVTS_TIPO_SERVICO.SetFocus;
  end;
end;

procedure TfrmManVendedorTabelaServ.CarregarDadosTipoServ;
var
  vTipoServico: TTipoServico;
begin
  edtDescricaoTipoServ.Clear;
  if (dbedtVTS_TIPO_SERVICO.Text = EmptyStr) then
    Exit;
  vTipoServico := UClassTipoServico.RetornaDadosTipoServico(DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A')then
    begin
      if (vTipoServico.TpsID = 0) then
      begin
        DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO.Clear;
        dbedtVTS_TIPO_SERVICO.SetFocus;
        raise Exception.Create('Tipo Serviço informado não cadastrado');
      end;
    end;
    edtDescricaoTipoServ.Text := vTipoServico.TpsDescricao;
  finally
    FreeAndNil(vTipoServico);
  end;
end;

procedure TfrmManVendedorTabelaServ.dbedtVTS_TIPO_SERVICOButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTipoServico.RetornarQueryPesquisa(), 600, 500);
  FrmPesquisar.Caption := Self.Caption + 'Tipo Serviço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO.AsInteger := DMTipoServico.fdqryPESQUISA_TIPO_SERVICOTPS_ID.AsInteger;
      CarregarDadosTipoServ;
    end;
  finally
    FrmPesquisar.Release;
    UClassTipoServico.FecharQueryPesquisa;
  end;
end;

procedure TfrmManVendedorTabelaServ.dbedtVTS_TIPO_SERVICOExit(Sender: TObject);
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

procedure TfrmManVendedorTabelaServ.dbedtVTS_TIPO_SERVICOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtVTS_TIPO_SERVICO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtVTS_TIPO_SERVICOButtonClick(Sender);
end;

procedure TfrmManVendedorTabelaServ.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassVendedor.IniciarCadastroTabelaServ(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_ID.AsInteger;
    ParametroAbertura.pInteger02 := DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_VENDEDOR.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMVendedor.fdqryTB_VEND_TABELA_SERV), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManVendedorTabelaServ.ValidarCampos(var mensagem: string): Boolean;
var
  vSequencia: Integer;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO SERVIÇO', DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVTS_TIPO_SERVICO.SetFocus;
    Result := False;
    Exit;
  end;
  vSequencia := UClassVendedor.VerificarExistenciaTipoServico(DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_VENDEDOR.AsInteger,
                                                             DMVendedor.fdqryTB_VEND_TABELA_SERVVTS_TIPO_SERVICO.AsInteger,
                                                             DMVendedor.fdtrnsVendedor);
  if (vSequencia > 0) then
  begin
    mensagem := 'Tipo de Serviço já informado no Vendedor na sequencia : ' + IntToStr(vSequencia)+ '! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtVTS_TIPO_SERVICO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
