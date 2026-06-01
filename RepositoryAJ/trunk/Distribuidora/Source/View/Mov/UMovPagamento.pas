unit UMovPagamento;

interface

uses
  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics,
  Data.DB, Winapi.Windows, Vcl.StdCtrls, cxGridCustomTableView, cxGridDBTableView,
  Vcl.ExtCtrls, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData,
  cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, Vcl.Imaging.jpeg,
  cxGridTableView, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxGridLevel,
  cxGridCustomView, cxGrid, Vcl.Buttons, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, Vcl.Menus, System.ImageList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxButtons, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, UMovPadrao,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxContainer,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCheckBox, dxSkinWXI, dxUIAClasses;

type
  TFrmMovPagamento = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1PAG_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_FORNECEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    ilPagamento: TImageList;
    cxgrdCadastroDBTableView1PAG_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DATA_ULT_PAG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PAG_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VALOR_PAGO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PARCELA: TcxGridDBColumn;
    gridItensDBTableView1FOR_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnPAG_STATUS_DUPLICATA: TcxGridDBColumn;
    btnPagar: TcxButton;
    grpSelecionados: TGroupBox;
    lbl1: TLabel;
    lblQtCred_Selecionado: TLabel;
    lbl2: TLabel;
    lblTotalCred_Selecionado: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lblQtPagaimento_Selecionado: TLabel;
    lblTotalPagamento_Selecionado: TLabel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxgrdCadastroDBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnPagarClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1SelectionChanged(
      Sender: TcxCustomGridTableView);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1CustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);

  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure TotalizarSelecao;
    procedure VerificarSelecaoBaixados;

    procedure ConfigurarGrid;
    procedure SetarPrimeiraLinhaGrid;

  public
    { Public declarations }
  end;

var
  FrmMovPagamento: TFrmMovPagamento;

implementation

{$R *.dfm}

uses UDMPagamento, UFtrPagamento, UClassPagamento, UManPagamento, UClassGlobal,
  UDMBase, UManPagamentoConf;

