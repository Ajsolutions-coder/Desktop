unit UManInutilizacaoAutomarica;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxTextEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, System.DateUtils;

type
  TfrmManInutilizacaoAutomatica = class(TFrmManPadrao)
    grpFiltro: TGroupBox;
    pnlTopo: TPanel;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    Panel1: TPanel;
    grpSerie: TGroupBox;
    edtSerie: TcxTextEdit;
    grpPreVenda: TGroupBox;
    lbl3: TLabel;
    Label1: TLabel;
    edtPreVendaInicial: TcxTextEdit;
    edtPreVendaFinal: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;

  public
    { Public declarations }
  end;

var
  frmManInutilizacaoAutomatica: TfrmManInutilizacaoAutomatica;
  vSerie, vVendaIncial, vVendafinal: Integer;
  vDataInicial, vDataFinal: TDate;
  vHint: THintWindow;

implementation

uses
  UClassGlobal, UClassOrcamento, UDMOrcamento, UMovOrcamento, UClassNotaFiscalEmitida, UManNotaFiscalEmitida;

{$R *.dfm}

procedure TfrmManInutilizacaoAutomatica.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManInutilizacaoAutomatica.btnConfirmarClick(Sender: TObject);
var
  vAberturaNF: TParametro;
begin
  inherited;

  PreencherFiltros;

  try
    vHint := TGlobal.GetInstance.MensagemAviso('FILTRANDO OS DADOS.', 0);
  finally
    FreeAndNil(vHint);
  end;

  FrmMovOrcamento.btnStatusClick(Self);

  UClassOrcamento.AbrirQueryNFCeDuplicada(vSerie,
                                          vVendaIncial,
                                          vVendafinal,
                                          vDataInicial,
                                          vDataFinal);

  if (DMOrcamento.fdqryNFCE_DUPLICADO.RecordCount > 0) then
  begin

    DMOrcamento.fdqryNFCE_DUPLICADO.Last;
    DMOrcamento.fdqryNFCE_DUPLICADO.First;

    if MessageDlg('Foram encontrado(s) ' +
                  FormatFloat('####', DMOrcamento.fdqryNFCE_DUPLICADO.RecordCount) + sLineBreak +
                  ' registro(s) para inutilização.' + sLineBreak +
                  'Deseja continuar?' , mtConfirmation, mbYesNo, 0) = mrYes
    then
    begin
      while not(DMOrcamento.fdqryNFCE_DUPLICADO.Eof) do
      begin

        try
          vHint := TGlobal.GetInstance.MensagemAviso('INUTILIZANDO A NFC-E ' + DMOrcamento.fdqryNFCE_DUPLICADONF_NUMERO.AsString, 0);

          if (FrmMovOrcamento.vStatuServicoNFCe) then
          begin
            // Inutilizar NF-e
            UClassNotaFiscalEmitida.InutilizarNotasFiscais(DMOrcamento.fdqryNFCE_DUPLICADONF_SERIE.AsInteger,
                                                           DMOrcamento.fdqryNFCE_DUPLICADONF_NUMERO.AsInteger,
                                                           DMOrcamento.fdqryNFCE_DUPLICADONF_NUMERO.AsInteger,
                                                           YearOf(DMOrcamento.fdqryNFCE_DUPLICADONF_DATA_SAIDA.AsDateTime),
                                                           TGlobal.GetInstance.UsuId,
                                                           TGlobal.GetInstance.EmpnWsAmbienteNFCe,
                                                           '65',
                                                           'ERRO NA DIGITACAO DO NFC-E',
                                                           'D');

            vAberturaNF.pInteger01 := DMOrcamento.fdqryNFCE_DUPLICADONF_ID.AsInteger;

            if (vAberturaNF.pInteger01 > 0) then
            begin
              try
                FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(nil, 'E', vAberturaNF);
                UClassNotaFiscalEmitida.IniciarCadastro('E', vAberturaNF);
                UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'E');
              finally
                FreeAndNil(FrmManNotaFiscalEmitida);
              end;
            end;

          end;
        finally
          FreeAndNil(vHint);
        end;

        DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;

        DMOrcamento.fdqryNFCE_DUPLICADO.Next;
      end;

      MessageDlg('NFC-e inutilizadas com secesso.', mtInformation, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManInutilizacaoAutomatica.FormShow(Sender: TObject);
begin
  inherited;
  edtSerie.SetFocus;
end;

procedure TfrmManInutilizacaoAutomatica.PreencherFiltros;
begin
  vSerie := StrToIntDef(edtSerie.Text, 0);

  vVendaIncial := StrToIntDef(edtPreVendaInicial.Text, 0);
  vVendafinal := StrToIntDef(edtPreVendaFinal.Text, 0);

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
end;

end.






