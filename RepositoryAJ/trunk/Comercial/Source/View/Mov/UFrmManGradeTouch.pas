unit UFrmManGradeTouch;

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
  cxDBLabel, dxGDIPlusClasses;

type
  TFrmManGradeTouch = class(TFrmManPadrao)
    pnlSemCusto: TPanel;
    pnlComCusto: TPanel;
    grpSemCusto: TGroupBox;
    dbctrlgrd1: TDBCtrlGrid;
    grpComCusto: TGroupBox;
    dbctrlgrd2: TDBCtrlGrid;
    cxdblblGRA_DESCRICAO: TcxDBLabel;
    cxdblblPRDGI_DESCRICAO: TcxDBLabel;
    btnBalcão: TBitBtn;
    btnViagem: TBitBtn;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnViagemClick(Sender: TObject);
    procedure btnBalcãoClick(Sender: TObject);
    procedure dbctrlgrd1Click(Sender: TObject);
    procedure cxdblblGRA_DESCRICAOClick(Sender: TObject);
    procedure imgComplementoSemCustoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela();
    procedure AdicionarRetirarComplemento(pStatus: string; pValor: Currency);
    procedure IncluirProdutoComGrade(pLocalVenda: string);
  public
    { Public declarations }
  end;

var
  FrmManGradeTouch: TFrmManGradeTouch;
  vSemFoto: string;

implementation

uses
  UDMOrcamento, UClassOrcamento, UClassGlobal, UFrmManBalcaoTouch, UClassProduto;

{$R *.dfm}

procedure TFrmManGradeTouch.AdicionarRetirarComplemento(pStatus: string; pValor: Currency);
begin
  ParametroAbertura.pString01   := pStatus;
  ParametroAbertura.pCurrency01 := pValor;

  //Refres na tabela
  DMOrcamento.fdqryLISTA_ORCAMENTO_ITEM.Refresh;
  //Coloco no painel
  if frmManBalcaoTouch.vItemSelecionado > 0 then
    frmManBalcaoTouch.dbctrlgrdProdVendidos.PanelIndex := frmManBalcaoTouch.vItemSelecionado;
  // Atualizo o valor vendido
  UClassOrcamento.CalcularOrcamento;
end;

procedure TFrmManGradeTouch.AjustarControlesTela;
begin
  Self.WindowState := wsMaximized;
  pnlControles.SetFocus;
  //Carrega imagem sem foto
  vSemFoto := DMOrcamento.fdqryTB_ECFECF_CAMINHO_IMAGENS.AsString + '/SemFoto.Jpg';
end;

procedure TFrmManGradeTouch.btnBalcãoClick(Sender: TObject);
begin
  inherited;
  IncluirProdutoComGrade('B');
  btnConfirmarClick(Sender);
end;

procedure TFrmManGradeTouch.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManGradeTouch.btnViagemClick(Sender: TObject);
begin
  inherited;
  IncluirProdutoComGrade('V');
  btnConfirmarClick(Sender);
end;

procedure TFrmManGradeTouch.cxdblblGRA_DESCRICAOClick(
  Sender: TObject);
begin
  inherited;
  dbctrlgrd1Click(Sender);
end;

procedure TFrmManGradeTouch.dbctrlgrd1Click(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AbrirQueryListaGradeIdentificacao(ParametroAbertura.pString02,
                                                    DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCHPRDG_GRADE.AsString,
                                                    ParametroAbertura.pCurrency01);
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.Refresh;
end;

procedure TFrmManGradeTouch.FormShow(Sender: TObject);
begin
  inherited;
  UClassOrcamento.AbrirQueryListaGradeProduto(ParametroAbertura.pString02,
                                              ParametroAbertura.pString03);
  DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCH.Refresh;

  UClassOrcamento.AbrirQueryListaGradeIdentificacao(ParametroAbertura.pString02,
                                                    DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCHPRDG_GRADE.AsString,
                                                    ParametroAbertura.pCurrency01);
  DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCH.Refresh;
end;

procedure TFrmManGradeTouch.imgComplementoSemCustoClick(Sender: TObject);
begin
  inherited;
  dbctrlgrd1Click(Sender);
end;

procedure TFrmManGradeTouch.IncluirProdutoComGrade(pLocalVenda: string);
var
  vObjProduto: TProduto;
begin
  IF (DMOrcamento.fdqryLISTA_PRODUTO_TOUCH.RecordCount > 0) then
  begin
    vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsInteger);

    // Vender o Produto
    vObjProduto.PrdQtdeEstoque := DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_QUANTIDADE.AsCurrency;

    // Preço de venda do Produto
    vObjProduto.PrdPrecoVenda := DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_PRECO_VENDA.AsCurrency;

    // Grade do Produto
    vObjProduto.PrdGrade := DMOrcamento.fdqryLISTA_PROD_GRADE_TOUCHPRDG_GRADE.AsInteger;

    // Grade Identificacao do Produto
    vObjProduto.PrdGradeIdent := DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_SEQUENCIA.AsInteger;

    // Produto depende de outra metade
    vObjProduto.PrdGradeIdentDep := DMOrcamento.fdqryLISTA_GRADE_QTDE_TOUCHPRDGI_DEPENDENTE.AsString;

    if (vObjProduto.PrdQtdeEstoque = 0) then
      Exit;

    UClassOrcamento.IncluirOrcamentoItem(vObjProduto,
                                         vObjProduto.PrdQtdeEstoque,
                                         DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_ID.AsString,
                                         pLocalVenda,
                                         DMOrcamento.fdqryLISTA_PRODUTO_TOUCHPRD_UTILIZAR_GRADE.AsString);

    // Atualizo o valor vendido
    UClassOrcamento.CalcularOrcamento;
  end;

end;

end.
