unit UManNFCe;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxContainer, cxTextEdit,
  cxMemo, cxDBEdit, dxGDIPlusClasses, Vcl.ExtCtrls, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Vcl.StdCtrls, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Winapi.MMSystem, UClassGlobal, UClassProduto,
  ACBrUtil, Vcl.OleCtrls, SHDocVw, JvExStdCtrls, JvCombobox, JvDBCombobox,
  UClassNaturezaOperacao;

type
  TfrmManNFCe = class(TFrmManPadrao)
    lblMensagem: TLabel;
    pnlCupom: TPanel;
    gridItens: TcxGrid;
    gridItensDBTableView1: TcxGridDBTableView;
    gridItensLevel1: TcxGridLevel;
    pnlFundo: TPanel;
    pnlTotais: TPanel;
    lbl3: TLabel;
    lbl2: TLabel;
    dbedtFC_PEDIDO_TOTAL: TcxDBCurrencyEdit;
    dbedtFC_VOLUME: TcxDBCurrencyEdit;
    pgcFotoObservacao: TPageControl;
    tsFoto: TTabSheet;
    pnlFotoProduto: TPanel;
    imgProduto: TImage;
    tsObservacao: TTabSheet;
    dbmmoObservacao: TcxDBMemo;
    pnlInformacaoProduto: TPanel;
    imgProdutoDescricao: TImage;
    lblProduto: TLabel;
    lblDescricaoProduto: TLabel;
    Label7: TLabel;
    imgF1_MenuFiscal: TImage;
    lblTabelaPreco: TLabel;
    pnlVendaItem: TPanel;
    lbl1: TLabel;
    edtProdutoID: TcxTextEdit;
    edtQtd: TcxTextEdit;
    gridItensDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableView1PEVI_SEQUENCIA: TcxGridDBColumn;
    gridItensDBTableView1PEVI_QUANTIDADE: TcxGridDBColumn;
    gridItensDBTableView1PEVI_UN_VENDA: TcxGridDBColumn;
    gridItensDBTableView1PEVI_VALOR_UNITARIO: TcxGridDBColumn;
    gridItensDBTableView1PEVI_VALOR_TOTAL: TcxGridDBColumn;
    gridItensDBTableView1PEVI_STATUS: TcxGridDBColumn;
    gridItensDBTableView1PEVI_COD_DIGITADO: TcxGridDBColumn;
    pnlStatusItem: TPanel;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtProdutoIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnConfNFeClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    procedure VenderProduto(pAcao, pCodigo: string; pApenasCodBarras: Boolean);
    procedure MostrarMensagem(pMensagem: string);
    procedure MostrarDadosProduto(pObjProduto: Tproduto);
    procedure CarregarImagemProduto();
    procedure AbrirTelaFinalizarNFCe();

  public
    { Public declarations }
  end;

var
  frmManNFCe: TfrmManNFCe;
  vNaturezaOperacao: TNaturezaOperacao;

implementation

uses
  UDMPedidoVenda, UClassPedidoVenda, UFrmProdutoNaoCadastrado, UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, ULoadingNFe, UManEmpresa, UClassUsuario, UClassCliente, UClassFornecedor, UClassBoleto, UCadBoletoConf, UManNFCeFinaliza, UDMBase;

{$R *.dfm}

procedure TfrmManNFCe.AbrirTelaFinalizarNFCe;
var
  vTroco: Currency; // Guardar valor do troco para mostrar na tela
  vFechar: Boolean;
begin
  frmManNFCeFinaliza := TfrmManNFCeFinaliza.Create(Owner);
  try
    // Abre tela para finalizar Cupom
    if (frmManNFCeFinaliza.ShowModal = mrOk) then
    begin
      // Finalizar
      try
        UClassPedidoVenda.FinalizarCadastro('CON', Acao);

        PodeFechar := True;
        Self.Close;
      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
        end;
      end;
    end
    else
    begin
      AjustarControlesTela('SHOW');
    end;
  finally
    frmManNFCeFinaliza.Release;
  end;
end;

