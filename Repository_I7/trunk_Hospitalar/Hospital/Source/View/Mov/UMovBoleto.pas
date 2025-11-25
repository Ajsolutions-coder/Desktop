unit UMovBoleto;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, Data.DB, Vcl.StdCtrls,  cxGridDBTableView,
  Vcl.Buttons, Vcl.ExtCtrls, cxControls,
  cxStyles,
  Vcl.ImgList,
  cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox,
  dxGDIPlusClasses, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinsdxRibbonPainter,
  dxSkinsdxBarPainter, Vcl.Menus, System.ImageList, cxButtons, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  cxProgressBar, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList;

type
  TFrmMovBoleto = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1BOL_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_STATUS: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    cxgrdbclmnCadastroDBTableView1BOL_REMESSA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_DT_BAIXA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_CARTEIRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_BOLETO_CONF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_NOSSO_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_PARCELA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_VALOR_MORA_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_REMESSA_CANC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_DT_ANTECIPACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BOL_DT_RET_DESC: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    act1: TAction;
    act2: TAction;
    act4: TAction;
    btnBaixarBoleta: TcxButton;
    btnRemessa: TcxButton;
    btnVoltarDesconto: TcxButton;
    btnRetorno: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnRetornoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnRemessaClick(Sender: TObject);
    procedure btnBaixarBoletaClick(Sender: TObject);
    procedure btnVoltarDescontoClick(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }

    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovBoleto: TFrmMovBoleto;
  vSqlFiltro: string;

implementation

{$R *.dfm}

uses UDMBoleto, UManBoletoConf, UFtrBoleto, UClassBoleto, UClassGlobal,
  UManBoletoRetorno, UManBoletoRemessa, UManBoletoBaixa, UCadBoletoConf,
  UDMBase, UManBoletoVoltarDesconto, UManRecebimento;

