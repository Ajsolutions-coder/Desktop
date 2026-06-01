unit UMovPedidoVenda;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, Winapi.Windows,
  Data.DB, Vcl.StdCtrls, cxGridCustomTableView, cxGridDBTableView,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab,
  Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons, UMovPadrao, cxContainer, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, cxProgressBar,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, dxSkinWXI, dxUIAClasses;

type
  TFrmMovPedidoVenda = class(TFrmCadPadrao)
    btnFaturar: TBitBtn;
    btnConfiguracao: TBitBtn;
    cxgrdbclmnCadastroDBTableView1PEV_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_ENDERECO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_NUMERO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_BAIRRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_IE_RG: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_TELEFONE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_UF: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_CEP: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TPS_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1TBP_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PEV_STATUS: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    act_Digitado: TAction;
    act3: TAction;
    act_Cancelada: TAction;
    btnImprimirRecibo: TcxButton;
    cxgrdbclmnCadastroDBTableView1PEV_PARCELAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PEV_NOME_EMPRESA: TcxGridDBColumn;
    tmrAtualizacao: TTimer;
    lbl1: TLabel;
    procedure btnIncluirClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirGridClick(Sender: TObject);
    procedure btnDuplicarPedidoClick(Sender: TObject);
    procedure DuplicarPedido1Click(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure act_DigitadoExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure act_CanceladaExecute(Sender: TObject);
    procedure btnImprimirReciboClick(Sender: TObject);
    procedure tmrAtualizacaoTimer(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioFaturamento();
  public
    { Public declarations }
  end;

var
  FrmMovPedidoVenda: TFrmMovPedidoVenda;

implementation

{$R *.dfm}


uses UDMPedidoVenda, UManPedidoVenda, UFtrPedidoVenda, UClassPedidoVenda,
  UClassGlobal, UManPedidoVendaImprimir,
  UClassBoleto, UClassRegistroUtilizado, UDMBase,
  UManPedidoVendaConfig, UManLiberacaoSenha, UDMRecebimento, UClassRecebimento;

{ TFrmMovPedidoVenda }

procedure TFrmMovPedidoVenda.AbrirFormularioFaturamento;
var
  vStatusNF: string;
begin
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    // Verificar se pode cancelar faturamento
    if (vAcaoManutencao = 'C') then
    begin
      // Não pode se existir boleto não cancelado vinculado a essa venda
      if (UClassBoleto.VerificarExistenciaBoletos('GUIA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger, DMPedidoVenda.fdtrnsPedidoVenda)) then
        raise Exception.Create('Guia possui vinculo com Boletos, é necessário cancelar primeiramente os boletos.');

    end;
    try
      if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
      begin
        if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'GUIA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString)) then
        begin
          MessageDlg(vMensagem, mtWarning, [mbOK], 0);
          Exit;
        end
        else
          UClassRegistroUtilizado.IncluirRegistroUtilizado('GUIA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString, vAcaoManutencao);
      end;

//      ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;
//      FrmManPedidoVendaFat := TFrmManPedidoVendaFat.Create(Self, vAcaoManutencao, ParametroAbertura);
//      FrmManPedidoVendaFat.ShowModal;
    finally
//      FrmManPedidoVendaFat.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('GUIA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
    end;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.AbrirFormularioManutencao;
begin
  tmrAtualizacao.Enabled := False;
  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;


  if (vAcaoManutencao <> 'I') then  
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem,
                                                           'GUIA',
                                                           DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString))
    then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end;      
  end;

  try
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('GUIA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
  end;

  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;

  cxgrdCadastro.SetFocus;

  if (vAcaoManutencao = 'I') then
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.First;

  tmrAtualizacao.Enabled := True;
end;

procedure TFrmMovPedidoVenda.act3Execute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoVenda.act_CanceladaExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoVenda.act_DigitadoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovPedidoVenda.btnAlterarClick(Sender: TObject);
begin
  inherited;
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'C') then
      raise Exception.Create('Não é possível Alterar Guia já Cancelada.');

//    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
//      raise Exception.Create('Não é possível Faturar Guia já faturada.');

    AbrirFormularioManutencao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'C') then
    AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoVenda.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  if (Assigned(FrmManLiberacaoSenha)) then
    Exit;
  Application.CreateForm(TFrmManLiberacaoSenha, FrmManLiberacaoSenha);
  try
    if (FrmManLiberacaoSenha.ShowModal = mrOk) then
    begin
      Application.CreateForm(TFrmManPedidoVendaConfig, FrmManPedidoVendaConfig);
      try
        FrmManPedidoVendaConfig.ShowModal;
      finally
        FreeAndNil(FrmManPedidoVendaConfig);
      end;
    end;
  finally
    FreeAndNil(FrmManLiberacaoSenha);
  end;

  //Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;

end;

procedure TFrmMovPedidoVenda.btnDuplicarPedidoClick(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
end;

procedure TFrmMovPedidoVenda.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoVenda.btnFaturarClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'F';
  try
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
      raise Exception.Create('Não é possível Faturar Guia já faturada.');

    if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
      raise Exception.Create('Não é possível Faturar Guia com valor zerado - VERIFIQUE!.');
    AbrirFormularioFaturamento;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrPedidoVenda.ShowModal;
end;

procedure TFrmMovPedidoVenda.btnImprimirClick(Sender: TObject);
begin
  inherited;
  if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
     Exit;  
  
  UClassPedidoVenda.AbrirQueryImpressao(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.Asinteger);
  UClassPedidoVenda.AbrirQueryImpressaoItens(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.Asinteger);
  try
    DMPedidoVenda.frxIMPRIME_GUIA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.btnImprimirGridClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter.ShowCustomizeDlg;
  dxComponentPrinter.Preview();
end;

procedure TFrmMovPedidoVenda.btnImprimirReciboClick(Sender: TObject);
begin
  inherited;
  if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_VALOR_TOTAL.AsCurrency > 0) then
     Exit;
  
  UClassRecebimento.AbrirQueryImpressaoRecibo(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.Asinteger);
  try
    try
      DMRecebimento.frxrIMPRIMIR_RECEBIMENTO.variables['pValorRecebido'] := QuotedStr(FormatCurr('#,##0.00', DMRecebimento.fdqryIMPRIMIR_RECEBIMENTOREC_VALOR.AsCurrency));
      DMRecebimento.frxrIMPRIMIR_RECEBIMENTO.variables['vVlrExtenso'] := QuotedStr(TGlobal.GetInstance.valorPorExtenso(DMRecebimento.fdqryIMPRIMIR_RECEBIMENTOREC_VALOR.AsCurrency));
      DMRecebimento.frxrIMPRIMIR_RECEBIMENTO.ShowReport();
    finally
      DMRecebimento.fdqryIMPRIMIR_RECEBIMENTO.Close;
    end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_PEDIDO_VENDA', 'pev_empresa');
    AbrirFormularioManutencao;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPedidoVenda.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnFaturar.Enabled :=  ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'G'));
  btnAlterar.Enabled :=  ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'O') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'A') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') or (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'B'));
  btnCancelar.Enabled := ((DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString <> 'C') and (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString <> 'G'));

  if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_STATUS.AsString = 'F') then
    btnCancelar.Caption := 'Cancelar Fatura'
  else
    btnCancelar.Caption := 'Cancelar Guia';

