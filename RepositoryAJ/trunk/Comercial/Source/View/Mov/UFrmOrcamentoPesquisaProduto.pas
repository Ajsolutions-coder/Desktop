unit UFrmOrcamentoPesquisaProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls, System.IniFiles,
  Vcl.ExtCtrls, dxSkinsForm, Vcl.ImgList, cxImageComboBox, dxGDIPlusClasses,
  Vcl.Buttons, System.ImageList, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxCalc, cxCurrencyEdit,
  cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit, System.StrUtils,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxCore, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  dxUIAClasses, dxSkinWXI, cxGroupBox, cxRadioGroup;

type
  TFrmOrcamentoPesquisaProduto = class(TForm)
    pnlPesquisa: TPanel;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    cxgrdProdutos: TcxGrid;
    cxgrdbclmnGrid1DBTableView1PRD_ID: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_COD_BARRAS: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_UN_VENDA: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    ilProduto: TImageList;
    cxgrdbclmnGrid1DBTableView1PRD_STATUS: TcxGridDBColumn;
    tmrPesquisa: TTimer;
    cxgrdbtblvwGrid1DBTableView1ESTOQUE_PRODUTO: TcxGridDBColumn;
    gridItensDBTableView1ESTOQUE_PRODUTO_NF: TcxGridDBColumn;
    gridItensDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_ESTOQUE_MINIMO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_ESTOQUE_MINIMO_NF: TcxGridDBColumn;
    pnlControles: TPanel;
    btnSair: TBitBtn;
    btnConversoes: TBitBtn;
    btnVender: TBitBtn;
    actnmngrLegenda: TActionManager;
    act: TAction;
    act3: TAction;
    actPromocao: TAction;
    actLigacao: TAction;
    acttb1: TActionToolBar;
    cxgrdbclmnGrid1DBTableView1PRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PRD_REFERENCIA: TcxGridDBColumn;
    pnl1: TPanel;
    edtFiltro: TEdit;
    cxrdgrpTipo: TcxRadioGroup;
    procedure edtFiltroChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure edtFiltroExit(Sender: TObject);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtFiltroKeyPress(Sender: TObject; var Key: Char);
    procedure btnConversoesClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnVenderClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvwGrid1DBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure actExecute(Sender: TObject);
    procedure act3Execute(Sender: TObject);
    procedure actPromocaoExecute(Sender: TObject);
    procedure actLigacaoExecute(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1CellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
    procedure GravarIni();
    procedure CarregarConfiguracaoIni();
    procedure WMPosicionarCursorPesquisa(var Msg: TMessage); message WM_USER + 100;
  public
    { Public declarations }
    var
      vTipoConsulta: Integer;
      vTexto: String;
  end;

var
  FrmOrcamentoPesquisaProduto: TFrmOrcamentoPesquisaProduto;
  vPodeFechar: Boolean;
  vTempo: integer;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento, UClassGlobal,
  UFrmOrcamentoPesquisaConvUnidade, UDMBase;

procedure TFrmOrcamentoPesquisaProduto.act3Execute(Sender: TObject);
begin
//
end;

procedure TFrmOrcamentoPesquisaProduto.actExecute(Sender: TObject);
begin
//
end;

procedure TFrmOrcamentoPesquisaProduto.actLigacaoExecute(Sender: TObject);
begin
//
end;

procedure TFrmOrcamentoPesquisaProduto.actPromocaoExecute(Sender: TObject);
begin
//
end;

procedure TFrmOrcamentoPesquisaProduto.btnConversoesClick(Sender: TObject);
begin
  UClassOrcamento.AbrirQueryPesquisaConvUN;
  if not(DMOrcamento.fdqryPESQUISA_CONV_UNIDADE.RecordCount > 0) then
  begin
    MessageDlg('Não existe conversões de Unidade para esse produto.', mtInformation, [mbOK], 0);
    UClassOrcamento.FecharQueryPesquisaConvUN;
    Exit;
  end;

  try
    Application.CreateForm(TFrmOrcamentoPesquisaConvUnidade, FrmOrcamentoPesquisaConvUnidade);
    if (FrmOrcamentoPesquisaConvUnidade.ShowModal = mrOk) then
    begin
      btnSair.Click;
    end;
  finally
    //Fechar query pesquisa produto
    UClassOrcamento.FecharQueryPesquisaConvUN;
    FreeAndNil(FrmOrcamentoPesquisaConvUnidade);
    cxgrdProdutos.SetFocus;
  end;
end;

procedure TFrmOrcamentoPesquisaProduto.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmOrcamentoPesquisaProduto.btnVenderClick(Sender: TObject);
begin
  if (DMOrcamento.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger > 0) then
  begin
    ModalResult := mrOk;
    vPodeFechar := True;
  end
  else
    edtFiltro.SetFocus;
end;

procedure TFrmOrcamentoPesquisaProduto.CarregarConfiguracaoIni;
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

  if not FileExists(vCaminhoINI) then
    Exit;

  vArquivoINI := TIniFile.Create(vCaminhoINI);
  try
    vTipoConsulta := vArquivoINI.ReadInteger ('ECF','Tipo_Consulta_Produto', vTipoConsulta);
  finally
    FreeAndNil(vArquivoINI);
    cxrdgrpTipo.ItemIndex := vTipoConsulta;
  end;
end;

procedure TFrmOrcamentoPesquisaProduto.cxgrdbtblvwGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  btnVenderClick(Sender);
end;

procedure TFrmOrcamentoPesquisaProduto.cxgrdbtblvwGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if (ifthen(DMOrcamento.fdqryTB_ECFECF_VENDER_ESTOQUE_NEGATIVO.AsString = 'S', 'S', 'N') = 'S') then
  begin
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'D') then
    begin
      if (AViewInfo.GridRecord.Values[cxgrdbtblvwGrid1DBTableView1ESTOQUE_PRODUTO.Index] <=
         AViewInfo.GridRecord.Values[cxgrdbclmnGrid1DBTableView1PRD_ESTOQUE_MINIMO.Index])
      then
        ACanvas.Canvas.Font.Color := $00004AE6;
    end
    else
    if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'L') then
    begin
      if (AViewInfo.GridRecord.Values[gridItensDBTableView1ESTOQUE_PRODUTO_NF.Index] <=
         AViewInfo.GridRecord.Values[cxgrdbclmnGrid1DBTableView1PRD_ESTOQUE_MINIMO_NF.Index])
      then
        ACanvas.Canvas.Font.Color := $00004AE6;
    end;
  end;
