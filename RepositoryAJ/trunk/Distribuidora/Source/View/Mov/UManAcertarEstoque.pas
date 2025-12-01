unit UManAcertarEstoque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalc, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TFrmManAcertarEstoque = class(TFrmManPadrao)
    Label7: TLabel;
    gpbInformacoesProduto: TGroupBox;
    Label4: TLabel;
    Label19: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    edtCodProduto: TcxTextEdit;
    edtNomeProduto: TcxTextEdit;
    edtCodBarras: TcxTextEdit;
    edtStatus: TcxTextEdit;
    edtPesquisa: TEdit;
    Label3: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    edtEstoqueDepositoNovo: TcxCalcEdit;
    edtEstoqueLojaNovo: TcxCalcEdit;
    edtEstoqueDepositoAtual: TcxCalcEdit;
    edtEstoqueLojaAtual: TcxCalcEdit;
    procedure edtPesquisaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosProduto(pTipo: String);
    procedure AjustarControleTela(pTipo: String);
    procedure AbrirPesquisaProduto();
  public
    { Public declarations }
  end;

var
  FrmManAcertarEstoque: TFrmManAcertarEstoque;

implementation

{$R *.dfm}

uses UClassProduto, UClassGlobal, UFrmPesquisarProduto, UDMProduto,
  UClassAcertoEstoque, UDMAcertoEstoque;

{ TFrmManAcertarEstoque }

procedure TFrmManAcertarEstoque.AbrirPesquisaProduto;
begin
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        edtPesquisa.Text := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsString;
        CarregarDadosProduto('ID');
      end;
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

procedure TFrmManAcertarEstoque.AjustarControleTela(pTipo: String);
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;

  btnConfirmar.Enabled := True;
  btnConfirmar.Visible := True;
  btnCancelar.Enabled := True;
  btnCancelar.Visible := True;

  btnFechar.Visible := False;

  if pTipo = 'SHOW' then
  begin
    edtCodProduto.Clear;
    edtNomeProduto.Clear;
    edtCodBarras.Clear;
    edtStatus.Clear;
    edtEstoqueLojaAtual.Clear;
    edtEstoqueLojaNovo.Clear;
    edtEstoqueDepositoAtual.Clear;
    edtEstoqueDepositoNovo.Clear;

    edtPesquisa.SetFocus;
  end;

  if pTipo = 'LIMPA' then
  begin
    edtPesquisa.Clear;
    edtPesquisa.SetFocus;
  end;
end;

procedure TFrmManAcertarEstoque.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManAcertarEstoque.btnConfirmarClick(Sender: TObject);
var
  pParametroAb: TParametro;
begin
  inherited;
  try
    if (edtCodProduto.Text = EmptyStr) then
    begin
      MessageDlg('Produto não informado - Verifique', mtWarning, [mbOk], 0);
      exit;
    end;

    if (edtEstoqueLojaNovo.Text = EmptyStr) and (edtEstoqueDepositoNovo.Text = EmptyStr) then
    begin
      MessageDlg('Nenhum estoque novo informado - Verifique', mtWarning, [mbOk], 0);
      exit;
    end;

    if (edtEstoqueDepositoNovo.Text <> EmptyStr) then
    begin
      pParametroAb.pInteger01 := 0;
      UClassAcertoEstoque.IniciarCadastro('I', pParametroAb);
      try
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger := StrToInt(edtCodProduto.Text);
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString := 'D';
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO.AsCurrency := edtEstoqueDepositoAtual.Value;
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_NOVO.AsCurrency := edtEstoqueDepositoNovo.Value;
      finally
        UClassAcertoEstoque.FinalizarCadastro('CON', 'I');
      end;
    end;

    if (edtEstoqueLojaNovo.Text <> EmptyStr) then
    begin
      pParametroAb.pInteger01 := 0;
      UClassAcertoEstoque.IniciarCadastro('I', pParametroAb);
      try
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger := StrToInt(edtCodProduto.Text);
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString := 'L';
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO.AsCurrency := edtEstoqueLojaAtual.Value;
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_NOVO.AsCurrency := edtEstoqueLojaNovo.Value;
      finally
        UClassAcertoEstoque.FinalizarCadastro('CON', 'I');
      end;
    end;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmManAcertarEstoque.CarregarDadosProduto(pTipo: String);
Var
  objProduto : TProduto;
  vObjProdCodBarras : TProdutoCodBarras;
  IdProduto : Integer;

begin
  try
    edtEstoqueLojaNovo.Clear;
    edtEstoqueDepositoNovo.Clear;
    IdProduto := 0;

    if (pTipo = 'EAN') and (edtPesquisa.Text <> EmptyStr) then
    begin
      vObjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(edtPesquisa.Text);
      try
        IdProduto := vobjProdCodBarras.PrdcProduto;
      finally
        FreeAndNil(vobjProdCodBarras);
      end;
    end;

    if not(IdProduto > 0) then
      IdProduto := StrToIntDef(edtPesquisa.Text, 0);

    objProduto := UClassProduto.RetornarDadosProduto(IdProduto);

    //objProduto := UClassProduto.RetornarDadosProdutoCompraVenda(pIdProduto);

    edtCodProduto.Text  := IntToStr(objProduto.PrdID);
    edtNomeProduto.Text := objProduto.PrdDescricao;
    edtCodBarras.Text   := objProduto.PrdCodBarras;

    if objProduto.PrdStatus = 'A' then
      edtStatus.Text    := 'ATIVO'
    else
      edtStatus.Text    := 'INATIVO';

    edtEstoqueDepositoAtual.Text     := FormatCurr(',0.0000', UclassProduto.RetornarEstoqueProduto(objProduto.PrdID));
    edtEstoqueLojaAtual.Text         := FormatCurr(',0.0000', UclassProduto.RetornarEstoqueProdutoNF(objProduto.PrdID));

    {Caso não encontrar PRODUTO para o ID informado}
    if (objProduto.PrdID = 0) then
    begin
      MessageDlg('NÃO EXISTE PRODUTO CADASTRADO PARA ESTE CÓDIGO! VERIFIQUE!', mtWarning, [mbOK], 0);
      AjustarControleTela('SHOW');
    end;

  finally
    objProduto.Free;
  end;
end;

procedure TFrmManAcertarEstoque.edtPesquisaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  try
    if (key = VK_RETURN) and (edtPesquisa.Text <> EmptyStr) then
    begin
      CarregarDadosProduto('EAN');
    end;

    if (key = VK_RETURN) and (edtPesquisa.Text = EmptyStr) then
    begin
      AbrirPesquisaProduto();
    end;

    if (Key = VK_RETURN) then
      AjustarControleTela('LIMPA');

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertarEstoque.FormShow(Sender: TObject);
begin
  inherited;
  try
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.
