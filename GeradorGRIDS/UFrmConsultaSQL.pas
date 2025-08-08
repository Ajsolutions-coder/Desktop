unit UFrmConsultaSQL;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinsDefaultPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  Data.DB, cxDBData, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, dxBarBuiltInMenu,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, dxBar, cxGridExportLink,
  ShellApi,
  cxGridChartView, cxGridDBChartView, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Menus, cxButtons, cxContainer, cxTextEdit,
  dxDateRanges, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxScrollbarAnnotations, cxCheckBox, cxDBEdit, DateUtils,
  Vcl.ComCtrls, cxCustomPivotGrid, cxDBPivotGrid, cxLocalization, cxPivotGrid,
  dxPScxPivotGridLnk, cxExportPivotGridLink;

type
  TFrmConsultaSQL = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    cxgViewDados: TcxGridDBTableView;
    cxgDadosLevel1: TcxGridLevel;
    cxgDados: TcxGrid;
    edtCodigoSQL: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    edtTimer: TEdit;
    edtDescricaoSQL: TEdit;
    tmrSQL: TTimer;
    cxgViewDadosPRD_EMPRESA: TcxGridDBColumn;
    cxgViewDadosPRD_ID: TcxGridDBColumn;
    cxgViewDadosPRD_STATUS: TcxGridDBColumn;
    cxgViewDadosPRD_DESCRICAO: TcxGridDBColumn;
    cxgViewDadosPRD_GRUPO: TcxGridDBColumn;
    cxgViewDadosPRD_SUBGRUPO: TcxGridDBColumn;
    cxgViewDadosPRD_MARCA: TcxGridDBColumn;
    cxgViewDadosPRD_UN_COMPRA: TcxGridDBColumn;
    cxgViewDadosPRD_PRECO_CUSTO: TcxGridDBColumn;
    cxgViewDadosPRD_UN_VENDA: TcxGridDBColumn;
    cxgViewDadosPRD_LUCRO: TcxGridDBColumn;
    cxgViewDadosPRD_PRECO_VENDA: TcxGridDBColumn;
    cxgViewDadosPRD_FOTO: TcxGridDBColumn;
    cxgViewDadosPRD_NCM: TcxGridDBColumn;
    cxgViewDadosPRD_LIGACAO: TcxGridDBColumn;
    cxgViewDadosPRD_PESO_LIQUIDO: TcxGridDBColumn;
    cxgViewDadosPRD_PESO_BRUTO: TcxGridDBColumn;
    cxgViewDadosPRD_CONTROLA_ESTOQUE: TcxGridDBColumn;
    cxgViewDadosPRD_ESTOQUE_MINIMO: TcxGridDBColumn;
    cxgViewDadosPRD_TIPO_PRODUTO: TcxGridDBColumn;
    cxgViewDadosPRD_LOCAL: TcxGridDBColumn;
    cxgViewDadosPRD_COMISSAO_PERC: TcxGridDBColumn;
    cxgViewDadosPRD_CALCULA_COMISSAO: TcxGridDBColumn;
    cxgViewDadosPRD_EDITADO: TcxGridDBColumn;
    cxgViewDadosPRD_APLICA_DESCONTO: TcxGridDBColumn;
    cxgViewDadosPRD_COD_FILIAL: TcxGridDBColumn;
    cxgViewDadosPRD_COD_BARRAS_CAIXA: TcxGridDBColumn;
    cxgViewDadosPRD_COD_ATACADO: TcxGridDBColumn;
    cxgViewDadosPRD_EXPORTAR: TcxGridDBColumn;
    cxgViewDadosPRD_ESTOQUE_MINIMO_NF: TcxGridDBColumn;
    cxgViewDadosPRD_DT_CADASTRO: TcxGridDBColumn;
    cxgViewDadosPRD_REFERENCIA: TcxGridDBColumn;
    cxgViewDadosPRD_DT_ULTIMO_LANCAMENTO: TcxGridDBColumn;
    cxgViewDadosPRD_OBSERVACAO: TcxGridDBColumn;
    cxgViewDadosPRD_METRAGEM_CUBICA: TcxGridDBColumn;
    cxgViewDadosPRD_DT_INI_PROM: TcxGridDBColumn;
    cxgViewDadosPRD_DT_FIM_PROM: TcxGridDBColumn;
    cxgViewDadosPRD_VALOR_PROM: TcxGridDBColumn;
    cxgViewDadosPRD_BALANCA_TECLA: TcxGridDBColumn;
    cxgViewDadosPRD_BALANCA_VALIDADE: TcxGridDBColumn;
    cxgViewDadosPRD_BALANCA_TIPO: TcxGridDBColumn;
    cxgViewDadosPRD_BALANCA_CODIGO: TcxGridDBColumn;
    cxgViewDadosPRD_PRECO_CUSTO_LIQ: TcxGridDBColumn;
    cxgViewDadosPRD_SELECIONADO: TcxGridDBColumn;
    cxgViewDadosPRD_CODIGO: TcxGridDBColumn;
    cxgViewDadosPRD_FRACIONADO: TcxGridDBColumn;
    cxgViewDadosPRD_FATOR_VOLUME: TcxGridDBColumn;
    cxgViewDadosPRD_VOLUME: TcxGridDBColumn;
    cxgViewDadosPRD_IMAGEM: TcxGridDBColumn;
    cxgViewDadosPRD_ESTOQUE: TcxGridDBColumn;
    cxgViewDadosPRD_ESTOQUE_NF: TcxGridDBColumn;
    cxgViewDadosPRD_GERENCIAL: TcxGridDBColumn;
    cxgViewDadosPRD_INFORMAR_TOTAL: TcxGridDBColumn;
    cxgViewDadosPRD_SISTEMA: TcxGridDBColumn;
    cxgViewDadosPRD_SETOR: TcxGridDBColumn;
    cxgViewDadosPRD_IMPRIMIR_RESTAURANTE: TcxGridDBColumn;
    cxgViewDadosPRD_STATUS_RESTAURANTE: TcxGridDBColumn;
    cxgViewDadosPRD_INCLUSAO_MASSA: TcxGridDBColumn;
    cxgViewDadosPRD_FORNECEDOR: TcxGridDBColumn;
    cxgViewDadosPRD_ATUAL_FORN: TcxGridDBColumn;
    cxgViewDadosPRD_OBS_RESUMIDA: TcxGridDBColumn;
    cxgViewDadosPRD_ALTERAR_PRECO: TcxGridDBColumn;
    cxgViewDadosPRD_CONTROLA_LOTE: TcxGridDBColumn;
    cxgViewDadosPRD_OBRIGAR_VALIDADE_LOTE: TcxGridDBColumn;
    cxgViewDadosPRD_VALIDAR_QTDE_LOTE: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    Print: TdxComponentPrinter;
    PrintLink1: TdxGridReportLink;
    cxgDadosChartView1: TcxGridChartView;
    cxgDadosLevel3: TcxGridLevel;
    cxgviewChart2: TcxGridDBChartView;
    cxgviewChart2DataGroup1: TcxGridDBChartDataGroup;
    fdqry_novo: TFDQuery;
    DSqry_novo: TDataSource;
    cxstylCores: TcxStyleRepository;
    cxstylCor1: TcxStyle;
    cxstylCor2: TcxStyle;
    cxstylCor3: TcxStyle;
    pnlPesquisa: TPanel;
    lbl1: TLabel;
    edtPesquisa: TcxTextEdit;
    btnFiltrar: TcxButton;
    btnExcel: TcxButton;
    btnZerarGrafico: TcxButton;
    btnSair: TcxButton;
    btnImprimir: TcxButton;
    btnSalvar: TcxButton;
    btnExpandir: TcxButton;
    btnRecolher: TcxButton;
    fdqry_relatorio: TFDQuery;
    fdqry_relatorioCDARQUIVO: TStringField;
    fdqry_relatorioCDPASTAMAE: TStringField;
    fdqry_relatorioNOME: TStringField;
    fdqry_relatorioDESCRICAO: TStringField;
    fdqry_relatorioARQUIVO: TBlobField;
    fdqry_relatorioTIMER: TIntegerField;
    fdqry_relatorioGRID: TMemoField;
    fdqry_relatorioGRAFICO: TMemoField;
    fdqry_relatorioALERTA: TStringField;
    pgcPrincipal: TPageControl;
    tsDados: TTabSheet;
    tsCubo: TTabSheet;
    cxCube: TcxDBPivotGrid;
    fdqry_relatorioCUBO: TMemoField;
    PrintLink2: TcxPivotGridReportLink;
    procedure btnSairClick(Sender: TObject);
    procedure tmrSQLTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSalvarClick(Sender: TObject);
    procedure BtnExcelClick(Sender: TObject);
    procedure cxgviewChart2ActiveDataLevelChanged(Sender: TObject);
    procedure BtnZerarGraficoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtPesquisaPropertiesChange(Sender: TObject);
    procedure btnExpandirClick(Sender: TObject);
    procedure btnRecolherClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    procedure ExibirTodosCamposCubo;
    procedure ImprimirCubo;
    { Private declarations }
  public
    { Public declarations }
  end;
  TcxGridTableControllerAccess = class (TcxGridTableController);

