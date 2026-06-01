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
  dxScrollbarAnnotations, dxUIAClasses, dxSkinWXI;

type
  TFrmConexoes = class(TForm)
    pnlDados: TPanel;
    pnlMenu: TPanel;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    btnSair: TcxButton;
    cxgrdbclmnGrid1DBTableView1NOME_BANCO_DADOS: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1USUARIO_FIREBIRD: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PROTOCOLO_CONEXAO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1DATA_HORA_CONEXAO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1PROCESSO_REMOTO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1HOST_REMOTO: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1USUARIO_SO_REMOTO: TcxGridDBColumn;
    btnFecharConexoes: TcxButton;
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
        raise Exception.Create('Erro ao desconectar estação ' + DmControleVersao.fdqryConexoesHOST_REMOTO.asstring + sLineBreak + E.Message);
      end;
    end;
  end;
  Close;
end;

procedure TFrmConexoes.btnSairClick(Sender: TObject);
begin
  if Self.Tag = 99 then
    Self.close
  else
  begin
    KillTask(Application.ExeName);
    Application.terminate;
  end;
end;

procedure TFrmConexoes.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_f4)  and (btnFecharConexoes.visible) then
  begin
    btnFecharConexoes.click;
    Exit
  end
//  else
//  if (key = VK_f5)  and (btnFecharConexaoAtual.visible) then
//  begin
//    btnFecharConexaoAtual.click;
//    Exit;
//  end
  else
  if key = VK_ESCAPE then
  begin
    btnSair.Click;
    Exit;
  end;
end;

procedure TFrmConexoes.btnFecharConexaoAtualClick(Sender: TObject);
begin

    if trim(DmControleVersao.fdqryConexoesMONATTACHMENT_ID.asstring) = '' then exit;

  if MessageBox(0,Pchar('Confirma Fechar Conexão ' + DmControleVersao.fdqryConexoesHOST_REMOTO.asstring + '?.'+ #13+'Os dados em aberto na estação serão PERDIDOS!'),'Confirmação',  MB_ICONWARNING + mb_yesno) = id_yes then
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
        raise Exception.Create('Erro ao desconectar estação ' + DmControleVersao.fdqryConexoesHOST_REMOTO.asstring + sLineBreak + E.Message);
      end;
    end;
  end;
end;

end.
