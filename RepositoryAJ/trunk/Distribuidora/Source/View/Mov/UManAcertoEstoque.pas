unit UManAcertoEstoque;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons, UClassGlobal, UClassProduto,

  cxEdit,
  cxDBLookupComboBox, cxTextEdit, JvDBControls,
  JvDBCombobox, Vcl.Mask, cxDBEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvBaseEdits, JvExStdCtrls, JvCombobox, JvToolEdit, JvExMask,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons,
  dxSkinWXI, dxUIAClasses;

type
  TFrmManAcertoEstoque = class(TFrmManPadrao)
    lblCodigo: TLabel;
    lbl1: TLabel;
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    lbl2: TLabel;
    lbl30: TLabel;
    lbl3: TLabel;
    lbl23: TLabel;
    dbedtACE_ID: TcxDBTextEdit;
    dbedtACE_PRODUTO: TJvDBComboEdit;
    dbedtACE_DT_EMISSAO: TJvDBDateEdit;
    dbcbbACE_STATUS: TJvDBComboBox;
    dbedtACE_ESTOQUE_ANTIGO: TJvDBCalcEdit;
    edtDescricaoProduto: TcxTextEdit;
    lbl4: TLabel;
    btnPesquisarGrade: TSpeedButton;
    dbcbbACE_GRADE: TcxDBLookupComboBox;
    lbl5: TLabel;
    dbedtACE_ESTOQUE_NOVO: TJvDBCalcEdit;
    edtHISTORICO: TcxDBTextEdit;
    lblhistorico: TLabel;
    grpSetorDestino: TGroupBox;
    dbedtACE_SETOR_MOVIMENTO: TJvDBComboEdit;
    edtNomeSetor: TcxTextEdit;
    dbedtACE_REFERENCIA: TJvDBComboEdit;
    edtUnidade: TcxTextEdit;
    Label2: TLabel;
    dbedtACE_PRECO_VENDA_ANTIGO: TJvDBCalcEdit;
    Label3: TLabel;
    dbedtACE_PRECO_VENDA_NOVO: TJvDBCalcEdit;
    Label4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtACE_PRODUTOExit(Sender: TObject);
    procedure dbedtACE_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtACE_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbACE_TIPO_ESTOQUEChange(Sender: TObject);
    procedure dbedtACE_SETOR_MOVIMENTOButtonClick(Sender: TObject);
    procedure dbedtACE_SETOR_MOVIMENTOExit(Sender: TObject);
    procedure dbedtACE_REFERENCIAButtonClick(Sender: TObject);
    procedure dbedtACE_REFERENCIAExit(Sender: TObject);
    procedure dbedtACE_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto();
    procedure CarregarDadosSetor();
    procedure CarregarDadosReferencia;
  public
    { Public declarations }
    var
      vEstoqueNovo: Currency;
  end;

var
  FrmManAcertoEstoque: TFrmManAcertoEstoque;
  vPerUsuario: TPermissao;
  vPodeAtualizar: boolean;


implementation

{$R *.dfm}

uses UDMAcertoEstoque, UClassAcertoEstoque,
  UntPesquisar, UDMProduto, UClassSetorMov;

procedure TFrmManAcertoEstoque.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
       and
       (MessageDlg('Deseja cancelar Inclusão de Acerto de Estoque?', mtConfirmation, mbYesNo, 0) = mrNo))
    then
        Exit;

    UClassAcertoEstoque.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
    //Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar Acerto de Estoque?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    vEstoqueNovo := DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_NOVO.AsCurrency;

    UClassAcertoEstoque.FinalizarCadastro('CON', Acao, vPodeAtualizar);

    ModalResult := mrOk;
    //Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (dbedtACE_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
    edtUnidade.Text := vProduto.PrdUNVenda;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        edtDescricaoProduto.Clear;
        edtUnidade.Clear;
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.Clear;
        dbedtACE_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        edtUnidade.Clear;
        dbedtACE_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Ordem de Serviço.');
      end;
      edtDescricaoProduto.Text := vProduto.PrdDescricao;
      if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString = 'D') then
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO.AsCurrency := UClassProduto.RetornarEstoqueProduto(vProduto.PrdID)
      else
      if (DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE.AsString = 'L') then
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO.AsCurrency := UClassProduto.RetornarEstoqueProdutoNF(vProduto.PrdID);

      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRECO_VENDA_ANTIGO.AsCurrency := vProduto.PrdPrecoVenda;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManAcertoEstoque.CarregarDadosReferencia;
var
  vObjBarra: TProdutoCodBarras;
  vObjProduto: TProduto;
  vProdutoId, vEmpresa: Integer;
