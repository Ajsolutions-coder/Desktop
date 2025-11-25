unit UManBorderoResiduoSelecionarRec;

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
  TFrmManBorderoResiduoSelecionarRec = class(TFrmManPadrao)
    cxgrdRecebimentos: TcxGrid;
    cxgrdbtblvwRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecebimentosDBTableView1REC_SELECIONADO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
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
    cxgrdbclmnRecebimentosDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnRecebimentosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    edtValorFinal: TJvCalcEdit;
    edtValorInicial: TJvCalcEdit;
    lbl1: TLabel;
    lbl2: TLabel;
    ilRecebimento: TImageList;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdbtblvwRecebimentosDBTableView1REC_VALOR_MULTA: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1JUROS_ABERTO: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdbtblvwRecebimentosDBTableView1REC_BOLETO: TcxGridDBColumn;
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdbclmnRecebimentosDBTableView1REC_SELECIONADOPropertiesChan(
      Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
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
  FrmManBorderoResiduoSelecionarRec: TFrmManBorderoResiduoSelecionarRec;
  vSqlPadrao: string;
implementation

{$R *.dfm}

uses UDMBorderoResiduo, UClassBorderoResiduo, UClassGlobal;

procedure TFrmManBorderoResiduoSelecionarRec.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBorderoResiduoSelecionarRec.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    if (DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Active) then
      UClassBorderoResiduo.IncluirRecebimentosBorderoResiduo();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoResiduo.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoResiduoSelecionarRec.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoResiduo.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoResiduoSelecionarRec.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtValorFinal.Value < edtValorInicial.Value) then
    begin
      raise Exception.Create('Valor Inicial não pode ser maior que Valor Final');
      edtValorInicial.SetFocus;
    end;
    UClassBorderoResiduo.FiltrarQuerySelecionarRecebimentos(DMBorderoResiduo.fdqryTB_BORDERO_RESIDUOBDS_ID.AsInteger, edtValorInicial.Value, edtValorFinal.Value);
    UClassBorderoResiduo.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoResiduo.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoResiduoSelecionarRec.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoResiduo.MarcarRecebimentos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoResiduoSelecionarRec.cxgrdbclmnRecebimentosDBTableView1REC_SELECIONADOPropertiesChan(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoResiduoSelecionarRec.cxgrdbtblvwRecebimentosDBTableView1DataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoResiduoSelecionarRec.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassBorderoResiduo.MarcarRecebimentos('N');
  // Fechar Query Selecionar Recebimentos
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Close;
  DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Text := vSqlPadrao;
  cxgrdbtblvwRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManBorderoResiduoSelecionarRec.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((key = VK_F1) and (btnFiltrar.Enabled)) then
    btnFiltrarClick(Sender);
end;

procedure TFrmManBorderoResiduoSelecionarRec.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  // Abrir Query Selecionar Recebimentos
  vSqlPadrao := DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.SQL.Text;
  edtValorInicial.SetFocus;
end;

procedure TFrmManBorderoResiduoSelecionarRec.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  if not(DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;
  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtRecSelecionado := 0;
  qtJurosSelecionado := 0;
  vlCredSelecionado := 0;
  vlRecSelecionado := 0;
  vlJurosSelecionado := 0;
  try
    reg := DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.GetBookmark;
    DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.DisableControls;
    DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.First;
    while (not (DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString = 'S') then
      begin
        if (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString = 'CR') then
        begin
          inc(qtCredSelecionado);
          vlCredSelecionado := vlCredSelecionado + DMBorderoResiduo.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
        end
        else
        if (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString = 'DP') then
        begin
          if (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat > (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMBorderoResiduo.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0))) then
          begin
            inc(qtRecSelecionado);
            vlRecSelecionado := vlRecSelecionado + DMBorderoResiduo.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat - TGlobal.GetInstance.iif(((DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') and (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0)), DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat + DMBorderoResiduo.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat, 0);
            if (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') and (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat +  TGlobal.GetInstance.iif(DMBorderoResiduo.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0) > 0) then
            begin
              inc(qtJurosSelecionado);
              vlJurosSelecionado := vlJurosSelecionado + DMBorderoResiduo.fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMBorderoResiduo.fdqrySEL_RECEBIMENTOSDIAS_ATRASO.AsInteger > 0, DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_VALOR_MULTA.AsFloat, 0);
            end
          end
          else
          begin
            inc(qtJurosSelecionado);
            vlJurosSelecionado := vlJurosSelecionado + DMBorderoResiduo.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
          end;
        end
        else
        if (DMBorderoResiduo.fdqrySEL_RECEBIMENTOSREC_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMBorderoResiduo.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
        end;
      end;

      DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.Next;
    end;
  finally
    if (reg <> nil) and (DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
       DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.GotoBookmark(reg);
       DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.FreeBookmark(reg);
    end;
    DMBorderoResiduo.fdqrySEL_RECEBIMENTOS.EnableControls;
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