procedure TfrmManNFCe.AjustarControlesTela(pSituacao: String);
begin
  if (Acao = 'I') or (Acao = 'A') then
  begin
    // Limpar campos para incluir novo item
    edtProdutoID.Clear;
    edtQtd.Text := '1,000';
    if (edtProdutoID.Enabled) then
      edtProdutoID.SetFocus;
    if (DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.RecordCount > 0) then
      lblMensagem.Caption := 'Venda em Andamento'
    else
    begin
      lblMensagem.Caption := 'Aguardando Produtos';
      lblProduto.Caption := 'Aguardando Produtos';
    end;
  end
  else
  if (Acao = 'N') then
  begin
    btnConfirmarClick(Self);
  end;
end;

procedure TfrmManNFCe.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da NFC-e?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassPedidoVenda.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNFCe.btnConfirmarClick(Sender: TObject);
var
  pAberturaNF: TParametro;
  vPedido: Integer;
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o NFC-e?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o NFC-e?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassPedidoVenda.FinalizarCadastro('CON', Acao);

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNFCe.btnConfNFeClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  vAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vAberturaEmpresa);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
  end;
  AjustarControlesTela('NFCE');
end;

procedure TfrmManNFCe.CarregarImagemProduto;
var
  vCaminhoLogo: string;
begin
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\parmasoft.png';
  if FilesExists(vCaminhoLogo) then
    imgProduto.Picture.LoadFromFile(vCaminhoLogo)
  else
  begin
    vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\parmasoft.jpg';
    if FilesExists(vCaminhoLogo) then
    begin
      imgProduto.Picture.LoadFromFile(vCaminhoLogo);
    end;
  end;
end;

procedure TfrmManNFCe.edtProdutoIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) then // Se pressionar Enter vende Produto ou cancela item cupom
  begin
    gridItens.ActiveView.DataController.BeginUpdate;
    DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.DisableControls;
    try
      if (StrToCurr(edtQtd.Text) > 0) and (edtProdutoID.Text <> EmptyStr) then
        VenderProduto('EAN', Trim(edtProdutoID.Text), False);
      AjustarControlesTela('SHOW');
    finally
      DMPedidoVenda.fdqryLISTA_PEDIDO_VENDA_ITEM.EnableControls;
      gridItens.ActiveView.DataController.EndUpdate;
    end;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    AjustarControlesTela('SHOW');
  end
  else
  begin
    // Tecla END Finaliza Cupom
    if (Key = VK_END) and (btnConfirmar.Enabled) and ((Acao = 'I') or (Acao = 'N')) then
    begin
      if (edtProdutoID.Enabled) then
      begin
        if (DMPedidoVenda.fdqryTB_PEDIDO_VENDAFC_PEDIDO_SUBTOTAL.AsCurrency > 0) then
        begin
//        if (DMOrcamento.fdqryTB_ECFECF_IMPRIMIR_VENDEDOR.AsString = 'S') and (not(DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger > 0)) then
//        begin
  //        UClassVendedor.AbrirQueryPesquisa();
//          Application.CreateForm(TFrmManOrcamentoInformarVendedor, FrmManOrcamentoInformarVendedor);
//          try
//            if (FrmManOrcamentoInformarVendedor.ShowModal = mrOk) then
//              DMOrcamento.fdqryTB_ORCAMENTOORC_VENDEDOR.AsInteger := DMVendedor.fdqryPESQUISA_VENDEDORVDR_ID.AsInteger
//            else
//              Exit;
  //        finally
//            FreeAndNil(FrmManOrcamentoInformarVendedor);
//            UClassVendedor.FecharQueryPesquisa;
//          end;
//        end;
          AbrirTelaFinalizarNFCe;
        end
      end
    end;
  end;
end;

procedure TfrmManNFCe.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPedidoVenda.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManNFCe.MostrarDadosProduto(pObjProduto: Tproduto);
begin
  lblProduto.Font.Color := clBlack;

  lblProduto.Caption          := pObjProduto.PrdDescricao;
  lblDescricaoProduto.Caption := pObjProduto.PrdDescricao;

  if FilesExists(pObjProduto.PrdFoto) then
    imgProduto.Picture.LoadFromFile(pObjProduto.PrdFoto)
  else
    CarregarImagemProduto;
