unit UManPesquisaIMendesNovo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBasic, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxImage, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  dxLayoutLookAndFeels, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, Vcl.StdCtrls,
  cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls, JvExStdCtrls,
  JvCombobox, dxUIAClasses, Vcl.Buttons;

type
  TFrmManPesquisaIMendesNovo = class(TFrmManPadrao)
    Panel1: TPanel;
    lbl1: TLabel;
    Label2: TLabel;
    btnBuscarProduto: TcxButton;
    edtPesquisa: TcxTextEdit;
    cbbTipo: TJvComboBox;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1IMENDES_ID: TcxGridDBColumn;
    cxGridDBTableView1IMENDES_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView1IMENDES_BARRAS: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnBuscarProdutoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AssociarProduto;
  public
    { Public declarations }
  end;

var
  FrmManPesquisaIMendesNovo: TFrmManPesquisaIMendesNovo;

implementation

{$R *.dfm}

uses UDMBase, UClassGlobal, UDMImendesNovo, UClassIMendesApiNovo, UClassProduto,
  UDMProduto;

procedure TFrmManPesquisaIMendesNovo.AssociarProduto;
var
  pAbertura: TParametro;
  vListaProdutos: TStringList;
  vCodProduto, vDescProduto,  vTipoCodigo, vCodIMendes, vRefeicao: string;
begin
  InitParametro(pAbertura);
  pAbertura.pInteger01 := DMImendesNovo.fdqryLISTA_CONSULTA_IMENDESPRD_ID.AsInteger;

  if (pAbertura.pInteger01 > 0) then
  begin
    ConstruiSplash('Associando produto', 'V', False);
    try
      pAbertura.pInteger01 := pAbertura.pInteger01;

      UClassProduto.IniciarCadastro('A', pAbertura);
        DMProduto.fdqryTB_PRODUTOPRD_CODIGO_IMENDES.AsInteger := DMImendesNovo.fdmtbRETORNO_PRODUTOIMENDES_ID.AsInteger;
      UClassProduto.FinalizarCadastro('CON', 'A');
    finally
      DestruirSplash();
      TIMendesApiNovo.FecharProgresso;
    end;
  end;
end;

procedure TFrmManPesquisaIMendesNovo.btnBuscarProdutoClick(Sender: TObject);
var
  i: Integer;
  vTipo: string;
begin
  inherited;

  case cbbTipo.ItemIndex of
    0: vTipo := '0';
  end;

  ConstruiSplash('Aguarde... Consultando produtos!', 'V', False);

  TIMendesApiNovo.ConectarIMendesApi;

  DMBase.DTImendesApi.listaprodutos(edtPesquisa.Text, IntToStr(cbbTipo.ItemIndex));

  if (DMImendesNovo.fdmtbRETORNO_PRODUTO.RecordCount > 0) then
  begin
    DMImendesNovo.fdmtbRETORNO_PRODUTO.EmptyDataSet;
    DMImendesNovo.fdmtbRETORNO_PRODUTO.Close;
    DMImendesNovo.fdmtbRETORNO_PRODUTO.Open;
  end;

  try
    for I := 0 to Pred(DMBase.DTImendesApi.Retornaprodutos.Count) do
    begin
     DMImendesNovo.fdmtbRETORNO_PRODUTO.Insert;
     DMImendesNovo.fdmtbRETORNO_PRODUTOIMENDES_ID.AsString := DMBase.DTImendesApi.Retornaprodutos[i].id;
     DMImendesNovo.fdmtbRETORNO_PRODUTOIMENDES_DESCRICAO.AsString := DMBase.DTImendesApi.Retornaprodutos[i].descricao;
     DMImendesNovo.fdmtbRETORNO_PRODUTOIMENDES_BARRAS.AsString := DMBase.DTImendesApi.Retornaprodutos[i].ean;
     DMImendesNovo.fdmtbRETORNO_PRODUTO.Post;
    end;
  finally
    DMImendesNovo.fdmtbRETORNO_PRODUTO.Refresh;
    DMImendesNovo.fdmtbRETORNO_PRODUTO.First;
    DestruirSplash();
  end;

end;

procedure TFrmManPesquisaIMendesNovo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManPesquisaIMendesNovo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  AssociarProduto;
  ModalResult := mrOk;
end;

procedure TFrmManPesquisaIMendesNovo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if ((key = VK_F4) and (btnBuscarProduto.Visible)) then
    btnBuscarProduto.Click;
end;

procedure TFrmManPesquisaIMendesNovo.FormShow(Sender: TObject);
begin
  inherited;
  edtPesquisa.SetFocus;
  edtPesquisa.Text := parametroabertura.pString01;
end;

end.