procedure TFrmMovPagamento.AbrirFormularioManutencao;
begin
  if (DMPagamento.fdqryLISTA_PAGAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMPagamento.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pInteger03 := 0;
    ParametroAbertura.pInteger04 := 0;
    ParametroAbertura.pInteger05 := 0;
    FrmManPagamento := TFrmManPagamento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManPagamento.ShowModal;
  finally
    FrmManPagamento.Release;
  end;
  DMPagamento.fdqryLISTA_PAGAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
  TotalizarSelecao;
end;

procedure TFrmMovPagamento.btnAlterarClick(Sender: TObject);
begin
  inherited;
  if (DMPagamento.fdqryLISTA_PAGAMENTOPAG_STATUS.AsString = 'BX') then
  begin
    MessageDlg('Não é possível alterar pagamento com status BAIXADO', mtInformation, [mbYes], 0);
    Exit;
  end;
  if (DMPagamento.fdqryLISTA_PAGAMENTOPAG_STATUS.AsString = 'CN') then
  begin
    MessageDlg('Não é possível alterar pagamento com status CANCELADO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPagamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if (DMPagamento.fdqryLISTA_PAGAMENTOPAG_STATUS.AsString <> 'AB') then
  begin
    MessageDlg('Só é possivel cancelar Recebimento com  Status ABERTO', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPagamento.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManPagamentoConf, frmManPagamentoConf);
  try
    frmManPagamentoConf.ShowModal;
  finally
    FreeAndNil(frmManPagamentoConf);
  end;
  UClassPagamento.AbrirQueryConf;

  ConfigurarGrid;
  DMPagamento.fdqryLISTA_PAGAMENTO.Refresh;

end;

procedure TFrmMovPagamento.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    cxgrdCadastroDBTableView1.Controller.ClearSelection;
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPagamento.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if (DMPagamento.fdqryLISTA_PAGAMENTOPAG_ORIGEM.AsString <> 'MANUAL') then
  begin
    MessageDlg('Só é possivel excluir Recebimento do tipo MANUAL', mtInformation, [mbYes], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPagamento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrPagamento.ShowModal;

  SetarPrimeiraLinhaGrid;
end;

procedure TFrmMovPagamento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassPagamento.AbrirQueryComprovante(DMPagamento.fdqryLISTA_PAGAMENTOPAG_ID.AsInteger);
      //Gerar Relatório
      if (DMPagamento.fdqryReciboLancamento.RecordCount > 0) then
      begin
        DMPagamento.frxReciboLancamento.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMPagamento.frxReciboLancamento.ShowReport();
      end;
    finally
      UClassPagamento.FecharQueryComprovante;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPagamento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_PAGAMENTO', 'pag_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPagamento.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    cxgrdCadastroDBTableView1.DataController.SelectAll;
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovPagamento.btnPagarClick(Sender: TObject);
var Status: string;
begin
  inherited;
  try
    if (DMPagamento.fdqryLISTA_PAGAMENTO.State in [dsEdit]) then
      DMPagamento.fdqryLISTA_PAGAMENTO.Post;

    VerificarSelecaoBaixados;
    UClassPagamento.IncluirBorderoPagamento(cxgrdCadastroDBTableView1);
    DMPagamento.fdqryLISTA_PAGAMENTO.Refresh;
    cxgrdCadastroDBTableView1.Controller.ClearSelection;
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmMovPagamento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovPagamento.ConfigurarGrid;
begin
  cxgrdCadastroDBTableView1.BeginUpdate;
  try
    // Limpa ordenações anteriores e mantém grupos
    cxgrdCadastroDBTableView1.DataController.ClearSorting(True);

    cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME.GroupIndex := -1;
    cxgrdCadastroDBTableView1PAG_DT_EMISSAO.GroupIndex := -1;
    cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO.GroupIndex := -1;

    case DMPagamento.fdqryPAGAMENTO_CONFIGPGC_QUEBRAR.AsInteger of
      0: begin
           cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME.GroupIndex := -1;
           cxgrdCadastroDBTableView1PAG_DT_EMISSAO.GroupIndex := -1;
           cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO.GroupIndex := -1;
         end;
      1: begin
           cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME.SortOrder := TcxDataSortOrder.soAscending;
           cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME.GroupIndex := 0;
         end;
      2: begin
           cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME.SortOrder := TcxDataSortOrder.soAscending;
           cxgrdCadastroDBTableView1PAG_DT_EMISSAO.GroupIndex := 0;
         end;
      3: begin
           cxgrdCadastroDBTableView1FOR_RSOCIAL_NOME.SortOrder := TcxDataSortOrder.soAscending;
           cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO.GroupIndex := 0;
         end;
    end;

    // Expandir ou recolher conforme configuração
    if (DMPagamento.fdqryPAGAMENTO_CONFIGPGC_EXPANDIR.AsString = 'S') then
      cxgrdCadastroDBTableView1.DataController.Groups.FullExpand
    else
      cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;

  finally
    cxgrdCadastroDBTableView1.EndUpdate;
    SetarPrimeiraLinhaGrid;
  end;

end;

procedure TFrmMovPagamento.cxgrdCadastroDBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if (((AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PAG_STATUS.Index] = 'AB')
    or (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PAG_STATUS.Index] = 'PB'))
    and (AViewInfo.GridRecord.Values[cxgrdCadastroDBTableView1PAG_DT_VENCIMENTO.Index] < Date))
  then
  begin
    try
      if not(StringToColor(DMPagamento.fdqryPAGAMENTO_CONFIGPGC_FONTE_DESTAQUE_COR.AsString) = clNone) then
        ACanvas.Canvas.Font.Color := StringToColor(DMPagamento.fdqryPAGAMENTO_CONFIGPGC_FONTE_DESTAQUE_COR.AsString)
      else
        ACanvas.Canvas.Font.Color := $000000B9;
    except
     ACanvas.Canvas.Font.Color := $000000B9;
    end;
  end;
end;


procedure TFrmMovPagamento.cxgrdCadastroDBTableView1CustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  R: TRect;
  sCorFundo, sCorFonte: string;
begin
  // NEGRITO só na quebra
  ACanvas.Font.Style := [fsBold];

  sCorFundo := DMPagamento.fdqryPAGAMENTO_CONFIGPGC_FUNDO_QUEBRA_COR.AsString;
  sCorFonte := DMPagamento.fdqryPAGAMENTO_CONFIGPGC_FONTE_QUEBRA_COR.AsString;

  try
    // 1. Definição da Cor do Fundo
    if (sCorFundo <> '') and (UpperCase(sCorFundo) <> '536870911') and (sCorFundo <> '-1') then
      ACanvas.Brush.Color := StringToColor(sCorFundo)
    else
      ACanvas.Brush.Color := clBtnFace; // Cinza padrão do Windows

    ACanvas.Brush.Style := bsSolid;
    ACanvas.FillRect(AViewInfo.Bounds);

    // 2. Área com margem para o texto (evita encostar na borda)
    R := AViewInfo.Bounds;
    InflateRect(R, -20, 0);

    // 3. Definição da Cor do Texto
    if (sCorFonte <> '') and (UpperCase(sCorFonte) <> '536870911') and (sCorFonte <> '-1') then
      ACanvas.Font.Color := StringToColor(sCorFonte)
    else
      ACanvas.Font.Color := clBlack; // Garante leitura se não houver config

    // 4. Desenho do Texto (Centralizado verticalmente)
    DrawText(ACanvas.Handle,
             PChar(AViewInfo.Text),
             Length(AViewInfo.Text),
             R,
             DT_LEFT or DT_VCENTER or DT_SINGLELINE);

    ADone := True; // Avisa ao cxGrid que o desenho manual foi concluído
  except
    ADone := False; // Caso algo falhe, a grid usa o desenho padrão
  end;
end;

procedure TFrmMovPagamento.cxgrdCadastroDBTableView1SelectionChanged(
  Sender: TcxCustomGridTableView);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmMovPagamento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassPagamento.FecharQueryLista();
  DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovPagamento.FormDestroy(Sender: TObject);
begin
  inherited;
  DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovPagamento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = vk_f9) and (btnPagar.Visible) then
    btnPagar.Click
