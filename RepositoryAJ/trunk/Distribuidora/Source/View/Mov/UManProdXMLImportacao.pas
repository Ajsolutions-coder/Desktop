unit UManProdXMLImportacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Buttons, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxTextEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, cxDBEdit, Vcl.Menus, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses;

type
  TfrmManProdXMLImportacao = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    Label29: TLabel;
    dbedtPXI_PRODUTO: TJvDBComboEdit;
    dbedtPXI_COD_PROD_EMIT: TcxDBTextEdit;
    edtDescricaoProdutoNFe: TcxTextEdit;
    Label3: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtPXI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtPXI_PRODUTOExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  frmManProdXMLImportacao: TfrmManProdXMLImportacao;
  vPodeFechar: Boolean;

implementation

uses
  UDMNotaFiscalRecebida, UClassGlobal, UClassNotaFiscalRecebida, UntPesquisar, UClassProduto, UDMProduto, UFrmPesquisarProduto;

{$R *.dfm}

procedure TfrmManProdXMLImportacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do registro?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNotaFiscalRecebida.FinalizarCadastroProdutoXMLImportacao('CAN', Acao);
    ModalResult := mrCancel;
    vPodeFechar := True;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdXMLImportacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir o registro?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNotaFiscalRecebida.FinalizarCadastroProdutoXMLImportacao('CON', Acao);
    ModalResult := mrOk;
    vPodeFechar := True;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdXMLImportacao.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtDescricaoProduto.Clear;

  if not(DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMPPXI_PRODUTO.AsInteger > 0) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMPPXI_PRODUTO.AsInteger);
  try
    if (vProduto.PrdID = 0) then
    begin
      DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.Clear;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vProduto.PrdStatus = 'I') then
    begin
      raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
    end;

    if (DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_PROD_ID.AsInteger > 0) then
      edtDescricaoProduto.Text := vProduto.PrdDescricao;

  finally
    FreeAndNil(vProduto);
  end;

end;

procedure TfrmManProdXMLImportacao.dbedtPXI_PRODUTOButtonClick(Sender: TObject);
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
        DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMPPXI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        ParametroAbertura.pInteger01 := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
      end
      else
        dbedtPXI_PRODUTO.SetFocus;

      CarregarDadosProduto;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProdXMLImportacao.dbedtPXI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  CarregarDadosProduto
end;

procedure TfrmManProdXMLImportacao.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  inherited;
  CanClose := vPodeFechar;
end;

procedure TfrmManProdXMLImportacao.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
    ModalResult := mrOk;
    vPodeFechar := True;
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TfrmManProdXMLImportacao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalRecebida.IniciarCadastroProdutoXMLImportacao(Acao, ParametroAbertura);

    edtDescricaoProdutoNFe.Text := DMNotaFiscalRecebida.fdmtbXML_ITENSITEM_DESCRICAO.AsString;

    CarregarDadosProduto;

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtPXI_PRODUTO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalRecebida.fdqryTB_PROD_XML_IMP), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManProdXMLImportacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CÓDIGO PRODUTO', dbedtPXI_PRODUTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPXI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
