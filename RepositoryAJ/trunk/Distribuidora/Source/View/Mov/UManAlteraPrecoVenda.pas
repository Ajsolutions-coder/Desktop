unit UManAlteraPrecoVenda;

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
  cxDropDownEdit, cxCalc, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TfrmManAlteraPrecoVenda = class(TFrmManPadrao)
    pnl1: TPanel;
    lblCodigoBarras: TLabel;
    lbl1: TLabel;
    edtPrecoVenda: TJvCalcEdit;
    lblDescricao: TLabel;
    edtCodigo: TJvComboEdit;
    lblStatus: TLabel;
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
    procedure GravarDadosProduto(pId: string; pPreco: Currency);
    procedure LimparCustoVenda();
  public
    { Public declarations }
  end;

var
  frmManAlteraPrecoVenda: TfrmManAlteraPrecoVenda;
  pCodigoProduto: string;

implementation

uses
  UClassProduto, UDMProduto, UDMBase, UClassGlobal, UntPesquisar, UClassAuditoria, UClassRegistroUtilizado, UManCadProdutoRapido;

{$R *.dfm}

procedure TfrmManAlteraPrecoVenda.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManAlteraPrecoVenda.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  GravarDadosProduto(pCodigoProduto, edtPrecoVenda.Value);
  lblStatus.Caption := 'Produtos(s) atualizado(s): ' + FormatFloat('####0', UClassProduto.VerificaTotalRegistrosAtualizados);
  lblStatus.Refresh;
  edtCodigo.Clear;
  lblDescricao.Caption := EmptyStr;
  edtPrecoVenda.Clear;
  edtCodigo.SetFocus;
end;