end;

procedure TFrmOrcamentoPesquisaProduto.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Confirmo o cancelamento
  if (Key = VK_RETURN) or (Key = VK_F12) then
  begin
    btnVender.Click;
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end
  else
  if (Key = VK_F4) then
    btnConversoes.Click
end;

procedure TFrmOrcamentoPesquisaProduto.cxgrdCadastroDBTableView1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Confirmo o cancelamento
  if (Key = VK_RETURN) or (Key = VK_F12) then
  begin
    btnVender.Click;
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end
  else
  if (Key = VK_F4) then
    btnConversoes.Click;
end;

procedure TFrmOrcamentoPesquisaProduto.edtFiltroChange(Sender: TObject);
begin
   if not(vTipoConsulta = 2) then
  begin
    tmrPesquisa.Enabled := True;
    vTempo := 0;
  end;
end;

procedure TFrmOrcamentoPesquisaProduto.edtFiltroExit(Sender: TObject);
begin
  if not(vTipoConsulta = 2) then
  begin
    try
      UClassOrcamento.PesquisarProduto(Trim(edtFiltro.Text),
                                       vTipoConsulta); //0 - CONTÉM NA PALAVRA //1 - COMEÇA NA PALAVRA
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmOrcamentoPesquisaProduto.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) or (Key = VK_F12) then
  begin
    cxgrdProdutos.SetFocus;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end
  else
  if (Key = VK_F4) then
    btnConversoes.Click
  else
  if (Key = VK_F8) then
    GravarIni;
end;

