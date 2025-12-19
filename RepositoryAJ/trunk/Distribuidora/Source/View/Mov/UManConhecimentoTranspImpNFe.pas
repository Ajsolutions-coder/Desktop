unit UManConhecimentoTranspImpNFe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxCheckBox, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxContainer,
  cxDBEdit, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  JvBaseEdits, JvExStdCtrls, JvCombobox, JvDBCombobox, cxProgressBar,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons;

type
  TFrmManConhecimentoTranspImpNF = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label73: TLabel;
    btnAlterarVeiculo: TSpeedButton;
    btnIncluirVeiculo: TSpeedButton;
    Label74: TLabel;
    Label75: TLabel;
    Label71: TLabel;
    dbedtCTE_NAT_OP: TJvDBComboEdit;
    edtDescNatOp: TcxTextEdit;
    dbedtCTE_CFOP: TJvDBComboEdit;
    dbedtCTE_VEICULO: TJvDBComboEdit;
    edtDescricaoVeiculo: TcxTextEdit;
    dbedtCTE_RNTRC: TcxDBTextEdit;
    dbedtCTE_VALOR_PERC: TJvDBCalcEdit;
    grpNotasFiscais: TGroupBox;
    pnlTitulo: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    edtCarga: TcxTextEdit;
    edtPedido: TcxTextEdit;
    edtNrNotaFiscal: TcxTextEdit;
    cbbEmpresa: TcxLookupComboBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PEDIDO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1EMP_RAZAO_SOCIAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEST_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_PRODUTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_UF_ESTADO_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ENTRADA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SUBSERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    lbl8: TLabel;
    dbcbbCTE_IND_TOMADOR: TJvDBComboBox;
    cxgrdCadastroDBTableView1DEST_CID_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEST_EST_SIGLA: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure dbedtCTE_NAT_OPExit(Sender: TObject);
    procedure dbedtCTE_CFOPExit(Sender: TObject);
    procedure dbedtCTE_VEICULOExit(Sender: TObject);
    procedure dbedtCTE_NAT_OPButtonClick(Sender: TObject);
    procedure dbedtCTE_VEICULOButtonClick(Sender: TObject);
    procedure dbedtCTE_CFOPButtonClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtCTE_NAT_OPKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosNatOp;
    procedure CarregarDadosVeiculo();
    procedure CarregarDadosCFOP();
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManConhecimentoTranspImpNF: TFrmManConhecimentoTranspImpNF;
  vDataInicial, vDataFinal: TDate;
  vEmpresa, vCarga, vPedido, vNotaFiscal: String;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UDMConhecimentoTransporte, UClassConhecimentoTransp, UClassGlobal,
  UDMEmpresa, UClassNotaFiscalEmitida, UClassNaturezaOperacao, UClassVeiculo,
  UClassCFOP, UntPesquisar, UDMCfop, UDMNaturezaOperacao, UDMBase;

procedure TFrmManConhecimentoTranspImpNF.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManConhecimentoTranspImpNF.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    UClassConhecimentoTransp.ImportarNotasFiscais;

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.AlterarSelecaoNotasFiscais('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Active) and (StrToIntDef(vEmpresa, 0) > 0) then
      UClassNotaFiscalEmitida.DesmarcarTodosNotasFiscais(DMConhecimentoTransp.fdtrnsConhecimentoTransp, StrToIntDef(vEmpresa, 0));

    if (cbbEmpresa.Text = EmptyStr) then
    begin
      cbbEmpresa.SetFocus;
      raise Exception.Create('Empresa não informada - VERIFIQUE!!!');
    end;

    PreencherFiltros();

    if not(vDataFinal > 0) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Emissão Final não informada - VERIFIQUE!!!');
    end;

    if (vDataFinal < vDataInicial) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Emissão Final não pode ser menor que a Emissão Inicial - VERIFIQUE!!!');
    end;
    vHint := TGlobal.GetInstance.MensagemAviso('Aguarde ... Buscando NF-es', 0);
    try
      UClassConhecimentoTransp.AbrirQuerySelNotas(vEmpresa, vCarga, vPedido, vNotaFiscal, vDataInicial, vDataFinal);
    finally
      FreeAndNil(vHint);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.AlterarSelecaoNotasFiscais('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.CarregarDadosCFOP;
var
  vCFOP: TCFOP;
begin
  if (DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_CFOP.AsString = EmptyStr) then
    Exit;
  vCFOP := UClassCFOP.RetornarDadosCFOP(DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_CFOP.AsString);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCFOP.CfopCodigo = EmptyStr) then
      begin
        DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_CFOP.Clear;
        dbedtCTE_CFOP.SetFocus;
        raise Exception.Create('CFOP informado não Existe');
      end;
    end;
  finally
    FreeAndNil(vCFOP);
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.CarregarDadosNatOp;
var
  vNaturezaOperacao : TNaturezaOperacao;
begin
  edtDescNatOp.Clear;
  if not(DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_NAT_OP.AsInteger > 0) then
    Exit;
  vNaturezaOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_NAT_OP.AsInteger);
  edtDescNatOp.Text := vNaturezaOperacao.NopDescricaoNF;

  DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_CFOP.AsString := vNaturezaOperacao.NopCfop;
  if (vNaturezaOperacao.NopId = 0) then
  begin
    DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_NAT_OP.Clear;
    edtDescNatOp.Clear;
    dbedtCTE_NAT_OP.SetFocus;
    raise Exception.Create('Natureza de operação informada não Existe');
  end;
  if (vNaturezaOperacao.NopEmitirReceber = 'R') then
  begin
    DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_NAT_OP.Clear;
    edtDescNatOp.Clear;
    dbedtCTE_NAT_OP.SetFocus;
    raise Exception.Create('Natureza de operação informada deve ser de EMISSÃO');
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.CarregarDadosVeiculo;
var
  vVeiculo: TVeiculo;
