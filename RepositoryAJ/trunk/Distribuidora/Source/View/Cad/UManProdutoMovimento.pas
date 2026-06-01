unit UManProdutoMovimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  Vcl.StdCtrls, cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.Buttons, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, JvDBControls, JvToolEdit, cxCurrencyEdit, cxDBEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvBaseEdits,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxScrollbarAnnotations, dxSkinWXI,
  dxUIAClasses;

type
  TFrmManProdutoMovimento = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRD_CODIGO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpEstoque: TGroupBox;
    lbl5: TLabel;
    lbl10: TLabel;
    Label2: TLabel;
    dbedtPRDM_QUANTIDADE: TJvDBCalcEdit;
    dbcbbPRDM_TIPO: TJvDBComboBox;
    dbedtPRDM_DT_MOVIMENTO: TJvDBDateEdit;
    Label3: TLabel;
    dbedtESTOQUE_PRODUTO: TcxDBCurrencyEdit;
    Label5: TLabel;
    dbedtPRDM_HISTORICO: TcxDBTextEdit;
    gprVariacao: TGroupBox;
    dbedtPRDM_VARIACAO: TJvDBComboEdit;
    edtDescricaoVariacao: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtPRDM_DT_MOVIMENTOExit(Sender: TObject);
    procedure dbedtPRDM_QUANTIDADEExit(Sender: TObject);
    procedure dbedtPRDM_CUSTO_UNExit(Sender: TObject);
    procedure dbedtPRDM_VARIACAOButtonClick(Sender: TObject);
    procedure dbedtPRDM_VARIACAOExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao: string);
    procedure CarregarDadosVariacao;
  public
    { Public declarations }
  end;

var
  FrmManProdutoMovimento: TFrmManProdutoMovimento;

implementation

{$R *.dfm}

uses UDMProduto, UClassGlobal, UClassProduto, UntPesquisar;

procedure TFrmManProdutoMovimento.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G') then
    begin
      if (Acao = 'I') or (Acao = 'A') then
        dbedtPRDM_VARIACAO.SetFocus;
    end
    else
    begin
      gprVariacao.Visible := False;
      self.Height :=   295;
      if (Acao = 'I') or (Acao = 'A') then
        dbedtPRDM_QUANTIDADE.SetFocus;
    end;
  end
end;

procedure TFrmManProdutoMovimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+ iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Movimentação do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    //UClassProdutoEstoque.FinalizarCadastroProdMov('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      //MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdutoEstoque.fdqryTB_PRODUTO_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoMovimento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Movimentação do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    //UClassProdutoEstoque.FinalizarCadastroProdMov('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      //MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdutoEstoque.fdqryTB_PRODUTO_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoMovimento.CarregarDadosVariacao;
//var
//  objVariacao: TProdutoVariacao;
begin
//  if not(DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_VARIACAO.AsInteger > 0) then
//    Exit;
//
//  objVariacao := TProdutoVariacao.RetornarDadosVariacao(DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_PRODUTO.AsInteger,
//                                                        DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_VARIACAO.AsInteger,
//                                                        EmptyStr);
//  try
//    if (Acao = 'I') or (Acao = 'A') then
//    begin
//      if (objVariacao.PrvId = 0) then
//      begin
//        MessageDlg('Variação não encontrada, verifique!', mtWarning, [mbOk], 0);
//        DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_VARIACAO.Clear;
//        dbedtPRDM_VARIACAO.SetFocus;
//        Exit;
//      end;
//      DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_VARIACAO.AsInteger := objVariacao.PrvId;
//    end;
//    edtDescricaoVariacao.Text := objVariacao.PrvDescricao;
//  finally
//    FreeAndNil(objVariacao);
//  end;
end;

procedure TFrmManProdutoMovimento.dbedtPRDM_VARIACAOButtonClick(Sender: TObject);
begin
  inherited;
//  try
//    TProdutoVariacao.AbrirQueryPesquisa(DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_PRODUTO.AsInteger);
//    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdutoVariacao.fdqryPESQUISAR_PRODUTO_VAR, 900, 500);
//    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Variação';
//    if (FrmPesquisar.ShowModal = mrOk) then
//    begin
//      DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_VARIACAO.AsInteger := DMProdutoVariacao.fdqryPESQUISAR_PRODUTO_VARPRV_ID.AsInteger;
//      CarregarDadosVariacao;
//      dbedtPRDM_VARIACAO.SetFocus;
//    end;
//  finally
//    FrmPesquisar.Release;
//  end;
end;

procedure TFrmManProdutoMovimento.dbedtPRDM_VARIACAOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosVariacao;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoMovimento.dbedtPRDM_CUSTO_UNExit(Sender: TObject);
begin
  inherited;
//  try
//    UClassProdutoEstoque.CalcularCustoMov();
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdutoEstoque.fdqryTB_PRODUTO_MOV), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManProdutoMovimento.dbedtPRDM_DT_MOVIMENTOExit(Sender: TObject);
begin
  inherited;
//  try
//    DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_CUSTO_UN.AsCurrency := UClassProduto.RetornarCustoMedio(DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_PRODUTO.AsInteger,
//                                                                                                     DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_DT_MOVIMENTO.AsDateTime);
//    UClassProdutoEstoque.CalcularCustoMov();
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdutoEstoque.fdqryTB_PRODUTO_MOV), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManProdutoMovimento.dbedtPRDM_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
//  try
//    UClassProdutoEstoque.CalcularCustoMov();
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdutoEstoque.fdqryTB_PRODUTO_MOV), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmManProdutoMovimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
//  UClassLocalEstoque.FecharQueryPesquisa;
end;

procedure TFrmManProdutoMovimento.FormShow(Sender: TObject);
begin
  inherited;
//  try
//    UClassLocalEstoque.AbrirQueryPesquisa(Acao);
//    UClassProdutoEstoque.IniciarCadastroProdMov(Acao, ParametroAbertura);
//    ParametroAbertura.pInteger01 := DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_PRODUTO.AsInteger;
//    ParametroAbertura.pInteger02 := DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_SEQUENCIA.AsInteger;
//    AjustarControleTela('SHOW');
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProdutoEstoque.fdqryTB_PRODUTO_MOV), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

function TFrmManProdutoMovimento.ValidarCampos(var mensagem: string): Boolean;
begin
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'Quantidade', DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_QUANTIDADE.AsString)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtPRDM_QUANTIDADE.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if not(DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_DT_MOVIMENTO.AsDateTime > 0) then
//  begin
//    mensagem := ' O campo obrigatório DATA MOVIMENTO deve ser maior que zero! - VERIFIQUE';
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtPRDM_DT_MOVIMENTO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  if (DMProduto.fdqryTB_PRODUTOPRD_TIPO_PRODUTO.AsString = 'G') then
//  begin
//    if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VARIAÇÃO', DMProdutoEstoque.fdqryTB_PRODUTO_MOVPRDM_VARIACAO.AsString)) then
//    begin
//      pgcManutencao.ActivePage := tsDadosPrincipais;
//      dbedtPRDM_VARIACAO.SetFocus;
//      Result := False;
//      Exit;
//    end;
//  end;
  Result := True;
end;

end.
