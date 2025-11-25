unit UManBorderoResiduoSelecionarPag;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxContainer, JvToolEdit, cxTextEdit, Vcl.Mask, JvExMask,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, JvBaseEdits, Vcl.ImgList, System.ImageList,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray;

type
  TfrmManBorderoResiduoSelecionarPag = class(TFrmManPadrao)
    cxgrdPagamentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdlvlRecebimentosLevel1: TcxGridLevel;
    pnlCabecalho: TPanel;
    btnFiltrar: TBitBtn;
    pnlRodape: TPanel;
    grpSelecionados: TGroupBox;
    lbl5: TLabel;
    lblQtCred_Selecionado: TLabel;
    lbl6: TLabel;
    lblTotalCred_Selecionado: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lblQtRecebimento_Selecionado: TLabel;
    lblTotalRecebimento_Selecionado: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lblQtdeJuros_Selecionado: TLabel;
    lblTotalJuros_Selecionado: TLabel;
    edtValorFinal: TJvCalcEdit;
    edtValorInicial: TJvCalcEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    ilPagamentos: TImageList;
    cxgrdbclmnPagamentosDBTableView1PAG_TIPO: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_STATUS: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_ID: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdbclmnPagamentosDBTableView1PAG_SELECIONADO: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cxgrdbclmnRecebimentosDBTableView1PAG_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure cxgrdbtblvwRecebimentosDBTableView1PAG_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure cxgrdbtblvwRecebimentosDBTableView1DataControllerFilterChanged(
      Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure TotalizarSelecao();
  public
    { Public declarations }
  end;

var
  frmManBorderoResiduoSelecionarPag: TfrmManBorderoResiduoSelecionarPag;
  vSqlPadrao: string;
implementation

{$R *.dfm}

uses UDMBorderoResiduo, UClassBorderoResiduo, UClassGlobal;

procedure TfrmManBorderoResiduoSelecionarPag.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManBorderoResiduoSelecionarPag.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Active)  then
      UClassBorderoResiduo.IncluirPagamentoBorderoResiduo();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoResiduo.fdqrySEL_PAGAMENTOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManBorderoResiduoSelecionarPag.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoResiduo.MarcarPagamentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoResiduoSelecionarPag.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtValorFinal.Value < edtValorInicial.Value) then
    begin
      raise Exception.Create('Valor Inicial não pode ser maior que Valor Final.');
      edtValorInicial.SetFocus;
    end;
    UClassBorderoResiduo.FiltrarQuerySelecionarPagamentos(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger, edtValorInicial.Value, edtValorFinal.Value);
    UClassBorderoResiduo.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoResiduo.fdqrySEL_PAGAMENTOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoResiduoSelecionarPag.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoResiduo.MarcarPagamentos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoResiduoSelecionarPag.cxgrdbclmnRecebimentosDBTableView1PAG_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TfrmManBorderoResiduoSelecionarPag.cxgrdbtblvwRecebimentosDBTableView1DataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TfrmManBorderoResiduoSelecionarPag.cxgrdbtblvwRecebimentosDBTableView1PAG_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TfrmManBorderoResiduoSelecionarPag.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassBorderoResiduo.MarcarPagamentos('N');
  // Fechar Query Selecionar Pagamentos
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Close;
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Text := vSqlPadrao;
  cxgrdbtblvwRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TfrmManBorderoResiduoSelecionarPag.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((key = VK_F1) and (btnFiltrar.Enabled)) then
    btnFiltrarClick(Sender);
end;

procedure TfrmManBorderoResiduoSelecionarPag.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  // Abrir Query Selecionar Pagamentos
  vSqlPadrao := DMBorderoResiduo.fdqrySEL_PAGAMENTOS.SQL.Text;
  edtValorInicial.SetFocus;
end;

procedure TfrmManBorderoResiduoSelecionarPag.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Active) then
    Exit;
  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtRecSelecionado := 0;
  qtJurosSelecionado := 0;
  vlCredSelecionado := 0;
  vlRecSelecionado := 0;
  vlJurosSelecionado := 0;
  reg := DMBorderoResiduo.fdqrySEL_PAGAMENTOS.GetBookmark;
  DMBorderoResiduo.fdqrySEL_PAGAMENTOS.DisableControls;
  try
    DMBorderoResiduo.fdqrySEL_PAGAMENTOS.First;
    while (not (DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMBorderoResiduo.fdqrySEL_PAGAMENTOSPAG_SELECIONADO.AsString = 'S') then
      begin
        if (DMBorderoResiduo.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'CR') then
        begin
          inc(qtCredSelecionado);
          vlCredSelecionado := vlCredSelecionado + DMBorderoResiduo.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        end
        else
        if (DMBorderoResiduo.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'DP') then
        begin
          inc(qtRecSelecionado);
          vlRecSelecionado := vlRecSelecionado + DMBorderoResiduo.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        end
        else
        if (DMBorderoResiduo.fdqrySEL_PAGAMENTOSPAG_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMBorderoResiduo.fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
        end;
      end;
      DMBorderoResiduo.fdqrySEL_PAGAMENTOS.Next;
    end;
  finally
    if (reg <> nil) and (DMBorderoResiduo.fdqrySEL_PAGAMENTOS.RecordCount > 0) then
    begin
       DMBorderoResiduo.fdqrySEL_PAGAMENTOS.GotoBookmark(reg);
       DMBorderoResiduo.fdqrySEL_PAGAMENTOS.FreeBookmark(reg);
    end;
    DMBorderoResiduo.fdqrySEL_PAGAMENTOS.EnableControls;
  end;

  // Atualizar Labels
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtCredSelecionado + qtRecSelecionado + qtJurosSelecionado) + '     -     VALOR:   ' + FormatFloat('#,###,##0.00', vlRecSelecionado + vlJurosSelecionado - vlCredSelecionado);
  lblQtCred_Selecionado.Caption := IntToStr(qtCredSelecionado);
  lblQtdeJuros_Selecionado.Caption := IntToStr(qtJurosSelecionado);
  lblQtRecebimento_Selecionado.Caption := IntToStr(qtRecSelecionado);
  lblTotalCred_Selecionado.Caption := FormatFloat('#,###,##0.00', vlCredSelecionado);
  lblTotalJuros_Selecionado.Caption := FormatFloat('#,###,##0.00', vlJurosSelecionado);
  lblTotalRecebimento_Selecionado.Caption := FormatFloat('#,###,##0.00', vlRecSelecionado);

end;

end.