end;

procedure TFrmMovPagamento.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Pagamento';
  inherited;
  SqlPadrao := DMPagamento.fdqryLISTA_PAGAMENTO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrPagamento, FrmFtrPagamento);
  // Abrir a Query que apresenta os dados no GRID
  UClassPagamento.AbrirQueryConf;
  UClassPagamento.FecharQueryLista;
  UClassPagamento.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
  ConfigurarGrid;
end;

procedure TFrmMovPagamento.SetarPrimeiraLinhaGrid;
begin
  cxgrdCadastroDBTableView1.BeginUpdate;

  try
    // Expandir ou recolher conforme configuração
    if (DMPagamento.fdqryPAGAMENTO_CONFIGPGC_EXPANDIR.AsString = 'S') then
      cxgrdCadastroDBTableView1.DataController.Groups.FullExpand
    else
      cxgrdCadastroDBTableView1.DataController.Groups.FullCollapse;

  finally
    cxgrdCadastroDBTableView1.EndUpdate;

    // 🔥 COLOCA EXATAMENTE AQUI (fora do BeginUpdate)
    with cxgrdCadastroDBTableView1 do
    begin
      DataController.GotoFirst;
      Controller.TopRowIndex := 0;
      Controller.FocusedRowIndex := 0;
    end;
  end;

end;

procedure TFrmMovPagamento.TotalizarSelecao;
var
  qtCredSelecionado, qtPagSelecionado, qtJurosSelecionado, I: Integer;
  vlCredSelecionado, vlPagSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
  vValue, vTipo: Variant;
begin
  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtPagSelecionado := 0;
  qtJurosSelecionado := 0;
  vlCredSelecionado := 0;
  vlPagSelecionado := 0;
  vlJurosSelecionado := 0;

  if not(cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 1) then
  begin
    grpSelecionados.Visible := False;
    Exit;
  end;

  grpSelecionados.Visible := True;
  for I := 0 to cxgrdCadastroDBTableView1.Controller.SelectedRecordCount - 1 do
  begin
    vValue    := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex, cxgrdCadastroDBTableView1.GetColumnByFieldName('VALOR_ABERTO').Index];
    vTipo    := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex, cxgrdCadastroDBTableView1.GetColumnByFieldName('PAG_TIPO').Index];
    // Verificar se o titulo está selecionado
    if ((String(vTipo)) = 'CR') then
    begin
      inc(qtCredSelecionado);
      vlCredSelecionado := vlCredSelecionado + Currency(vValue);
    end
    else
    if ((String(vTipo)) = 'JR') then
    begin
      inc(qtJurosSelecionado);
      vlJurosSelecionado := vlJurosSelecionado + Currency(vValue);
    end
    else
    begin
      inc(qtPagSelecionado);
      vlPagSelecionado := vlPagSelecionado + Currency(vValue);
    end;
  end;
  // Atualizar Labels
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtCredSelecionado + qtPagSelecionado + qtJurosSelecionado) + '     -     VALOR:   ' + FormatFloat('#,###,##0.00', vlPagSelecionado + vlJurosSelecionado + vlCredSelecionado);
  lblQtCred_Selecionado.Caption := IntToStr(qtCredSelecionado);
  lblQtPagaimento_Selecionado.Caption := IntToStr(qtPagSelecionado);
  lblTotalCred_Selecionado.Caption := FormatFloat('#,###,##0.00', vlCredSelecionado);
  lblTotalPagamento_Selecionado.Caption := FormatFloat('#,###,##0.00', vlPagSelecionado);
end;

procedure TFrmMovPagamento.VerificarSelecaoBaixados;
var
  Registro, I: Integer;
  Status: String;

begin
  if not(cxgrdCadastroDBTableView1.Controller.SelectedRecordCount > 0) then
      raise Exception.Create('Nenhum pagamento foi selecionado');

  for I := 0 to cxgrdCadastroDBTableView1.Controller.SelectedRecordCount - 1 do
      begin
      Registro    := cxgrdCadastroDBTableView1.DataController.Values[cxgrdCadastroDBTableView1.Controller.SelectedRecords[I].RecordIndex, cxgrdCadastroDBTableView1.GetColumnByFieldName('PAG_ID').Index];
      Status := UClassPagamento.StatusAtualPagamento(Registro, DMBase.fdtrnsBase);

      if Status = 'BX' then
        begin
           raise Exception.Create('Contas à pagar já esta baixado! Id: ' + IntToStr(Registro));
        end;

      if Status = 'NG' then
        begin
           raise Exception.Create('Contas à pagar está Negociado! Id: ' + IntToStr(Registro));
        end;

      if Status = 'CN' then
        begin
           raise Exception.Create('Contas à pagar está Cancelado! Id: ' + IntToStr(Registro));
        end ;
      end;

end;

end.
