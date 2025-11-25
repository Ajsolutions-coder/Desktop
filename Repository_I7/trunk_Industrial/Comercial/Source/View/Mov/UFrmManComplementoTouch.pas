unit UFrmManComplementoTouch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.DBCGrids, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxLabel,
  cxDBLabel, dxGDIPlusClasses, cxTextEdit, cxMemo;

type
  TfrmManComplementoTouch = class(TFrmManPadrao)
    pnlSemCusto: TPanel;
    pnlComCusto: TPanel;
    grpSemCusto: TGroupBox;
    dbctrlgrd1: TDBCtrlGrid;
    grpComCusto: TGroupBox;
    dbctrlgrd2: TDBCtrlGrid;
    imgComplementoSemCusto: TImage;
    cxdblblCOM_DESCRICAO_SEM_CUSTO: TcxDBLabel;
    imgComplementoComCusto: TImage;
    cxdblblCOM_DESCRICAO_COM_CUSTO: TcxDBLabel;
    btnBalcão: TBitBtn;
    btnViagem: TBitBtn;
    pnl1: TPanel;
    grpObservacao: TGroupBox;
    mmoObservacao: TcxMemo;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnViagemClick(Sender: TObject);
    procedure btnBalcãoClick(Sender: TObject);
    procedure dbctrlgrd1Click(Sender: TObject);
    procedure dbctrlgrd2Click(Sender: TObject);
    procedure imgComplementoComCustoClick(Sender: TObject);
    procedure cxdblblCOM_DESCRICAO_COM_CUSTOClick(Sender: TObject);
    procedure cxdblblCOM_DESCRICAO_SEM_CUSTOClick(Sender: TObject);
    procedure imgComplementoSemCustoClick(Sender: TObject);
    procedure dbctrlgrd1PaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure FormShow(Sender: TObject);
    procedure dbctrlgrd2PaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure mmoObservacaoPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela();
    procedure AdicionarRetirarComplemento(pStatus: string; pValor: Currency);
  public
    { Public declarations }
  end;

var
  frmManComplementoTouch: TfrmManComplementoTouch;
  vSemFoto: string;

implementation

uses
  UDMOrcamento, UClassOrcamento, UClassGlobal, UFrmManBalcaoTouch;

{$R *.dfm}

procedure TfrmManComplementoTouch.AdicionarRetirarComplemento(pStatus: string; pValor: Currency);
begin
  ParametroAbertura.pString01   := pStatus;
  ParametroAbertura.pCurrency01 := pValor;

  if (DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.RecordCount > 0) then
  begin
    if (pStatus = 'R') then
    begin
      // Incluir Complemento
      ParametroAbertura.pInteger03 := DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEMCOM_ID.AsInteger;
      UClassOrcamento.IncluirComplementoProdutoOrcamentoItemTouch(ParametroAbertura);
    end
    else
    begin
      // Incluir Complemento
      ParametroAbertura.pInteger03 := DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COMCOM_ID.AsInteger;
      UClassOrcamento.IncluirComplementoProdutoOrcamentoItemTouch(ParametroAbertura);
    end;
  end;

  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM_COMPL.Refresh;

  //Refres na tabela
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
  //Coloco no painel
  if not(DMOrcamento.fdqryTB_ECFECF_PERGUNTAR_LOCAL_VENDA.AsString = 'N') then
  begin
    if frmManBalcaoTouch.vItemSelecionado > 0 then
      frmManBalcaoTouch.dbctrlgrdProdVendidos.PanelIndex := frmManBalcaoTouch.vItemSelecionado;
  end;

  // Atualizo o valor vendido
  UClassOrcamento.CalcularOrcamento;
end;

procedure TfrmManComplementoTouch.AjustarControlesTela;
begin
  Self.WindowState := wsMaximized;
  pnlControles.SetFocus;
end;

procedure TfrmManComplementoTouch.btnBalcãoClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AlterarLocalPedidoProduto(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                            'B');
  btnConfirmarClick(Sender);
end;

procedure TfrmManComplementoTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (Trim(mmoObservacao.Text) <> EmptyStr) then
  begin
    UClassOrcamento.AlterarObservacaoItem(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                          DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                          mmoObservacao.Text);
  end;
  Self.Close;
end;

procedure TfrmManComplementoTouch.btnViagemClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AlterarLocalPedidoProduto(DMOrcamento.fdqryTB_ORCAMENTOORC_ID.AsInteger,
                                            DMOrcamento.fdqryLISTA_ORCAMENTO_ITEMORCI_SEQUENCIAL.AsInteger,
                                            'V');
  btnConfirmarClick(Sender);
end;

procedure TfrmManComplementoTouch.cxdblblCOM_DESCRICAO_COM_CUSTOClick(
  Sender: TObject);
begin
  inherited;
  dbctrlgrd2Click(Sender);
end;

procedure TfrmManComplementoTouch.cxdblblCOM_DESCRICAO_SEM_CUSTOClick(
  Sender: TObject);
begin
  inherited;
  dbctrlgrd1Click(Sender);
end;

procedure TfrmManComplementoTouch.dbctrlgrd1Click(Sender: TObject);
begin
  inherited;
  AdicionarRetirarComplemento('R', 0);
end;

procedure TfrmManComplementoTouch.dbctrlgrd1PaintPanel(DBCtrlGrid: TDBCtrlGrid;
  Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEM.RecordCount > 0) then
  begin
    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_SEMCOM_FOTO.AsString;

    if FileExists(vArqImagem) then
      imgComplementoSemCusto.Picture.LoadFromFile(vArqImagem)
    else
      imgComplementoSemCusto.Picture.LoadFromFile(vSemFoto);
  end
  else
    imgComplementoSemCusto.Picture := nil;
end;

procedure TfrmManComplementoTouch.dbctrlgrd2Click(Sender: TObject);
begin
  inherited;
  AdicionarRetirarComplemento('A', DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COMCOM_VALOR.AsCurrency);
end;

procedure TfrmManComplementoTouch.dbctrlgrd2PaintPanel(DBCtrlGrid: TDBCtrlGrid;
  Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COM.RecordCount > 0) then
  begin
    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_PROD_COMPL_TOUCH_COMCOM_FOTO.AsString;

    if FileExists(vArqImagem) then
      imgComplementoComCusto.Picture.LoadFromFile(vArqImagem)
    else
      imgComplementoComCusto.Picture.LoadFromFile(vSemFoto);
  end
  else
    imgComplementoComCusto.Picture := nil;
end;

procedure TfrmManComplementoTouch.FormShow(Sender: TObject);
begin
  inherited;
  vSemFoto := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '/SemFoto.Jpg';
  if (DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_UTILIZAR_GRADE.AsString = 'S') then
  begin
    btnConfirmar.Visible := True;
    btnBalcão.Visible := False;
    btnViagem.Visible := False;
  end
  else
  begin
    btnConfirmar.Visible := False;
    btnBalcão.Visible := True;
    btnViagem.Visible := True;
  end;
end;

procedure TfrmManComplementoTouch.imgComplementoComCustoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrd2Click(Sender);
end;

procedure TfrmManComplementoTouch.imgComplementoSemCustoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrd1Click(Sender);
end;

procedure TfrmManComplementoTouch.mmoObservacaoPropertiesChange(
  Sender: TObject);
var
  vTotal: Integer;
begin
  inherited;

  vTotal := (500 - Length(mmoObservacao.Text));

  grpObservacao.Caption := '| Observação | (' +
                           IntToStr(vTotal) +
                           ' caracteres restantes)';
end;

end.
