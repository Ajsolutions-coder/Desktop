unit UManConsultarMDFeNaoEncerrado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxGridCustomView, cxGrid, dxGDIPlusClasses,
  Vcl.OleCtrls, SHDocVw, ACBrUtil, cxContainer, JvExStdCtrls, JvCombobox, JvDBCombobox, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  pcnConversao;

type
  TfrmManConsultarMDFeNaoEncerrado = class(TFrmManPadrao)
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    fdmListarMDFe: TFDMemTable;
    dsListarMDFe: TDataSource;
    fdqryListarMDFecChave: TStringField;
    fdqryListarMDFecProtocolo: TStringField;
    cxgrdbclmnCadastroDBTableView1cChave: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1cProtocolo: TcxGridDBColumn;
    btnEncerrar: TBitBtn;
    pnlDadosNFe: TPanel;
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    btnConfNFe: TBitBtn;
    tsXML: TTabSheet;
    wbXML: TWebBrowser;
    pnl1: TPanel;
    lbl49: TLabel;
    lbl50: TLabel;
    lbl52: TLabel;
    lbl53: TLabel;
    lbl56: TLabel;
    lbl57: TLabel;
    dbedtcProtocolo: TcxDBTextEdit;
    dbedtMEM_COD_RETORNO_ENC: TcxDBTextEdit;
    dbedtMEM_MSG_RETORNO_ENC: TcxDBTextEdit;
    dbcbbcCidade: TJvDBComboBox;
    edtResp: TMemo;
    dbedtcChave: TcxDBTextEdit;
    fdqryListarMDFecEstado: TStringField;
    fdqryListarMDFecCidade: TIntegerField;
    dbcbbcEstado: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure cbbEstadoPropertiesChange(Sender: TObject);
    procedure btnEncerrarClick(Sender: TObject);
    procedure dbcbbcEstadoChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
    procedure AjustarControleTela();
  public
    { Public declarations }
  end;

var
  frmManConsultarMDFeNaoEncerrado: TfrmManConsultarMDFeNaoEncerrado;
  vMDFePreenchido, vComponenteConfigurado, vStatusVerificado, vPodeFoco: Boolean;
  vOrdemVelha, vOrdemNova, vSeqAlterada, vOrdemVelhaDesc, vOrdemNovaDesc, vSeqAlteradaDesc: Integer;


implementation

uses
  UClassManifestoEletronico, UDMManifestoEletronico, ULoadingNFe, UClassGlobal, UDMCidade, UClassCidade;

{$R *.dfm}

procedure TfrmManConsultarMDFeNaoEncerrado.AjustarControleTela;
var
  vChaveMDFe, vProcolo, Linha: String;
  i, Posicao: Integer;
begin
  pnlDados.Enabled := True;
  try
    // Verificar se Conponente esta Configurado
    if not(vComponenteConfigurado) then
      vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;

    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      imgVerde.Visible := UClassManifestoEletronico.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMManifestoEletronico.ACBrMDFe.WebServices.StatusServico.xMotivo);
    finally
      vStatusVerificado := True;

      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'CONSULTANDO MDF-E NÃO ENCERRADOS', '');

      try
        DMManifestoEletronico.ACBrMDFe.WebServices.ConsMDFeNaoEnc.InfMDFe.Clear;//Limpa antes de inserir
        if DMManifestoEletronico.ACBrMDFe.WebServices.ConsultaMDFeNaoEnc(TGlobal.GetInstance.EmpCnpj) then   //Nesta Linha da o erro
        begin
          fdmListarMDFe.EmptyDataSet;
          fdmListarMDFe.Close;
          fdmListarMDFe.Open;
          for i := 0 to DMManifestoEletronico.ACBrMDFe.WebServices.ConsMDFeNaoEnc.InfMDFe.Count -1 do
          begin
            fdmListarMDFe.Insert;
              fdqryListarMDFecChave.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.ConsMDFeNaoEnc.InfMDFe.Items[i].chMDFe;
              fdqryListarMDFecProtocolo.AsString := DMManifestoEletronico.ACBrMDFe.WebServices.ConsMDFeNaoEnc.InfMDFe.Items[i].nProt;
            fdmListarMDFe.Post;
          end;
        end;
      except
      on E:exception do
        begin
          edtResp.Lines.Add(DMManifestoEletronico.ACBrMDFe.WebServices.ConsMDFeNaoEnc.xMotivo);
          edtResp.Lines.Add(' ');
          edtResp.Lines.Add('XML de Envio');
          edtResp.Lines.Add(DMManifestoEletronico.ACBrMDFe.WebServices.ConsMDFeNaoEnc.DadosMsg);
          edtResp.Lines.Add(' ');
          edtResp.Lines.Add(e.Message);
        end;
      end;

      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      lblStatus.Caption := 'INATIVO OU INOPERANTE';
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManConsultarMDFeNaoEncerrado.btnEncerrarClick(Sender: TObject);
var
  ObjCidade: TCidade;