var
  FrmConsultaSQL: TFrmConsultaSQL;
  Relatorio, vVariosIds: String;
  vId: Integer;
implementation

uses UDMGeradorSQL, UDMBase, UClassGlobal;
{$R *.dfm}

procedure TFrmConsultaSQL.btnExpandirClick(Sender: TObject);
begin
  cxgViewDados.DataController.Groups.FullExpand;
end;

procedure TFrmConsultaSQL.btnFiltrarClick(Sender: TObject);
var
  i: Integer;
  vSQL:WideString;
  dia, mes, ano: string;
begin
//  vSQL := fdqry_relatorioARQUIVO.asString;
//  vSQL := StringReplace(vSQL, '<empresa>', Inttostr(TGlobal.GetInstance.EmpId),[rfReplaceAll]);
//  vSQL := StringReplace(vSQL, '<usuario>', Inttostr(TGlobal.GetInstance.UsuId),[rfReplaceAll]);
//  vSQL := StringReplace(vSQL, '<id>', IntTostr(vId), [rfReplaceAll]);
//  vSQL := StringReplace(vSQL, '<variosids>', vVariosIds, [rfReplaceAll]);
//
//  fdqry_novo.close;
//  fdqry_novo.Params.Clear;
//  fdqry_novo.SQL.Text :=  vSQL;
//
//  if fdqry_novo.Params.Count > 0 then
//    fdqry_novo.Open;
//
//  fdqry_novo.close;
//
//  FrmParametros := TFrmParametros.Create(self);
//
//  FrmParametros.cdsParam.CreateDataSet;
//  FrmParametros.cdsParam.EmptyDataSet;
//  FrmParametros.cdsParam.Open;
//
//  for i := 0 to fdqry_novo.Params.Count - 1 do
//  begin
//    FrmParametros.cdsParam.insert;
//    FrmParametros.cdsParamid.asinteger := i;
//    FrmParametros.cdsParamNome.Value :=
//      fdqry_novo.Params.Items[i].Name;
//    case fdqry_novo.Params.Items[i].DataType of
//      ftString:
//        FrmParametros.cdsParamTipo.Value := 'Texto';
//      ftDate:
//        FrmParametros.cdsParamTipo.Value := 'Data';
//      ftDateTime:
//        FrmParametros.cdsParamTipo.Value := 'Data';
//      ftSmallint:
//        FrmParametros.cdsParamTipo.Value := 'Inteiro';
//      ftInteger:
//        FrmParametros.cdsParamTipo.Value := 'Inteiro';
//      ftWord:
//        FrmParametros.cdsParamTipo.Value := 'Inteiro';
//      ftBoolean:
//        FrmParametros.cdsParamTipo.Value := 'Verdadeiro-Falso';
//      ftBCD:
//        FrmParametros.cdsParamTipo.Value := 'Numero';
//      ftTime:
//        FrmParametros.cdsParamTipo.Value := 'Tempo';
//      ftBlob:
//        FrmParametros.cdsParamTipo.Value := 'Texto';
//      ftMemo:
//        FrmParametros.cdsParamTipo.Value := 'Texto';
//      ftFloat:
//        FrmParametros.cdsParamTipo.Value := 'Numero';
//      ftFMTBcd:
//        FrmParametros.cdsParamTipo.Value := 'Numero';
//      FtVariant:
//        begin
//         if Pos('DATA', UpperCase(FrmParametros.cdsParamNome.value)) <> 0 then
//           FrmParametros.cdsParamTipo.Value := 'Data'
//          else if Pos('ID', UpperCase(FrmParametros.cdsParamNome.value)) <> 0 then
//           FrmParametros.cdsParamTipo.Value := 'Inteiro'
//          else
//            FrmParametros.cdsParamTipo.Value := 'Texto';
//        end;
//    else
//      FrmParametros.cdsParamTipo.Value := 'Texto';
//    end;
//    FrmParametros.cdsParam.Post;
//  end;
//  try
//    if not FrmParametros.cdsParam.IsEmpty then
//    begin
//      FrmParametros.ShowModal;
//      if FrmParametros.tag = 999 then
//      begin
//        Exit;
//      end;
//
//      FrmParametros.cdsParam.First;
//      while not FrmParametros.cdsParam.eof do
//      begin
//        if FrmParametros.cdsParamTipo.Value = 'Texto' then
//        begin
//          if Pos(',', UpperCase(FrmParametros.cdsParamValor.value)) <> 0 then
//            fdqry_novo.SQL.Text := StringReplace(fdqry_novo.SQL.Text, ':' + FrmParametros.cdsParamNome.value, FrmParametros.cdsParamValor.value, [rfReplaceAll, rfIgnoreCase])
//          else
//            fdqry_novo.ParamByName(FrmParametros.cdsParamNome.asstring) .asstring :=FrmParametros.cdsParamValor.asstring
//        end
//        else if FrmParametros.cdsParamTipo.Value = 'Data' then
//        begin
//          dia := copy(FrmParametros.cdsParamValor.AsString, 1, 2);
//          mes := copy(FrmParametros.cdsParamValor.AsString, 4, 2);
//          ano := copy(FrmParametros.cdsParamValor.AsString, 7, 4);
//
//          fdqry_novo.ParamByName(FrmParametros.cdsParamNome.asstring).asDate := EncodeDate(StrToInt(ano), StrToInt(mes) , StrToInt(dia)) ;
//        end
//        else if FrmParametros.cdsParamTipo.Value = 'Numero' then
//          fdqry_novo.ParamByName(FrmParametros.cdsParamNome.asstring).asfloat := FrmParametros.cdsParamValor.asfloat
//        else if FrmParametros.cdsParamTipo.Value = 'Verdadeiro-Falso' then
//          fdqry_novo.ParamByName(FrmParametros.cdsParamNome.asstring).asstring := FrmParametros.cdsParamValor.asstring
//        else if FrmParametros.cdsParamTipo.Value = 'Inteiro' then
//          fdqry_novo.ParamByName(FrmParametros.cdsParamNome.asstring).asInteger := FrmParametros.cdsParamValor.asInteger
//        else
//          fdqry_novo.ParamByName(FrmParametros.cdsParamNome.asstring).Value := FrmParametros.cdsParamValor.Value;
//
//        FrmParametros.cdsParam.next;
//      end;
//
//    end;
//
//    fdqry_novo.Open;
//    FrmParametros.cdsParam.close;
//  finally
//    FrmParametros.Release;
//    FrmParametros := nil;
//  end;
end;

