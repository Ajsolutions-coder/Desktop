unit UManFichaProducaoItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask,
  JvExMask, JvToolEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox,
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
  dxSkinXmas2008Blue, cxMemo, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManFichaProducaoItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl7: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    lbl14: TLabel;
    lbl15: TLabel;
    dbedtFPRDI_SEQUENCIA: TcxDBTextEdit;
    dbedtFPRDI_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtFPRDI_QUANTIDADE: TJvDBCalcEdit;
    dbedtFPRDI_UNIDADE: TJvDBComboEdit;
    dbedtFPRDI_GRADE: TJvDBComboEdit;
    edtDescricaoGrade: TcxTextEdit;
    lblConvUnidades: TLabel;
    lblQtdeMovEstoque: TLabel;
    edtDescricaoConversao: TcxTextEdit;
    dbedtFPRDI_QTDE_ESTOQUE: TJvDBCalcEdit;
    lbl10: TLabel;
    dbcbbFPRDI_TIPO_PRODUTO: TJvDBComboBox;
    dbedtFPRDI_OBSERVACAO: TcxDBMemo;
    lbl4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtFPRDI_UNIDADEButtonClick(Sender: TObject);
    procedure dbedtFPRDI_PRODUTOExit(Sender: TObject);
    procedure dbedtFPRDI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtFPRDI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtFPRDI_GRADEExit(Sender: TObject);
    procedure dbedtFPRDI_GRADEButtonClick(Sender: TObject);
    procedure dbedtFPRDI_GRADEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtFPRDI_QUANTIDADEExit(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosProduto;
    procedure CarregarDadosGrade;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManFichaProducaoItem: TFrmManFichaProducaoItem;

implementation

{$R *.dfm}

uses UDMFichaProducao, UClassFichaProducao, UClassGlobal, UClassProduto,
  UClassGrade, UntPesquisar, UDMProduto, UManProduto, UFrmPesquisarProduto;

procedure TFrmManFichaProducaoItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    AjustarcontrolesTela('UN');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (Acao = 'I') then
      dbedtFPRDI_PRODUTO.SetFocus;
    dbedtFPRDI_PRODUTO.Enabled := (Acao <> 'A');
    dbedtFPRDI_GRADE.Enabled := False;
    if (Acao = 'A') then
      dbedtFPRDI_QUANTIDADE.SetFocus;
    CarregarDadosProduto;
    CarregarDadosGrade;
  end
  else
  if (pSituacao = 'UN') then
  begin
    if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO.AsString = 'M') then
      edtDescricaoConversao.Text := 'MULTIPLICAR POR ' + DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO.AsString
    else
    if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO.AsString = 'D') then
      edtDescricaoConversao.Text := 'DIVIDIR POR ' + DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO.AsString;
  end
end;

procedure TFrmManFichaProducaoItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger > 0))then
    Exit;
  vAberturaProduto.pInteger01 := DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManFichaProducaoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item da Ficha de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassFichaProducao.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducaoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item da Ficha de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFichaProducao.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducaoItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := 0;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtFPRDI_UNIDADE.SetFocus
  end;
end;

procedure TFrmManFichaProducaoItem.CarregarDadosGrade;
var
  vGrade: TGrade;
begin
  if (dbedtFPRDI_GRADE.Text = EmptyStr) then
    Exit;
  vGrade := UClassGrade.RetornarDadosGradeProduto(DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger, DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_GRADE.AsInteger);
  try
    if ((Acao = 'I') or (Acao = 'A')) and (vGrade.GraID = 0) then
    begin
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_GRADE.Clear;
      dbedtFPRDI_GRADE.SetFocus;
      raise Exception.Create('GRADE informada não existe.');
    end;
    edtDescricaoGrade.Text := vGrade.GraDescricao;
  finally
    FreeAndNil(vGrade);
  end;

end;

procedure TFrmManFichaProducaoItem.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (dbedtFPRDI_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.Clear;
        dbedtFPRDI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.Clear;
        dbedtFPRDI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
      if (vProduto.PrdTipoProduto = 'S') then
      begin
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.Clear;
        dbedtFPRDI_PRODUTO.SetFocus;
        raise Exception.Create('Produto do tipo SERVIÇO não pode ser informada na Nota Fiscal.');
      end;

      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO.AsCurrency := vProduto.PrdPesoBruto;
      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;

      if (vProduto.PrdUNVenda <> EmptyStr) then
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_UNIDADE.AsString   := vProduto.PrdUNVenda;

      dbedtFPRDI_PRODUTO.Enabled := False;

      if (vProduto.PrdTipoProduto <> 'G') then
        dbedtFPRDI_GRADE.Enabled := False
      else
      begin
        dbedtFPRDI_GRADE.Enabled := True;
        dbedtFPRDI_GRADE.SetFocus;
      end;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManFichaProducaoItem.dbedtFPRDI_GRADEButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassGrade.RetornarQueryPesquisaProduto(DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grade';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_GRADE.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_GRADEPRDG_GRADE.AsInteger;
        CarregarDadosGrade;
        dbedtFPRDI_GRADE.SetFocus;
      end
      else
        dbedtFPRDI_GRADE.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassGrade.FecharQueryPesquisaProduto
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducaoItem.dbedtFPRDI_GRADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducaoItem.dbedtFPRDI_GRADEKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtFPRDI_GRADE.text = EmptyStr) then
    dbedtFPRDI_GRADEButtonClick(self);
end;

procedure TFrmManFichaProducaoItem.dbedtFPRDI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtFPRDI_QUANTIDADE.SetFocus;
      end
      else
        dbedtFPRDI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducaoItem.dbedtFPRDI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducaoItem.dbedtFPRDI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtFPRDI_PRODUTO.text = EmptyStr) then
    dbedtFPRDI_PRODUTOButtonClick(self);
end;

procedure TFrmManFichaProducaoItem.dbedtFPRDI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  UClassFichaProducao.CalcularFichaProducaoItem(Acao);
end;

procedure TFrmManFichaProducaoItem.dbedtFPRDI_UNIDADEButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisaUnidade(DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Unidades de Medidas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_UNIDADE.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_UNIDADE.AsString;
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QTDE_CONVERSAO.AsCurrency := DMProduto.fdqryPESQUISA_UNIDADEPRDU_QUANTIDADE.AsCurrency;
        DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_FATOR_CONVERSAO.AsString := DMProduto.fdqryPESQUISA_UNIDADEPRDU_FATOR_CONVERSAO.AsString;
        UClassFichaProducao.CalcularFichaProducaoItem(Acao);
        AjustarcontrolesTela('UN');
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisaUnidade
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducaoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFichaProducao.IniciarCadastroItem(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManFichaProducaoItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFPRDI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Acao = 'I')  and (UClassFichaProducao.VerificaExistenciaProduto(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger,
                                                                       DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PRODUTO.AsInteger,
                                                                       DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_GRADE.AsInteger)))
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFPRDI_PRODUTO.Enabled := True;
    dbedtFPRDI_PRODUTO.SetFocus;
    mensagem :=  'Produto já existe nesse Pedido.';
    Result := False;
    Exit;
  end;
  if (DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_QUANTIDADE.AsCurrency <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFPRDI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
