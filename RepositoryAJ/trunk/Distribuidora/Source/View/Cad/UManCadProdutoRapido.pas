unit UManCadProdutoRapido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit,
  cxDBEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB,
  cxDBData, cxCheckBox, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, FireDAC.Comp.Client, Vcl.Menus, cxButtons;

type
  TfrmManCadProdutoRapido = class(TFrmManPadrao)
    pnlTopoEsquerda: TPanel;
    grpDadosProduto: TGroupBox;
    lbl36: TLabel;
    lbl41: TLabel;
    lbl44: TLabel;
    edtCodigo: TcxTextEdit;
    edtDescricao: TcxTextEdit;
    edtPrecoVenda: TJvCalcEdit;
    edtBarras: TcxTextEdit;
    Label1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure IncluirDadosDestino();
  public
    { Public declarations }
  end;

var
  frmManCadProdutoRapido: TfrmManCadProdutoRapido;
  vCodProd: Integer;

implementation

uses
  UDMProduto, UClassProduto, UClassGlobal, UDMAuditoria, UDMBase;

{$R *.dfm}

procedure TfrmManCadProdutoRapido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
 end;


procedure TfrmManCadProdutoRapido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if (Trim(edtDescricao.Text) = EmptyStr) then
  begin
    edtDescricao.SetFocus;
    raise Exception.Create('DESCRIÇÃO NÃO PODE SER VAZIO.');
  end;

  if (edtPrecoVenda.Value = 0) then
  begin
    edtPrecoVenda.SetFocus;
    raise Exception.Create('PREÇO DE VENDA NÃO PODE SER VAZIO.');
  end;

  IncluirDadosDestino;
  Close;
end;

procedure TfrmManCadProdutoRapido.FormShow(Sender: TObject);
begin
  inherited;
  edtDescricao.SetFocus;
  vCodProd := TGlobal.GetInstance.proximoID('TB_PRODUTO');;

  edtBarras.Text := ParametroAbertura.pString10;
  edtCodigo.Text := IntToStr(vCodProd);
end;

procedure TfrmManCadProdutoRapido.IncluirDadosDestino;
var
  QueryTrib, QueryProd, QueryInsert, QueryInsertBar, QueryInsertTrib: TFDQuery;
begin
  try
    QueryInsert := TFDQuery.Create(nil);
    QueryInsert.Connection := DMBase.fdconBase;
    QueryInsert.Transaction := DMProduto.fdtrnsProduto;
    QueryInsert.Close;
    QueryInsert.SQL.Clear;
    QueryInsert.SQL.Add(' insert into TB_PRODUTO (PRD_EMPRESA,                      ');
    QueryInsert.SQL.Add('                         PRD_ID,                           ');
    QueryInsert.SQL.Add('                         PRD_STATUS,                       ');
    QueryInsert.SQL.Add('                         PRD_DESCRICAO,                    ');
    QueryInsert.SQL.Add('                         PRD_TIPO_PRODUTO,                 ');
    QueryInsert.SQL.Add('                         PRD_PRECO_VENDA,                  ');
    QueryInsert.SQL.Add('                         PRD_DT_CADASTRO)                  ');
    QueryInsert.SQL.Add(' values (:PRD_EMPRESA,                                     ');
    QueryInsert.SQL.Add('         :PRD_ID,                                          ');
    QueryInsert.SQL.Add('         :PRD_STATUS,                                      ');
    QueryInsert.SQL.Add('         :PRD_DESCRICAO,                                   ');
    QueryInsert.SQL.Add('         :PRD_TIPO_PRODUTO,                                ');
    QueryInsert.SQL.Add('         :PRD_PRECO_VENDA,                                 ');
    QueryInsert.SQL.Add('         :PRD_DT_CADASTRO)                                 ');

    QueryInsert.ParamByName('PRD_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryInsert.ParamByName('PRD_ID').AsInteger := vCodProd;
    QueryInsert.ParamByName('PRD_STATUS').AsString := 'A';
    QueryInsert.ParamByName('PRD_DESCRICAO').AsString := edtDescricao.Text;
    QueryInsert.ParamByName('PRD_TIPO_PRODUTO').AsString := 'N';
    QueryInsert.ParamByName('PRD_PRECO_VENDA').AsCurrency := edtPrecoVenda.Value;
    QueryInsert.ParamByName('PRD_DT_CADASTRO').AsDate := getNow;

    QueryInsert.ExecSQL;
    QueryInsert.Close;
  finally
    FreeAndNil(QueryInsert);
  end;

  try
    QueryInsertBar := TFDQuery.Create(nil);
    QueryInsertBar.Connection := DMBase.fdconBase;
    QueryInsertBar.Transaction := DMProduto.fdtrnsProduto;
    QueryInsertBar.Close;
    QueryInsertBar.SQL.Clear;
    QueryInsertBar.SQL.Add(' insert into TB_PROD_CODIGO_BARRAS (PRDC_EMPRESA,          ');
    QueryInsertBar.SQL.Add('                                    PRDC_PRODUTO,          ');
    QueryInsertBar.SQL.Add('                                    PRDC_COD_BARRAS,       ');
    QueryInsertBar.SQL.Add('                                    PRDC_PRINCIPAL)        ');
    QueryInsertBar.SQL.Add(' values (:PRDC_EMPRESA,                                    ');
    QueryInsertBar.SQL.Add('         :PRDC_PRODUTO,                                    ');
    QueryInsertBar.SQL.Add('         :PRDC_COD_BARRAS,                                 ');
    QueryInsertBar.SQL.Add('         :PRDC_PRINCIPAL)                                  ');

    QueryInsertBar.ParamByName('PRDC_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryInsertBar.ParamByName('PRDC_PRODUTO').AsInteger := vCodProd;
    QueryInsertBar.ParamByName('PRDC_COD_BARRAS').AsString := ParametroAbertura.pString10;
    QueryInsertBar.ParamByName('PRDC_PRINCIPAL').AsString := 'S';

    QueryInsertBar.ExecSQL;
    QueryInsertBar.Close;
  finally
    FreeAndNil(QueryInsert);
  end;

  try
    QueryInsertTrib := TFDQuery.Create(nil);
    QueryInsertTrib.Connection := DMBase.fdconBase;
    QueryInsertTrib.Transaction := DMProduto.fdtrnsProduto;
    QueryInsertTrib.Close;
    QueryInsertTrib.SQL.Clear;
    QueryInsertTrib.SQL.Add(' insert into TB_PRODUTO_TRIBUTO(PRDT_EMPRESA,                    ');
    QueryInsertTrib.SQL.Add('                                PRDT_PRODUTO,                    ');
    QueryInsertTrib.SQL.Add('                                PRDT_TIPO_PRODUTO)               ');
    QueryInsertTrib.SQL.Add('                       values (:PRDT_EMPRESA,                    ');
    QueryInsertTrib.SQL.Add('                               :PRDT_PRODUTO,                    ');
    QueryInsertTrib.SQL.Add('                               :PRDT_TIPO_PRODUTO)               ');
    QueryInsertTrib.ParamByName('PRDT_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    QueryInsertTrib.ParamByName('PRDT_PRODUTO').AsInteger := vCodProd;
    QueryInsertTrib.ParamByName('PRDT_TIPO_PRODUTO').AsString := '00';
    QueryInsertTrib.ExecSQL;
    QueryInsertTrib.Close;
  finally
    FreeAndNil(QueryInsertTrib);
  end;
end;

end.