procedure TFrmConsultaSQL.btnImprimirClick(Sender: TObject);
var
  vTitulo: String;
begin
    if pgcPrincipal.ActivePage = TsDados then
    begin

      PrintLink1.PrinterPage.PageHeader.CenterTitle.Clear;
      PrintLink1.PrinterPage.PageHeader.LeftTitle.Clear;
      PrintLink1.PrinterPage.PageHeader.RightTitle.Clear;

    //  PrintLink1.PrinterPage.PageHeader.Font.Name  := fdqryLISTA_LAYOUTLAY_IMP_FONT.AsString ;
      PrintLink1.PrinterPage.PageHeader.Font.Size  := 12;
      PrintLink1.PrinterPage.PageHeader.Font.Color := clBlack;
    //  PrintLink1.PrinterPage.PageHeader.Font.Style := TFontStyles(Byte(fdqryLISTA_LAYOUTLAY_IMP_FONT_STYLE.AsInteger));
    //  PrintLink1.PrinterPage.PageHeader.Background.Brush.Color := StringToColor(fdqryLISTA_LAYOUTLAY_IMP_BACKGROUND.AsString);
      PrintLink1.PrinterPage.PageHeader.Background.Mode := bmBrush;
    //  PrintLink1.PrinterPage.PageHeader.Background.BkColor := StringToColor(fdqryLISTA_LAYOUTLAY_IMP_BACKGROUND.AsString);

    //  vTitulo := edtDescricaoSQL.Text;
    //  PrintLink1.PrinterPage.PageHeader.CenterTitle.Text :=  vTitulo;

    //  PrintLink1.OptionsFormatting.UseNativeStyles := not(fdqryLISTA_LAYOUTLAY_IMP_COR_GRID.AsString = 'S');
      PrintLink1.OptionsSize.AutoWidth := True;

      Print.ReportLink[0].PrinterPage.Orientation := poPortrait;

      Print.ReportLink[0].PrinterPage.Margins.Top    := 20000;
      Print.ReportLink[0].PrinterPage.Margins.Bottom := 10000;
      Print.ReportLink[0].PrinterPage.Margins.Left   := 9000;
      Print.ReportLink[0].PrinterPage.Margins.Right  := 9000;
      Print.ReportLink[0].ReportTitle.Text := edtDescricaoSQL.Text;
      Print.CurrentLink := PrintLink1;
      Print.Preview;
    end
    else
    if pgcPrincipal.ActivePage = TsCubo then
    begin
      PrintLink2.PrinterPage.PageHeader.CenterTitle.Clear;
      PrintLink2.PrinterPage.PageHeader.LeftTitle.Clear;
      PrintLink2.PrinterPage.PageHeader.RightTitle.Clear;

    //  PrintLink1.PrinterPage.PageHeader.Font.Name  := fdqryLISTA_LAYOUTLAY_IMP_FONT.AsString ;
      PrintLink2.PrinterPage.PageHeader.Font.Size  := 12;
      PrintLink2.PrinterPage.PageHeader.Font.Color := clBlack;
    //  PrintLink1.PrinterPage.PageHeader.Font.Style := TFontStyles(Byte(fdqryLISTA_LAYOUTLAY_IMP_FONT_STYLE.AsInteger));
    //  PrintLink1.PrinterPage.PageHeader.Background.Brush.Color := StringToColor(fdqryLISTA_LAYOUTLAY_IMP_BACKGROUND.AsString);
      PrintLink2.PrinterPage.PageHeader.Background.Mode := bmBrush;
    //  PrintLink1.PrinterPage.PageHeader.Background.BkColor := StringToColor(fdqryLISTA_LAYOUTLAY_IMP_BACKGROUND.AsString);

    //  vTitulo := edtDescricaoSQL.Text;
    //  PrintLink1.PrinterPage.PageHeader.CenterTitle.Text :=  vTitulo;

    //  PrintLink1.OptionsFormatting.UseNativeStyles := not(fdqryLISTA_LAYOUTLAY_IMP_COR_GRID.AsString = 'S');
      PrintLink2.OptionsSize.AutoWidth := True;

      Print.ReportLink[1].PrinterPage.Orientation := poPortrait;
      Print.ReportLink[1].PrinterPage.Margins.Top    := 20000;
      Print.ReportLink[1].PrinterPage.Margins.Bottom := 10000;
      Print.ReportLink[1].PrinterPage.Margins.Left   := 9000;
      Print.ReportLink[1].PrinterPage.Margins.Right  := 9000;
      Print.ReportLink[1].ReportTitle.Text := edtDescricaoSQL.Text;
      Print.CurrentLink := PrintLink2;
      Print.Preview;
    end;

