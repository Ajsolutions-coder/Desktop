unit UManSkins;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Themes, Vcl.Styles, System.IniFiles, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxLookAndFeels, dxSkinsForm, cxGraphics, cxControls,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCheckBox, System.StrUtils, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons,
  dxSkinWXI, dxUIAClasses, dxBar, cxBarEditItem, dxSkinChooserGallery,
  dxRibbonGallery, dxCore, dxRibbonSkins, dxRibbonCustomizationForm, dxRibbon;

type
  TfrmManSkins = class(TFrmManPadrao)
    cbbSkin: TComboBox;
    Label1: TLabel;
    chkVariosEXE: TcxCheckBox;
    dxBarManager1: TdxBarManager;
    dxbrPessoas: TdxBar;
    dxbrProdutos: TdxBar;
    dxbrBarraRapida: TdxBar;
    dxbrCadFinanceiro: TdxBar;
    dxbrCadDocFiscais: TdxBar;
    dxbrCadastros: TdxBar;
    dxbrConfig: TdxBar;
    dxbrAparencia: TdxBar;
    dxbrOutrosCadastros: TdxBar;
    dxbrVendas: TdxBar;
    dxbrCompras: TdxBar;
    dxbrOutrasMov: TdxBar;
    dxbrReceber: TdxBar;
    dxbrPagar: TdxBar;
    dxbrCheques: TdxBar;
    dxbrContas: TdxBar;
    dxbrPlanoContas: TdxBar;
    dxbrOutFinanceiro: TdxBar;
    dxbrNotasFiscais: TdxBar;
    dxbrDocumentosFiscais: TdxBar;
    dxbrArquivosContabeis: TdxBar;
    dxBarManager1Bar1: TdxBar;
    dxbrCadastrosHotel: TdxBar;
    dxbrMovHotel: TdxBar;
    dxbrCadastroRestaurante: TdxBar;
    dxbrMovimentacaoRestaurante: TdxBar;
    dxbrProdutosRestaurante: TdxBar;
    dxbrControleEntradas: TdxBar;
    dxbrPix: TdxBar;
    dxbrsbtmOutros: TdxBarSubItem;
    dxbrsbtmOutrosProdutos: TdxBarSubItem;
    dxbrsbtmOutrosFinanceiros: TdxBarSubItem;
    dxbrsbtmOutroGrande: TdxBarSubItem;
    dxbrsbtmOutrosPequeno: TdxBarSubItem;
    dxRibbonGalleryItem1: TdxRibbonGalleryItem;
    dxSkinChooserGalleryItem1: TdxSkinChooserGalleryItem;
    dxbrbtnSalvarSkin: TdxBarButton;
    dxbrbtnResetarSkin: TdxBarButton;
    barlblStyleRibbon: TcxBarEditItem;
    barlblDesabilitarAero: TcxBarEditItem;
    barlblSkinRibbon: TcxBarEditItem;
    dxbrbtnPersonalizar: TdxBarButton;
    dxbrsbtmOutrosCadastros: TdxBarSubItem;
    dxBarSubItem1: TdxBarSubItem;
    cxBarLinguas: TcxBarEditItem;
    dxBarButton2: TdxBarButton;
    dxBarLargeButton6: TdxBarLargeButton;
    dxBarButton3: TdxBarButton;
    dxBarSubItem2: TdxBarSubItem;
    dxBarButton6: TdxBarButton;
    dxBarSubItem3: TdxBarSubItem;
    dxlbtnact_Cad_Banco: TdxBarLargeButton;
    dxlbtnact_Cad_Cartao_Credito: TdxBarLargeButton;
    dxlbtnact_Cad_CEST: TdxBarLargeButton;
    dxlbtnact_Cad_CFOP: TdxBarLargeButton;
    dxlbtnact_Cad_Cidade: TdxBarLargeButton;
    dxlbtnact_Cad_Classificacao: TdxBarLargeButton;
    dxlbtnact_Cad_Cliente: TdxBarLargeButton;
    dxlbtnact_Cad_Cliente_Grupo: TdxBarLargeButton;
    dxlbtnact_Cad_Colaborador: TdxBarLargeButton;
    dxlbtnact_Cad_Complemento: TdxBarLargeButton;
    dxlbtnact_Cad_Conta: TdxBarLargeButton;
    dxlbtnact_Cad_Conta_Bancaria: TdxBarLargeButton;
    dxlbtnact_Cad_Empresa: TdxBarLargeButton;
    dxlbtnact_Cad_Equipamento: TdxBarLargeButton;
    dxlbtnact_Cad_Especie_Moeda: TdxBarLargeButton;
    dxlbtnact_Cad_Estado: TdxBarLargeButton;
    dxlbtnact_Cad_Forma_Pagto: TdxBarLargeButton;
    dxlbtnact_Cad_Fornecedor: TdxBarLargeButton;
    dxlbtnact_Cad_Gondola: TdxBarLargeButton;
    dxlbtnact_Cad_Grupo_Tributos: TdxBarLargeButton;
    dxlbtnact_Cad_Impressora: TdxBarLargeButton;
    dxlbtnact_Cad_Mesa: TdxBarLargeButton;
    dxlbtnact_Cad_Modo_Preparo: TdxBarLargeButton;
    dxlbtnact_Cad_Natureza_Operacao: TdxBarLargeButton;
    dxlbtnact_Cad_NCM: TdxBarLargeButton;
    dxlbtnact_Cad_Pessoa: TdxBarLargeButton;
    dxlbtnact_Cad_Plano_Contas: TdxBarLargeButton;
    dxlbtnact_Cad_Prod_Grupo: TdxBarLargeButton;
    dxlbtnact_Cad_Prod_Marca: TdxBarLargeButton;
    dxlbtnact_Cad_Prod_Sub_Grupo: TdxBarLargeButton;
    dxlbtnact_Cad_Produto: TdxBarLargeButton;
    dxlbtnact_Cad_Regiao: TdxBarLargeButton;
    dxlbtnact_Cad_Seguradora: TdxBarLargeButton;
    dxlbtnact_Cad_Senha_Liberacao: TdxBarLargeButton;
    dxlbtnact_Cad_Setor: TdxBarLargeButton;
    dxlbtnact_Cad_Situacao: TdxBarLargeButton;
    dxlbtnact_Cad_Tabela_Preco: TdxBarLargeButton;
    dxlbtnact_Cad_Tecnico: TdxBarLargeButton;
    dxlbtnact_Cad_Tipo_Equipamento: TdxBarLargeButton;
    dxlbtnact_Cad_Transportador: TdxBarLargeButton;
    dxlbtnact_Cad_Unidade_Medida: TdxBarLargeButton;
    dxlbtnact_Cad_Usu_Perfil: TdxBarLargeButton;
    dxlbtnact_Cad_Usuario: TdxBarLargeButton;
    dxlbtnact_Cad_Veiculo: TdxBarLargeButton;
    dxlbtnact_Cad_Vendedor: TdxBarLargeButton;
    dxlbtnact_Mov_Carga_Balanca: TdxBarLargeButton;
    dxlbtnact_Cad_Motivo: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Parentesco: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Modalidade_Cobranca: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Cobranca: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Moeda: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Pais: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Tipo_Outras: TdxBarLargeButton;
    dxBarLargeButton4: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Comprador: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Turno: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Feriado: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Tipo_Ingresso: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Assunto_Email: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Centro_Custo: TdxBarLargeButton;
    dxbrlrgbtn2: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_PSP: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Ajuste_Fiscal: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Atualizar_Dados: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Sabor: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Estacao_PDV: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Maquina_Cartao: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Tipo_Variacao: TdxBarLargeButton;
    dxBarLargeButton_Cad_Tipo_Atributo: TdxBarLargeButton;
    dxBarLargeButton_Cad_Atributo: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Promocao: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Formula: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_CST: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Class_Trib: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Regra_Tributaria: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Comanda: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Cred_Presumido: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Ind_Operacao: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Anexo: TdxBarLargeButton;
    dxBarLargeButton10: TdxBarLargeButton;
    dxbrbtnact_Cad_Banco: TdxBarButton;
    dxbrbtnact_Cad_Cartao_Credito: TdxBarButton;
    dxbrbtnact_Cad_CEST: TdxBarButton;
    dxbrbtnact_Cad_CFOP: TdxBarButton;
    dxbrbtnact_Cad_Cidade: TdxBarButton;
    dxbrbtnact_Cad_Classificacao: TdxBarButton;
    dxbrbtnact_Cad_Cliente: TdxBarButton;
    dxbrbtnact_Cad_Cliente_Grupo: TdxBarButton;
    dxbrbtnact_Cad_Colaborador: TdxBarButton;
    dxbrbtnact_Cad_Complemento: TdxBarButton;
    dxbrbtnact_Cad_Conta: TdxBarButton;
    dxbrbtnact_Cad_Conta_Bancaria: TdxBarButton;
    dxbrbtnact_Cad_Empresa: TdxBarButton;
    dxbrbtnact_Cad_Equipamento: TdxBarButton;
    dxbrbtnact_Cad_Especie_Moeda: TdxBarButton;
    dxbrbtnact_Cad_Estado: TdxBarButton;
    dxbrbtnact_Cad_Forma_Pagto: TdxBarButton;
    dxbrbtnact_Cad_Fornecedor: TdxBarButton;
    dxbrbtnact_Cad_Gondola: TdxBarButton;
    dxbrbtnact_Cad_Grupo_Tributos: TdxBarButton;
    dxbrbtnact_Cad_Impressora: TdxBarButton;
    dxbrbtnact_Cad_Mesa: TdxBarButton;
    dxbrbtnact_Cad_Modo_Preparo: TdxBarButton;
    dxbrbtnact_Cad_Natureza_Operacao: TdxBarButton;
    dxbrbtnact_Cad_NCM: TdxBarButton;
    dxbrbtnact_Cad_Pessoa: TdxBarButton;
    dxbrbtnact_Cad_Plano_Contas: TdxBarButton;
    dxbrbtnact_Cad_Prod_Grupo: TdxBarButton;
    dxbrbtnact_Cad_Prod_Marca: TdxBarButton;
    dxbrbtnact_Cad_Prod_Sub_Grupo: TdxBarButton;
    dxbrbtnact_Cad_Produto: TdxBarButton;
    dxbrbtnact_Cad_Regiao: TdxBarButton;
    dxbrbtnact_Cad_Seguradora: TdxBarButton;
    dxbrbtnact_Cad_Senha_Liberacao: TdxBarButton;
    dxbrbtnact_Cad_Setor: TdxBarButton;
    dxbrbtnact_Cad_Situacao: TdxBarButton;
    dxbrbtnact_Cad_Tabela_Preco: TdxBarButton;
    dxbrbtnact_Cad_Tecnico: TdxBarButton;
    dxbrbtnact_Cad_Tipo_Equipamento: TdxBarButton;
    dxbrbtnact_Cad_Transportador: TdxBarButton;
    dxbrbtnact_Cad_Unidade_Medida: TdxBarButton;
    dxbrbtnact_Cad_Usuario: TdxBarButton;
    dxbrbtnact_Cad_Veiculo: TdxBarButton;
    dxbrbtnact_Cad_Vendedor: TdxBarButton;
    dxbrbtnact_Cad_Usu_Perfil: TdxBarButton;
    dxbrbtnact_Mov_Acerto_Estoque: TdxBarButton;
    dxbrbtnact_Mov_Carga_Balanca: TdxBarButton;
    dxbrbtnact_Cad_Motivo: TdxBarButton;
    dxbrbtnact_Cad_Parentesco: TdxBarButton;
    dxbrbtnact_Cad_Modalidade_Cobranca: TdxBarButton;
    dxbrbtnact_Cad_Cobranca: TdxBarButton;
    dxbrbtnact_Cad_Moeda: TdxBarButton;
    dxbrbtnact_Cad_Pais: TdxBarButton;
    dxbrbtnact_Cad_Tipo_Outras: TdxBarButton;
    dxBarButton1: TdxBarButton;
    dxbrbtnact_Cad_Comprador: TdxBarButton;
    dxbrbtnact_Cad_Turno: TdxBarButton;
    dxbrbtnact_Cad_Feriado: TdxBarButton;
    dxbrbtnact_Cad_Tipo_Ingresso: TdxBarButton;
    dxbrbtnact_Cad_Assunto_Email: TdxBarButton;
    dxbrbtnact_Cad_Intermediador: TdxBarButton;
    dxbrbtnact_Cad_Centro_Custo: TdxBarButton;
    dxbrbtnact_Cad_Grupo_Complemento: TdxBarButton;
    dxbrbtnact_Cad_PSP: TdxBarButton;
    dxbrbtnact_Cad_Ajuste_Fiscal: TdxBarButton;
    dxbrbtnact_Cad_Atualizar_Dados: TdxBarButton;
    dxbrbtnact_Cad_Sabor: TdxBarButton;
    dxbrbtnact_Cad_Estacao_PDV: TdxBarButton;
    dxbrbtnact_Cad_Maquina_Cartao: TdxBarButton;
    dxbrbtnact_Cad_Tipo_Variacao: TdxBarButton;
    dxBarButton_Cad_Tipo_Atributo: TdxBarButton;
    dxBarButton_Cad_Atributo: TdxBarButton;
    dxbrbtnact_Cad_Promocao: TdxBarButton;
    Cad_Controle_Alteracao_Preco: TdxBarButton;
    dxbrbtnact_Cad_Formula: TdxBarButton;
    dxbrbtnact_Cad_CST: TdxBarButton;
    dxbrbtnact_Cad_Class_Trib: TdxBarButton;
    dxbrbtnact_Cad_Regra_Tributaria: TdxBarButton;
    dxbrbtnact_Cad_Comanda: TdxBarButton;
    dxbrbtnact_Cad_Cred_Presumido: TdxBarButton;
    dxBarButton7: TdxBarButton;
    dxbrbtnact_Cad_Anexo: TdxBarButton;
    dxBarButton8: TdxBarButton;
    dxlbtnact_Mov_Manifestacao_Destinatario: TdxBarLargeButton;
    dxlbtnact_Mov_Manifesto_Eletronico_MDFe: TdxBarLargeButton;
    dxlbtnact_Mov_NFCe: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Emitida: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Inutilizada: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Pendente: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Recebida: TdxBarLargeButton;
    dxlbtnact_Mov_Nota_Fiscal_Servico: TdxBarLargeButton;
    dxlbtnact_Mov_Sintegra: TdxBarLargeButton;
    dxlbtnact_Mov_Sped_Fiscal: TdxBarLargeButton;
    dxlbtnact_Mov_Sped_Pis_Cofins: TdxBarLargeButton;
    dxlbtnact_Mov_Exportar_XML: TdxBarLargeButton;
    dxlbtnact_Mov_Conhecimento_Transp: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Sped_Pis_Cofins_Contas: TdxBarLargeButton;
    dxbrlrgbtnact_Conf_SAT: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_GNRE: TdxBarLargeButton;
    dxBarLargeButton7: TdxBarLargeButton;
    dxbrbtnact_Mov_Conhecimento_Transp: TdxBarButton;
    dxbrbtnact_Mov_Exportar_XML: TdxBarButton;
    dxbrbtnact_Mov_Manifestacao_Destinatario: TdxBarButton;
    dxbrbtnact_Mov_Manifesto_Eletronico_MDFe: TdxBarButton;
    dxbrbtnact_Mov_NFCe: TdxBarButton;
    dxbrbtnact_Mov_Nota_Fiscal_Emitida: TdxBarButton;
    dxbrbtnact_Mov_Nota_Fiscal_Inutilizada: TdxBarButton;
    dxbrbtnact_Mov_Nota_Fiscal_Pendente: TdxBarButton;
    dxbrbtnact_Mov_Nota_Fiscal_Recebida: TdxBarButton;
    dxbrbtnact_Mov_Nota_Fiscal_Servico: TdxBarButton;
    dxbrbtnact_Mov_Sintegra: TdxBarButton;
    dxbrbtnact_Mov_Sped_Fiscal: TdxBarButton;
    dxbrbtnact_Mov_Sped_Pis_Cofins: TdxBarButton;
    dxbrbtnact_Cad_Sped_Pis_Cofins_Contas: TdxBarButton;
    dxbrbtnact_Conf_SAT: TdxBarButton;
    dxbrbtnact_Mov_GNRE: TdxBarButton;
    dxbrbtn2: TdxBarButton;
    dxlbtnact_Mov_Boleto: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Comp_Cartao: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Deposito: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Negociacao: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Pagamento: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Recebimento: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Residuo: TdxBarLargeButton;
    dxlbtnact_Mov_Cheque_Emitido: TdxBarLargeButton;
    dxlbtnact_Mov_Cheque_Recebido: TdxBarLargeButton;
    dxlbtnact_Mov_DRE: TdxBarLargeButton;
    dxlbtnact_Mov_Fechamento_Caixa: TdxBarLargeButton;
    dxlbtnact_Mov_Movimento_Conta: TdxBarLargeButton;
    dxlbtnact_Mov_Movimento_Plano_Contas: TdxBarLargeButton;
    dxlbtnact_Mov_Pagamento: TdxBarLargeButton;
    dxlbtnact_Mov_Plano_Contas_Extrato: TdxBarLargeButton;
    dxlbtnact_Mov_Recebimento: TdxBarLargeButton;
    dxlbtnact_Mov_Saldo_Plano_Contas: TdxBarLargeButton;
    dxlbtnact_Mov_Bordero_Comissao: TdxBarLargeButton;
    dxBarLargeButton3: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Saldo_Conta: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Fechamento_UP: TdxBarLargeButton;
    dxbrlrgbtn3: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_PIX_Cobranca: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Stone_Cobranca: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Conciliacao_Bancaria: TdxBarLargeButton;
    dxbrbtnact_Mov_Boleto: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Comp_Cartao: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Deposito: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Negociacao: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Pagamento: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Recebimento: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Residuo: TdxBarButton;
    dxbrbtnact_Mov_Cheque_Emitido: TdxBarButton;
    dxbrbtnact_Mov_Cheque_Recebido: TdxBarButton;
    dxbrbtnact_Mov_DRE: TdxBarButton;
    dxbrbtnact_Mov_Fechamento_Caixa: TdxBarButton;
    dxbrbtnact_Mov_Movimento_Conta: TdxBarButton;
    dxbrbtnact_Mov_Movimento_Plano_Contas: TdxBarButton;
    dxbrbtnact_Mov_Pagamento: TdxBarButton;
    dxbrbtnact_Mov_Plano_Contas_Extrato: TdxBarButton;
    dxbrbtnact_Mov_Recebimento: TdxBarButton;
    dxbrbtnact_Mov_Saldo_Plano_Contas: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Comissao: TdxBarButton;
    dxbrbtnact_Mov_Bordero_Mensalista: TdxBarButton;
    dxbrbtnact_Mov_Saldo_Conta: TdxBarButton;
    dxbrbtnact_Mov_Fechamento_UP: TdxBarButton;
    dxbrbtnact_Mov_PIX: TdxBarButton;
    dxbrbtnact_Mov_PIX_Cobranca: TdxBarButton;
    dxbrbtnact_Mov_Stone_Cobranca: TdxBarButton;
    dxbrbtnact_Mov_Conciliacao_Bancaria: TdxBarButton;
    dxlbtnact_Mov_Carga: TdxBarLargeButton;
    dxlbtnact_Mov_Carga_Coleta: TdxBarLargeButton;
    dxlbtnact_Mov_Devolucao: TdxBarLargeButton;
    dxlbtnact_Mov_Inventario_Estoque: TdxBarLargeButton;
    dxlbtnact_Mov_Lote_Producao: TdxBarLargeButton;
    dxlbtnact_Mov_Ordem_Producao: TdxBarLargeButton;
    dxlbtnact_Mov_Ordem_Servico: TdxBarLargeButton;
    dxlbtnact_Mov_Pedido_Compra: TdxBarLargeButton;
    dxlbtnact_Mov_Pedido_Venda: TdxBarLargeButton;
    dxlbtnact_Mov_Pedido_Entrega: TdxBarLargeButton;
    dxBarLargeButton1: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Pedido_Juntar: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Pedidos_Fat_NF: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Devolucao_Vasilhame: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Outras_Movimentacoes: TdxBarLargeButton;
    dxbrlrgbtn1: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Transf_Estoque: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Precificacao: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Restaurante: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Manutencao_Veiculo: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Ingresso: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Portaria: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Entregas_Futura: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_PDV: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Cotacao: TdxBarLargeButton;
    dxBarLargeButton8: TdxBarLargeButton;
    dxBarLargeButton9: TdxBarLargeButton;
    dxBarLargeButton11: TdxBarLargeButton;
    dxbrbtnact_Mov_Carga: TdxBarButton;
    dxbrbtnact_Mov_Carga_Coleta: TdxBarButton;
    dxbrbtnact_Mov_Devolucao: TdxBarButton;
    dxbrbtnact_Mov_Inventario_Estoque: TdxBarButton;
    dxbrbtnact_Mov_Lote_Producao: TdxBarButton;
    dxbrbtnact_Mov_Ordem_Producao: TdxBarButton;
    dxbrbtnact_Mov_Ordem_Servico: TdxBarButton;
    dxbrbtnact_Mov_Pedido_Compra: TdxBarButton;
    dxbrbtnact_Mov_Pedido_Venda: TdxBarButton;
    dxbrbtnact_Mov_Pedido_Entrega: TdxBarButton;
    dxbrbtnact_Mov_Historico_Ligacoes: TdxBarButton;
    dxbrbtnact_Mov_Pedido_Juntar: TdxBarButton;
    dxbrbtnact_Mov_Pedidos_Fat_NF: TdxBarButton;
    dxbrbtnact_Mov_Devolucao_Vasilhame: TdxBarButton;
    dxbrbtnact_Mov_Outras_Movimentacoes: TdxBarButton;
    dxbrbtn1: TdxBarButton;
    dxbrbtnact_Mov_Transf_Estoque: TdxBarButton;
    dxbrbtnact_Mov_Precificacao: TdxBarButton;
    dxbrbtnact_Mov_Manutencao_Veiculo: TdxBarButton;
    dxbrbtnact_Mov_Ingresso: TdxBarButton;
    dxbrbtnact_Mov_Portaria: TdxBarButton;
    dxbrbtnact_Mov_Entregas_Futura: TdxBarButton;
    dxbrbtnact_Mov_PDV: TdxBarButton;
    dxbrbtnact_Mov_Cotacao: TdxBarButton;
    dxBarButton4: TdxBarButton;
    dxBarButton5: TdxBarButton;
    dxBarButton9: TdxBarButton;
    dxlbtnact_Rel_Gerador: TdxBarLargeButton;
    dxBarLargeButton2: TdxBarLargeButton;
    dxlbtnact_Sis_Fast_Report: TdxBarLargeButton;
    dxlbtnact_Sis_Impressoes: TdxBarLargeButton;
    dxbrbtnact_Cad_Agendar_Envio: TdxBarButton;
    dxbrbtnact_Rel_Gerador: TdxBarButton;
    dxbrbtnact_Sis_Fast_Report: TdxBarButton;
    dxbrbtnact_Sis_Impressoes: TdxBarButton;
    dxlbtnact_Sis_Sair: TdxBarLargeButton;
    dxlbtnact_Conf_Formulario: TdxBarLargeButton;
    dxlbtnact_Licencas: TdxBarLargeButton;
    dxlbtnact_Mov_Auditoria: TdxBarLargeButton;
    dxlbtnact_Sis_Backup: TdxBarLargeButton;
    dxlbtnact_Sis_Conf_INI: TdxBarLargeButton;
    dxlbtnact_Sis_Controle_Versao: TdxBarLargeButton;
    dxlbtnact_Sis_Layout_Grid: TdxBarLargeButton;
    dxlbtnact_Sis_Logoff: TdxBarLargeButton;
    dxlbtnact_Conf_Script_SQL: TdxBarLargeButton;
    dxlbtnact_Sis_Analise: TdxBarLargeButton;
    dxlbtnact_Sis_Gerador_SQL: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_UniSped: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Campos_Personalizaveis: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Sequencia: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Registro_Utilizado: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Trocar_Empresa: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Erro_Mov_Estoque: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Pag_Licenca: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Gatilho: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Alterar_Senha: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Senha_Solicitacao: TdxBarLargeButton;
    dxbrlrgbtnact_Sis_Informacoes_UP: TdxBarLargeButton;
    dxbrbtnact_Licencas: TdxBarButton;
    dxbrbtnact_Mov_Auditoria: TdxBarButton;
    dxbrbtnact_Sis_Backup: TdxBarButton;
    dxbrbtnact_Sis_Conf_INI: TdxBarButton;
    dxbrbtnact_Sis_Controle_Versao: TdxBarButton;
    dxbrbtnact_Sis_Layout_Grid: TdxBarButton;
    dxbrbtnact_Sis_Logoff: TdxBarButton;
    dxbrbtnact_Sis_Sair: TdxBarButton;
    dxbrbtnact_Sis_Registro_Utilizado: TdxBarButton;
    dxbrbtnact_Sis_Analise: TdxBarButton;
    dxbrbtnact_Sis_Gerador_SQL: TdxBarButton;
    dxbrbtnact_Sis_UniSped: TdxBarButton;
    dxbrbtnact_Sis_Campos_Personalizaveis: TdxBarButton;
    dxbrbtnact_Sis_Sequencia: TdxBarButton;
    dxbrbtnact_Sis_Trocar_Empresa: TdxBarButton;
    dxbrbtnact_Sis_Erro_Mov_Estoque: TdxBarButton;
    dxbrbtnact_Sis_Pag_Licenca: TdxBarButton;
    dxbrbtnact_Cad_Gatilho: TdxBarButton;
    dxbrbtnact_Sis_Alterar_Senha: TdxBarButton;
    dxbrbtnact_Sis_Senha_Solicitacao: TdxBarButton;
    dxbrbtnact_Sis_Informacoes_UP: TdxBarButton;
    dxbrbtnact_Cad_Apartamento: TdxBarButton;
    dxbrbtnact_Cad_Tipo_Apto: TdxBarButton;
    dxbrbtnact_Cad_Tipo_Hospedagem: TdxBarButton;
    dxbrbtnact_Mov_Hospedagem: TdxBarButton;
    dxbrbtnact_Mov_Reserva: TdxBarButton;
    dxbrbtnCosumo: TdxBarButton;
    dxbrlrgbtnact_Cad_Apartamento: TdxBarLargeButton;
    dxbrlrgbtnact_Cad_Tipo_Apto: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Hospedagem: TdxBarLargeButton;
    dxBarLargeButton5: TdxBarLargeButton;
    dxbrlrgbtnact_Mov_Reserva: TdxBarLargeButton;
    dxbrlrgbtnConsumo: TdxBarLargeButton;
    rbnMenu: TdxRibbon;
    dxrbntbHotel: TdxRibbonTab;
    dxrbntbSistema: TdxRibbonTab;
    chkEstiloMenu: TcxCheckBox;
    cbbMenu: TComboBox;
    lbl1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure cbbSkinChange(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dxbrbtnSalvarSkinClick(Sender: TObject);
    procedure dxbrbtnResetarSkinClick(Sender: TObject);
    procedure barlblSkinRibbonPropertiesChange(Sender: TObject);
    procedure barlblStyleRibbonPropertiesChange(Sender: TObject);
    procedure barlblDesabilitarAeroPropertiesChange(Sender: TObject);
    procedure dxSkinChooserGalleryItem1SkinChanged(Sender: TObject;
      const ASkinName: string);
  private
    { Private declarations }
    procedure LoadSkin();
    procedure LoadSkinTcx();

    procedure SalvarAparencia;
    procedure ResetarAparencia;
    procedure AplicarAparencia(pSkinName: String);
  public
    { Public declarations }
  end;

var
  frmManSkins: TfrmManSkins;
  vSkinName: String;
  vStyleSkin: Integer;
  vMenuPadrao: TMemoryStream;


implementation

uses
  UDMBase, UPrincipalNovo, UClassGlobal;

{$R *.dfm}

procedure TfrmManSkins.AplicarAparencia(pSkinName: String);
var
  vApenasRibbon, vMostrarCapition: Boolean;
  vComboBox: TCxCombobox;
begin


  vApenasRibbon := barlblSkinRibbon.EditValue;

  // Adicione o prefixo da unit dxRibbon antes da variável
//  dxRibbon.DisableAero := barlblDesabilitarAero.EditValue;

  rbnMenu.Style := TdxRibbonStyle(vStyleSkin);

  vApenasRibbon := barlblSkinRibbon.EditValue;
//  DisableAero := barlblDesabilitarAero.EditValue;
//  vMostrarCapition := barlblCaptionToolBar.EditValue;

  rbnMenu.Style := TdxRibbonStyle(vStyleSkin);

  if (pSkinName <> EmptyStr) then
  begin
    vSkinName := pSkinName;
    if (vApenasRibbon) then
    begin
      DMBase.dxskncntrlr1.NativeStyle := True;
      DMBase.dxskncntrlr1.SkinName := 'UserSkin';
    end
    else
    begin
      DMBase.dxskncntrlr1.NativeStyle := (UpperCase(pSkinName) = 'NATIVE');
      DMBase.dxskncntrlr1.SkinName := pSkinName;
    end;
    dxBarManager1.BeginUpdate;
    try
      dxBarManager1.LookAndFeel.NativeStyle := False;
      if (UpperCase(pSkinName) = 'NATIVE')  then
      begin
        if (vStyleSkin = 0) then
        begin
          rbnMenu.ColorSchemeName := 'UserSkin';
          dxBarManager1.LookAndFeel.SkinName := 'Black';
        end
        else
        if (vStyleSkin = 1) then
        begin
          rbnMenu.ColorSchemeName := 'Silver';
          dxBarManager1.LookAndFeel.SkinName := 'Black';
        end
        else
        if (vStyleSkin = 2) then
        begin
          rbnMenu.ColorSchemeName := 'White';
          dxBarManager1.LookAndFeel.SkinName := 'TheAsphaltWorld';
        end
        else
        if (vStyleSkin = 3) then
        begin
          rbnMenu.ColorSchemeName := 'LightGray';
          dxBarManager1.LookAndFeel.SkinName := 'TheAsphaltWorld';
        end
        else
        if (vStyleSkin = 4) then
        begin
          rbnMenu.ColorSchemeName := 'ColoFul';
          dxBarManager1.LookAndFeel.SkinName := 'TheAsphaltWorld';
        end
        else
        if (vStyleSkin = 5) then
        begin
          rbnMenu.ColorSchemeName := 'White';
          dxBarManager1.LookAndFeel.SkinName := 'TheAsphaltWorld';
        end;

      end
      else
      if (UpperCase(pSkinName) = 'BLACK') or (UpperCase(pSkinName) = 'SIVER') or (UpperCase(pSkinName) = 'SILVER')  then
      begin
        dxBarManager1.LookAndFeel.SkinName := 'Black';
        rbnMenu.ColorSchemeName := 'UserSkin';
      end
      else
      begin
        rbnMenu.ColorSchemeName := pSkinName;
        try
          dxBarManager1.LookAndFeel.SkinName := pSkinName;
        except
          dxBarManager1.LookAndFeel.SkinName := 'Black';
        end;
      end;
    finally
      dxBarManager1.EndUpdate();
    end;
  end;

  DMBase.dxskncntrlr1.Refresh;

  Self.Repaint;
end;

procedure TfrmManSkins.barlblDesabilitarAeroPropertiesChange(Sender: TObject);
begin
  inherited;
  AplicarAparencia(vSkinName);
end;

procedure TfrmManSkins.barlblSkinRibbonPropertiesChange(Sender: TObject);
begin
  inherited;
  AplicarAparencia(vSkinName);
end;

procedure TfrmManSkins.barlblStyleRibbonPropertiesChange(Sender: TObject);
begin
  inherited;
  vStyleSkin := (TcxBarEditItemControl(barlblStyleRibbon.Links[0].Control).Edit as TcxComboBox).ItemIndex;
  AplicarAparencia(vSkinName);
end;

procedure TfrmManSkins.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManSkins.btnConfirmarClick(Sender: TObject);
Var ArqINI : String ;
    INI : TIniFile ;
begin
  inherited;
  ArqINI := (ExtractFilePath(Application.ExeName) + '\Conf.ini');

  INI := TIniFile.Create(ArqINI);
  try
    INI.WriteString('SKIN','Style', cbbSkin.Items[cbbSkin.ItemIndex]);
    INI.WriteString('CONFIGURACAO','VariosEXE', IfThen(chkVariosEXE.Checked = True, 'S', 'N'));
    INI.WriteString('MENU','Estilo_Menu', IfThen(chkEstiloMenu.Checked = True, 'S', 'N'));
    INI.WriteInteger('MENU','Tipo_Menu', cbbMenu.ItemIndex);
  finally
    INI.Free ;
  end;
  Self.Close;
end;

procedure TfrmManSkins.cbbSkinChange(Sender: TObject);
begin
  inherited;
  TStyleManager.TrySetStyle(cbbSkin.Items[cbbSkin.ItemIndex]);
end;

procedure TfrmManSkins.dxbrbtnResetarSkinClick(Sender: TObject);
begin
  inherited;
  ResetarAparencia;
end;

procedure TfrmManSkins.dxbrbtnSalvarSkinClick(Sender: TObject);
begin
  inherited;
  SalvarAparencia;
end;

procedure TfrmManSkins.dxSkinChooserGalleryItem1SkinChanged(Sender: TObject;
  const ASkinName: string);
begin
  inherited;
  dxBarManager1.Customizing(True);
end;

procedure TfrmManSkins.FormShow(Sender: TObject);
var
  ArquivoINI : TIniFile;
begin
  inherited;
  //tsDadosPrincipais.TabVisible := False;
  LoadSkin;

  ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
  try
    chkVariosEXE.Checked := (ArquivoINI.ReadString('CONFIGURACAO', 'VariosEXE', 'N') = 'S');
    chkEstiloMenu.Checked := (ArquivoINI.ReadString('MENU', 'Estilo_Menu', 'N') = 'S');
    cbbMenu.ItemIndex := ArquivoINI.ReadInteger('MENU', 'Tipo_Menu', cbbMenu.ItemIndex);
  finally
    ArquivoINI.Free;
  end;

//  if (StrToIntDef(vFonteGrid, 0) > 0) then
//    edtFonteGrid.Text := vFonteGrid;
end;

procedure TfrmManSkins.LoadSkin;
var
  sstyles : string;
begin
  cbbSkin.Items.BeginUpdate;
  try
    cbbSkin.Items.Clear;
    for sstyles in TStyleManager.StyleNames do
      cbbSkin.Items.Add(sstyles);

    cbbSkin.Sorted := True;
    cbbSkin.ItemIndex := cbbSkin.Items.IndexOf(TStyleManager.ActiveStyle.Name);
  finally
    cbbSkin.Items.EndUpdate;
  end;
end;

procedure TfrmManSkins.LoadSkinTcx;
var
  j:integer;
begin
//  for j := 0 to Pred(GetExtendedStylePainters.Count) do
//    Properties.Items.Add(GetExtendedStylePainters.Names[j]);

end;

procedure TfrmManSkins.ResetarAparencia;
var
  vComboBox: TCxCombobox;
  AItemIndex: Integer;
  AProperties: TcxComboBoxProperties;
  AValue: string;
begin
  if (MessageDlg('Tem certeza que deseja resetar a Aparência?', mtInformation, [mbYes, mbNo], 0) <> mrYes) then
    exit;

  vSkinName := 'Native';
  vStyleSkin := 5;
  barlblSkinRibbon.EditValue :=  False;
  barlblDesabilitarAero.EditValue :=  False;

  barlblStyleRibbon.EditValue := TcxComboBoxProperties(barlblStyleRibbon.Properties).Items[vStyleSkin];
  vMenuPadrao.Position := 0;
  dxBarManager1.LoadFromStream(vMenuPadrao);
  AplicarAparencia(vSkinName);

  DMBase.fdqryUSU_CONF.Close;
  DMBase.fdqryUSU_CONF.ParamByName('usu_id').AsInteger := TGlobal.GetInstance.UsuId;
  DMBase.fdqryUSU_CONF.Open;
  DMBase.fdqryUSU_CONF.Edit;
  DMBase.fdqryUSU_CONFUSU_SKIN.AsString             := vSkinName;
  DMBase.fdqryUSU_CONFUSU_STYLE.AsInteger           := vStyleSkin;
  DMBase.fdqryUSU_CONFUSU_APENAS_RIBBON.AsString    := iif(barlblSkinRibbon.EditValue, 'S', 'N');
  DMBase.fdqryUSU_CONFUSU_DESABILITAR_AERO.AsString := iif(barlblDesabilitarAero.EditValue, 'S', 'N');
  DMBase.fdqryUSU_CONFUSU_MENU.Clear;
  DMBase.fdqryUSU_CONF.Post;

  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;

end;

procedure TfrmManSkins.SalvarAparencia;
var
  vMenu: TMemoryStream;
begin
  DMBase.fdqryUSU_CONF.Close;
  DMBase.fdqryUSU_CONF.ParamByName('usu_id').AsInteger := TGlobal.GetInstance.UsuId;
  DMBase.fdqryUSU_CONF.Open;
  DMBase.fdqryUSU_CONF.Edit;
  DMBase.fdqryUSU_CONFUSU_SKIN.AsString             := vSkinName;
  DMBase.fdqryUSU_CONFUSU_STYLE.AsInteger           := vStyleSkin;
  DMBase.fdqryUSU_CONFUSU_APENAS_RIBBON.AsString    := IfThen(not VarIsNull(barlblSkinRibbon.EditValue) and barlblSkinRibbon.EditValue, 'S', 'N');
  DMBase.fdqryUSU_CONFUSU_DESABILITAR_AERO.AsString := IfThen(not VarIsNull(barlblDesabilitarAero.EditValue) and barlblDesabilitarAero.EditValue, 'S', 'N');

  vMenu := TMemoryStream.Create;
  try
    dxBarManager1.SaveToStream(vMenu);
    vMenu.Position := 0;
    DMBase.fdqryUSU_CONFUSU_MENU.LoadFromStream(vMenu);
  finally
    FreeAndNil(vMenu);
  end;
  DMBase.fdqryUSU_CONF.Post;
  if (DMBase.fdtrnsBase.Active) then
    DMBase.fdtrnsBase.Commit;
end;

end.
