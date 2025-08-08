unit UMovBorderoRecebimento;

interface

uses
  System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, UCadPadrao, Vcl.Dialogs,
  cxGridDBTableView,
  Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList,
  dxGDIPlusClasses, cxGridCustomTableView, cxGridTableView, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Buttons,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxExtEditorProducers, dxPScxEditorProducers,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.Menus,
  Data.DB, System.ImageList, cxButtons, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, frxClass, UMovPadrao, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations,
  dxBarBuiltInMenu, cxImageList, cxContainer, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit;

type
  TFrmMovBorderoRecebimento = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1BDR_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_JUROS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_RECEBIDO_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1BDR_VALOR_TOTAL_RECEBER: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    cxgrdbclmnCadastroDBTableView1BDR_VALOR_MOV_BANCARIA: TcxGridDBColumn;
    btnImprimirRecibo: TBitBtn;
    cxgrdbclmnCadastroDBTableView1BDR_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_QUANTIDADE_JUROS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_FECHAMENTO: TcxGridDBColumn;
    btnImprimirItensCompras: TBitBtn;
    cxgrdbclmnBDR_VALOR_PIX: TcxGridDBColumn;
    cxgrdbclmnBDR_VALOR_TED: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirReciboClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnImprimirClick(Sender: TObject);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnImprimirItensComprasClick(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    function PodeImprimir(): Boolean;
    procedure GerarRelatorio();
  public
    { Public declarations }
  end;

var
  FrmMovBorderoRecebimento: TFrmMovBorderoRecebimento;

implementation

{$R *.dfm}

uses UDMBorderoRecebimento, UManBorderoRecebimento, UClassBorderoRecebimento,
UDMBase, UFtrBorderoRecebimento, UManBorderoRecebimentoConf, UClassGlobal, UManImpressorasSistema;

procedure TFrmMovBorderoRecebimento.AbrirFormularioManutencao;
begin
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger;
    ParametroAbertura.pInteger02 := 0;
    ParametroAbertura.pString01 := EmptyStr;
    FrmManBorderoRecebimento := TFrmManBorderoRecebimento.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManBorderoRecebimento.ShowModal;
  finally
    FrmManBorderoRecebimento.Release;
  end;
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovBorderoRecebimento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if not(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_FECHAMENTO.IsNull) then
  begin
    MessageDlg('Não é possível cancelar Borderô, vinculado a Fechamento de Caixa - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  if (DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_STATUS.AsString = 'C') then
  begin
    MessageDlg('Borderô já cancelado - VERIFIQUE', mtInformation, [mbOK], 0);
    Exit;
  end;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoRecebimento.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManBorderoRecebimentoConf, frmManBorderoRecebimentoConf);
  try
    frmManBorderoRecebimentoConf.ShowModal;
  finally
    FreeAndNil(frmManBorderoRecebimentoConf);
  end;
  UClassBorderoRecebimento.AbrirQueryConf;

end;

procedure TFrmMovBorderoRecebimento.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrBorderoRecebimento.ShowModal;
end;

procedure TFrmMovBorderoRecebimento.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    try
      //Abrir Query Filtrando
      UClassBorderoRecebimento.AbrirQueryRelBorderoRecebimento(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger);
      //Gerar Relatório
//      UClassBorderoRecebimento.ImprimirRelatorioBordero;
      GerarRelatorio();
    finally
      UClassBorderoRecebimento.FecharQueryRelBorderoRecebimento;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBorderoRecebimento.btnImprimirItensComprasClick(
  Sender: TObject);
begin
  inherited;
  try
    //Abrir query configuração
    UClassBorderoRecebimento.AbrirQueryConf;
    UClassBorderoRecebimento.AbrirQueryRelBorderoRecebimento(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger);
    if DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_IMPRESSAO.AsString = 'R' then
    begin
      if (PodeImprimir = True) then
      begin
        if (UClassBorderoRecebimento.SelecionaItensComprasRecebimentos(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger) > 0) then
          UClassBorderoRecebimento.ImprimirItensComprasRecebimentos(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger,
                                                                    DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_CLIENTE.AsInteger);
      end;
    end
    else
    begin
      if (UClassBorderoRecebimento.SelecionaItensComprasRecebimentosFast(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger) > 0) then
        UClassBorderoRecebimento.ImprimirItensComprasRecebimentosFast(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger,
                                                                      DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_CLIENTE.AsInteger);
    end;
  finally
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
  end;
end;

procedure TFrmMovBorderoRecebimento.btnImprimirReciboClick(Sender: TObject);
begin
  inherited;
//  try
//    try
//      //Abrir Query Filtrando
//      UClassBorderoRecebimento.AbrirQueryReciboPagamento(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_CLIENTE.AsInteger);
//      //Gerar Relatório
//      if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_IMPRESSAO.AsString = 'R') then
//        UClassBorderoRecebimento.ImprimirReciboPagamento
//      else
//        UClassBorderoRecebimento.ImprimirReciboPagamentoFast;
//    finally
//      UClassBorderoRecebimento.FecharQueryReciboPagamento;
//      DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
  try
    try
      UClassBorderoRecebimento.AbrirQueryConf;
      if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_IMPRESSAO.AsString = 'R') then
      begin
        {Solicitar a impressão dorecibo de pagamento referente ao borderô}
        if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIME_RECIBO.AsString <> 'N') then
        begin
          try
            try
              //Abrir Query Filtrando
              UClassBorderoRecebimento.AbrirQueryRelBorderoRecebimento(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger);
              //Gerar Relatório
              UClassBorderoRecebimento.ImprimirRelatorioBordero;

              {Solicitar a impressão dos itens de documentos dos recebimentos relacionados neste borderô}
              if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIME_ITENS_DOCUMENTO.AsString <> 'N') then
              begin
                if (PodeImprimir = True) then
                begin
                  if (UClassBorderoRecebimento.SelecionaItensComprasRecebimentos(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger) > 0) then
                      UClassBorderoRecebimento.ImprimirItensComprasRecebimentos(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_CLIENTE.AsInteger)
                end;
              end;
            finally
              UClassBorderoRecebimento.FecharQueryReciboPagamento;
              UClassBorderoRecebimento.FecharQueryRelBorderoRecebimento;
            end;
          except
            on E : Exception do
            begin
              MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
            end;
          end;
        end;
      end
      else
      begin
        try
          //Imprimir recibo
          if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIME_RECIBO.AsString = 'S') then
          begin
            UClassBorderoRecebimento.AbrirQueryReciboPagamento(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_CLIENTE.AsInteger);
            UClassBorderoRecebimento.ImprimirReciboPagamentoFast;
          end;
          //Imprimir itens do recibo
          if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIME_ITENS_DOCUMENTO.AsString = 'S') then
          begin
            if (UClassBorderoRecebimento.SelecionaItensComprasRecebimentosFast(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger) > 0) then
              UClassBorderoRecebimento.ImprimirItensComprasRecebimentosFast(DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_ID.AsInteger, DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_CLIENTE.AsInteger);
          end;
        finally
          UClassBorderoRecebimento.FecharQueryReciboPagamento;
        end;
      end;
    finally
      DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovBorderoRecebimento.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoRecebimento.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovBorderoRecebimento.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  //btnCancelar.Enabled :=  (Permissao.pCancelar = 'S') and (DMBorderoRecebimento.fdqryLISTA_BORDERO_RECBDR_STATUS.AsString = 'A');