end;

procedure TFrmConsultaSQL.ImprimirCubo;
var
  APrinter: TdxComponentPrinter;
  AGridLink: TdxGridReportLink;
begin
  APrinter := TdxComponentPrinter.Create(Self);
  AGridLink := TdxGridReportLink.Create(Self);
  try
    AGridLink.ComponentPrinter := APrinter;
    AGridLink.Component := cxgDados;
    AGridLink.Preview;
  finally
    FreeAndNil(AGridLink);
    FreeAndNil(APrinter);
  end;
end;


procedure TFrmConsultaSQL.btnRecolherClick(Sender: TObject);
begin
  cxgViewDados.DataController.Groups.FullCollapse;
end;

procedure TFrmConsultaSQL.btnSairClick(Sender: TObject);
begin
  keybd_event(27, 0, KEYEVENTF_EXTENDEDKEY, 0);
  keybd_event(27, 0, KEYEVENTF_KEYUP, 0);
end;

procedure TFrmConsultaSQL.cxgviewChart2ActiveDataLevelChanged(Sender: TObject);
begin
  cxgviewChart2.Title.Text := edtDescricaoSQL.Text;
end;

procedure TFrmConsultaSQL.edtPesquisaPropertiesChange(Sender: TObject);
begin
  cxgViewDados.DataController.FindCriteria.text:=(edtPesquisa.Text);
