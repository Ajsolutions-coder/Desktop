unit UManPedidoCompraSit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxSpinEdit, cxTimeEdit, cxDBEdit,
  JvToolEdit, JvDBControls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.StdCtrls, Vcl.Mask, JvExMask, cxMemo,
  Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxButtons, Vcl.ComCtrls, Vcl.ExtCtrls, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxLayoutControl, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, dxSkinWXI, UParametro;

type
  TFrmManPedidoCompraSit = class(TFrmManPadrao)
    lbl1: TLabel;
    Label8: TLabel;
    btnAlterarColaborador: TSpeedButton;
    btnIncluirColaborador: TSpeedButton;
    Label10: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    btnIncluirSituacao: TSpeedButton;
    btnAlterarSituacao: TSpeedButton;
    Label18: TLabel;
    Label20: TLabel;
    Label17: TLabel;
    grpObservacao: TGroupBox;
    dbmmoPDCS_OBSERVACAO: TcxDBMemo;
    dbedtPDCS_SEQUENCIA: TcxDBTextEdit;
    dbedtPDCS_COLABORADOR: TJvDBComboEdit;
    dbcbbPDCS_COLABORADOR: TcxDBLookupComboBox;
    dbedtPDCS_SITUACAO: TJvDBComboEdit;
    dbcbbPDCS_SITUACAO: TcxDBLookupComboBox;
    dbedtPDCS_DATA: TJvDBDateEdit;
    dbtmrPDCS_HORA: TcxDBTimeEdit;
    edtCor: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure dbedtPDCS_SITUACAOButtonClick(Sender: TObject);
    procedure dbedtPDCS_SITUACAOExit(Sender: TObject);
    procedure dbedtPDCS_COLABORADORExit(Sender: TObject);
    procedure dbedtPDCS_COLABORADORButtonClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnIncluirSituacaoClick(Sender: TObject);
    procedure btnAlterarSituacaoClick(Sender: TObject);
    procedure btnIncluirColaboradorClick(Sender: TObject);
    procedure btnAlterarColaboradorClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosSituacao();
    procedure CarregarDadosColaborador();

  public
    { Public declarations }
    var
      vData: TDate;
      vHora: TTime;
  end;

var
  FrmManPedidoCompraSit: TFrmManPedidoCompraSit;

implementation

{$R *.dfm}

uses UDMPedidoCompra, UClassPedidoCompra, UClassGlobal, UClassPessoa, UPessoaModel,
  UClassSituacao, UntPesquisar, UDMSituacao, UDMColaborador, UManSituacao,
  UManPessoa;

procedure TFrmManPedidoCompraSit.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosSituacao;
    CarregarDadosColaborador;
    if (Acao = 'I') or (Acao = 'A') then
      dbedtPDCS_DATA.SetFocus;
  end;
end;

procedure TFrmManPedidoCompraSit.CarregarDadosSituacao;
var
  vSituacao: TSituacao;
begin
  if not(DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsInteger > 0) then
    Exit;
  vSituacao := UClassSituacao.RetornaDadosSituacao(DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsInteger);
  try
    if (Acao = 'I') then
    begin
      if (vSituacao.SitId = 0) then
      begin
        MessageDlg('Situação não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.Clear;
        dbedtPDCS_SITUACAO.SetFocus;
        Exit;
      end;
      if (vSituacao.SitStatus = 'I') then
      begin
        DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.Clear;
        dbcbbPDCS_SITUACAO.SetFocus;
        raise Exception.Create('Situação INATIVA não pode ser informada.');
      end;
    end;
    if (vSituacao.SitCor <> EmptyStr) then
      edtCor.StyleDisabled.Color := StringToColor(vSituacao.SitCor)
    else
      edtCor.StyleDisabled.Color := clNone;
  finally
    FreeAndNil(vSituacao);
  end;
end;

procedure TFrmManPedidoCompraSit.dbedtPDCS_COLABORADORButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMColaborador.fdqryPESQUISA_COLABORADOR, 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaboradores';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_PESSOA.AsString;
        CarregarDadosColaborador;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSit.dbedtPDCS_COLABORADORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosColaborador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSit.dbedtPDCS_SITUACAOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMSituacao.fdqryPESQUISA_SITUACAO, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Situação';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsInteger := DMSituacao.fdqryPESQUISA_SITUACAOSIT_ID.AsInteger;
        CarregarDadosSituacao;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PED_COMPRA_SIT), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSit.dbedtPDCS_SITUACAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSituacao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSit.btnAlterarColaboradorClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.AsInteger > 0))then
    Exit;
  vAberturaCliente.pInteger01 := DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.AsInteger;
  vAberturaCliente.pString01  := 'COLABORADOR';
  try
    FrmManPessoa := TFrmManPessoa.Create(Self, 'A', vAberturaCliente);
    FrmManPessoa.ShowModal;
  finally
    FrmManPessoa.Release;
  end;
  UClassPedidoCompra.AbrirQueryLookupsSit(Acao);
  CarregarDadosColaborador;
