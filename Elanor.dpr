program Elanor;

uses
  Vcl.Forms,
  uMensagens in 'GUI\uMensagens.pas' {frmMensagens},
  UPrincipal in 'GUI\UPrincipal.pas' {FrmPrincipal},
  URepositoryProdutos in 'Repository\URepositoryProdutos.pas',
  UControllerProducts in 'Controller\UControllerProducts.pas',
  UFacadeProducts in 'Facade\UFacadeProducts.pas',
  UCadProdutos in 'GUI\UCadProdutos.pas' {FrmCadProdutos},
  UCadPadrao in 'GUI\UCadPadrao.pas' {FrmCadPadrao},
  UCadClientes in 'GUI\UCadClientes.pas' {FrmCadClientes},
  UBuscarClientes in 'GUI\UBuscarClientes.pas' {FrmBuscarCli},
  URepositoryClientes in 'Repository\URepositoryClientes.pas',
  UBuscarProdutos in 'GUI\UBuscarProdutos.pas' {FrmBuscarProdutos},
  uRepositoryPrazos in 'Repository\uRepositoryPrazos.pas',
  UControllerPrazos in 'Controller\UControllerPrazos.pas',
  uFacadePrazos in 'Facade\uFacadePrazos.pas',
  UPrazo in 'Class\UPrazo.pas',
  UController in 'Controller\UController.pas',
  UFacade in 'Facade\UFacade.pas',
  UStandardObject in 'Class\UStandardObject.pas',
  UCadPrazos in 'GUI\UCadPrazos.pas' {FrmCadPrazos},
  UBuscarPrazos in 'GUI\UBuscarPrazos.pas' {FrmBuscarPrd1},
  UBuscarPedidos in 'GUI\UBuscarPedidos.pas' {Form1},
  UCadPedido in 'GUI\UCadPedido.pas' {FrmNPedido},
  UFacadePedidos in 'Facade\UFacadePedidos.pas',
  UControllerPedidos in 'Controller\UControllerPedidos.pas',
  URepositoryPedidos in 'Repository\URepositoryPedidos.pas',
  UEstoque in 'Class\UEstoque.pas',
  UEndereco in 'Class\UEndereco.pas',
  UFacadeClientes in 'Facade\UFacadeClientes.pas',
  UControllerClientes in 'Controller\UControllerClientes.pas',
  URepositoryEstoque in 'Repository\URepositoryEstoque.pas',
  UControllerEstoque in 'Controller\UControllerEstoque.pas',
  UFacadeEstoque in 'Facade\UFacadeEstoque.pas',
  UBuscarPadrao in 'GUI\UBuscarPadrao.pas' {FrmBuscarPrd},
  UBuscarItensVenda in 'GUI\UBuscarItensVenda.pas' {FrmBuscarItensVenda},
  UItenVenda in 'Class\UItenVenda.pas',
  UQuantidade in 'GUI\UQuantidade.pas' {FrmQuantidade},
  UEntredaEstoque in 'GUI\UEntredaEstoque.pas' {FormEntradas},
  UImpressaoEntradas in 'GUI\UImpressaoEntradas.pas' {ImpressaoEntrada},
  UStringUtil in 'Utils\UStringUtil.pas',
  UPrintPedidos in 'GUI\UPrintPedidos.pas' {FormPrintPedidos},
  UPrintPedido in 'GUI\UPrintPedido.pas' {FormImpressaoPedido};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.Run;
end.