end;

procedure TFrmConsultaSQL.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  tmrSQL.Enabled := false;
end;

procedure TFrmConsultaSQL.FormCreate(Sender: TObject);
begin
  fdqry_relatorio.Close;
  fdqry_relatorio.ParamByName('arquivo').AsString := DMGeradorSQL.fdqry_relatorioCDARQUIVO.asstring;
  fdqry_relatorio.Open;
  vId := DMGeradorSQL.vid;
  vVariosIds := DMGeradorSQL.vVariosIds;
end;

procedure TFrmConsultaSQL.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_ESCAPE) then
    btnSair.Click
  else
  if (key = VK_F1) then
    btnFiltrar.Click
  else
  if ((Shift = [ssCtrl]) and ((Key = 112) or (Key = 80))) then
    edtPesquisa.SetFocus;
end;

procedure TFrmConsultaSQL.FormShow(Sender: TObject);
var
  i, IDSql: integer;
  parametros: string;
  s, g: integer;
  FName: String;
  FType: TFieldType;
  Series: TcxGridDBChartSeries;
  Groups: TcxGridDBChartDataGroup;
  //FrmParametros: TFrmParametros;
  vLayout: TMemoryStream;
begin

  edtCodigoSQL.Text := fdqry_relatorioCDARQUIVO.asstring;
  edtDescricaoSQL.Text := fdqry_relatorioNOME.asstring;
  edtTimer.Text := fdqry_relatorioTIMER.asstring;
  pgcPrincipal.ActivePage := tsdados;
  tmrSQL.enabled := false;

  if (fdqry_relatorioTIMER.asstring <> '') and
    (fdqry_relatorioTIMER.AsInteger > 0) then
  begin
     tmrSQL.interval :=
      fdqry_relatorioTIMER.AsInteger * 1000;
    tmrSQL.enabled := true;
  end;

  btnFiltrar.Click;

  cxgViewDados.BeginUpdate;
  cxgViewDados.ClearItems;
  cxgViewDados.DataController.CreateAllItems;
  ExibirTodosCamposCubo;

  for i := 0 to pred(cxgViewDados.ColumnCount) do
  begin
    if ((FType = ftFloat) or (FType = ftCurrency) or (FType = ftBCD) or
      (FType = ftFMTBcd) or (FType = ftCurrency)) then
    begin
      cxgViewDados.Columns[i].Styles.Content := cxstylCor3;
    end;
    cxgViewDados.Columns[i].Caption := StringReplace(cxgViewDados.Columns[i].Caption, '_', ' ', [rfreplaceall]);
  end;

  if fdqry_relatorioGRID.asstring <> '' then
  begin
    vLayout := TMemoryStream.Create;
    try
      fdqry_relatorioGRID.SaveToStream(vLayout);
      vLayout.Position := 0;
      try
        cxgViewDados.RestoreFromStream(vLayout);
      except
        on E : Exception do
        begin
          MessageDlg('Não foi possível recuperar Layout do GRID', mtWarning, [mbOk], 0);
        end;
      end;
    finally
      FreeAndNil(vLayout);
    end;
  end
  else
    try
      cxgViewDados.ApplyBestFit();
    except
    end;

  cxgviewChart2.BeginUpdate;
  cxgviewChart2.ClearSeries;
  cxgviewChart2.ClearDataGroups;

  s := 0;
  g := 0;

  for i := 0 to pred(cxgViewDados.ColumnCount) do
  begin
    if cxgViewDados.Columns[i].Visible and (cxgViewDados.Columns[i].DataBinding.FieldName <> '') then
    begin
      FType := fdqry_novo.FieldByName(cxgViewDados.Columns[i].DataBinding.FieldName).DataType;
      FName := cxgViewDados.Columns[i].DataBinding.FieldName;
      if ((FType = ftFloat) or (FType = ftCurrency) or (FType = ftBCD) or
        (FType = ftFMTBcd) or (FType = ftCurrency)) then
      begin
        Series := cxgviewChart2.CreateSeries;
        cxgviewChart2.Series[s].DataBinding.FieldName := FName;
        s := s + 1;
      end
      else
      begin
        Groups := cxgviewChart2.CreateDataGroup;
        cxgviewChart2.DataGroups[g]
          .DataBinding.FieldName := FName;

        g := g + 1;
      end;
    end;
  end;

  if fdqry_relatorioGRAFICO.asstring <> '' then
  begin
    vLayout := TMemoryStream.Create;
    try
      fdqry_relatorioGRAFICO.SaveToStream(vLayout);
      vLayout.Position := 0;
      cxgviewChart2.RestoreFromStream(vLayout);
    finally
      FreeAndNil(vLayout);
    end;
  end;

  cxgviewChart2.EndUpdate;
  cxgDadosLevel1.Active := true;


  cxgViewDados.EndUpdate;
