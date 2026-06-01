unit UManPedidoVendaImportarCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxButtonEdit, cxDBLookupComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  JvToolEdit, JvDBControls, cxCurrencyEdit, Vcl.Mask, JvExMask, cxDBEdit,
  UFrmPesquisarProduto, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, dxDateRanges,
  dxScrollbarAnnotations, cxButtons;

type
  TFrmManPedidoVendaImportarCompra = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    cbbEmpresa: TcxLookupComboBox;
    lbl1: TLabel;
    edtPedidoCompra: TJvComboEdit;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    dbedtPDC_DT_EMISSAO: TJvDBDateEdit;
    grpProdutos: TGroupBox;
    pnlTituloItens: TPanel;
    dbedtITEM_PROD_ID: TcxDBTextEdit;
    dbedtITEM_PROD_DESCRICAO: TcxDBTextEdit;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmncxgrdbtblvw1ITEM_SEQ: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ITEM_COD_PROD: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ITEM_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ITEM_PROD_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ITEM_PROD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ITEM_QTDE: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    dbedtFOR_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtPDC_VALOR_TOTAL: TcxDBCurrencyEdit;
    cxgrdbclmncxgrdbtblvw1ITEM_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1ITEM_VALOR_TOTAL: TcxGridDBColumn;
    dbedtPDC_ID: TcxDBTextEdit;
    lbl6: TLabel;
    btnAbrirProdutos: TBitBtn;
    cxstylCor4: TcxStyle;
    procedure edtPedidoCompraExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdbclmncxgrdbtblvw1ITEM_PROD_IDPropertiesButtonClick(
      Sender: TObject; AButtonIndex: Integer);
    procedure cxgrdbtblvw1EditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnAbrirProdutosClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManPedidoVendaImportarCompra: TFrmManPedidoVendaImportarCompra;

implementation

{$R *.dfm}

uses UDMEmpresa, UDMPedidoVenda, UClassPedidoVenda, UClassGlobal, UClassEmpresa,
  UntPesquisar, UClassProduto, UDMProduto, UCadProduto;

procedure TFrmManPedidoVendaImportarCompra.btnAbrirProdutosClick(
  Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmCadProduto, FrmCadProduto);
  try
    FrmCadProduto.ShowModal
  finally
    FreeAndNil(FrmCadProduto);
  end;
end;

procedure TFrmManPedidoVendaImportarCompra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManPedidoVendaImportarCompra.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if not(ValidarCampos(mensagem, 'IMPORTAR'))   then
      raise Exception.Create(mensagem);
    if (MessageDlg('Tem certeza que deseja importar os Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    // Limpar Cabeçalho e itens
    UClassPedidoVenda.ImportarItensCompra(ParametroAbertura);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaImportarCompra.cxgrdbclmncxgrdbtblvw1ITEM_PROD_IDPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
begin
  inherited;
  try
    // Colocar MemoryTable de Itens em Edição
    if not(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Edit;
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'F';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoVendaImportarCompra.cxgrdbtblvw1EditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) or (Key = VK_LEFT) or (Key = VK_RIGHT) or (Key = VK_UP) or (Key = VK_DOWN) then
  begin
    if (DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.State in [dsEdit, dsInsert]) then
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Post;
    try
      CarregarDadosProduto;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmManPedidoVendaImportarCompra.edtPedidoCompraExit(Sender: TObject);
begin
  inherited;
  try
    if not(StrToIntDef(edtPedidoCompra.Text, 0) > 0) or not(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_ID.AsInteger > 0) then
      Exit;
    UClassPedidoVenda.AbrirQueryImportarCompra(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_ID.AsInteger, StrToInt(edtPedidoCompra.Text));
    if (not(ValidarCampos(mensagem, 'PEDIDO')))   then
    begin
      UClassPedidoVenda.FecharQueryImportarCompra;
      raise Exception.Create(mensagem);
    end;
    UClassPedidoVenda.CarregarItensPedido();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManPedidoVendaImportarCompra.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMEmpresa.fdqryPESQUISA_EMPRESA.Close;
  UClassPedidoVenda.FecharQueryImportarCompra;
end;

procedure TFrmManPedidoVendaImportarCompra.FormShow(Sender: TObject);
begin
  inherited;
  UClassEmpresa.AbrirQueryPesquisa(TGlobal.GetInstance.EmpId);
  cbbEmpresa.SetFocus;
end;

function TFrmManPedidoVendaImportarCompra.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if (pSituacao = 'PEDIDO') then
  begin
    if (DMPedidoVenda.fdqryIMPORTAR_PEDIDO_COMPRA.RecordCount <= 0) then
    begin
      mensagem := 'Não foi encontrada Pedido de Compra com esse código - VERIFIQUE';
      edtPedidoCompra.Clear;
      edtPedidoCompra.SetFocus;
      Exit;
    end;
  end
  else
  if (psituacao = 'IMPORTAR') then
  begin
    // Verificar se Todos os Itens da NFe
    DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.DisableControls;
    try
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.First;
      while not(DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Eof) do
      begin
        //Verificar se Todos os Itens da NFe tiveram os produtos associados
        if not (DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_PROD_ID.AsInteger > 0) then
        begin
          mensagem := 'Produto do item: ' + DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENSITEM_SEQ.AsString + ' não informado - VERIFIQUE';
          Result := False;
          Exit;
        end;
        DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.Next;
      end;
    finally
      DMPedidoVenda.fdmtbPEDIDO_COMPRA_ITENS.EnableControls;
    end;
  end;
  Result := True;
end;

end.