begin
  edtDescricaoProduto.Clear;
  edtUnidade.Clear;

  if (dbedtACE_REFERENCIA.Text = EmptyStr) then
    Exit;

  vObjBarra := UClassProduto.RetonarProdutoCodBarras(Trim(dbedtACE_REFERENCIA.Text));

  if (vObjBarra.PrdcProduto = 0) then
    Exit;

  vObjProduto := UClassProduto.RetornarDadosProduto(vObjBarra.PrdcProduto);

  try
    edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
    edtUnidade.Text := vObjProduto.PrdUNVenda;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vObjProduto.PrdID = 0) then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.Clear;
        dbedtACE_REFERENCIA.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;

      if (vObjProduto.PrdStatus = 'I') then
      begin
        if (MessageDlg('Produto INATIVO, deseja prosseguir para incluí-lo?', mtConfirmation, mbYesNo, 0) = mrNo) then
        begin
          DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.Clear;
          dbedtACE_REFERENCIA.SetFocus;
          Exit;
        end;
      end;

      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger  := vObjProduto.PrdID;
      edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
      edtUnidade.Text := vObjProduto.PrdUNVenda;
    end;
  finally
    FreeAndNil(vObjProduto);
  end;
end;

procedure TFrmManAcertoEstoque.CarregarDadosSetor;
var
  vSetorMov: TSetorMov;
begin
  if (dbedtACE_SETOR_MOVIMENTO.Text = EmptyStr) then
  begin
    edtNomeSetor.Clear;
    Exit;
  end;
  vSetorMov := UClassSetorMov.RetornarDadosSetorMov(DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_SETOR_MOVIMENTO.AsInteger);
  try
    edtNomeSetor.Text := vSetorMov.SetorDescricao;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vSetorMov.SetorId = 0) then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_SETOR_MOVIMENTO.Clear;
        dbedtACE_SETOR_MOVIMENTO.SetFocus;
        raise Exception.Create('Setor Movimentação informado não Existe');
      end;
      if (vSetorMov.SetorStatus = 'I') then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_SETOR_MOVIMENTO.Clear;
        edtNomeSetor.Clear;
        dbedtACE_SETOR_MOVIMENTO.SetFocus;
        raise Exception.Create('Setor Movimentação INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vSetorMov);
  end;
end;

procedure TFrmManAcertoEstoque.dbcbbACE_TIPO_ESTOQUEChange(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, False, true), 850, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos / Serviços';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
      end
      else
        dbedtACE_PRODUTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtACE_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtACE_PRODUTOButtonClick(Sender);
end;

procedure TFrmManAcertoEstoque.dbedtACE_SETOR_MOVIMENTOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassSetorMov.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Setor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_SETOR_MOVIMENTO.AsInteger := UClassSetorMov.RetornaQueryPesquisa.FieldByName('TIPM_ID').AsInteger;
        CarregarDadosSetor;
        dbedtACE_SETOR_MOVIMENTO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassSetorMov.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_SETOR_MOVIMENTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSetor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_REFERENCIAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 1030, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_REFERENCIA.AsString := DMProduto.fdqryPESQUISA_PRODUTOPRD_COD_BARRAS.AsString;
        CarregarDadosReferencia;
      end
      else
        dbedtACE_PRODUTO.SetFocus;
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

procedure TFrmManAcertoEstoque.dbedtACE_REFERENCIAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosReferencia;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManAcertoEstoque.dbedtACE_REFERENCIAKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtACE_REFERENCIA.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtACE_REFERENCIAButtonClick(Sender);
end;

procedure TFrmManAcertoEstoque.FormShow(Sender: TObject);
begin
  inherited;
  //Verifico se tem permissão de alterar o preço de venda
  vPerUsuario := TGlobal.GetInstance.HabilitarFuncoesForm('act_Cad_Produto');
  dbedtACE_PRECO_VENDA_NOVO.Enabled := (vPerUsuario.pAlterar = 'S');
  vEstoqueNovo := 0;
  vPodeAtualizar := True;

  try
    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      grpSetorDestino.Visible := False;
      Self.Height := 367;
    end;

    UClassAcertoEstoque.IniciarCadastro(Acao, ParametroAbertura);

    if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      dbedtACE_PRODUTO.Enabled := not(ParametroAbertura.pInteger02 > 0);
      dbedtACE_PRECO_VENDA_NOVO.Enabled := not(ParametroAbertura.pInteger02 > 0);
      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_PRODUTO.AsInteger := ParametroAbertura.pInteger02;
      DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUEACE_HISTORICO.AsString := 'ACERTO DE ESTOQUE';
    end;

    CarregarDadosProduto;

    if (Acao = 'I') then
    begin
      if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
      begin
        dbedtACE_REFERENCIA.Visible := True;
        dbedtACE_PRODUTO.Visible := False;
        dbedtACE_REFERENCIA.SetFocus
      end
      else
      begin
        dbedtACE_REFERENCIA.Visible := False;
        dbedtACE_PRODUTO.Visible := True;
        if not(ParametroAbertura.pInteger02 > 0) then
          dbedtACE_PRODUTO.SetFocus
        else
        begin
          dbedtACE_ESTOQUE_NOVO.SetFocus;
          vPodeAtualizar := False;
        end;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMAcertoEstoque.fdqryTB_ACERTO_ESTOQUE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManAcertoEstoque.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