end;

procedure TFrmMovBorderoRecebimento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG.Close;
  UClassBorderoRecebimento.FecharQueryLista();
  DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Text := SqlPadrao;
end;

procedure TFrmMovBorderoRecebimento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if (Key = #120) then
//  begin
//    btnImprimirRecibo.Click;
//  end;
end;

procedure TFrmMovBorderoRecebimento.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Bordero_Recebimento';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMBorderoRecebimento.fdqryLISTA_BORDERO_REC.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrBorderoRecebimento, FrmFtrBorderoRecebimento);
  UClassBorderoRecebimento.AbrirQueryConf;
  UClassBorderoRecebimento.FecharQueryLista;
  UClassBorderoRecebimento.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

procedure TFrmMovBorderoRecebimento.GerarRelatorio;
begin
  with DMBorderoRecebimento do
  begin
    if (fdqryREL_BORDERO_REC.RecordCount > 0) then
    begin
      frxrprtREL_BORDERO_REC.variables['vDescFiltros'] := QuotedStr('Borderô número: ' + fdqryLISTA_BORDERO_RECBDR_ID.AsString);
      frxrprtREL_BORDERO_REC.variables['vNomeEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);

      frxrprtREL_BORDERO_REC.PrintOptions.PrintMode := pmDefault;

      if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIMIR_PRINT_MODE.AsString = '1') then
        frxrprtREL_BORDERO_REC.PrintOptions.PrintMode := pmSplit
      else
      if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIMIR_PRINT_MODE.AsString = '2') then
        frxrprtREL_BORDERO_REC.PrintOptions.PrintMode := pmJoin
      else
      if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIMIR_PRINT_MODE.AsString = '3') then
        frxrprtREL_BORDERO_REC.PrintOptions.PrintMode := pmScale;

      frxrprtREL_BORDERO_REC.ShowReport();
    end
    else
    begin
      MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
    end;
  end;
end;

function TFrmMovBorderoRecebimento.PodeImprimir: Boolean;
begin
  Result := False;
  TGlobal.GetInstance.PosPrinterLerImpPadrao;
  if TGlobal.GetInstance.ImpModeloPosPrinter > 0 then
  begin
    if DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_MOSTRAR_IMPRESSORA.AsString = 'S' then
    begin
      Application.CreateForm(TfrmManImpressorasSistema, frmManImpressorasSistema);
      if (frmManImpressorasSistema.ShowModal = mrOk) then
        Result := True;
    end
    else
      Result := True;
  end
  else
  begin
    //Configuração pos printer
    Application.CreateForm(TfrmManImpressorasSistema, frmManImpressorasSistema);
    if (frmManImpressorasSistema.ShowModal = mrOk) then
      Result := True;
  end;
end;

end.