begin
  inherited;
  try
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassManifestoEletronico.ConfigurarComponenteMDFe;

      if (dbcbbcEstado.Text = EmptyStr) then
      begin
        dbcbbcEstado.SetFocus;
        raise Exception.Create('É necessário informar o Estado de Descaregamento.');
      end;

      if (dbcbbcCidade.Text = EmptyStr) then
      begin
        dbcbbcCidade.SetFocus;
        raise Exception.Create('É necessário informar a Cidade de Descaregamento.');
      end;

      //Tela de Aguarde
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'ENCERRANDO MDF-e', 'R');
      try
        // Encerrar MDF-E passando XML e Motivo do Cancelamento

        DMManifestoEletronico.ACBrMDFeDAMDFEFast.MostraPreview := True;
        DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Clear;

        // Carregar XML Manifesto
        ObjCidade := UClassCidade.RetornarDadosCidade(fdqryListarMDFecCidade.AsInteger, '');
        try
          with DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Add do
           begin
             infEvento.chMDFe := dbedtcChave.Text;
             infEvento.CNPJCPF   := TGlobal.GetInstance.EmpCnpj;
             infEvento.dhEvento := getNow;
             infEvento.tpEvento   := teEncerramento;
             infEvento.nSeqEvento := 1;
             infEvento.detEvento.nProt := dbedtcProtocolo.Text;
             infEvento.detEvento.dtEnc := getDate;
             infEvento.detEvento.cUF   := UClassManifestoEletronico.PegaCodigoUF(dbcbbcEstado.Text);
             infEvento.detEvento.cMun  := StrToInt(ObjCidade.CidCodMunicipio);
           end;
          if (DMManifestoEletronico.ACBrMDFe.EnviarEvento(1)) then
          begin
            with DMManifestoEletronico.ACBrMDFe.WebServices.EnvEvento do
            begin
              if not(EventoRetorno.retEvento.Items[0].RetInfEvento.cStat in [135, 136]) then
              begin
                raise EDatabaseError.CreateFmt(
                  'Ocorreu o seguinte erro ao enviar o Encerramento do MDF-e:'  + sLineBreak +
                  'Código:%d' + sLineBreak +
                  'Motivo: %s', [
                    EventoRetorno.retEvento.Items[0].RetInfEvento.cStat,
                    EventoRetorno.retEvento.Items[0].RetInfEvento.xMotivo
                ]);
              end;

              // Salvar PDF
              DMManifestoEletronico.ACBrMDFe.ImprimirEventoPDF;
            end;
          end;
        finally
          FreeAndNil(ObjCidade);
        end;


      finally
        FrmLoadingNFe.Close;
        FreeAndNil(FrmLoadingNFe);
      end;

      MessageDlg('MDF-e ENCERRADA COM SUCESSO !!!', mtInformation, [mbOk], 0);
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO_MDF), mtWarning, [mbOk], 0);
      end;
    end;
  finally
    DMManifestoEletronico.ACBrMDFe.EventoMDFe.Evento.Clear;
    DMManifestoEletronico.ACBrMDFe.Manifestos.Clear;
  end;

  AjustarControleTela;
end;

procedure TfrmManConsultarMDFeNaoEncerrado.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManConsultarMDFeNaoEncerrado.cbbEstadoPropertiesChange(Sender: TObject);
begin
  inherited;
  if not(dbcbbcEstado.Text = EmptyStr) then
    UClassManifestoEletronico.AbrirQueryListaCidades(dbcbbcEstado.Text);
end;

procedure TfrmManConsultarMDFeNaoEncerrado.dbcbbcEstadoChange(Sender: TObject);
begin
  inherited;
  if not(dbcbbcEstado.Text = EmptyStr) then
    UClassManifestoEletronico.AbrirQueryListaCidades(dbcbbcEstado.Text);
end;

procedure TfrmManConsultarMDFeNaoEncerrado.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F9) then
  begin
    btnEncerrar.Click;
    Self.Show;
  end;

end;

procedure TfrmManConsultarMDFeNaoEncerrado.FormShow(Sender: TObject);
begin
  inherited;
  AjustarControleTela;
end;

procedure TfrmManConsultarMDFeNaoEncerrado.LoadXML(RetWS: String; MyWebBrowser: TWebBrowser);
begin
  ACBrUtil.WriteToTXT( PathWithDelim(ExtractFileDir(application.ExeName))+ 'temp.xml',
                        ACBrUtil.ConverteXMLtoUTF8( RetWS ), False, False);
  MyWebBrowser.Navigate(PathWithDelim(ExtractFileDir(application.ExeName))+ 'temp.xml');
end;

//Procedure FindReplace (const Enc, subs: String; Var Texto: TMemo);
//Var
//  i, Posicao: Integer;
//  Linha: string;
//Begin
//  For i:= 0 to Texto.Lines.count - 1 do
//  begin
//    Linha := Texto. Lines[i];
//    Repeat
//      Posicao:=Pos(Enc,Linha);
//      If Posicao > 0 then
//      Begin
//        Delete(Linha,Posicao,Length(Enc));
//        Insert(Subs,Linha,Posicao);
//        Texto.Lines[i]:=Linha;
//      end;
//    until Posicao = 0;
//  end;
//end;
end.
