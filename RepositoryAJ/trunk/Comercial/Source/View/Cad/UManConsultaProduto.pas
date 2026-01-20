unit UManConsultaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmManConsultaProduto = class(TFrmManPadrao)
    gpbInformacoesProduto: TGroupBox;
    Label4: TLabel;
    edtCodProduto: TcxTextEdit;
    Label19: TLabel;
    edtNomeProduto: TcxTextEdit;
    Label2: TLabel;
    edtCodBarras: TcxTextEdit;
    Label3: TLabel;
    edtMarca: TcxTextEdit;
    Label1: TLabel;
    edtStatus: TcxTextEdit;
    Label5: TLabel;
    edtPrecoVenda: TcxTextEdit;
    Label6: TLabel;
    edtEstoque: TcxTextEdit;
    Label7: TLabel;
    edtPesquisa: TEdit;
    procedure FormShow(Sender: TObject);
    procedure edtPesquisaEnter(Sender: TObject);
    procedure edtPesquisaExit(Sender: TObject);
    procedure edtPesquisaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtPesquisaKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(Tipo : string);
    procedure CarregarDadosProduto(pTipo: String);
    procedure AbrirPesquisaProduto();
  public
    { Public declarations }
  end;

var
  FrmManConsultaProduto: TFrmManConsultaProduto;

implementation

{$R *.dfm}

uses UDMProduto, UClassGlobal, UClassProduto, UClassProdMarca, UClassOrcamento,
  UDMOrcamento, UFrmOrcamentoPesquisaProduto;

procedure TFrmManConsultaProduto.AbrirPesquisaProduto;
var
  vSqlPadraoPesquisa: string;
begin
  try
    //Abrir tela pesquisa produto
    vSqlPadraoPesquisa := DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Text;
    UClassOrcamento.AbrirQueryPesquisaProduto;
    Application.CreateForm(TFrmOrcamentoPesquisaProduto, FrmOrcamentoPesquisaProduto);
    try
      if (FrmOrcamentoPesquisaProduto.ShowModal = mrOk) then
      begin
        edtPesquisa.Text := DMOrcamento.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto('ID');
      end;
    finally
      //Fechar query pesquisa produto
      UClassOrcamento.FecharQueryPesquisaProduto;
      DMOrcamento.fdqryPESQUISA_PRODUTO.SQL.Text := vSqlPadraoPesquisa;
      FreeAndNil(FrmOrcamentoPesquisaProduto);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
    end;
  end;
end;

procedure TFrmManConsultaProduto.AjustarControlesTela(Tipo: string);
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;

  btnCancelar.Enabled := False;
  btnCancelar.Visible := False;
  btnConfirmar.Enabled := False;
  btnConfirmar.Visible := False;
  btnFechar.Visible := True;
  btnFechar.BringToFront;
  btnFechar.Enabled := True;

  if Tipo = 'SHOW' then
  begin
    edtCodProduto.Clear;
    edtNomeProduto.Clear;
    edtCodBarras.Clear;
    edtMarca.Clear;
    edtStatus.Clear;
    edtPrecoVenda.Clear;
    edtEstoque.Clear;

    edtPesquisa.SetFocus;
  end;

  if Tipo = 'LIMPA' then
  begin
    edtPesquisa.Clear;
    edtPesquisa.SetFocus;
  end;
end;

procedure TFrmManConsultaProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManConsultaProduto.CarregarDadosProduto(pTipo: String);
Var
  objProduto : TProduto;
  vObjProdCodBarras : TProdutoCodBarras;
  objMarca : TProdMarca;
  IdProduto : Integer;

begin
  try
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
    objMarca   := UClassProdMarca.RetornaDadosMarca(objProduto.PrdMarca);

    edtCodProduto.Text  := IntToStr(objProduto.PrdID);
    edtNomeProduto.Text := objProduto.PrdDescricao;
    edtCodBarras.Text   := objProduto.PrdCodBarras;
    edtMarca.Text       := objMarca.PMarNome;

    if objProduto.PrdStatus = 'A' then
      edtStatus.Text    := 'ATIVO'
    else
      edtStatus.Text    := 'INATIVO';

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (DMOrcamento.fdqryTB_ECFECF_VAREJO_SHOPPING.AsInteger = 0) then
        edtPrecoVenda.Text := FormatFloat(',0.00', objProduto.PrdPrecoVarejo)
      else
      if (DMOrcamento.fdqryTB_ECFECF_VAREJO_SHOPPING.AsInteger = 1) then
        edtPrecoVenda.Text := FormatFloat(',0.00', objProduto.PrdPrecoShopping)
      else
        edtPrecoVenda.Text  := FormatFloat(',0.00', objProduto.PrdPrecoVenda);
    end
    else
      edtPrecoVenda.Text  := FormatFloat(',0.00', objProduto.PrdPrecoVenda);

    edtEstoque.Text     := FormatCurr(',0.0000', UclassProduto.RetornarEstoqueProduto(objProduto.PrdID));

    {Caso não encontrar PRODUTO para o ID informado}
    if (objProduto.PrdID = 0) then
    begin
      MessageDlg('NÃO EXISTE PRODUTO CADASTRADO PARA ESTE CÓDIGO! VERIFIQUE!', mtWarning, [mbOK], 0);
      AjustarControlesTela('SHOW');
    end;

  finally
    objProduto.Free;
    objMarca.Free;
  end;
end;

procedure TFrmManConsultaProduto.edtPesquisaEnter(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := False;
end;

procedure TFrmManConsultaProduto.edtPesquisaExit(Sender: TObject);
begin
  inherited;
  ACBrEnterTab.EnterAsTab := True;
end;

procedure TFrmManConsultaProduto.edtPesquisaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  try
    if (key = VK_RETURN) and (edtPesquisa.Text <> EmptyStr) then
      CarregarDadosProduto('EAN');

    if (key = VK_F4) and (edtPesquisa.Text = EmptyStr) then
      AbrirPesquisaProduto();

    if (Key = VK_RETURN) then
      AjustarControlesTela('LIMPA');

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConsultaProduto.edtPesquisaKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
//  if (Key = #42) then
//  begin
//    key := #0;
//    edtQtd.Text := FormatFloat(',0.000', StrToFloat(edtCodBarras.Text));
//    edtCodBarras.Clear;
//    edtCodBarras.SetFocus;
//  end
//  else
//  if (Key <> #44) and not(TGlobal.GetInstance.VerificarCaracterNumerais(key)) then
//    key := #0
//  else
//  if (Key = #39) then
//    key := #0;
end;

procedure TFrmManConsultaProduto.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_ESCAPE) then
  begin
    podeFechar := True;
  //    FrmManConsultaProduto.Release;
//    FreeAndNil(FrmManConsultaProduto);
  end;
end;

procedure TFrmManConsultaProduto.FormShow(Sender: TObject);
begin
  inherited;
  try
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

end.