procedure TFrmOrcamentoPesquisaProduto.edtFiltroKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmOrcamentoPesquisaProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if not(DirectoryExists(ExtractFilePath(Application.ExeName) + '\Grids')) then
    CreateDir(ExtractFilePath(Application.ExeName) + '\Grids');

  cxgrdbtblvwGrid1DBTableView1.StoreToIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini', True, [gsoUseSummary]);
end;

procedure TFrmOrcamentoPesquisaProduto.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  GravarIni;
  CanClose := vPodeFechar;
end;

procedure TFrmOrcamentoPesquisaProduto.FormCreate(Sender: TObject);
begin
  tmrPesquisa.Enabled := False;
  DoubleBuffered := True;
end;

procedure TFrmOrcamentoPesquisaProduto.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) then
    btnSair.Click
  else
  if (Key = VK_F4) then
    btnConversoes.Click;
end;

procedure TFrmOrcamentoPesquisaProduto.FormShow(Sender: TObject);
begin
 if FileExists(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini') then
    cxgrdbtblvwGrid1DBTableView1.RestoreFromIniFile(ExtractFilePath(Application.ExeName) + '\Grids\' + Self.Name + '.ini');

  cxgrdbtblvwGrid1DBTableView1.DataController.DataModeController.GridMode := True;
  edtFiltro.Clear;
  edtFiltro.SetFocus;
  tmrPesquisa.Enabled := False;
  vPodeFechar := False;

  if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'L') then
  begin
    cxgrdbtblvwGrid1DBTableView1ESTOQUE_PRODUTO.Visible := False;
    gridItensDBTableView1ESTOQUE_PRODUTO_NF.Visible := True;
  end
  else
  if (DMOrcamento.fdqryTB_ECFECF_MOSTRAR_QUAL_ESTOQUE.AsString = 'D') then
  begin
    cxgrdbtblvwGrid1DBTableView1ESTOQUE_PRODUTO.Visible := True;
    gridItensDBTableView1ESTOQUE_PRODUTO_NF.Visible := False;
  end;

  cxgrdbtblvwGrid1DBTableView1.DataController.DataModeController.GridMode := False;

  if (vTipoConsulta = 2) then
  begin
    edtFiltro.Text := 'ESCOLHA O ITEM DESEJADO';
    cxgrdProdutos.SetFocus;
  end;

  if not(vTexto = EmptyStr) then
  begin
    edtFiltro.Text := vTexto;
    edtFiltroChange(Sender);
  end;

  //CarregarConfiguracaoIni;
  Self.WindowState := wsMaximized;

  Self.BringToFront;

  PostMessage(Handle, WM_USER + 100, 0, 0);
end;

procedure TFrmOrcamentoPesquisaProduto.GravarIni;
Var
  ArqINI: String ;
  INI : TIniFile ;
begin
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj) then
    MkDir(ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj);

  ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

  if (vTipoConsulta = 0) then
    vTipoConsulta := 1
  else
    vTipoConsulta := 0;

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteInteger('ECF','Tipo_Consulta_Produto', vTipoConsulta);
  finally
     INI.Free ;
  end ;
  CarregarConfiguracaoIni;
end;

procedure TFrmOrcamentoPesquisaProduto.tmrPesquisaTimer(Sender: TObject);
begin
  vTempo := vTempo + 1;
  if (vTempo = 1) then
  begin
    try
      DMOrcamento.fdqryPESQUISA_PRODUTO.DisableControls;
      // Pesquiso o produto
      UClassOrcamento.PesquisarProduto(Trim(edtFiltro.Text),  //0 - CONTÉM
                                       vTipoConsulta);        //1 - COMEÇA

      DMOrcamento.fdqryPESQUISA_PRODUTO.EnableControls;
      tmrPesquisa.Enabled := False;
      if (DMOrcamento.fdqryPESQUISA_PRODUTO.RecordCount = 0) then
        edtFiltro.SetFocus;
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmOrcamentoPesquisaProduto.WMPosicionarCursorPesquisa(
  var Msg: TMessage);
begin
  edtFiltro.SetFocus;
  edtFiltro.SelStart := Length(edtFiltro.Text);
  edtFiltro.SelLength := 0;
end;

end.