procedure TFrmMovBoleto.btnRemessaClick(Sender: TObject);
begin
  inherited;
  if (UClassBoleto.RetornarConfiguracaoPadrao() = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;
  Application.CreateForm(TFrmManBoletoRemessa, FrmManBoletoRemessa);
  try
    FrmManBoletoRemessa.ShowModal;
    DMBoleto.fdqryLISTA_BOLETO.Refresh;
  finally
    FreeAndNil(FrmManBoletoRemessa);
  end;
end;

procedure TFrmMovBoleto.AbrirFormularioManutencao;
begin
  if (DMBoleto.fdqryLISTA_BOLETO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  try
    ParametroAbertura.pInteger01 := DMBoleto.fdqryLISTA_BOLETOBOL_RECEBIMENTO.AsInteger;
    FrmManRecebimento := TFrmManRecebimento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManRecebimento.ShowModal;
  finally
    FrmManRecebimento.Release;
  end;
  DMBoleto.fdqryLISTA_BOLETO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBoleto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMBoleto.fdqryLISTA_BOLETOREC_STATUS.AsString = 'BX') then
  begin
    MessageDlg('Não é possível alterar recebimento BAIXADO.', mtInformation, [mbYes], 0);
    Exit;
  end;

  vAcaoManutencao := 'B';
  AbrirFormularioManutencao;
end;

procedure TFrmMovBoleto.btnBaixarBoletaClick(Sender: TObject);
begin
  inherited;
  if (UClassBoleto.RetornarConfiguracaoPadrao() = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;
  if (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString = 'B') then
  begin
    MessageDlg('Boleto já está Baixado - VERIFIQUE!', mtInformation, [mbYes], 0);
    Exit;
  end;
  if (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString = 'C') then
  begin
    MessageDlg('Boleto Cancelado não pode ser Baixado - VERIFIQUE!', mtInformation, [mbYes], 0);
    Exit;
  end;
  Application.CreateForm(TFrmManBoletoBaixa, FrmManBoletoBaixa);
  try
    FrmManBoletoBaixa.ShowModal;
    DMBoleto.fdqryLISTA_BOLETO.Refresh;
  finally
    FreeAndNil(FrmManBoletoBaixa);
  end;
end;

procedure TFrmMovBoleto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString <> 'A') and (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString <> 'E') then
  begin
    MessageDlg('Só é possivel cancelar Boleto com  Status ABERTO ou ENVIADO', mtInformation, [mbYes], 0);
    Exit;
  end;
    if (MessageDlg('Tem certeza que deseja Cancelar Boleto Bancário?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      // Cancelar Boleto
      UClassBoleto.CancelarBoleto;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBoleto.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
  try
    FrmCadBoletoConf.ShowModal;
  finally
    FreeAndNil(FrmCadBoletoConf);
  end;
end;

procedure TFrmMovBoleto.btnExcluirClick(Sender: TObject);
begin
  inherited;
//  try
//    if (MessageDlg('Tem certesa que deseja Excluir Boleto Bancário?', mtConfirmation, mbYesNo, 0) = mrYes) then
//    begin
//      // Excluir Boleto
//      UClassBoleto.ExcluirBoleto;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovBoleto.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBoleto.ShowModal;
  vSqlFiltro := DMBoleto.fdqryLISTA_BOLETO.SQL.Text;
end;

procedure TFrmMovBoleto.btnImprimirClick(Sender: TObject);
begin
  inherited;
  // Não Funciona pois se selecionar boletos de varias configurações o sistema imprime apenas com a configuração padrão
//  try
//    if (DMBoleto.fdqryTB_BOLETO_CONF.RecordCount = 0) then
//    begin
//      if (MessageDlg('Impressão de Boletos não Configurado, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
//        btnConfiguracao.Click
//      else
//        Exit;
//    end;
//    if (MessageDlg('Essa opção imprime todos os boletos que estão sendo mostrados.' + sLineBreak + 'Deseja prosseguir com impressão?', mtConfirmation, mbYesNo, 0) = mrNo) then
//      Exit;
//    // Configurar Componente
//    UClassBoleto.ConfigurarComponenteACBrBoleto();
//    UClassBoleto.ImprimirBoletos;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovBoleto.btnRetornoClick(Sender: TObject);
begin
  inherited;
  if (UClassBoleto.RetornarConfiguracaoPadrao() = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;
  Application.CreateForm(TFrmManBoletoRetorno, FrmManBoletoRetorno);
  try
    FrmManBoletoRetorno.ShowModal;
    DMBoleto.fdqryLISTA_BOLETO.Refresh;
  finally
    FreeAndNil(FrmManBoletoRetorno);
  end;
end;

procedure TFrmMovBoleto.btnVisualizarClick(Sender: TObject);
var
  vBoleto: TBoleto;
  vAberturaConf: TParametro;
begin
  inherited;
  try
    // Boletos
    vAberturaConf.pInteger01 := DMBoleto.fdqryLISTA_BOLETOBOL_BOLETO_CONF.AsInteger;
    UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
    UClassBoleto.ConfigurarComponenteACBrBoleto();
    // Garantir que vai mostrar Preview
    DMBoleto.ACBrBoleto.ACBrBoletoFC.MostrarPreview := True;

    vBoleto := TBoleto.Create;
    try
      vBoleto.BolDtVencimento       := DMBoleto.fdqryLISTA_BOLETOBOL_DT_VENCIMENTO.AsDateTime;
      vBoleto.BolDtDocumento        := DMBoleto.fdqryLISTA_BOLETOBOL_DT_DOCUMENTO.AsDateTime;
      vBoleto.BolDocumento          := DMBoleto.fdqryLISTA_BOLETOBOL_DOCUMENTO.AsString;
      vBoleto.BolEspecieDoc         := DMBoleto.fdqryLISTA_BOLETOBOL_ESPECIE_DOC.AsString;
      vBoleto.BolCarteira           := DMBoleto.fdqryLISTA_BOLETOBOL_CARTEIRA.AsString;
      vBoleto.BolNossoNumero        := DMBoleto.fdqryLISTA_BOLETOBOL_NOSSO_NUMERO.AsString;
      vBoleto.BolValorDocumento     := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DOCUMENTO.AsCurrency;
      vBoleto.BolSacadoNome         := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_NOME.AsString;
      vBoleto.BolSacadoCnpjCpf      := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_CNPJ_CPF.AsString;
      vBoleto.BolSacadoEndereco     := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_ENDERECO.AsString;
      vBoleto.BolSacadoNumero       := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_NUMERO.AsString;
      vBoleto.BolSacadoBairro       := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_BAIRRO.AsString;
      vBoleto.BolSacadoCidade       := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_CIDADE.AsString;
      vBoleto.BolSacadoUf           := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_UF.AsString;
      vBoleto.BolSacadoCep          := DMBoleto.fdqryLISTA_BOLETOBOL_SACADO_CEP.AsString;
      vBoleto.BolLocalPag           := DMBoleto.fdqryLISTA_BOLETOBOL_LOCAL_PAG.AsString;
      vBoleto.BolCodigoMora         := DMBoleto.fdqryLISTA_BOLETOBOL_CODIGO_MORA.AsString;
      vBoleto.BolValorMoraJuros     := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_MORA_JUROS.AsCurrency;
      vBoleto.BolValorDesconto      := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_DESCONTO.AsCurrency;
      vBoleto.BolValorAbatimento    := DMBoleto.fdqryLISTA_BOLETOBOL_VALOR_ABATIMENTO.AsCurrency;
      vBoleto.BolDtMoraJuros        := DMBoleto.fdqryLISTA_BOLETOBOL_DT_MORA_JUROS.AsDateTime;
      vBoleto.BolDtMulta            := DMBoleto.fdqryLISTA_BOLETOBOL_DT_MULTA.AsDateTime;
      vBoleto.BolDtDesconto         := DMBoleto.fdqryLISTA_BOLETOBOL_DT_DESCONTO.AsDateTime;
      vBoleto.BolDtAbatimento       := DMBoleto.fdqryLISTA_BOLETOBOL_DT_ABATIMENTO.AsDateTime;
      vBoleto.BolDtProtesto         := DMBoleto.fdqryLISTA_BOLETOBOL_DT_PROTESTO.AsDateTime;
      vBoleto.BolPercentualMulta    := DMBoleto.fdqryLISTA_BOLETOBOL_PERCENTUAL_MULTA.AsCurrency;
      vBoleto.BolMensagem           := DMBoleto.fdqryLISTA_BOLETOBOL_MENSAGEM.AsString;
      vBoleto.BolParcela            := DMBoleto.fdqryLISTA_BOLETOBOL_PARCELA.AsInteger;

      if (DMBoleto.fdqryTB_BOLETO_CONFBOLC_PAG_FACIL.AsString = 'S') then
      begin
        vBoleto.BolAvalistaNome           := TGlobal.GetInstance.EmpRazao_social;
        vBoleto.BolAvalistaCnpjCpf        := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCnpj);
        vBoleto.BolAvalistaEndereco       := TGlobal.GetInstance.EmpEndereco;
        vBoleto.BolAvalistaNumero         := TGlobal.GetInstance.EmpNumero;
        vBoleto.BolAvalistaCompl          := TGlobal.GetInstance.EmpComplemento;
        vBoleto.BolAvalistaBairro         := TGlobal.GetInstance.EmpBairro;
        vBoleto.BolAvalistaCidade         := TGlobal.GetInstance.CidNome;
        vBoleto.BolAvalistaUf             := TGlobal.GetInstance.EstSigla;
        vBoleto.BolAvalistaFone           := TGlobal.GetInstance.EmpTelefone;
        vBoleto.BolAvalistaCep            := TGlobal.GetInstance.RemoveMascara(TGlobal.GetInstance.EmpCep);
      end;

      AdicionarBoleto(vBoleto);
    finally
      FreeAndNil(vBoleto);
    end;

    // Imprimir Boleto
    DMBoleto.ACBrBoleto.Imprimir;
    // Limpar Boletos
    DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
    // Voltar Conf do Previw
    DMBoleto.ACBrBoleto.ACBrBoletoFC.MostrarPreview := (DMBoleto.fdqryTB_BOLETO_CONFBOLC_VISUALIZAR.AsString = 'S');
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovBoleto.btnVoltarDescontoClick(Sender: TObject);
begin
  inherited;
  if (UClassBoleto.RetornarConfiguracaoPadrao() = 0) then
  begin
    if (MessageDlg('Configuração padrão de boletos não informada, deseja configura-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      Application.CreateForm(TFrmCadBoletoConf, FrmCadBoletoConf);
      try
        FrmCadBoletoConf.ShowModal;
      finally
        FreeAndNil(FrmCadBoletoConf);
      end;
    end
    else
      Exit;
  end;
  if (DMBoleto.fdqryLISTA_BOLETOBOL_STATUS.AsString <> 'T') then
  begin
    MessageDlg('Boleto não esta DESCONTADO - VERIFIQUE!', mtInformation, [mbYes], 0);
    Exit;
  end;
  Application.CreateForm(TFrmManBoletoVoltarDesconto, FrmManBoletoVoltarDesconto);
  try
    FrmManBoletoVoltarDesconto.ShowModal;
    DMBoleto.fdqryLISTA_BOLETO.Refresh;
  finally
    FreeAndNil(FrmManBoletoVoltarDesconto);
  end;
end;

procedure TFrmMovBoleto.FormDestroy(Sender: TObject);
begin
  inherited;
  UClassBoleto.FecharQueryLista();
  UClassBoleto.FecharQueryBoletoConf;
  DMBoleto.fdqryLISTA_BOLETO.SQL.Clear;
  DMBoleto.fdqryLISTA_BOLETO.SQL.Text := SqlPadrao;
  vSqlFiltro := EmptyStr;
end;

procedure TFrmMovBoleto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F7) then
    btnRemessaClick(Sender)
  else
  if (Key = VK_F8) then
    btnVoltarDescontoClick(Sender)
  else
  if (Key = VK_F9) then
    btnRetornoClick(Sender)
  else
  if (Key = VK_F12) then
    btnBaixarBoletaClick(Sender);
end;

procedure TFrmMovBoleto.FormResize(Sender: TObject);
begin
  inherited;
  if not(vSqlFiltro = EmptyStr) then
  begin
    DMBoleto.fdqryLISTA_BOLETO.SQL.Clear;
    DMBoleto.fdqryLISTA_BOLETO.SQL.Text := vSqlFiltro;
    DMBoleto.fdqryLISTA_BOLETO.Open;
  end
  else
  begin
    UClassBoleto.FecharQueryLista;
    UClassBoleto.AbrirQueryLista();
  end;
end;

procedure TFrmMovBoleto.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Boleto';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMBoleto.fdqryLISTA_BOLETO.SQL.Text;
  vSqlFiltro := EmptyStr;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBoleto, FrmFtrBoleto);
  // Abrir a Query que apresenta os dados no GRID
  UClassBoleto.FecharQueryLista;
  UClassBoleto.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
