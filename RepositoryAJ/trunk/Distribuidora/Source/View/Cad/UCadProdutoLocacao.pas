unit UCadProdutoLocacao;

interface

uses
  System.SysUtils, System.Classes, Windows,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao,
  cxContainer,
  Data.DB, Vcl.Graphics,
  cxGridDBTableView,
  cxCheckBox, cxTextEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, dxGDIPlusClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGrid, cxMaskEdit, Vcl.Buttons,
  cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, cxButtons,
  JvMenus, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask, JvExMask,
  JvToolEdit, JvBaseEdits, cxCalc, System.IniFiles, System.StrUtils, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar,
  dxSkinWXI, dxUIAClasses;

type
  TFrmCadProdutoLocacao = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PRD_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    cxgrdCadastroDBTableView1PGRU_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PMAR_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_GRUPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_MARCA: TcxGridDBColumn;
    DuplicarProduto: TMenuItem;
    N1: TMenuItem;
    RecalcularEstoque1: TMenuItem;
    actmgrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    actPromocao: TAction;
    actLigacao: TAction;
    actTodos: TAction;
    AjustarEstoque1: TMenuItem;
    cxgrdbclmnCadastroDBTableView1PRD_ESTOQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1Column2: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1ColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure GondolaClick(Sender: TObject);
    procedure DuplicarProdutoClick(Sender: TObject);
    procedure AlterarVariosClick(Sender: TObject);
    procedure chkMostrarInativosPropertiesChange(Sender: TObject);
    procedure AtualizarGrupoRepasseICMS1Click(Sender: TObject);
    procedure ExportaProdutosSite1Click(Sender: TObject);
    procedure edtCodigoTabelaExit(Sender: TObject);
    procedure mniEnviartodososprodutosparaGndola1Click(Sender: TObject);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure actPromocaoExecute(Sender: TObject);
    procedure actLigacaoExecute(Sender: TObject);
    procedure actTodosExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btniMendesClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure RecalcularEstoque1Click(Sender: TObject);
    procedure AjustarEstoque1Click(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure CarregarDadosTabelaPreco();
    procedure LerConfigConsulta();
    procedure AbrirTelaManutencaoIMendes();

  public
    { Public declarations }
  end;

var
  FrmCadProdutoLocacao: TFrmCadProdutoLocacao;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UFtrProdutoLocacao,
  UClassRegistroUtilizado, UClassGlobal, UDMBase, UClassGondola,
  UManProdutoAlterarVarios, UManExportaProdutoTXT, UDMTabelaPreco,
  UntPesquisar, UClassTabelaPreco, UDMEmpresa, UClassEmpresa, UClassIMendesApi, UManProdutoLocacao, UManAcertoEstoque;

procedure TFrmCadProdutoLocacao.AbrirFormularioManutencao;
var
  vCodigoProduto: integer;
  vTexto: String;
  vProduto: Tproduto;
begin
  if (DMProduto.fdqryLISTA_PRODUTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'PRODUTO', DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('PRODUTO', DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString, vAcaoManutencao);
  end;

  ParametroAbertura.pInteger01 := DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger;
  try
    frmManProdutoLocacao := TFrmManProdutoLocacao.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManProdutoLocacao.ShowModal;
  finally
    FrmManProdutoLocacao.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('PRODUTO', DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString);
  end;
  DMProduto.fdqryLISTA_PRODUTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmCadProdutoLocacao.AbrirTelaManutencaoIMendes;
var
 vAberturaProduto: TParametro;
begin
  inherited;
  try
    if cxgrdCadastroDBTableView1.OptionsSelection.MultiSelect then
    begin
      if (cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 0) then
      begin
        TIMendesApi.ConsultarTributacaoLoteIMendes(cxgrdCadastroDBTableView1);
      end;
    end;
    TIMendesApi.AbrirManutencao(Self, 'V', vAberturaProduto);
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProdutoLocacao.act3Execute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             'I',
                             True,
                             True,
                             False,
                             emptystr);

end;

procedure TFrmCadProdutoLocacao.actExecute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             'A',
                             True,
                             True,
                             False,
                             emptystr);

end;

