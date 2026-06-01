unit UManPagamentoGerar;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxContainer, JvBaseEdits, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, JvDBControls, cxCheckBox,
  cxDBEdit, Vcl.Mask, JvExMask, JvToolEdit, Vcl.Buttons, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxMemo, UDMPagamento, UClassPagamento,
  UDMPlanoContas, UClassPlanoContas, UClassGlobal, UntPesquisar,
  cxCalendar, cxCalc, dxDateRanges, cxImage, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  dxLayoutLookAndFeels, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, dxLayoutControl, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, dxSkinWXI, dxUIAClasses;

type
  TFrmManPagamentoGerar = class(TFrmManPadrao)
    pnlEsquerda: TPanel;
    pnlRec: TPanel;
    grpDocumento: TGroupBox;
    Label9: TLabel;
    Label6: TLabel;
    lbl11: TLabel;
    btnAlterarPlanoConta: TSpeedButton;
    btnIncluirPlanoConta: TSpeedButton;
    Label18: TLabel;
    Label19: TLabel;
    btnAlterarPessoa: TSpeedButton;
    btnIncluirPessoa: TSpeedButton;
    Label5: TLabel;
    lbl17: TLabel;
    Label16: TLabel;
    dbedtPAG_DOCUMENTO: TcxDBTextEdit;
    dbedtPAG_DT_EMISSAO: TJvDBDateEdit;
    dbchkPAG_SISTEMA: TcxDBCheckBox;
    dbedtPAG_PLANO_CONTAS: TJvDBComboEdit;
    edtCodigoPlanoContas: TcxTextEdit;
    dbedtPAG_PESSOA: TJvDBComboEdit;
    dbcbbPAG_PESSOA: TcxDBLookupComboBox;
    dbcbbPAG_ESPECIE_MOEDA: TcxDBLookupComboBox;
    dbcbbPAG_PLANO_CONTAS: TcxDBLookupComboBox;
    grpObservacao: TGroupBox;
    dbmmoPAG_OBSERVACAO: TcxDBMemo;
    GroupBox2: TGroupBox;
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRECEBIMENTOS: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pnlControle: TPanel;
    Label31: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    edtIntervaloDias: TJvCalcEdit;
    edtParcelas: TJvCalcEdit;
    edtValor: TJvCalcEdit;
    btnParcelar: TcxButton;
    cxgrdbtblvwRECEBIMENTOSPAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSPAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSPAG_VALOR: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSPAG_PARCELA: TcxGridDBColumn;
    cxgrdbtblvwRECEBIMENTOSPAG_DIAS: TcxGridDBColumn;
    cxstylCor4: TcxStyle;
    Label3: TLabel;
    edtDia: TJvCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtPAG_PESSOAExit(Sender: TObject);
    procedure dbedtPAG_PLANO_CONTASExit(Sender: TObject);
    procedure dbedtPAG_PESSOAButtonClick(Sender: TObject);
    procedure dbedtPAG_PLANO_CONTASButtonClick(Sender: TObject);
    procedure btnParcelarClick(Sender: TObject);
    procedure cxgrdbtblvwRECEBIMENTOSPAG_VALORPropertiesEditValueChanged(
      Sender: TObject);
    procedure cxgrdbtblvwRECEBIMENTOSPAG_DIASPropertiesEditValueChanged(
      Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnIncluirPessoaClick(Sender: TObject);
    procedure btnAlterarPessoaClick(Sender: TObject);
    procedure btnIncluirPlanoContaClick(Sender: TObject);
    procedure btnAlterarPlanoContaClick(Sender: TObject);
    procedure dbcbbPAG_ESPECIE_MOEDAExit(Sender: TObject);
    procedure dbedtPAG_CENTRO_CUSTOButtonClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosPessoa;
    procedure CarregarPlanoContas;
    procedure CarregarDadosEspecieMoeda;
    procedure AjustarControleTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManPagamentoGerar: TFrmManPagamentoGerar;

implementation

{$R *.dfm}

uses UManPlanoContas, UClassRecebimento;

procedure TFrmManPagamentoGerar.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosPessoa;
    CarregarPlanoContas;
    dbedtPAG_PESSOA.Enabled       := not(ParametroAbertura.pInteger02 > 0);
    dbcbbPAG_PESSOA.Enabled       := not(ParametroAbertura.pInteger02 > 0);
//    dbedtPAG_PLANO_CONTAS.Enabled := not(ParametroAbertura.pInteger03 > 0);
//    dbcbbPAG_PLANO_CONTAS.Enabled := not(ParametroAbertura.pInteger03 > 0);
//    edtValor.Enabled := not(ParametroAbertura.pCurrency01 > 0);
    dbedtPAG_DT_EMISSAO.SetFocus;
  end;
end;

procedure TFrmManPagamentoGerar.btnAlterarPessoaClick(Sender: TObject);
var
  vAberturaImp: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
//    if (DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger = UClassFornecedor.RetornarPessoaPadraoVenda) then
//      raise Exception.Create('Pessoa configurada como Consumidor Final nas configurações de PDV não pode ser alterada');

    if (not (DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger > 0))then
      Exit;

    vAberturaImp.pInteger01 := DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger;
    vAberturaImp.pString01 :=  'FORNECEDOR';
    vAberturaImp.pInteger01 := UClassFornecedor.AbrirManutencaoPessoa(Self, 'A', vAberturaImp);
    if (vAberturaImp.pInteger01 > 0) then
    begin
      CarregarDadosPessoa;
    end;
//    UClassPagamento.AbrirQuerysLookup('I');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamentoGerar.btnAlterarPlanoContaClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger > 0))then
    Exit;
  vAberturaMarca.pInteger01 := DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'A', vAberturaMarca);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

