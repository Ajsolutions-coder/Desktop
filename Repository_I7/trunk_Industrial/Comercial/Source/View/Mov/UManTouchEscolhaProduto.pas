unit UManTouchEscolhaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, cxLabel, cxDBLabel, Vcl.DBCGrids, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls;

type
  TfrmManTouchEscolhaProduto = class(TFrmManPadrao)
    grpComCusto: TGroupBox;
    dbctrlgrd2: TDBCtrlGrid;
    cxdblblProduto: TcxDBLabel;
    cxdblblProdutoPreco: TcxDBLabel;
    imgCategoriaProduto: TImage;
    procedure FormShow(Sender: TObject);
    procedure dbctrlgrd2PaintPanel(DBCtrlGrid: TDBCtrlGrid; Index: Integer);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxdblblProdutoClick(Sender: TObject);
    procedure imgCategoriaProdutoClick(Sender: TObject);
    procedure cxdblblProdutoPrecoClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela();
    procedure AbrirTecladoComandaTouch();
  public
    { Public declarations }
  end;

var
  frmManTouchEscolhaProduto: TfrmManTouchEscolhaProduto;
  vSemFoto: string;

implementation

uses
  UClassOrcamento, UDMOrcamento, UClassGlobal, UFrmManTecladoComandaTouch;

{$R *.dfm}

procedure TfrmManTouchEscolhaProduto.AbrirTecladoComandaTouch;
begin
  try
    ParametroAbertura.pString04 := DMOrcamento.fdqryTB_ECFECF_COMIDA_KG.AsString;
    ParametroAbertura.pString05 := DMOrcamento.fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_ID.AsString;
    ParametroAbertura.pCurrency01 := DMOrcamento.fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_PRECO_VENDA.AsCurrency;
    frmManTecladoComandaTouch := TfrmManTecladoComandaTouch.Create(Self, 'A', ParametroAbertura);
    frmManTecladoComandaTouch.pTipoVenda := 'COMIDA KILO';
    frmManTecladoComandaTouch.ShowModal;
    keybd_event(VK_ESCAPE, 0, 0, 0);
  finally
    frmManTecladoComandaTouch.Release;
  end;
end;

procedure TfrmManTouchEscolhaProduto.AjustarControlesTela;
begin
  vSemFoto := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '/SemFoto.Jpg';
  UClassOrcamento.AbrirQueryListaTouchEscolhaProduto(DMOrcamento.fdqryTB_ECFECF_COMIDA_KG.AsInteger);
end;

procedure TfrmManTouchEscolhaProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManTouchEscolhaProduto.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManTouchEscolhaProduto.cxdblblProdutoClick(Sender: TObject);
begin
  inherited;
  AbrirTecladoComandaTouch;
end;

procedure TfrmManTouchEscolhaProduto.cxdblblProdutoPrecoClick(Sender: TObject);
begin
  inherited;
  AbrirTecladoComandaTouch;
end;

procedure TfrmManTouchEscolhaProduto.dbctrlgrd2PaintPanel(
  DBCtrlGrid: TDBCtrlGrid; Index: Integer);
var
  vArqImagem: String;
begin
  inherited;
  if (DMOrcamento.fdqryLISTA_TOUCH_PRO_ESCOLHA.RecordCount > 0) then
  begin
    vArqImagem := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString +
                  '\' +
                  DMOrcamento.fdqryLISTA_TOUCH_PRO_ESCOLHAPRD_FOTO.AsString;

    if FileExists(vArqImagem) then
      imgCategoriaProduto.Picture.LoadFromFile(vArqImagem)
    else
      imgCategoriaProduto.Picture.LoadFromFile(vSemFoto);
  end
  else
    imgCategoriaProduto.Picture := nil;
end;

procedure TfrmManTouchEscolhaProduto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrcamento.CarregarConfiguracaoECF;
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrcamento.fdqryTB_ORCAMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

procedure TfrmManTouchEscolhaProduto.imgCategoriaProdutoClick(Sender: TObject);
begin
  inherited;
  AbrirTecladoComandaTouch;
end;

end.
