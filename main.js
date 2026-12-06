const display = document.getElementById('displayValor');
const expressaoEl = document.getElementById('expressao');
const historicoEl = document.getElementById('historico');

let valorAtual = '0';
let valorAnterior = '';
let operador = null;
let deveResetar = false;
let estadoErro = false;
const historico = [];

function atualizarDisplay() {
  display.textContent = formatarNumero(valorAtual);
}

function atualizarExpressao(exp) {
  expressaoEl.textContent = exp;
}

function formatarNumero(num) {
  if (num === '' || num === 'Erro') return num === 'Erro' ? 'Erro' : '0';
  const partes = num.toString().split('.');
  partes[0] = partes[0].replace(/\B(?=(\d{3})+(?!\d))/g, '.');
  return partes.join('.');
}

function limparErro() {
  if (estadoErro) {
    estadoErro = false;
    valorAtual = '0';
    atualizarDisplay();
    atualizarExpressao('');
  }
}

function adicionarHistorico(expressao, resultado) {
  const item = { expressao, resultado, timestamp: Date.now() };
  historico.unshift(item);
  if (historico.length > 20) historico.pop();
  renderizarHistorico();
}

function renderizarHistorico() {
  if (historico.length === 0) {
    historicoEl.innerHTML = '<div class="historico-vazio">Nenhum cálculo ainda</div>';
    return;
  }
  historicoEl.innerHTML = historico.map(h =>
    `<div class="historico-item" data-resultado="${h.resultado}" role="button" tabindex="0" aria-label="${h.expressao} = ${formatarNumero(h.resultado)}">
      <span>${h.expressao}</span>
      <span>= ${formatarNumero(h.resultado)}</span>
    </div>`
  ).join('');

  document.querySelectorAll('.historico-item').forEach(el => {
    const usar = () => {
      if (estadoErro) limparErro();
      valorAtual = el.dataset.resultado;
      atualizarDisplay();
      deveResetar = true;
    };
    el.addEventListener('click', usar);
    el.addEventListener('keydown', (e) => {
      if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); usar(); }
    });
  });
}

function inputNumero(num) {
  if (estadoErro) limparErro();
  if (deveResetar) {
    valorAtual = '0';
    deveResetar = false;
    atualizarExpressao('');
  }
  if (num === '.' && valorAtual.includes('.')) return;
  if (valorAtual === '0' && num !== '.') {
    valorAtual = num;
  } else {
    valorAtual += num;
  }
  atualizarDisplay();
}

function inputOperador(op) {
  if (estadoErro) return;
  if (operador !== null && !deveResetar) {
    calcular();
  }
  valorAnterior = valorAtual;
  operador = op;
  deveResetar = true;
  const simbolo = op === '*' ? '×' : op === '/' ? '÷' : op;
  atualizarExpressao(`${formatarNumero(valorAnterior)} ${simbolo}`);
}

function calcular() {
  if (estadoErro) return;
  if (operador === null || deveResetar) return;

  const anterior = parseFloat(valorAnterior);
  const atual = parseFloat(valorAtual);
  if (isNaN(anterior) || isNaN(atual)) return;

  let resultado;
  switch (operador) {
    case '+': resultado = anterior + atual; break;
    case '-': resultado = anterior - atual; break;
    case '*': resultado = anterior * atual; break;
    case '/': resultado = atual !== 0 ? anterior / atual : 'Erro'; break;
    default: return;
  }

  const simbolo = operador === '*' ? '×' : operador === '/' ? '÷' : operador;
  const expressaoCompleta = `${formatarNumero(valorAnterior)} ${simbolo} ${formatarNumero(valorAtual)}`;
  atualizarExpressao(`${expressaoCompleta} =`);

  if (resultado === 'Erro') {
    estadoErro = true;
    valorAtual = 'Erro';
    atualizarDisplay();
    setTimeout(() => { estadoErro = false; valorAtual = '0'; atualizarDisplay(); atualizarExpressao(''); }, 1500);
  } else {
    resultado = Math.round(resultado * 1e10) / 1e10;
    adicionarHistorico(expressaoCompleta, resultado);
    valorAtual = resultado.toString();
  }

  operador = null;
  valorAnterior = '';
  deveResetar = true;
  atualizarDisplay();
}

function limpar() {
  estadoErro = false;
  valorAtual = '0';
  valorAnterior = '';
  operador = null;
  deveResetar = false;
  atualizarDisplay();
  atualizarExpressao('');
}

function apagar() {
  if (estadoErro) { limpar(); return; }
  if (valorAtual.length === 1 || (valorAtual.length === 2 && valorAtual.startsWith('-'))) {
    valorAtual = '0';
  } else {
    valorAtual = valorAtual.slice(0, -1);
  }
  atualizarDisplay();
}

function porcentagem() {
  if (estadoErro) return;
  const num = parseFloat(valorAtual);
  if (isNaN(num)) return;

  // Comportamento padrão de calculadora:
  // Se há operador pendente: % calcula percentual do valor anterior
  // Senão: divide por 100
  if (operador !== null && !deveResetar && valorAnterior !== '') {
    const base = parseFloat(valorAnterior);
    if (!isNaN(base)) {
      valorAtual = (base * num / 100).toString();
    }
  } else {
    valorAtual = (num / 100).toString();
  }
  atualizarDisplay();
}

document.querySelectorAll('.btn').forEach(btn => {
  btn.addEventListener('click', () => {
    if (btn.dataset.numero !== undefined) inputNumero(btn.dataset.numero);
    else if (btn.dataset.operador !== undefined) inputOperador(btn.dataset.operador);
    else if (btn.dataset.acao === 'calcular') calcular();
    else if (btn.dataset.acao === 'limpar') limpar();
    else if (btn.dataset.acao === 'apagar') apagar();
    else if (btn.dataset.acao === 'porcentagem') porcentagem();
  });
});

document.addEventListener('keydown', (e) => {
  const alvo = e.target;
  // Não interceptar se estiver digitando em input/textarea
  if (alvo.tagName === 'INPUT' || alvo.tagName === 'TEXTAREA' || alvo.isContentEditable) return;

  if (e.key >= '0' && e.key <= '9') { inputNumero(e.key); }
  else if (e.key === '.') { inputNumero('.'); }
  else if (e.key === '+' || e.key === '-') { inputOperador(e.key); }
  else if (e.key === '*') { inputOperador('*'); }
  else if (e.key === '/') { e.preventDefault(); inputOperador('/'); }
  else if (e.key === 'Enter' || e.key === '=') { e.preventDefault(); calcular(); }
  else if (e.key === 'Escape') { limpar(); }
  else if (e.key === 'Backspace') { apagar(); }
  else if (e.key === '%') { porcentagem(); }
});

atualizarDisplay();
renderizarHistorico();