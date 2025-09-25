unit UFrmConexoes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinsDefaultPainters, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations;

type
  TFrmConexoes = class(TForm)
    pnlDados: TPanel;
    pnlMenu: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1MONATTACHMENT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1MONSERVER_PID: TcxGridDBColumn;
    cxGrid1DBTableView1MONSTATE: TcxGridDBColumn;
    cxGrid1DBTableView1MONATTACHMENT_NAME: TcxGridDBColumn;
    cxGrid1DBTableView1MONUSER: TcxGridDBColumn;
    cxGrid1DBTableView1MONREMOTE_PROTOCOL: TcxGridDBColumn;
    cxGrid1DBTableView1MONREMOTE_ADDRESS: TcxGridDBColumn;
    cxGrid1DBTableView1MONREMOTE_PID: TcxGridDBColumn;
    cxGrid1DBTableView1MONCHARACTER_SET_ID: TcxGridDBColumn;
    cxGrid1DBTableView1MONTIMESTAMP: TcxGridDBColumn;
    cxGrid1DBTableView1MONGARBAGE_COLLECTION: TcxGridDBColumn;
    cxGrid1DBTableView1MONREMOTE_PROCESS: TcxGridDBColumn;
    cxGrid1DBTableView1MONSTAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1MONCLIENT_VERSION: TcxGridDBColumn;
    cxGrid1DBTableView1MONREMOTE_VERSION: TcxGridDBColumn;
    cxGrid1DBTableView1MONREMOTE_HOST: TcxGridDBColumn;
    cxGrid1DBTableView1MONREMOTE_OS_USER: TcxGridDBColumn;
    cxGrid1DBTableView1MONAUTH_METHOD: TcxGridDBColumn;
    cxGrid1DBTableView1MONSYSTEM_FLAG: TcxGridDBColumn;
    btnSair: TcxButton;
    btnFecharConexoes: TcxButton;
    btnFecharConexaoAtual: TcxButton;
    procedure btnSairClick(Sender: TObject);
    procedure btnFecharConexoesClick(Sender: TObject);
    procedure btnFecharConexaoAtualClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConexoes: TFrmConexoes;
  ConexoesDesativadas: string;
implementation
uses udmControleVersao, UClassGlobal, UClassUsuario;
{$R *.dfm}

procedure TFrmConexoes.btnFecharConexoesClick(Sender: TObject);
begin
  Self.tag := 2;
  if MessageBox(0,'Confirma Fechar todas as conexões?.'+#13+'Os dados em aberto nas estações serão PERDIDOS!','Confirmação',  MB_ICONWARNING + mb_yesno) = id_yes then
  begin
    try
      DmControleVersao.Conexoes.first;
      DmControleVersao.fdtrnsControleVersao.StartTransaction;

      while not DmControleVersao.Conexoes.Eof do
      begin
        //ConstruiSplash('Desconectando Estação: ' + DmControleVersao.ConexoesMONREMOTE_HOST.asstring , 'V');
        try
          DmControleVersao.qryExcluirSql.SQL.text := 'delete from MON$ATTACHMENTS where MON$ATTACHMENT_ID = ' +  DmControleVersao.fdqryConexoesMONATTACHMENT_ID.asstring;
          DmControleVersao.qryExcluirSql.ExecSQL;

          DmControleVersao.Conexoes.next;
          Sleep(2000);
        finally
          //DestruirSplash();
        end;

      end;
      DmControleVersao.Conexoes.close;
      DmControleVersao.fdtrnsControleVersao.Commit;
    except
      on E: Exception do
      begin
        DmControleVersao.fdtrnsControleVersao.rollback;
        raise Exception.Create('Erro ao desconectar estação ' + DmControleVersao.fdqryConexoesMONREMOTE_ADDRESS.asstring + sLineBreak + E.Message);
      end;
    end;
  end;
  Close;
end;

procedure TFrmConexoes.btnSairClick(Sender: TObject);
begin
//  if Self.Tag = 99 then
//    Self.close
//  else
//  begin
//    TUsuarioLogin.FinalizarUsuarioLogin;
//    Application.terminate;
//  end;
end;

procedure TFrmConexoes.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_f4)  and (btnFecharConexoes.visible) then
    btnFecharConexoes.click;

  if (key = VK_f5)  and (btnFecharConexaoAtual.visible) then
    btnFecharConexaoAtual.click;

end;

procedure TFrmConexoes.btnFecharConexaoAtualClick(Sender: TObject);
begin

    if trim(DmControleVersao.fdqryConexoesMONATTACHMENT_ID.asstring) = '' then exit;

  if MessageBox(0,Pchar('Confirma Fechar Conexão ' + DmControleVersao.fdqryConexoesMONREMOTE_ADDRESS.asstring + '?.'+ #13+'Os dados em aberto na estação serão PERDIDOS!'),'Confirmação',  MB_ICONWARNING + mb_yesno) = id_yes then
  begin
    try
      DmControleVersao.fdtrnsControleVersao.StartTransaction;
      //ConstruiSplash('Desconectando Estação: ' + DmControleVersao.ConexoesMONREMOTE_HOST.asstring , 'V');
      try
        DmControleVersao.qryExcluirSql.SQL.text := 'delete from MON$ATTACHMENTS where MON$ATTACHMENT_ID = ' +  DmControleVersao.fdqryConexoesMONATTACHMENT_ID.asstring;
        DmControleVersao.qryExcluirSql.ExecSQL;
        DmControleVersao.fdtrnsControleVersao.Commit;
        Sleep(2000);
      finally
        //DestruirSplash();
      end;
      DmControleVersao.Conexoes.Close;
      DmControleVersao.Conexoes.open;

    except
      on E: Exception do
      begin
        DmControleVersao.fdtrnsControleVersao.rollback;
        raise Exception.Create('Erro ao desconectar estação ' + DmControleVersao.fdqryConexoesMONREMOTE_ADDRESS.asstring + sLineBreak + E.Message);
      end;
    end;
  end;
end;

end.