end;

procedure TFrmConsultaSQL.btnSalvarClick(Sender: TObject);
var
  vLayout: TMemoryStream;
begin
  vLayout := TMemoryStream.Create;
  try
    cxgViewDados.StoreToStream(vLayout, [gsoUseFilter, gsoUseSummary]);
    fdqry_relatorio.Edit;
    fdqry_relatorioGRID.LoadFromStream(vLayout);
    fdqry_relatorio.post;

    vLayout.Clear;

    cxgviewChart2.StoreToStream(vLayout, [gsoUseFilter, gsoUseSummary]);
    fdqry_relatorio.Edit;
    fdqry_relatorioGRAFICO.LoadFromStream(vLayout);
    fdqry_relatorio.post;

    vLayout.Clear;

    cxCube.StoreToStream(vLayout);
    fdqry_relatorio.Edit;
    fdqry_relatorioCUBO.LoadFromStream(vLayout);
    fdqry_relatorio.post;


    DeleteFile(edtCodigoSQL.Text + '.ini');

    DmGeradorSQL.fdtrnsSQL.CommitRetaining;
  finally
    FreeAndNil(vLayout);
  end;

//  ConfigGrid.Destroy;
//  ConfigGrid := nil;

end;

procedure TFrmConsultaSQL.BtnExcelClick(Sender: TObject);
var
  SaveDialog1: TSaveDialog;