end;

procedure TfrmManNFCe.MostrarMensagem(pMensagem: string);
begin
  Application.CreateForm(TFrmProdutoNaoCadastrado, FrmProdutoNaoCadastrado);
  try
    FrmProdutoNaoCadastrado.vDescricao := pMensagem;
    FrmProdutoNaoCadastrado.ShowModal;
    edtProdutoID.Clear;
  finally
    FreeAndNil(FrmProdutoNaoCadastrado);
  end;
end;

procedure TfrmManNFCe.VenderProduto(pAcao, pCodigo: string;
  pApenasCodBarras: Boolean);
var
  vObjProduto: TProduto;
  vobjProdCodBarras: TProdutoCodBarras;
  vObjProdConvUN: TProdutoUnidade;
  vObjNFCe: TProdutoPedidoVenda;
  vQtde, vQtdeEstoque, vValorPromQtde, vValorBalanca, vFracionado, vTabelaValor: Currency;
  vProdutoId, vProdFracao: Integer;
  vProdutoDigitado, vStatus: string;

begin
//  try
    vProdutoDigitado := Trim(pCodigo);
    vProdFracao      := 0;
    vProdutoId       := 0;
    vValorBalanca    := 0;
    vFracionado      := 0;
    vTabelaValor     := 0;
    vStatus          := 'A';

    // Armazena qtde
    if (StrToCurr(edtQtd.Text) > 0) then
      vQtde := StrToCurr(edtQtd.Text)
    else
      vQtde := 1;

    // Buscar Id do produto pelo Codigo de barras
    if (pAcao = 'EAN') then
    begin
      vobjProdCodBarras := UClassProduto.RetonarProdutoCodBarras(pCodigo);
      try
        vProdutoId := vobjProdCodBarras.PrdcProduto;
        if (vobjProdCodBarras.PrdcConversao = 'S') then
          pAcao := 'CONV.UN';
      finally
        FreeAndNil(vobjProdCodBarras);
      end;
    end;

    // Se não encontrar pelo cod barras busca pelo ID
    if (not(pApenasCodBarras)) and (vProdutoId = 0) then
      vProdutoId := StrToIntDef(pCodigo, 0);

    //Retorna os dados do produto
    vObjProduto := UClassProduto.RetornarDadosProdutoFrenteFiscal(vProdutoId);
    try
      if (vObjProduto.PrdID = 0) then
      begin
        try
          PlaySound('ProdutoNaoCadastrado.wav', 1, SND_ASYNC);
        except
          //Except Silencioso
        end;
        MostrarMensagem('Produto não cadastrado!');
        Exit;
      end
      else
      if (vObjProduto.PrdStatus = 'I') then
      begin
        MostrarMensagem('Produto Inativo!');
        Exit;
      end
      else
      if (vObjProduto.PrdPrecoVenda <= 0) then
      begin
        MostrarMensagem('Produto sem preço de venda!');
        Exit;
      end
      else
      if (pAcao = 'BALANCA') and (vObjProduto.PrdTipoProduto <> 'B') then
      begin
        MostrarMensagem('Produto encontrado não é de Balança!');
        Exit;
      end;

      if (pAcao = 'CONV.UN') then
      begin
        vObjProdConvUN := UClassProduto.RetornarDadosConvUN(vObjProduto.PrdID, 0, pCodigo);
        try
          vObjProduto.PrdCodBarras  := vObjProdConvUN.PrduCodBarras;
          vObjProduto.PrdPrecoVenda := vObjProdConvUN.PrduPrecoVenda;
          vObjProduto.PrdUNVenda    := vObjProdConvUN.PrduUnidade;
          vObjProduto.PrdFatorConv  := vObjProdConvUN.PrduFatorConversao;
          vObjProduto.PrdQtdeConversao  := vObjProdConvUN.PrduQuantidade;
          vObjProduto.PrdFatorConv  := vObjProdConvUN.PrduFatorConversao;
          if (vObjProduto.PrdFatorConv = 'M') then
            vObjProduto.PrdQtdeEstoque := (vQtde * vObjProduto.PrdQtdeConversao)
          else // Se for Dividir
          if (vObjProduto.PrdFatorConv = 'D') then
            vObjProduto.PrdQtdeEstoque := (vQtde / vObjProduto.PrdQtdeConversao)
          else
            vObjProduto.PrdQtdeEstoque := (vQtde);
        finally
          FreeAndNil(vObjProdConvUN);
        end;
      end
      else
      begin
        if (vObjProduto.PrdCodBarras = EmptyStr) then
          vObjProduto.PrdCodBarras := pCodigo;

        vObjProduto.PrdQtdeEstoque := (vQtde);

        if (vObjProduto.PrdDtIniProm <= getDate) and (getDate <= vObjProduto.PrdDtFimProm) then
        begin
          vObjProduto.PrdPrecoVenda := vObjProduto.PrdValorProm;
          vStatus := 'P';
        end;

        if (pAcao = 'BALANCA') then
        begin
          //Aqui pego a quantidade que veio da etiqueta da balança
          vQtde := StrToFloat(FormatFloat('###,##0.000', (vValorBalanca / vObjProduto.PrdPrecoVenda)));
          vObjProduto.PrdQtdeEstoque := vQtde;
        end
        else
        begin
          vValorPromQtde := UClassProduto.RetornarPromocaoQtde(vObjProduto.PrdID, vQtde);
          if (vValorPromQtde > 0) then
          begin
            vObjProduto.PrdPrecoVenda := vValorPromQtde;
            vStatus := 'Q';
          end;
          vObjProduto.PrdStatus := vStatus;
        end;
      end;

      // Exibe descrição do Produto no cabeçalho da tela
      MostrarDadosProduto(vObjProduto);

      if (edtProdutoID.Text = EmptyStr) then
        edtProdutoID.Text := pCodigo;

      if (vObjProduto.PrdAplicaDesconto = 'N') then
        vObjProduto.PrdStatus := 'N';

      {Carregar objeto para enviar para o Pedido de Venda}
      vObjNFCe := TProdutoPedidoVenda.Create;
      vObjNFCe.PpvIdPedido         := DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger;
      vObjNFCe.PpvSequencia        := UClassPedidoVenda.SequencialPedidoItens(DMPedidoVenda.fdqryTB_PEDIDO_VENDAPEV_ID.AsInteger);
      vObjNFCe.PpvProduto          := vObjProduto.PrdID;;
      vObjNFCe.PpvUNVenda          := vObjProduto.PrdUNVenda;
      vObjNFCe.PpvValorUnitario    := vObjProduto.PrdPrecoVenda;
      vObjNFCe.PpvValorDesconto    := 0;
      vObjNFCe.PpvValorAcrescimo   := 0;
      vObjNFCe.PpvSubTotal         := (vQtde * vObjProduto.PrdPrecoVenda);
      vObjNFCe.PpvDescricao        := vObjProduto.PrdDescricao;
      vObjNFCe.PpvTipoProduto      := vObjProduto.prdTipoProduto;
      vObjNFCe.PpvStatus         := 'A';
      vObjNFCe.PpvCodigoDigitado := vProdutoDigitado;

      //Incluir itens na tabela de pedido de vendas
      UClassPedidoVenda.IncluirItem(vQtde, vObjNFCe);

      // Imprimir Item do Cupom na Tela
      UClassPedidoVenda.AbrirQueryListaItens(ParametroAbertura);

      // Calcular Total
      UClassPedidoVenda.CalcularValorPedidoVenda(Acao);

      if (DMPedidoVenda.fdtrnsPedidoVenda.Active) then
        DMPedidoVenda.fdtrnsPedidoVenda.CommitRetaining;
    finally
      FreeAndNil(vObjProduto);
      FreeAndNil(vObjNFCe);
    end;
//  except
//    on E : Exception do
//    begin
//      edtProdutoID.Clear;
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPedidoVenda.fdqryTB_PEDIDO_VENDA), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

end.