procedure TfrmManAlteraPrecoVenda.btnZerarCustoClick(Sender: TObject);
begin
  inherited;
    if (MessageDlg('Deseja realmente limpar os preços de custo e venda?', mtConfirmation, mbYesNo, 0) = mrYes) then
    begin
      if (MessageDlg('Último aviso. Tem certeza que deseja limpar os preços de custo e venda?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        //LimparCustoVenda;
        MessageDlg('Fim do Processamento.', mtInformation, [mbOK], 0);
      end;
    end;
end;

procedure TfrmManAlteraPrecoVenda.edtCodigoBarraKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
    ProcuraProduto;
end;

procedure TfrmManAlteraPrecoVenda.edtCodigoButtonClick(Sender: TObject);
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

procedure TfrmManAlteraPrecoVenda.edtCodigoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then
  begin
    ProcuraProduto;
    Key := 0;
  end;
end;

procedure TfrmManAlteraPrecoVenda.edtPrecoVendaEnter(Sender: TObject);
begin
  inherited;
  if (Trim(edtCodigo.Text) = EmptyStr) then
  begin
    edtCodigo.SetFocus;
  end;
end;

procedure TfrmManAlteraPrecoVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F8) then
  //  LimparCustoVenda;
end;

procedure TfrmManAlteraPrecoVenda.FormShow(Sender: TObject);
begin
  inherited;
  edtCodigo.SetFocus;
  lblStatus.Caption := 'Produtos(s) atualizado(s): ' + FormatFloat('####0', UClassProduto.VerificaTotalRegistrosAtualizados);
  lblStatus.Refresh;
end;

procedure TfrmManAlteraPrecoVenda.GravarDadosProduto(pId: string; pPreco: Currency);
var
  Query, QryBarra: TFDQuery;
  vMarkup: Currency;
  vCodigoProduto: integer;
  vTexto, vMensagem: String;
  vProduto: Tproduto;
begin
  vMarkup := 0;
  QryAnterior := TFDQuery.Create(nil);
  QryNovo := TFDQuery.Create(nil);
  QryBarra := TFDQuery.Create(nil);
  try
    QryAnterior.Connection := DMBase.fdconBase;
    QryAnterior.Transaction := DMProduto.fdtrnsProduto;

    QryNovo.Connection := DMBase.fdconBase;
    QryNovo.Transaction := DMProduto.fdtrnsProduto;

    QryBarra.Connection := DMBase.fdconBase;
    QryBarra.Transaction := DMProduto.fdtrnsProduto;

    QryAnterior.SQL.Add(' select first 1                                                                                  ');
    QryAnterior.SQL.Add('      tb_prod_codigo_barras.prdc_cod_barras,                                                     ');
    QryAnterior.SQL.Add('      tb_produto.prd_preco_custo,                                                                ');
    QryAnterior.SQL.Add('      tb_produto.prd_descricao                                                                   ');
    QryAnterior.SQL.Add('  from tb_prod_codigo_barras                                                                     ');
    QryAnterior.SQL.Add('     left outer join tb_produto on (tb_prod_codigo_barras.prdc_empresa = tb_produto.prd_empresa) and (tb_prod_codigo_barras.prdc_produto = tb_produto.prd_id) ');
    QryAnterior.SQL.Add(' where                                                                                           ');
    QryAnterior.SQL.Add('     (tb_prod_codigo_barras.prdc_empresa = :prd_empresa)                                         ');
    QryAnterior.SQL.Add('   and                                                                                           ');
    QryAnterior.SQL.Add('     (tb_prod_codigo_barras.prdc_principal =  ''S'')                                             ');
    QryAnterior.SQL.Add('   and                                                                                           ');
    QryAnterior.SQL.Add('     (tb_prod_codigo_barras.prdc_cod_barras like ' + QuotedStr('%' + pId + '%') + ')             ');

//    QryAnterior.SQL.SaveToFile(ExtractFilePath(Application.ExeName) + '/sql.txt');

    QryAnterior.ParamByName('PRD_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
    QryAnterior.Open();

    if ((QryAnterior.RecordCount = 0) and (Length(pId) < 8)) then
    begin
      QryAnterior.Close;
      QryAnterior.SQL.Clear;
      QryAnterior.SQL.Add(' select * from TB_PRODUTO                                       ');
      QryAnterior.SQL.Add(' where                                                          ');
      QryAnterior.SQL.Add('     (PRD_EMPRESA = :PRD_EMPRESA)                               ');
      QryAnterior.SQL.Add('   and                                                          ');
      QryAnterior.SQL.Add('     (PRD_ID = :PRD_ID)                                         ');
      QryAnterior.ParamByName('PRD_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
      QryAnterior.ParamByName('PRD_ID').AsString := pId;
      QryAnterior.Open();
    end;

    if (QryAnterior.RecordCount > 0) then
    begin

      if (QryAnterior.FieldByName('PRD_PRECO_CUSTO').AsFloat > 0) then
        vMarkup :=  ((pPreco
                    - QryAnterior.FieldByName('PRD_PRECO_CUSTO').AsFloat)
                    / QryAnterior.FieldByName('PRD_PRECO_CUSTO').AsFloat * 100);

      if (vMarkup <= 0) then
        vMarkup := 0;

      Query := TFDQuery.Create(nil);
      try
        Query.Connection := DMBase.fdconBase;
        Query.Transaction := DMProduto.fdtrnsProduto;
        Query.Close;
        Query.SQL.Clear;
        Query.SQL.Add(' update TB_PRODUTO                           ');
        Query.SQL.Add('     set PRD_PRECO_VENDA = :PRD_PRECO_VENDA  ');

        if (vMarkup > 0) then
        begin
          Query.SQL.Add('         ,PRD_LUCRO = :PRD_LUCRO            ');
          Query.ParamByName('PRD_LUCRO').AsCurrency := vMarkup;
        end;

        Query.SQL.Add(' where                                       ');
        Query.SQL.Add('     (PRD_EMPRESA = :PRD_EMPRESA)            ');
        Query.SQL.Add('   and                                       ');
        Query.SQL.Add('     (PRD_ID = :PRD_ID)                      ');

        Query.ParamByName('PRD_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
        Query.ParamByName('PRD_ID').AsString := pId;
        Query.ParamByName('PRD_PRECO_VENDA').AsCurrency := pPreco;

        Query.ExecSQL;
        Query.Close;
      finally
        FreeAndNil(Query);
      end;

      QryNovo.Close;
      QryNovo.SQL.Clear;
      QryNovo.SQL.Add(' select * from TB_PRODUTO                    ');
      QryNovo.SQL.Add(' where                                       ');
      QryNovo.SQL.Add('     (PRD_EMPRESA = :PRD_EMPRESA)            ');
      QryNovo.SQL.Add('   and                                       ');
      QryNovo.SQL.Add('     (PRD_ID = :PRD_ID)                      ');
      QryNovo.ParamByName('PRD_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
      QryNovo.ParamByName('PRD_ID').AsString := pId;
      QryNovo.Open();

      UClassAuditoria.AuditarQuery('TB_PRODUTO',
                                   'PRODUTOS',
                                   pId,
                                   QryAnterior.FieldByName('PRD_DESCRICAO').AsString,
                                   'A',
                                   getNow,
                                   QryAnterior,
                                   QryNovo,
                                   DMProduto.fdtrnsProduto,
                                   TGlobal.GetInstance.UsuId);

      QryAnterior.Close;
      QryNovo.Close;
    end
    else
    begin
      if (MessageDlg('PRODUTO NÃO ENCONTRADO. Deseja incluí-lo?', mtConfirmation, mbYesNo, 0) = mrYes) then
      begin
        ParametroAbertura.pInteger01 := 0;
        ParametroAbertura.pString10 := edtCodigo.Text;
        try
          frmManCadProdutoRapido := TfrmManCadProdutoRapido.Create(Self, 'I', ParametroAbertura);
          frmManCadProdutoRapido.ShowModal;
        finally
          frmManCadProdutoRapido.Release;
          ParametroAbertura.pString10 := EmptyStr;
        end;
      end;
    end;
  finally
    FreeAndNil(QryAnterior);
    FreeAndNil(QryNovo);
  end;
end;

procedure TfrmManAlteraPrecoVenda.LimparCustoVenda;
var
  Query: TFDQuery;
begin
//  Query := TFDQuery.Create(nil);
//  try
//    Query.Connection := DMBase.fdconBase;
//    Query.Transaction := DMProduto.fdtrnsProduto;
//    Query.Close;
//    Query.SQL.Clear;
//    Query.SQL.Add(' update TB_PRODUTO                            ');
//    Query.SQL.Add('     set PRD_PRECO_VENDA = ''0'',             ');
//    Query.SQL.Add('         PRD_PRECO_CUSTO = ''0''              ');
//    Query.SQL.Add(' where                                        ');
//    Query.SQL.Add('     (PRD_EMPRESA = :PRD_EMPRESA)             ');
//    Query.ParamByName('PRD_EMPRESA').AsInteger  := TGlobal.GetInstance.EmpId;
//    Query.ExecSQL;
//    Query.Close;
//  finally
//    FreeAndNil(Query);
//  end;
end;

procedure TfrmManAlteraPrecoVenda.ProcuraProduto;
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
          vObjProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigo.Text))
        else
          vObjProduto := UClassProduto.RetornarDadosProduto(StrToInt('0'));
      end;

      if vObjProduto.PrdID > 0 then
      begin
        pCodigoProduto := IntToStr(vObjProduto.PrdID);
        lblDescricao.Caption := vObjProduto.PrdDescricao;
        edtPrecoVenda.Text := FormatCurr('##,##0.00', vObjProduto.PrdPrecoVenda);
      end
      else
      begin
        //MessageDlg('Produto não encontrado.', mtInformation, [mbOK], 0);
        GravarDadosProduto(Trim(edtCodigo.Text), edtPrecoVenda.Value);
        edtCodigo.Clear;
        edtCodigo.SetFocus;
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