begin
  SaveDialog1 := TSaveDialog.Create(self);
  SaveDialog1.Title := 'Salve o Relatório';
  SaveDialog1.InitialDir := GetCurrentDir;
  SaveDialog1.Filter := 'Excel (*.xls)';
  SaveDialog1.DefaultExt := 'xls';
  SaveDialog1.FilterIndex := 1;
  if pgcPrincipal.ActivePage = TsDados then
  begin
    SaveDialog1.Execute;
    if SaveDialog1.FileName <> '' then
    begin
      ExportGridToExcel(SaveDialog1.FileName, cxgDados, false);
      ShellExecute(Handle, 'open', pchar(SaveDialog1.FileName), nil, nil,
        SW_SHOWMAXIMIZED);

    end;
  end
  else
  begin
    SaveDialog1.Execute;
    if SaveDialog1.FileName <> '' then
    begin
      cxExportPivotGridToExcel(SaveDialog1.FileName, cxCube, false);
      ShellExecute(Handle, 'open', pchar(SaveDialog1.FileName), nil, nil,
        SW_SHOWMAXIMIZED);

    end;
  end
end;

procedure TFrmConsultaSQL.BtnZerarGraficoClick(Sender: TObject);
var
  i: integer;
  s, g: integer;
  FName: String;
  FType: TFieldType;
  Series: TcxGridDBChartSeries;
  Groups: TcxGridDBChartDataGroup;