end;

procedure TFrmManPedidoCompraSit.btnAlterarSituacaoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsInteger > 0))then
    Exit;
  vAbertura.pInteger01 := DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsInteger;
  try
    FrmManSituacao := TFrmManSituacao.Create(Self, 'A', vAbertura);
    FrmManSituacao.ShowModal;
  finally
    FrmManSituacao.Release;
    UClassPedidoCompra.AbrirQueryLookupsSit(Acao);
  end;
end;

procedure TFrmManPedidoCompraSit.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Situação da Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoCompra.FinalizarCadastroSituacao('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PED_COMPRA_SIT), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSit.btnConfirmarClick(Sender: TObject);
var
  vAcaoTemp: String;
begin
  try
    // Trocar Acao para rodar gatilho
    vAcaoTemp := Acao;
    try
      if ((Acao = 'I') or (Acao = 'A')) then
        Acao := 'SIT';
      inherited;
    finally
      Acao := vAcaoTemp;
    end;

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Situação da Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vData := DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_DATA.AsDateTime;
    vHora := DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_HORA.AsDateTime;
    UClassPedidoCompra.FinalizarCadastroSituacao('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PED_COMPRA_SIT), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraSit.btnIncluirColaboradorClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  vAberturaCliente.pString01  := 'COLABORADOR';
  try
    FrmManPessoa := TFrmManPessoa.Create(Self, 'I', vAberturaCliente);
    if (FrmManPessoa.ShowModal = mrOk) then
    begin
      DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.AsInteger := FrmManPessoa.ParametroAbertura.pInteger01;
      CarregarDadosColaborador;
    end;
  finally
    FrmManPessoa.Release;
  end;
  UClassPessoa.AbrirQueryPesquisa('A');
end;

procedure TFrmManPedidoCompraSit.btnIncluirSituacaoClick(Sender: TObject);
var
  vAberturaSit: TParametro;
begin
  inherited;
  vAberturaSit.pInteger01 := 0;
  vAberturaSit.pString01 := 'PC';
  try
    FrmManSituacao := TFrmManSituacao.Create(Self, 'I', vAberturaSit);
    if (FrmManSituacao.ShowModal = mrOk) then
    begin
      DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsInteger := FrmManSituacao.ParametroAbertura.pInteger01;
      CarregarDadosSituacao;
    end;
  finally
    FrmManSituacao.Release;
  end;
  UClassPedidoCompra.AbrirQueryLookupsSit(Acao);
end;

procedure TFrmManPedidoCompraSit.CarregarDadosColaborador;
var
  vPessoa: TPessoa;
begin
  if not(DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.AsInteger > 0) then
    Exit;
  vPessoa := UClassPessoa.RetornarDadosPessoa(DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPessoa.PesId = 0) then
      begin
        DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.Clear;
        dbedtPDCS_COLABORADOR.SetFocus;
        raise Exception.Create('Colaborador informado não Existe');
      end;
      if (vPessoa.PesStatus = 'I') then
      begin
        DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.Clear;
        raise Exception.Create('Pessoa INATIVA não pode ser informado como devedor.');
      end;
      if (vPessoa.PesColaborador <> 'S') then
      begin
        DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_COLABORADOR.Clear;
        raise Exception.Create('Pessoa: ' + IntToStr(vPessoa.PesId)  + ' - ' + vPessoa.PesRSocialNome + ' não ? um Colaborador - VERIFIQUE!.');
      end;
    end;
  finally
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManPedidoCompraSit.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Almoxarifado';
  DS := DMPedidoCompra.dsTB_PED_COMPRA_SIT;
  Tabela := 'TB_ALMOXARIFADO';
  transacao := DMPedidoCompra.fdtrnsPedidoCompra;
  inherited;
  try
    UClassPedidoCompra.AbrirQueryLookupsSit(Acao);
    UClassPedidoCompra.IniciarCadastroSituacao(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoCompra.fdqryTB_PED_COMPRA_SIT), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManPedidoCompraSit.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'SITUAÇÃO', DMPedidoCompra.fdqryTB_PED_COMPRA_SITPDCS_SITUACAO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPDCS_SITUACAO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
