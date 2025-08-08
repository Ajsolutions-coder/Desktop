unit UManTransfEstoqueItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, cxDBEdit, Vcl.Mask, JvExMask,
  JvToolEdit, cxTextEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManTransfEstoqueItem = class(TFrmManPadrao)
    lbl3: TLabel;
    lbl8: TLabel;
    lbl2: TLabel;
    lbl9: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    dbedtTREI_PRODUTO: TJvDBComboEdit;
    dbedtTREI_SEQUENCIA: TcxDBTextEdit;
    dbedtTREI_QUANTIDADE: TJvDBCalcEdit;
    Label1: TLabel;
    Label2: TLabel;
    edtDescricaoProdutoDest: TcxTextEdit;
    dbedtTREI_PRODUTO_DETINADO: TJvDBComboEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtTREI_PRODUTOExit(Sender: TObject);
    procedure dbedtTREI_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtTREI_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtTREI_PRODUTO_DETINADOExit(Sender: TObject);
    procedure dbedtTREI_PRODUTO_DETINADOButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosProduto();
    procedure CarregarDadosProdutoOutEmp();
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarcontrolesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManTransfEstoqueItem: TFrmManTransfEstoqueItem;
  vEstoque: Currency;

implementation

{$R *.dfm}

uses UDMTransfEstoque, UClassTransfEstoque, UClassGlobal, UClassProduto,
  UFrmPesquisarProduto, UDMProduto, UntPesquisar, UDMEmpresa;

procedure TFrmManTransfEstoqueItem.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosProduto();
    CarregarDadosProdutoOutEmp();
    if (Acao = 'I') or (Acao = 'A') then
      dbedtTREI_PRODUTO.SetFocus;
  end;
end;

procedure TFrmManTransfEstoqueItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item da Transferência de Estoque?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTransfEstoque.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoqueItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item da Transferência de Estoque?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassTransfEstoque.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoqueItem.CarregarDadosProduto;
var
  vObjProduto: TProduto;
  vProdutoId, vEmpresa: Integer;
begin
  edtDescricaoProduto.Clear;
  if (dbedtTREI_PRODUTO.Text = EmptyStr) then
    Exit;

  vObjProduto := UClassProduto.RetornarDadosProduto(StrToInt(dbedtTREI_PRODUTO.text));
  try
    edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vObjProduto.PrdID = 0) then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.Clear;
        dbedtTREI_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;

      if (vObjProduto.PrdStatus = 'I') then
      begin
        if (MessageDlg('Produto INATIVO, deseja prosseguir para incluí-lo?', mtConfirmation, mbYesNo, 0) = mrNo) then
        begin
          DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.Clear;
          dbedtTREI_PRODUTO.SetFocus;
          Exit;
        end;
      end;

      vEstoque := vObjProduto.PrdEstoqueDeposito;
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsInteger  := vObjProduto.PrdID;
      edtDescricaoProduto.Text := vObjProduto.PrdDescricao;

      if not(DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsInteger > 0) then
      begin
        // preencher Produto Equivalente se existir
        vProdutoId := UClassTransfEstoque.RetornarProdutoEquivalente(DMEmpresa.fdqryPESQUISA_EMPRESAEMP_CNPJ.AsString,
                                                                     DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsString,
                                                                     DMTransfEstoque.fdtrnsTransfEstoque);

        vEmpresa := TGlobal.GetInstance.EmpId;
        TGlobal.GetInstance.EmpId := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger;
        try
          // Buscar por codigo barras
          if not(vProdutoId > 0) and (vObjProduto.PrdCodBarras <> EmptyStr) then
          begin
            vProdutoId := UClassProduto.RetonarProdutoCodBarras(Trim(vObjProduto.PrdCodBarras)).PrdcProduto;
          end;

          if not(vProdutoId > 0) then
          begin
            vProdutoId := UClassProduto.RetornarProdutoMesmaDescricao(TGlobal.GetInstance.GetInstance.EmpId,
                                                                      Trim(vObjProduto.PrdDescricao),
                                                                      DMTransfEstoque.fdtrnsTransfEstoque);
          end;
          if (vProdutoId > 0) then
          begin
            DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsInteger := vProdutoId;
            CarregarDadosProdutoOutEmp;
          end;
        finally
          TGlobal.GetInstance.EmpId := vEmpresa;
        end;
      end;
    end;
  finally
    FreeAndNil(vObjProduto);
  end;
end;

procedure TFrmManTransfEstoqueItem.CarregarDadosProdutoOutEmp;
var
  vObjProduto: TProduto;
begin
  edtDescricaoProdutoDest.Clear;
  if (dbedtTREI_PRODUTO_DETINADO.Text = EmptyStr) then
    Exit;

  vObjProduto := UClassTransfEstoque.RetornarDadosProdutoOutEmp(DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsInteger);
  edtDescricaoProdutoDest.Text := vObjProduto.PrdDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vObjProduto.PrdID = 0) then
    begin
      DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.Clear;
      dbedtTREI_PRODUTO_DETINADO.SetFocus;
      raise Exception.Create('Produto informado não cadastrado');
    end;
    if (vObjProduto.PrdStatus = 'I') then
    begin
      if (MessageDlg('Produto INATIVO, deseja prosseguir para incluí-lo?', mtConfirmation, mbYesNo, 0) = mrNo) then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.Clear;
        dbedtTREI_PRODUTO_DETINADO.SetFocus;
        Exit;
      end;
    end;
    DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsInteger  := vObjProduto.PrdID;
    edtDescricaoProdutoDest.Text := vObjProduto.PrdDescricao;
  end;

end;

procedure TFrmManTransfEstoqueItem.dbedtTREI_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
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

procedure TFrmManTransfEstoqueItem.dbedtTREI_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoqueItem.dbedtTREI_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtTREI_PRODUTO.text = EmptyStr) then
    dbedtTREI_PRODUTOButtonClick(self);
end;

procedure TFrmManTransfEstoqueItem.dbedtTREI_PRODUTO_DETINADOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassTransfEstoque.RetornarQueryPesquisaProdOutEmpresa(DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos Empresa Destinada';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsInteger := DMTransfEstoque.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProdutoOutEmp;
      end;
    finally
      FrmPesquisar.Release;
      DMTransfEstoque.fdqryPESQUISA_PRODUTO_ESTOQUE.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoqueItem.dbedtTREI_PRODUTO_DETINADOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProdutoOutEmp();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoqueItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    vEstoque := 0;
    UClassTransfEstoque.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;


function TFrmManTransfEstoqueItem.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTREI_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTREI_PRODUTO_DETINADO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE.AsCurrency > 0) then
  begin
    mensagem := 'Campo obrigatório QUANTIDADE deve ser maior que zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTREI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE.AsCurrency > vEstoque) then
  begin
    mensagem := 'ESTOQUE do produto insuficiente.';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTREI_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
