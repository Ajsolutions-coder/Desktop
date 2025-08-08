unit URelComissaoTecnico;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao,
  Vcl.StdCtrls,
  Vcl.Buttons,
  cxContainer, JvToolEdit,

  cxDBLookupComboBox, JvCombobox, System.DateUtils, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, Vcl.Mask, JvExMask, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, JvExStdCtrls,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinBasic, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmRelComissaoTecnico = class(TFrmRelPadrao)
    Label6: TLabel;
    cbbTipoRelatorio: TJvComboBox;
    Label8: TLabel;
    btnPesquisaTecnico: TSpeedButton;
    cbbTecnico: TcxLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    Label2: TLabel;
    cbbTipoData: TJvComboBox;
    procedure RDprintNewPage(Sender: TObject; Pagina: Integer);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPesquisaTecnicoClick(Sender: TObject);
  private
    { Private declarations }
//    procedure ImprimirRelatorio;
    procedure PreencherFiltros;
  public
    { Public declarations }
  end;

var
  FrmRelComissaoTecnico: TFrmRelComissaoTecnico;
  vLinha: Integer;
  vTipoData, vTecnico: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassTecnico, UDMTecnico, UntPesquisar;

procedure TFrmRelComissaoTecnico.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;
      UClassTecnico.AbrirQueryRelComissaoTecnico(vTecnico, vTipoData, vDataInicial, vDataFinal);
      //ImprimirRelatorio;
    finally
      UClassTecnico.FecharQueryRelComissaoTecnico;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelComissaoTecnico.btnPesquisaTecnicoClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMTecnico.fdqryPESQUISA_TECNICO, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Técnico';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      cbbTecnico.Text := DMTecnico.fdqryPESQUISA_TECNICOTEC_NOME.AsString;
      cbbTecnico.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelComissaoTecnico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassTecnico.FecharQueryPesquisa;
end;

procedure TFrmRelComissaoTecnico.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);
  // Criar Objeto para passar dados por parametro
  vTipoData         := EmptyStr;
  vTecnico         := EmptyStr;
  vDataInicial  := 0;
  vDataFinal    := 0;
  cbbTipoRelatorio.SetFocus;
  // Abrir Query Pesquisa Tecnico para Lookup
  UClassTecnico.AbrirQueryPesquisa;
end;