procedure TFrmCadProdutoLocacao.actLigacaoExecute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             'L',
                             True,
                             True,
                             False,
                             EmptyStr);

end;

procedure TFrmCadProdutoLocacao.actPromocaoExecute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             'P',
                             True,
                             True,
                             False,
                             EmptyStr);

end;

procedure TFrmCadProdutoLocacao.actTodosExecute(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             emptystr,
                             True,
                             True,
                             False,
                             EmptyStr);

end;

procedure TFrmCadProdutoLocacao.AjustarEstoque1Click(Sender: TObject);
begin
  ParametroAbertura.pInteger02 := DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger;
  try
    FrmManAcertoEstoque := TFrmManAcertoEstoque.Create(Self, 'I', ParametroAbertura);
    FrmManAcertoEstoque.ShowModal;
  finally
    FreeAndNil(FrmManAcertoEstoque);
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
  end;
end;

procedure TFrmCadProdutoLocacao.AlterarVariosClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManPodutoAlterarVarios, FrmManPodutoAlterarVarios);
  try
    FrmManPodutoAlterarVarios.ShowModal;
  finally
    FreeAndNil(FrmManPodutoAlterarVarios);
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
  end;
end;

procedure TFrmCadProdutoLocacao.AtualizarGrupoRepasseICMS1Click(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja atualizar Grupo Repasse ICMS dos produtos?', mtInformation, mbYesNo, 0) = mrYes) then
    begin
      UClassProduto.AtualizarGrupoRepasseICMSProdutos;
      MessageDlg('Grupo Remasse ICMS dos produtos atualizado com sucesso!', mtInformation, [mbOK], 0)
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProdutoLocacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdutoLocacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdutoLocacao.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrProdutoLocacao.ShowModal;
end;

procedure TFrmCadProdutoLocacao.btniMendesClick(Sender: TObject);
begin
  inherited;
  AbrirTelaManutencaoIMendes;
end;

procedure TFrmCadProdutoLocacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdutoLocacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadProdutoLocacao.CarregarDadosTabelaPreco;
var
  vTabelaPreco : TTabelaPreco;
begin
end;

procedure TFrmCadProdutoLocacao.chkMostrarInativosPropertiesChange(Sender: TObject);
begin
  inherited;
  UClassProduto.FiltrarQuery(emptystr,
                             emptystr,
                             True,
                             True,
                             False,
                             EmptyStr);
end;

procedure TFrmCadProdutoLocacao.cxgrdCadastroDBTableView1ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.DataModeController.GridMode := False;
end;

procedure TFrmCadProdutoLocacao.DuplicarProdutoClick(Sender: TObject);
var
  vIdNovo: Integer;
begin
  inherited;
  try
    if not(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger > 0)then
      exit;
    if (MessageDlg('Tem certeza que deseja duplicar o produto: ' + sLineBreak + DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsString + ' - ' + DMProduto.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString + '?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;

    vIdNovo := UClassProduto.DuplicarProduto(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger);

    // Abrir Produto
    ParametroAbertura.pInteger01 := vIdNovo;
    UClassRegistroUtilizado.IncluirRegistroUtilizado('PRODUTO', IntToStr(vIDNovo), 'A');
    try
      FrmManProdutoLocacao := TFrmManProdutoLocacao.Create(Self, 'A', ParametroAbertura);
      FrmManProdutoLocacao.ShowModal;
    finally
      FrmManProdutoLocacao.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('PRODUTO', IntToStr(vIDNovo));
    end;
    DMProduto.fdqryLISTA_PRODUTO.Refresh;
    DMProduto.fdqryLISTA_PRODUTO.Locate('prd_id', vIdNovo);
//    MessageDlg('Produto duplicado com sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProdutoLocacao.edtCodigoTabelaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTabelaPreco;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProdutoLocacao.ExportaProdutosSite1Click(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TFrmManExportaProdutoTXT, FrmManExportaProdutoTXT);
    FrmManExportaProdutoTXT.ShowModal;
  finally
    FrmManExportaProdutoTXT.Release;
  end;
end;

procedure TFrmCadProdutoLocacao.FormDestroy(Sender: TObject);
begin
  inherited;
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  UClassProduto.FecharQueryLista();
  UClassProduto.FecharQueryLista;
  DMProduto.fdqryLISTA_PRODUTO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrProdutoLocacao);
end;

procedure TFrmCadProdutoLocacao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if key = vk_F7 then
  begin
    AbrirTelaManutencaoIMendes();
  end;
end;

procedure TFrmCadProdutoLocacao.FormShow(Sender: TObject);
var
  vHint: THintWindow;
begin
  vAction:='act_Cad_Produto';
  cxgrdCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  inherited;

  DuplicarProduto.Visible := btnIncluir.Enabled;

  //Leio o Ini
  LerConfigConsulta;

  //fetch remote server products
  //Configurar servidor remoto
  ParametroAbertura.pInteger01 := TGlobal.GetInstance.EmpId;

  UClassEmpresa.AbrirQueryConfServidorRemoto(ParametroAbertura);

  if(DMEmpresa.fdqryTB_EMP_SERVIDOR_REMOTOEMSR_SINC_DADOS_PRODUTO.AsString = 'S')then
  begin
    try
      vHint := TGlobal.GetInstance.MensagemAviso('CARREGANDO DADOS DO SERVIDOR REMOTO. AGUARDE...', 2000);
      UClassProduto.GetProdutoApi();
    finally
      FreeAndNil(vHint);
    end;
  end;

  UClassEmpresa.FecharQueryConfServidorRemoto();

  // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
  if (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
  begin
    btnIncluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnExcluir.Enabled := False;
  end;

  // Guarda Sql Query
  SqlPadrao := DMProduto.fdqryLISTA_PRODUTO.SQL.Text;

  // Criar tela de filtro
  Application.CreateForm(TFrmFtrProdutoLocacao, FrmFtrProdutoLocacao);

  // Abrir a Query que apresenta os dados no GRID
  UClassProduto.FecharQueryLista;
  UClassProduto.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

procedure TFrmCadProdutoLocacao.GondolaClick(Sender: TObject);
begin
  inherited;
  try
    if not(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger > 0)then
      Exit;
    UClassProduto.EnviarProdutoGondola(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger);
    MessageDlg('Produto enviado para Gôndola com Sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProdutoLocacao.LerConfigConsulta;
begin
end;

procedure TFrmCadProdutoLocacao.mniEnviartodososprodutosparaGndola1Click(Sender: TObject);
var
  registro: TBookmark;
  vHint: THintWindow;
begin
  inherited;
  try
    if not(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger > 0)then
      Exit;

    registro := DMProduto.fdqryLISTA_PRODUTO.GetBookmark;
    DMProduto.fdqryLISTA_PRODUTO.DisableControls;
    try
      DMProduto.fdqryLISTA_PRODUTO.First;
      while not(DMProduto.fdqryLISTA_PRODUTO.Eof) do
      begin
        if ((Trim(DMProduto.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString) <> EmptyStr) and
           (DMProduto.fdqryLISTA_PRODUTOPRD_PRECO_VENDA.AsCurrency > 0))
        then
        begin
          try
            vHint := TGlobal.GetInstance.MensagemAviso('Enviando o produto: ' +
                                                       DMProduto.fdqryLISTA_PRODUTOPRD_DESCRICAO.AsString +
                                                       ' para gôndola.', 0);
            UClassProduto.EnviarProdutoGondola(DMProduto.fdqryLISTA_PRODUTOPRD_ID.AsInteger);
          finally
            FreeAndNil(vHint);
          end;
        end;
       DMProduto.fdqryLISTA_PRODUTO.Next;
      end;
    finally
      if (Registro <> nil) and (DMProduto.fdqryLISTA_PRODUTO.RecordCount > 0) then
      begin
        DMProduto.fdqryLISTA_PRODUTO.GotoBookmark(Registro);
        DMProduto.fdqryLISTA_PRODUTO.FreeBookmark(Registro);
      end;
      DMProduto.fdqryLISTA_PRODUTO.EnableControls;
    end;

    MessageDlg('Produtos enviados para Gôndola com Sucesso!', mtInformation, [mbOK], 0);

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadProdutoLocacao.RecalcularEstoque1Click(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja ajustar Estoque dos Produtos?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      exit;
    UClassProduto.AtualizarEstoqueProdutos;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