begin
  edtDescricaoVeiculo.Clear;
  if not(DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VEICULO.AsInteger > 0) then
    Exit;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VEICULO.AsInteger);
  try
    edtDescricaoVeiculo.Text := vVeiculo.VeiDescricao;
    if (vVeiculo.VeiId = 0) then
    begin
      DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VEICULO.Clear;
      edtDescricaoVeiculo.Clear;
      dbedtCTE_VEICULO.SetFocus;
      raise Exception.Create('Veículo informado não existe.');
    end;
  finally
    FreeAndNil(vVeiculo);
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.dbedtCTE_CFOPButtonClick(
  Sender: TObject);
begin
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCFOP.RetornarQueryPesquisa('S'), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'CFOP';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_CFOP.AsString := DMCFOP.fdqryPESQUISA_CFOPCFOP_CODIGO.AsString;
      end;
    finally
      FrmPesquisar.Release;
      UClassCFOP.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.dbedtCTE_CFOPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCFOP;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.dbedtCTE_NAT_OPButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassNaturezaOperacao.RetornarQueryPesquisa('E'), 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Natureza Operação';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_NAT_OP.AsInteger := DMNaturezaOperacao.fdqryPESQUISA_NAT_OPNOP_ID.AsInteger;
        CarregarDadosNatOp;
        dbedtCTE_NAT_OP.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassNaturezaOperacao.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.dbedtCTE_NAT_OPExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNatOp;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.dbedtCTE_NAT_OPKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtCTE_NAT_OP.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtCTE_NAT_OPButtonClick(Sender);
end;

procedure TFrmManConhecimentoTranspImpNF.dbedtCTE_VEICULOButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículo';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_VEICULO.AsInteger := UClassVeiculo.RetornarQueryPesquisa.FieldByName('VEI_ID').AsInteger;
        CarregarDadosVeiculo;
        dbedtCTE_VEICULO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassVeiculo.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.dbedtCTE_VEICULOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVeiculo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspImpNF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if (DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Active) and (StrToIntDef(vEmpresa, 0) > 0) then
    UClassNotaFiscalEmitida.DesmarcarTodosNotasFiscais(DMConhecimentoTransp.fdtrnsConhecimentoTransp, StrToIntDef(vEmpresa, 0));
  DMConhecimentoTransp.fdqrySEL_NOTA_FISCAL.Close;
  DMEmpresa.fdqryLISTA_EMPRESA.Close;
  DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAO.Close;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManConhecimentoTranspImpNF.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = vk_F1) then
    btnFiltrar.Click;
end;

procedure TFrmManConhecimentoTranspImpNF.FormShow(Sender: TObject);
var
  vNatPadrao: TNaturezaOperacao;
begin
  inherited;
  DMEmpresa.fdqryLISTA_EMPRESA.Open;
  DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAO.Open;
  DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAO.edit;
  edtDataInicial.Date := getDate;
  edtDataFinal.Date := getDate;
  DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_RNTRC.Asstring := TGlobal.GetInstance.EmpnRNTRCMDFe;
  DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_IND_TOMADOR.AsString := EmptyStr;
  vNatPadrao := UClassNaturezaOperacao.RetornarNatOpPadrao('E');
  try
    if (vNatPadrao.NopId > 0) then
    begin
      DMConhecimentoTransp.fdmtbCTE_CAMPOS_PADRAOCTE_NAT_OP.AsInteger := vNatPadrao.NopId;
      CarregarDadosNatOp;
    end;
  finally
    FreeAndNil(vNatPadrao);
  end;

  dbedtCTE_NAT_OP.SetFocus;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
end;

procedure TFrmManConhecimentoTranspImpNF.PreencherFiltros;
begin
  vEmpresa := DMEmpresa.fdqryLISTA_EMPRESAEMP_ID.AsString;
  vCarga      := edtCarga.Text;
  vPedido     := edtPedido.Text;
  vNotaFiscal := edtNrNotaFiscal.Text;
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

function TFrmManConhecimentoTranspImpNF.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NATUREZA OPERAÇÃO', dbedtCTE_NAT_OP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTE_NAT_OP.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CFOP', dbedtCTE_CFOP.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTE_CFOP.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RNTRC', dbedtCTE_RNTRC.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTE_RNTRC.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VALOR SERVIÇO(%)', dbedtCTE_VALOR_PERC.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTE_VALOR_PERC.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