end;

procedure TFrmMovPedidoVenda.DuplicarPedido1Click(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
  try
    if not(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger > 0)then
      exit;
    if (MessageDlg('Tem certeza que deseja duplicar a Guia: ' + sLineBreak + DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString + '?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    vIdNovo := UClassPedidoVenda.DuplicarPedidoVenda(DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsInteger);

    // Abrir Produto
    ParametroAbertura.pInteger01 := vIdNovo;
    UClassRegistroUtilizado.IncluirRegistroUtilizado('GUIA', IntToStr(vIDNovo), 'A');
    try
      FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, 'A', ParametroAbertura);
      FrmManPedidoVenda.ShowModal;
    finally
      FrmManPedidoVenda.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('GUIA', DMPedidoVenda.fdqryLISTA_PEDIDO_VENDAPEV_ID.AsString);
    end;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Locate('pev_id', vIdNovo);
//    MessageDlg('Produto duplicado com sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPedidoVenda.FormDestroy(Sender: TObject);
begin
  inherited;
  UClassPedidoVenda.FecharQueryLista();
  UClassPedidoVenda.FecharQueryConf;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Params.Clear;
  DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Text := SqlPadrao;
end;

procedure TFrmMovPedidoVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_F9) and (btnFaturar.Enabled) then
  begin
    btnFaturar.Click;
  end;

  //Abrir a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;
  if (Key = VK_F8) then   //and (btnImprimir.Enabled) then
  begin
    btnImprimir.Click;
    Key := 0;       // limpa o que vem acumulado.
  end;
  inherited;
end;

procedure TFrmMovPedidoVenda.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Guia';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrPedidoVenda, FrmFtrPedidoVenda);
  // Carregar Configuação do ini
  UClassPedidoVenda.CarregarConfiguracaoIni;
  // Abrir a Query que apresenta os dados no GRID
  UClassPedidoVenda.FecharQueryLista;
  UClassPedidoVenda.AbrirQueryLista();
  cxgrdcadastro.SetFocus;

//Abrur a Query de Configuração
  UclassPedidoVenda.AbrirQueryConf;
end;

procedure TFrmMovPedidoVenda.tmrAtualizacaoTimer(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crDefault; // garante que esteja normal
  try
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.ResourceOptions.SilentMode := True; // evita popups
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA.Refresh; // ou .Open, .Requery etc
  finally
    Screen.Cursor := crDefault; // força o cursor normal no fim
  end;
end;

end.