//procedure TFrmRelComissaoTecnico.ImprimirRelatorio;
//var
//  vValorComissao, vValorOS: Currency;
//  vQtdeOS: Integer;
//  procedure IncrementaLinha();
//  begin
//    if (vLinha = 65) then
//      RDprint.Novapagina
//    else
//      vLinha := vLinha + 1;
//  end;
//begin
//  vValorOS := 0;
//  vValorComissao := 0;
//  vQtdeOS := 0;
//  RDprint.Abrir;
//  DMTecnico.fdqryRel_Comissao_Tecnico.First;
//  while not(DMTecnico.fdqryRel_Comissao_Tecnico.Eof) do
//  begin
//    // imprime Cabeçalho das colunas se for o primeiro produto a ser impresso e Relatorio sintetico
//    if (DMTecnico.fdqryRel_Comissao_Tecnico.Bof) and (cbbTipoRelatorio.ItemIndex = 0) then
//    begin
//      RDprint.ImpF(vLinha, 01, 'COD TEC  NOME TECNICO                              PERC.(%) QTDE O.S   VALOR O.S  VALOR COMISSAO', [negrito]);
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//    end
//    else
//    // Se for analitico sempre imprime
//    if (cbbTipoRelatorio.ItemIndex = 1) then
//    begin
//      RDprint.ImpF(vLinha, 01, 'COD TEC  NOME TECNICO                                                                  PERC.(%)', [negrito]);
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//      IncrementaLinha;
//    end;
//    // imprime codigo do tecnico
//    RDprint.ImpVal(vLinha, 01, '0000000', DMTecnico.fdqryRel_Comissao_TecnicoOS_TECNICO.AsInteger, []);
//    // Se for Sintetico
//    if (cbbTipoRelatorio.ItemIndex = 0) then
//    begin
//      RDprint.ImpF(vLinha, 10, Copy(DMTecnico.fdqryRel_Comissao_TecnicoTEC_NOME.AsString, 01, 40), []);
//      RDprint.ImpVal(vLinha, 52, '##0.00', DMTecnico.fdqryRel_Comissao_TecnicoTEC_COMISSAO_PERC.AsCurrency, []);
//       RDprint.ImpVal(vLinha, 62, '###,##0', DMTecnico.fdqryRel_Comissao_TecnicoQTDE_OS.AsInteger, []);
//      RDprint.ImpVal(vLinha, 70, '#,###,##0.00', DMTecnico.fdqryRel_Comissao_TecnicoVALOR_OS.AsCurrency, []);
//      RDprint.ImpVal(vLinha, 85, '#,###,##0.00', DMTecnico.fdqryRel_Comissao_TecnicoVALOR_COMISSAO.AsCurrency, []);
//    end
//    // Se for Anatilico
//    else
//    if (cbbTipoRelatorio.ItemIndex = 1) then
//    begin
//      RDprint.ImpF(vLinha, 10, Copy(DMTecnico.fdqryRel_Comissao_TecnicoTEC_NOME.AsString, 01, 74), []);
//      RDprint.ImpVal(vLinha, 91, '##0.00', DMTecnico.fdqryRel_Comissao_TecnicoTEC_COMISSAO_PERC.AsCurrency, []);
//      IncrementaLinha;
//      // imprimir Ordens de Serviços do tecnico
//      // imprimir cabeçalhos das colunas
//      RDprint.LinhaH(vLinha, 04, 92, 0, false);
//      IncrementaLinha;
//      RDprint.ImpF(vLinha, 04, 'O.S     DT.EMISSAO  DT.PREVISTA  HORA PREV  DT.ENTREGA  HORA ENT  VALOR O.S  VLR COMISSAO', [negrito]);
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 04, 92, 0, false);
//      IncrementaLinha;
//      UClassTecnico.AbrirQueryRelComissaoTecnicoOrdensServico(DMTecnico.fdqryRel_Comissao_TecnicoOS_TECNICO.AsInteger);
//      DMTecnico.fdqryRel_Comissao_Tecnico_OS.First;
//      while not(DMTecnico.fdqryRel_Comissao_Tecnico_OS.Eof) do
//      begin
//        RDprint.ImpVal(vLinha, 04, '0000000', DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_ID.AsInteger, []);
//        RDprint.ImpF(vLinha, 12, FormatDateTime('dd/mm/yyyy', DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_DT_EMISSAO.AsDateTime), []);
//        if (DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_DT_PREVISTA.AsDateTime > 0) then
//          RDprint.ImpF(vLinha, 24, FormatDateTime('dd/mm/yyyy', DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_DT_PREVISTA.AsDateTime), []);
//        if (DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_HR_PREVISTA.AsDateTime > 0) then
//          RDprint.ImpF(vLinha, 38, FormatDateTime('hh:mm', DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_HR_PREVISTA.AsDateTime), []);
//        if (DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_DT_ENTREGA.AsDateTime > 0) then
//          RDprint.ImpF(vLinha, 48, FormatDateTime('dd/mm/yyyy', DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_DT_ENTREGA.AsDateTime), []);
//        if (DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_HR_ENTREGA.AsDateTime > 0) then
//          RDprint.ImpF(vLinha, 61, FormatDateTime('hh:mm', DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_HR_ENTREGA.AsDateTime), []);
//
//        RDprint.ImpVal(vLinha, 69, '###,##0.00', DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_VALOR_TOTAL.AsCurrency, []);
//        RDprint.ImpVal(vLinha, 83, '###,##0.00', DMTecnico.fdqryRel_Comissao_Tecnico_OSOS_VALOR_COMISSAO.AsCurrency, []);
//        IncrementaLinha;
//        DMTecnico.fdqryRel_Comissao_Tecnico_OS.Next;
//      end;
//      // Fechar query de Ordens de Servico
//      UClassTecnico.FecharQueryRelComissaoTecnicoOrdensServico;
//      // Imprimir Total do Tecnico
//      IncrementaLinha;
//      RDprint.ImpF(vLinha, 17, 'TOTAL ->  QTDE O.S:        VALOR O.S:               VALOR COMISSAO:             ', [negrito]);
//      RDprint.ImpF(vLinha, 37, FormatFloat('#,##0', DMTecnico.fdqryRel_Comissao_TecnicoQTDE_OS.AsInteger), []);
//      RDprint.ImpF(vLinha, 55, FormatFloat('#,###,##0.00', DMTecnico.fdqryRel_Comissao_TecnicoVALOR_OS.AsCurrency), []);
//      RDprint.ImpF(vLinha, 85, FormatFloat('#,###,##0.00', DMTecnico.fdqryRel_Comissao_TecnicoVALOR_COMISSAO.AsCurrency), []);
//      IncrementaLinha;
//      RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    end;
//
//    // Alimentar totalizadores
//    vQtdeOS := vQtdeOS + DMTecnico.fdqryRel_Comissao_TecnicoQTDE_OS.AsInteger;
//    vValorOS := vValorOS + DMTecnico.fdqryRel_Comissao_TecnicoVALOR_OS.AsCurrency;
//    vValorComissao := vValorComissao + DMTecnico.fdqryRel_Comissao_TecnicoVALOR_COMISSAO.AsCurrency;
//
//    DMTecnico.fdqryRel_Comissao_Tecnico.Next;
//    IncrementaLinha;
//  end;
//  // Imprimir Total Geral
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//  begin
//    RDprint.LinhaH(vLinha, 01, 96, 0, false);
//    IncrementaLinha;
//  end;
//
//  RDprint.ImpF(vLinha, 04, 'TOTAL GERAL ->     QTDE O.S:            VALOR O.S:               VALOR COMISSAO: ', [negrito]);
//  RDprint.ImpF(vLinha, 33, FormatFloat('###,##0', vQtdeOS), []);
//  RDprint.ImpF(vLinha, 55, FormatFloat('#,###,##0.00', vValorOS), []);
//  RDprint.ImpF(vLinha, 85, FormatFloat('#,###,##0.00', vValorComissao), []);
//  IncrementaLinha;
//  RDprint.LinhaH(vLinha, 01, 96, 0, false);
//
//  RDprint.Fechar;
//
//end;

