unit UManPrecoProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  JvBaseEdits, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxImageComboBox, Vcl.ImgList, FireDAC.Comp.Client;

type
  TfrmManPrecoProduto = class(TFrmManPadrao)
    pnl1: TPanel;
    pnl2: TPanel;
    grpMarca: TGroupBox;
    edtCodigoMarca: TJvComboEdit;
    edtDescricaoMarca: TcxTextEdit;
    grpGrupo: TGroupBox;
    edtCodigoGrupo: TJvComboEdit;
    edtDescricaoGrupo: TcxTextEdit;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpTipoProduto: TGroupBox;
    cbbTipo: TJvComboBox;
    grpValor: TGroupBox;
    edtVariacao: TJvCalcEdit;
    btnCalcular: TBitBtn;
    ilProduto: TImageList;
    cxStyle1: TcxStyle;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_COD_ATACADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1PRD_NOVO_CUSTO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure edtCodigoMarcaButtonClick(Sender: TObject);
    procedure edtCodigoMarcaExit(Sender: TObject);
    procedure edtCodigoGrupoButtonClick(Sender: TObject);
    procedure edtCodigoGrupoExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCalcularClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosGrupo();
    procedure CarregarDadosMarca();
    procedure PreencherFiltros();

  public
    { Public declarations }
  end;

var
  frmManPrecoProduto: TfrmManPrecoProduto;
  vGrupo, vMarca, vStatus, vTipo: string;
  vValor: Currency;
  vHint: THintWindow;

implementation

{$R *.dfm}

uses UClassProdGrupo, UClassProdMarca, UntPesquisar, UDMProdMarca, UClassGlobal,
  UDMProdGrupo, UClassProduto, UDMProduto, UClassAuditoria, UDMBase;

procedure TfrmManPrecoProduto.btnCalcularClick(Sender: TObject);
begin
  try
    try
      PreencherFiltros;
      if (vMarca = EmptyStr) then
      begin
        edtCodigoMarca.SetFocus;
        raise Exception.Create('Marca não informada. Verifique!');
      end;
      if (vValor = 0) then
      begin
        edtVariacao.SetFocus;
        raise Exception.Create('Valor inválido. Informe outro valor!');
      end;
      UClassProduto.AbrirQueryVisualizarPrecoCusto(vStatus, vTipo, vMarca, vGrupo, vValor);
      if (DMProduto.fdqryMANUTENCAO_PRECO_CUSTO.RecordCount = 0) then
      begin
        cbbStatus.SetFocus;
        raise Exception.Create('Nenhum registro encontrado.');
      end;
      cxgrdCadastro.Refresh;
    finally
      //UClassProduto.FecharQueryVizualizarPrecoCusto;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPrecoProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  UClassProduto.FecharQueryVizualizarPrecoCusto;
  Close;
end;

procedure TfrmManPrecoProduto.btnConfirmarClick(Sender: TObject);
var
  vObjAuditoria: TAuditoria;
  Query: TFDQuery;
  i, vSequencia: Integer;
begin
  inherited;
  i := 0;
  vSequencia := 0;
  try
    try
      PreencherFiltros;
      if (vMarca = EmptyStr) then
      begin
        edtCodigoMarca.SetFocus;
        raise Exception.Create('Marca não informada. Verifique!');
      end;
      if (vValor = 0) then
      begin
        edtVariacao.SetFocus;
        raise Exception.Create('Valor inválido. Informe outro valor!');
      end;
      if (DMProduto.fdqryMANUTENCAO_PRECO_CUSTO.RecordCount > 0) then
      begin
        UClassProduto.AbrirQueryManutencaoPrecoCusto(vStatus, vTipo, vMarca, vGrupo, vValor);
        DMProduto.fdqryMANUTENCAO_PRECO_CUSTO.First;
        while not(DMProduto.fdqryMANUTENCAO_PRECO_CUSTO.Eof) do
        begin
          i := i + 1;
          vSequencia := SequencialAuditoria('TB_PRODUTO', DMProduto.fdqryMANUTENCAO_PRECO_CUSTOPRD_ID.AsString, DMProduto.fdtrnsProduto);
          vHint := TGlobal.GetInstance.MensagemAviso('AGUARDE... ALTERANDO PREÇO DE CUSTO. ' + IntToStr(i) + ' DE ' + IntToStr(DMProduto.fdqryMANUTENCAO_PRECO_CUSTO.RecordCount), 1000);
          vObjAuditoria := TAuditoria.Create;
          try
            vObjAuditoria.AudTabela      := 'TB_PRODUTO';
            vObjAuditoria.AudIdRegistro  := DMProduto.fdqryMANUTENCAO_PRECO_CUSTOPRD_ID.AsString;;
            vObjAuditoria.AudSeq         := vSequencia;
            vObjAuditoria.AudDescRegistro := Copy(DMProduto.fdqryMANUTENCAO_PRECO_CUSTOPRD_DESCRICAO.AsString,1,100);
            vObjAuditoria.AudTabelaDesc  := 'PRODUTOS';
            vObjAuditoria.AudCampo       := 'PRD_PRECO_CUSTO_ARMOL';
            vObjAuditoria.AudCampoDesc   := 'CUSTO ARMOL';
            vObjAuditoria.AudValorAntigo := DMProduto.fdqryMANUTENCAO_PRECO_CUSTOPRD_PRECO_CUSTO_ARMOL.AsString;
            vObjAuditoria.AudValorNovo   := DMProduto.fdqryMANUTENCAO_PRECO_CUSTOPRD_NOVO_CUSTO.AsString;
            vObjAuditoria.AudAcao        := 'A';
            vObjAuditoria.AudDtAcao      := getNow;
            vObjAuditoria.AudDtLancamento := getNow;
            vObjAuditoria.AudUsuario      := TGlobal.GetInstance.UsuId;
            UClassAuditoria.IncluirRegistroAuditoria(vObjAuditoria, DMProduto.fdtrnsProduto);
            UClassAuditoria.IncluirRegistroAuditoriaItem(vObjAuditoria, DMProduto.fdtrnsProduto);
          finally
            FreeAndNil(vObjAuditoria);
            FreeAndNil(vHint)
          end;
          DMProduto.fdqryMANUTENCAO_PRECO_CUSTO.Next;
        end;
        MessageDlg('PREÇO DE CUSTO alterado com sucesso.', mtInformation, [mbOK], 0);
      end
      else
      begin
        MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);
        Exit;
      end;
    finally
      UClassProduto.FecharQueryVizualizarPrecoCusto;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
  Close;