procedure TFrmManPagamentoGerar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManPagamentoGerar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
//    if (ParametroAbertura.pString03 = 'R') then
//    begin
//      if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
//        raise Exception.Create(mensagem);
//
//      if (((Acao = 'I') or (Acao = 'A'))and (MessageDlg('Deseja gerar os Recebimentos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
//
//      UClassRecebimento.GerarVariosRecebimentos(ParametroAbertura.pTransacao);
//
//      ModalResult := mrOk;
//    end
//    else
//    begin
      if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
        raise Exception.Create(mensagem);

      if (((Acao = 'I') or (Acao = 'A'))and (MessageDlg('Deseja gerar os Pagamentos?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

      UClassPagamento.GerarVariosPagamentos(ParametroAbertura.pTransacao);
      ModalResult := mrOk;
//    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamentoGerar.btnIncluirPessoaClick(Sender: TObject);
var
  vAberturaImp: TParametro;
begin
  inherited;
  vAberturaImp.pInteger01 := 0;
  vAberturaImp.pString01 :=  'FORNECEDOR';
  vAberturaImp.pInteger01 := UClassPessoa.AbrirManutencaoPessoa(Self, 'I', vAberturaImp);
  if (vAberturaImp.pInteger01 > 0) then
  begin
    DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger := vAberturaImp.pInteger01;
  end;
  UClassPagamento.AbrirQuerysLookup('I')
end;

procedure TFrmManPagamentoGerar.btnIncluirPlanoContaClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManPlanoContas := TFrmManPlanoContas.Create(Self, 'I', vAberturaLigacao);
    FrmManPlanoContas.ShowModal;
  finally
    FrmManPlanoContas.Release;
  end;
end;

procedure TFrmManPagamentoGerar.btnParcelarClick(Sender: TObject);
begin
  inherited;
  try
    if not(edtValor.Value > 0) then
    begin
      edtValor.SetFocus;
      raise Exception.Create('Valor informado deve ser maior que zero.');
    end;

    if (DMPagamento.fdmtbPAGAMENTOPAG_DOCUMENTO.AsString = EmptyStr) then
    begin
      dbedtPAG_DOCUMENTO.SetFocus;
      raise Exception.Create('Documento informado deve ser informado.');
    end;

    UClassPagamento.GerarParcelasPagamento(StrToIntDef(edtParcelas.Text, 0),
                                           StrToIntDef(edtIntervaloDias.Text, 0),
                                           StrToIntDef(edtDia.Text, 0),
                                           edtValor.Value);
    AjustarControleTela('PARCELAR');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamentoGerar.CarregarDadosPessoa;
var
  vPessoa: TPessoa;
begin
  if not(DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger > 0) then
    Exit;
  vPessoa := UClassPessoa.RetornarDadosPessoa(DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger);
  try
    if (vPessoa.PesId = 0) then
    begin
      DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.Clear;
      dbedtPAG_PESSOA.SetFocus;
      raise Exception.Create('Favorecido informado não Existe');
    end;
    if (vPessoa.PesStatus = 'I') then
    begin
      DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.Clear;
      raise Exception.Create('Pessoa INATIVA não pode ser informado como Favorecido.');
    end;

    if not (ParametroAbertura.pString03 = 'R') then
      if not(DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger > 0) then
      begin
        if (dbcbbPAG_ESPECIE_MOEDA.Text <> EmptyStr) and (DMPagamento.fdqryPESQUISAR_ESPECIE_MOEDAESP_MOVIMENTAR.AsString = 'CR') then
          DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger := vPessoa.PesContaReceitas
        else
          DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger := vPessoa.PesContaDespesas;
      end;

    if (ParametroAbertura.pString03 = 'R') then
    begin
        if (dbcbbPAG_ESPECIE_MOEDA.Text <> EmptyStr) and (DMPagamento.fdqryPESQUISAR_ESPECIE_MOEDAESP_MOVIMENTAR.AsString = 'CR') then
          DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger := vPessoa.PesContaDespesas
        else
          DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger := vPessoa.PesContaReceitas;
    end ;

  finally
    FreeAndNil(vPessoa);
  end;
end;

procedure TFrmManPagamentoGerar.CarregarPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodigoPlanoContas.Clear;
  if not(DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger > 0) then
    Exit;

  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (vPlanoContas.PlcId = 0) then
    begin
      MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
      DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.Clear;
      dbedtPAG_PLANO_CONTAS.SetFocus;
      Exit;
    end;
    if (vPlanoContas.PlcTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
    begin
      MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
      if (Acao = 'I') or (Acao = 'A') then
        DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.Clear;
      dbedtPAG_PLANO_CONTAS.SetFocus;
      Exit;
    end;
    DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger := vPlanoContas.PlcId;
    edtCodigoPlanoContas.Text  := vPlanoContas.PlcCodigo;
  finally
    FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManPagamentoGerar.CarregarDadosEspecieMoeda;
var vEspDoc : TEspecieMoeda;
begin
   try
     if not (DMPagamento.fdmtbPAGAMENTOPAG_ESPECIE_MOEDA.asinteger > 0) then
     exit;

     vEspDoc := uClassEspecieMoeda.RetornarDadosEspecieMoeda(DMPagamento.fdmtbPAGAMENTOPAG_ESPECIE_MOEDA.asinteger);
     edtParcelas.value := vEspDoc.EspNrParcelas;
     edtIntervaloDias.Value := vEspDoc.EspDias;
     edtDia.Value := vEspDoc.EspDiaVencimento;
   finally
      FreeAndNil(vEspDoc);
   end;
end;
procedure TFrmManPagamentoGerar.cxgrdbtblvwRECEBIMENTOSPAG_DIASPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  try
    if DMPagamento.fdmtbPARCELAS.State in [dsInsert, dsEdit] then
      DMPagamento.fdmtbPARCELAS.Post;
    DMPagamento.fdmtbPARCELAS.Edit;
    DMPagamento.fdmtbPARCELASPAG_DT_VENCIMENTO.AsDateTime := DMPagamento.fdmtbPAGAMENTOPAG_DT_EMISSAO.AsDateTime + DMPagamento.fdmtbPARCELASPAG_DIAS.AsInteger;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamentoGerar.cxgrdbtblvwRECEBIMENTOSPAG_VALORPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  // Recalcular valor parcelas
  try
    if DMPagamento.fdmtbPARCELAS.State in [dsInsert, dsEdit] then
      DMPagamento.fdmtbPARCELAS.Post;
    DMPagamento.fdmtbPARCELAS.Refresh;
    DMPagamento.fdmtbPARCELAS.Edit;
    UClassPagamento.RecalcularParcelas(DMPagamento.fdmtbPARCELASPAG_PARCELA.AsInteger, edtValor.Value);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamentoGerar.dbcbbPAG_ESPECIE_MOEDAExit(Sender: TObject);
begin
  inherited;
  CarregarDadosEspecieMoeda;
end;

//procedure TFrmManPagamentoGerar.dbedtPAG_CENTRO_CUSTOButtonClick(
//  Sender: TObject);
//begin
//  inherited;
//  try
//    FrmPesquisar := TFrmPesquisar.Create(Self, DMCentroCusto.fdqryPESQUISA_CENTRO_CUSTO, 600, 400);
//    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Centro de Custos';
//    if (FrmPesquisar.ShowModal = mrOk) then
//    begin
//      DMPagamento.fdmtbPAGAMENTOPAG_CENTRO_CUSTO.AsInteger := DMCentroCusto.fdqryPESQUISA_CENTRO_CUSTOCEN_ID.AsInteger;
//      dbedtPAG_CENTRO_CUSTO.SetFocus;
//    end;
//  finally
//    FrmPesquisar.Release;
//  end;
//end;

procedure TFrmManPagamentoGerar.dbedtPAG_PESSOAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMPessoa.fdqryPESQUISA_PESSOA, 800, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Pessoas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger := DMPessoa.fdqryPESQUISA_PESSOAPES_ID.AsInteger;
        CarregarDadosPessoa;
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

procedure TFrmManPagamentoGerar.dbedtPAG_PESSOAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPessoa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamentoGerar.dbedtPAG_PLANO_CONTASButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarPlanoContas;
      dbedtPAG_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManPagamentoGerar.dbedtPAG_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPagamentoGerar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMPagamento.fdmtbPAGAMENTO.Close;
  DMPagamento.fdmtbPARCELAS.Close;
  UClassPagamento.FecharQuerysLookup;
end;

procedure TFrmManPagamentoGerar.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = vk_F1) then
    btnParcelar.Click;
end;

procedure TFrmManPagamentoGerar.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPagamento.AbrirQuerysLookup('I');
    DMPagamento.fdmtbPAGAMENTO.Open;
    DMPagamento.fdmtbPAGAMENTO.Insert;
    DMPagamento.fdmtbPARCELAS.Open;
    DMPagamento.fdmtbPAGAMENTOPAG_ORIGEM.AsString := ParametroAbertura.pString01;

    if (ParametroAbertura.pInteger01 > 0) then
       DMPagamento.fdmtbPAGAMENTOPAG_ID_ORIGEM.AsInteger := ParametroAbertura.pInteger01;

    if (ParametroAbertura.pInteger04 > 0) then
      DMPagamento.fdmtbPAGAMENTOPAG_ORIGEM_ITEM.AsInteger := ParametroAbertura.pInteger04;

    if (ParametroAbertura.pInteger02 > 0) then
      DMPagamento.fdmtbPAGAMENTOPAG_PESSOA.AsInteger := ParametroAbertura.pInteger02;

    if (ParametroAbertura.pInteger03 > 0) then
      DMPagamento.fdmtbPAGAMENTOPAG_PLANO_CONTAS.AsInteger := ParametroAbertura.pInteger03;

    if (ParametroAbertura.pString01 = 'COMPRA') and (ParametroAbertura.pInteger01 > 0) then
      DMPagamento.fdmtbPAGAMENTOPAG_DOCUMENTO.AsString := 'PC-' + IntToStr(ParametroAbertura.pInteger01);

    if (ParametroAbertura.pString01 = 'NF.REC') and (ParametroAbertura.pInteger01 > 0) then
      DMPagamento.fdmtbPAGAMENTOPAG_DOCUMENTO.AsString := 'NF-' + IntToStr(ParametroAbertura.pInteger01);


    if (ParametroAbertura.pData01 > 0) then
      DMPagamento.fdmtbPAGAMENTOPAG_DT_EMISSAO.AsDateTime := ParametroAbertura.pData01;

    if (ParametroAbertura.pCurrency01 > 0) then
      edtValor.Value := ParametroAbertura.pCurrency01;

    if (ParametroAbertura.pInteger05 > 0) then
      begin
      DMPagamento.fdmtbPAGAMENTOPAG_ESPECIE_MOEDA.AsInteger := ParametroAbertura.pInteger05;
      CarregarDadosEspecieMoeda;

      if edtValor.Value > 0  then
         btnParcelar.click;
      end;

    if (ParametroAbertura.pString02 <> EmptyStr) then
      DMPagamento.fdmtbPAGAMENTOPAG_OBSERVACAO.AsString := ParametroAbertura.pString02;

    if (ParametroAbertura.pString03 = 'R') then
      begin
       FrmManPagamentoGerar.Caption := 'Gerar Recebimentos';
      end;



    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPagamentoGerar.SpeedButton1Click(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  vAberturaLigacao.pInteger01 := 0;
  try
    FrmManCentroCusto := TFrmManCentroCusto.Create(Self, 'I', vAberturaLigacao);
    FrmManCentroCusto.ShowModal;
  finally
    FrmManCentroCusto.Release;
  end;
end;

procedure TFrmManPagamentoGerar.SpeedButton2Click(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMPagamento.fdmtbPAGAMENTOPAG_CENTRO_CUSTO.AsInteger > 0))then
    Exit;
  vAberturaMarca.pInteger01 := DMPagamento.fdmtbPAGAMENTOPAG_CENTRO_CUSTO.AsInteger;
  try
    FrmManCentroCusto := TFrmManCentroCusto.Create(Self, 'A', vAberturaMarca);
    FrmManCentroCusto.ShowModal;
  finally
    FrmManCentroCusto.Release;
  end;
end;

function TFrmManPagamentoGerar.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO DOCUMENTO', DMPagamento.fdmtbPAGAMENTOPAG_ESPECIE_MOEDA.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPAG_ESPECIE_MOEDA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DOCUMENTO', dbedtPAG_DOCUMENTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_DOCUMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FAVORECIDO', dbedtPAG_PESSOA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_PESSOA.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMPagamento.fdqryTB_PAGAMENTOPAG_DT_EMISSAO.AsDateTime > getDate) then
  begin
    mensagem := 'Data de Emissão não pode ser maior que Data Atual! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPAG_DT_EMISSAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMPagamento.fdmtbPARCELAS.RecordCount > 0) then
  begin
    mensagem := 'é necessario gerar Parcelas! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtParcelas.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
