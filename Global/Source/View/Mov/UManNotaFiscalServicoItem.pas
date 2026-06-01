unit UManNotaFiscalServicoItem;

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
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, cxContainer, cxEdit, cxCurrencyEdit,
  cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, JvToolEdit, JvDBControls,
  Vcl.Mask, JvExMask, JvBaseEdits, cxTextEdit, Vcl.Buttons, UDMNotaFiscalServico,
  UClassNotaFiscalServico, UClassGlobal, UClassProduto, UFrmPesquisarProduto,
  UDMProduto, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxLayoutContainer, dxLayoutControl,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  cxDBData, cxImage, cxGridLevel, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, dxSkinWXI, dxUIAClasses;

type
  TFrmManNotaFiscalServicoItem = class(TFrmManPadrao)
    grpItem: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label19: TLabel;
    Label2: TLabel;
    Label11: TLabel;
    Label23: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtNSI_SEQUENCIA: TcxDBTextEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtNSI_NCM: TJvDBComboEdit;
    dbedtNSI_DESCRICAO: TcxDBTextEdit;
    dbcbbNSI_TIPO_PRODUTO: TJvDBComboBox;
    grpTotais: TGroupBox;
    Label6: TLabel;
    lbl3: TLabel;
    lbl24: TLabel;
    dbedtNSI_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtNSI_VALOR_DESCONTO: TJvDBCalcEdit;
    dbedtNSI_SUB_TOTAL: TcxDBCurrencyEdit;
    edtDescricaoNCM: TcxTextEdit;
    Label4: TLabel;
    Label5: TLabel;
    dbedtNSI_QUANTIDADE: TJvDBCalcEdit;
    dbedtNSI_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtNSI_PRODUTO: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodProdutoExit(Sender: TObject);
    procedure edtCodProdutoButtonClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtNSI_QUANTIDADEExit(Sender: TObject);
    procedure dbedtNSI_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtNSI_VALOR_DESCONTOExit(Sender: TObject);
    procedure dbedtNSI_NCMButtonClick(Sender: TObject);
    procedure dbedtNSI_NCMExit(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure dbedtNSI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtNSI_PRODUTOExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure CarregarDadosProduto(pCampo: string = 'ID');
    procedure CarregarDadosNCM();
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalServicoItem: TFrmManNotaFiscalServicoItem;

implementation

{$R *.dfm}

uses UClassNCM, UntPesquisar, UDMNcm, UClassProdutoServico;

procedure TFrmManNotaFiscalServicoItem.AjustarControlesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    grpItem.Enabled := (Acao = 'I') or (Acao = 'A');
    AjustarcontrolesTela('UN');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    CarregarDadosProduto;
    CarregarDadosNCM;

    if (Acao = 'I') or (Acao = 'A') then
      dbedtNSI_PRODUTO.SetFocus;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
 try
    InitParametro(vAberturaProduto);
    vAberturaProduto.pInteger01 := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.AsInteger;
    vAberturaProduto.pInteger01 := UClassProduto.AbrirManutencaoProduto(Self, 'A', vAberturaProduto);
    if (vAberturaProduto.pInteger01 > 0) then
    begin
      CarregarDadosProduto('ID');
      if (dbedtNSI_PRODUTO.Enabled) then
        dbedtNSI_PRODUTO.SetFocus;
      end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalServico.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Item da Nota Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalServico.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
 try
    InitParametro(vAberturaProduto);
    vAberturaProduto.pInteger01 := UClassProduto.AbrirManutencaoProduto(Self, 'I', vAberturaProduto);
    if (vAberturaProduto.pInteger01 > 0) then
    begin
        dbedtNSI_DESCRICAO.SetFocus;
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.AsInteger := vAberturaProduto.pInteger01;
        CarregarDadosProduto;
      end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.CarregarDadosNCM;
var
  vNCM: TNCM;
begin
  edtDescricaoNCM.Clear;
  if (Trim(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.AsString) = EmptyStr) then
    exit;
  vNCM := UClassNCM.RetornarDadosNCM(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.AsString);
  try
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      if (vNCM.NcmCodigo = EmptyStr) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.Clear;
        dbedtNSI_NCM.SetFocus;
        raise Exception.Create('O código informado não encontrado na tabela IBPT.');
      end;
      if (vNCM.NcmStatus = 'I') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.Clear;
        dbedtNSI_NCM.SetFocus;
        raise Exception.Create('Código INATIVO não pode ser informado.');
      end;
      if (vNCM.NcmTipo <> '1') and (vNCM.NcmTipo <> '2') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.Clear;
        dbedtNSI_NCM.SetFocus;
        raise Exception.Create('Apenas códigos do tipo NBS e LC116 podem ser informados na Nota de Serviço.');
      end;
    end;
    edtDescricaoNCM.Text := vNCM.NcmDescricao;
  finally
    FreeAndNil(vNCM);
  end;
end;

procedure TFrmManNotaFiscalServicoItem.CarregarDadosProduto(pCampo: string = 'ID');
var
  vProduto: TProduto;
  vServico: TProdutoServico;
  vUFDestinatario: string;
begin
  edtDescricaoProduto.Clear;

  if (dbedtNSI_PRODUTO.Text = EmptyStr) then
  begin
    DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.Clear;
    Exit;
  end;

  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.AsInteger);
  vServico := TProdutoServico.RetonarProdutoServico(vProduto.Prdid);

  try
    dbedtNSI_PRODUTO.Text := vProduto.PrdCodigo;
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.Clear;
        dbedtNSI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtNSI_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
      // Carregar Dados Produtos
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_DESCRICAO.AsString         := vProduto.PrdDescricao;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_TIPO_PRODUTO.AsString      := vProduto.PrdTipoProduto;
      DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO.AsFloat     := vProduto.PrdPrecoVenda;
      if vProduto.PrdTipoProduto = 'S' then
      begin
        if vServico.PrdsNbs <> '' then
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.AsString := vServico.PrdsNbs
        else
          DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.AsString := vServico.PrdsCodNacional;
      end
      else
         DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.AsString  := vProduto.PrdNCM;

     CarregarDadosNCM();
