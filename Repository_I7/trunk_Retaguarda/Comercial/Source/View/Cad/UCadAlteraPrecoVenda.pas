unit UCadAlteraPrecoVenda;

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
  dxSkinXmas2008Blue, Vcl.StdCtrls, cxTextEdit, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, FireDAC.Comp.Client, cxMaskEdit,
  cxDropDownEdit, cxCalc;

type
  TfrmCadAlteraPrecoVenda = class(TFrmManPadrao)
    pnl1: TPanel;
    lblCodigoBarras: TLabel;
    lbl1: TLabel;
    edtPrecoVenda: TJvCalcEdit;
    lblDescricao: TLabel;
    edtCodigo: TJvComboEdit;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoBarraKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnZerarCustoClick(Sender: TObject);
    procedure edtPrecoVendaEnter(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtCodigoButtonClick(Sender: TObject);
    procedure edtCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure ProcuraProduto();
    procedure GravarDadosProduto(pId: Integer; pPreco: Currency);
    procedure LimparCustoVenda();
  public
    { Public declarations }
  end;

var
  frmCadAlteraPrecoVenda: TfrmCadAlteraPrecoVenda;
  pCodigoProduto: Integer;

implementation

uses
  UClassProduto, UDMProduto, UDMBase, UClassGlobal, UntPesquisar;

{$R *.dfm}

procedure TfrmCadAlteraPrecoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmCadAlteraPrecoVenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  GravarDadosProduto(pCodigoProduto, edtPrecoVenda.Value);
  edtCodigo.Clear;
  lblDescricao.Caption := EmptyStr;
  edtPrecoVenda.Clear;
  edtCodigo.SetFocus;
end;

procedure TfrmCadAlteraPrecoVenda.btnZerarCustoClick(Sender: TObject);
begin
  inherited;
    if (MessageDlg('Deseja realmente limpar os preços de custo e venda?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      if (MessageDlg('Último aviso. Tem certeza que deseja limpar os preços de custo e venda?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        LimparCustoVenda;
        MessageDlg('Fim do Processamento.', mtInformation, [mbOK], 0);
      end;
    end;
end;

procedure TfrmCadAlteraPrecoVenda.edtCodigoBarraKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
    ProcuraProduto;
end;

procedure TfrmCadAlteraPrecoVenda.edtCodigoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigo.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        ProcuraProduto;
      end
      else
        edtCodigo.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmCadAlteraPrecoVenda.edtCodigoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
    ProcuraProduto;
end;

procedure TfrmCadAlteraPrecoVenda.edtPrecoVendaEnter(Sender: TObject);
begin
  inherited;
  if (Trim(edtCodigo.Text) = EmptyStr) then
  begin
    edtCodigo.SetFocus;
  end;
end;

procedure TfrmCadAlteraPrecoVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) then
    LimparCustoVenda;
end;

procedure TfrmCadAlteraPrecoVenda.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigo.SetFocus;
end;

procedure TfrmCadAlteraPrecoVenda.GravarDadosProduto(pId: Integer; pPreco: Currency);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PRODUTO                           ');
    Query.SQL.Add('     set PRD_PRECO_VENDA = :PRD_PRECO_VENDA  ');
    Query.SQL.Add(' where                                       ');
    Query.SQL.Add('     (PRD_EMPRESA = :PRD_EMPRESA)            ');
    Query.SQL.Add('   and                                       ');
    Query.SQL.Add('     (PRD_ID = :PRD_ID)                      ');
    Query.ParamByName('PRD_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ParamByName('PRD_ID').AsInteger := pId;
    Query.ParamByName('PRD_PRECO_VENDA').AsCurrency := pPreco;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmCadAlteraPrecoVenda.LimparCustoVenda;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMProduto.fdtrnsProduto;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_PRODUTO                            ');
    Query.SQL.Add('     set PRD_PRECO_VENDA = ''0'',             ');
    Query.SQL.Add('         PRD_PRECO_CUSTO = ''0''              ');
    Query.SQL.Add(' where                                        ');
    Query.SQL.Add('     (PRD_EMPRESA = :PRD_EMPRESA)             ');
    Query.ParamByName('PRD_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

procedure TfrmCadAlteraPrecoVenda.ProcuraProduto;
var
  vObjBarras: TProdutoCodBarras;
  vObjProduto: TProduto;
  vIdProduto: Integer;
begin

  if (Trim(edtCodigo.Text) = EmptyStr) then
  begin
    edtCodigo.SetFocus;
    edtCodigo.Clear;
    raise Exception.Create('Código de Barras não pode ser vazio.');
  end;

  try
    try
      vObjBarras := UClassProduto.RetonarProdutoCodBarras(edtCodigo.Text);

      if vObjBarras.PrdcProduto > 0 then
        vObjProduto := UClassProduto.RetornarDadosProduto(vObjBarras.PrdcProduto)
      else
      begin
        if (Length(edtCodigo.Text) < 8) then
          vObjProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigo.Text));
      end;

      if vObjProduto.PrdID > 0 then
      begin
        pCodigoProduto := vObjProduto.PrdID;
        lblDescricao.Caption := vObjProduto.PrdDescricao;
        edtPrecoVenda.Text := FormatCurr('##,##0.00', vObjProduto.PrdPrecoVenda);
      end
      else
      begin
        MessageDlg('Produto não encontrado.', mtInformation, [mbOK], 0);
        edtCodigo.Clear;
      end;

    finally
      FreeAndNil(vObjBarras);
      FreeAndNil(vObjProduto);
    end;
  Except
    //
  end;
end;

end.