end;

procedure TfrmManPrecoProduto.CarregarDadosGrupo;
var
  vProdGrupo: TProdGrupo;
begin
  if (edtCodigoGrupo.Text = EmptyStr) then
  begin
    edtDescricaoGrupo.Clear;
    Exit;
  end;
  vProdGrupo := UClassProdGrupo.RetornaDadosGrupo(StrToInt(edtCodigoGrupo.Text));
  try
    if (vProdGrupo.PGruId = 0) then
    begin
      edtDescricaoGrupo.Clear;
      edtCodigoGrupo.Clear;
      edtCodigoGrupo.SetFocus;
      raise Exception.Create('Grupo informado não existe.');
    end;
    edtDescricaoGrupo.Text := vProdGrupo.PGruDescricao;
  finally
    FreeAndNil(vProdGrupo);
  end;
end;

procedure TfrmManPrecoProduto.CarregarDadosMarca;
var
  vProdMarca: TProdMarca;
begin
  if (edtCodigoMarca.Text = EmptyStr) then
  begin
    edtDescricaoMarca.Clear;
    Exit;
  end;
  vProdMarca := UClassProdMarca.RetornaDadosMarca(StrToInt(edtCodigoMarca.Text));
  try
    if (vProdMarca.PMarId = 0) then
    begin
      edtDescricaoMarca.Clear;
      edtCodigoMarca.Clear;
      edtCodigoMarca.SetFocus;
      raise Exception.Create('Marca informada não existe.');
    end;
    edtDescricaoMarca.Text := vProdMarca.PMarNome;
  finally
    FreeAndNil(vProdMarca);
  end;
end;

procedure TfrmManPrecoProduto.edtCodigoGrupoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdGrupo.fdqryLISTA_GRUPO, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grupo de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoGrupo.Text := DMProdGrupo.fdqryLISTA_GRUPOPGRU_ID.AsString;
      CarregarDadosGrupo;
      edtCodigoGrupo.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManPrecoProduto.edtCodigoGrupoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPrecoProduto.edtCodigoMarcaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdMarca.fdqryLISTA_MARCA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Marca de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoMarca.Text := DMProdMarca.fdqryLISTA_MARCAPMAR_ID.AsString;
      CarregarDadosMarca;
      edtCodigoMarca.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManPrecoProduto.edtCodigoMarcaExit(Sender: TObject);
begin
  inherited;
  if (edtCodigoMarca.Text = EmptyStr) then
  begin
    MessageDlg('Marca inválida. Verifique!', mtError, [mbOK], 0);
    edtCodigoMarca.SetFocus;
    Exit;
  end;
  try
    CarregarDadosMarca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPrecoProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassProdGrupo.FecharQueryLista;
  UClassProdMarca.FecharQueryLista;
end;

procedure TfrmManPrecoProduto.FormShow(Sender: TObject);
begin
  inherited;
  cbbStatus.SetFocus;
  // Abrir Query Lista Grupo para Lookup
  UClassProdGrupo.AbrirQueryLista;
  // Abrir Query Lista Marca para Lookup
  UClassProdMarca.AbrirQueryLista;
end;

procedure TfrmManPrecoProduto.PreencherFiltros;
begin
  vGrupo  := EmptyStr;
  vMarca  := EmptyStr;
  vStatus := EmptyStr;
  vTipo   := EmptyStr;
  vValor  := 0;

  if (edtCodigoMarca.Text <> EmptyStr) then
    vMarca := edtCodigoMarca.Text;

  if (edtCodigoGrupo.Text <> EmptyStr) then
    vGrupo := edtCodigoGrupo.Text;

  case cbbStatus.ItemIndex of
    1 : vStatus := 'A';
    2 : vStatus := 'I';
  end;

  case cbbTipo.ItemIndex of
    0 : vTipo := 'A';
    1 : vTipo := 'D';
  end;

  vValor := edtVariacao.value;
end;

end.