//      UClassNotaFiscalServico.CalcularValorTotal(Acao);
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManNotaFiscalServicoItem.dbedtNSI_NCMButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UclassNCM.RetornarQueryPesquisa, 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'NBS / LC116';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_NCM.AsString := DMNCM.fdqryPESQUISA_NCMNCM_CODIGO.AsString;
        CarregarDadosNCM;
      end;
    finally
      FrmPesquisar.Release;
      UClassNCM.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_FISCAL_SERVICO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.dbedtNSI_NCMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosNCM();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.dbedtNSI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  // Tirei Try Except para não disparar erro ao lançar manualmente item da nota  ass: Diego
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, False);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      //FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtNSI_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManNotaFiscalServicoItem.dbedtNSI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManNotaFiscalServicoItem.dbedtNSI_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaServicoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.dbedtNSI_VALOR_DESCONTOExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaServicoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.dbedtNSI_VALOR_UNITARIOExit(
  Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.CalcularValorNotaServicoItem(Acao);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.edtCodProdutoButtonClick(
  Sender: TObject);
begin
  inherited;

  // Tirei Try Except para não disparar erro ao lançar manualmente item da nota  ass: Diego
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtNSI_DESCRICAO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.edtCodProdutoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto('CODIGO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalServicoItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalServico.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManNotaFiscalServicoItem.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNSI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO DO ITEM', DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_DESCRICAO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNSI_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNSI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMNotaFiscalServico.fdqryTB_NOTA_SERVICO_ITEMNSI_VALOR_UNITARIO.AsFloat <= 0) then
  begin
    mensagem := 'VALOR UNITÁRIO não pode pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNSI_VALOR_UNITARIO.SetFocus;
    Result := False;
    Exit;
  end;



  Result := True;
end;

end.