procedure TFrmRelComissaoTecnico.PreencherFiltros;
begin
  if (cbbTecnico.Text <> EmptyStr) then
    vTecnico   := cbbTecnico.Properties.ListSource.DataSet.FieldByName('tec_id').AsString
  else
    vTecnico := EmptyStr;

  case (cbbTipoData.ItemIndex) of
    0 : vTipoData := 'ENTREGA';
    1 : vTipoData := 'EMISSAO';
  end;

  vDataInicial  := edtDataInicial.Date;
  vDataFinal    := edtDataFinal.Date;
end;

procedure TFrmRelComissaoTecnico.RDprintNewPage(Sender: TObject;
  Pagina: Integer);
begin
  inherited;
//         10        20        30        40        50        60        70        80        90    96
//123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
//                                   RAZAO SOCIAL DA EMPRESA
// LISTAGEM COMISSAO DE TECNICOS - ANALITICO
// PERIODO DE DD/MM/AAAA A DD/MM/AAAA                         EMISSAO: 01/01/9999         PAG: 999
//------------------------------------------------------------------------------------------------
//COD TEC  NOME TECNICO                              PERC.(%) QTDE O.S   VALOR O.S  VALOR COMISSAO
//------------------------------------------------------------------------------------------------
//0000001  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  000,00    000.000 0.000.000,00     000.000,00
//   ---------------------------------------------------------------------------------------------
//   O.S     DT.EMISSAO  DT.PREVISTA  HORA PREV  DT.ENTREGA  HORA ENT    VALOR O.S  VALOR COMISSAO
//   ---------------------------------------------------------------------------------------------
//   0000001 DD/MM/AAAA  DD/MM/AAAA    00:00     DD/MM/AAAA   00:00     000.000,00      000.000,00
//   0000001 DD/MM/AAAA  DD/MM/AAAA    00:00     DD/MM/AAAA   00:00     000.000,00      000.000,00
//   0000001 DD/MM/AAAA  DD/MM/AAAA    00:00     DD/MM/AAAA   00:00     000.000,00      000.000,00
//   0000001 DD/MM/AAAA  DD/MM/AAAA    00:00     DD/MM/AAAA   00:00     000.000,00      000.000,00
//
//               TOTAL ->  QTDE O.S: 0.000  VALOR O.S: 0.000.000,00   VALOR COMISSAO: 0.000.000,00
//------------------------------------------------------------------------------------------------
//   TOTAL GERAL ->     QTDE O.S: 0.000.000  VALOR O.S: 0.000.000,00  VALOR COMISSAO: 0.000.000,00
//------------------------------------------------------------------------------------------------

//  RDprint.ImpF(02, Round(48 - (Length(TGlobal.GetInstance.EmpRazao_social)/2)), TGlobal.GetInstance.EmpRazao_social, [negrito]);
//  RDprint.ImpF(03, 02, 'LISTAGEM COMISSAO DE TECNICOS - ' + TGlobal.GetInstance.iif(cbbTipoRelatorio.ItemIndex = 0, 'SINTETICO', 'ANALITICO'), [negrito]);
//  RDprint.ImpF(04, 02, 'PERIODO: '+vTipoData+' DE ' + FormatDateTime('dd/mm/yyyy', edtDataInicial.Date) + ' A ' + FormatDateTime('dd/mm/yyyy', edtDataFinal.Date), []);
//
//  RDprint.ImpF(04, 60, 'DATA EMISSAO: ' + FormatDateTime('dd/mm/yyyy', Date), []);
//  RDprint.ImpF(04, 88, 'PAG: ' + IntToStr(Pagina), []);
//  RDprint.LinhaH(05, 01, 96, 0, false);
//  vLinha := 6;
end;

end.