begin

  cxgviewChart2.BeginUpdate;
  cxgviewChart2.ClearSeries;
  cxgviewChart2.ClearDataGroups;

  s := 0;
  g := 0;

  for i := 0 to pred(cxgViewDados.ColumnCount) do
  begin
    FType := fdqry_novo.FieldByName
      (cxgViewDados.Columns[i].DataBinding.FieldName).DataType;
    FName := cxgViewDados.Columns[i].DataBinding.FieldName;
    if cxgViewDados.Columns[i].Visible then
      if ((FType = ftFloat) or (FType = ftCurrency) or (FType = ftBCD) or
        (FType = ftFMTBcd) or (FType = ftCurrency)) then
      begin
        Series := cxgviewChart2.CreateSeries;
        cxgviewChart2.Series[s].DataBinding.FieldName := FName;

        s := s + 1;
      end
      else
      begin
        Groups := cxgviewChart2.CreateDataGroup;
        cxgviewChart2.DataGroups[g]
          .DataBinding.FieldName := FName;

        g := g + 1;
      end

  end;

  cxgviewChart2.EndUpdate;

  btnSalvar.Click;
end;

procedure TFrmConsultaSQL.tmrSQLTimer(Sender: TObject);
begin
  btnFiltrar.Click;
end;


procedure TFrmConsultaSQL.ExibirTodosCamposCubo;
var
  i: Integer;
  PivotField: TcxDBPivotGridField;
  DataField: TField;
  vLayout: TMemoryStream;
begin
  cxCube.BeginUpdate;
  try
    cxCube.DataSource := DSqry_novo;

    for i := 0 to DSqry_novo.DataSet.FieldCount - 1 do
    begin
      DataField := DSqry_novo.DataSet.Fields[i];

      // Usa CreateField, mais seguro que Add
      PivotField := TcxDBPivotGridField.Create(cxCube);
      PivotField.Name := DataField.FieldName; // nome único
      PivotField.PivotGrid := cxCube;
      PivotField.Visible := True;
      PivotField.DataBinding.FieldName := DataField.FieldName;


      // Define área (ajuste conforme preferir)
      case DataField.DataType of
        ftInteger, ftFloat, ftCurrency, ftBCD:
          PivotField.Area := faData;
        ftDate, ftTime, ftDateTime:
          PivotField.Area := faColumn;
      else
        PivotField.Area := faRow;
      end;
    end;

    try
        if fdqry_relatorioCUBO.asstring <> '' then
        begin
            vLayout := TMemoryStream.Create;
            try
              fdqry_relatorioCUBO.SaveToStream(vLayout);
              vLayout.Position := 0;
              cxCube.RestoreFromStream(vLayout);
            finally
              FreeAndNil(vLayout);
            end;
        end;
    except
        on E : Exception do
        begin
          MessageDlg('Não foi possível recuperar Layout do CUBO', mtWarning, [mbOk], 0);
        end;
    end;


  finally
    cxCube.EndUpdate;
  end;

end;

end.
