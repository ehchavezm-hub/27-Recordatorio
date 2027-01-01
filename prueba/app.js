import { createClient } from '@neon/neon-js';

const $ = (id) => document.getElementById(id);
const CLAVE = 'prueba-config';
const resultado = {};
let cliente = null;
let tokenGoogle = null;
let clienteToken = null;

function decir(id, texto) {
  $(id).textContent = texto;
  resultado[id] = texto.startsWith('Entraste como') ? 'Entraste' : texto;
}
const mensaje = (e) => (e && (e.message || e.error_description || e.error || e.type)) || String(e);

// La configuración son direcciones públicas; puede llegar en el enlace.
if (location.hash.startsWith('#c=')) {
  try { localStorage.setItem(CLAVE, atob(location.hash.slice(3))); } catch (e) { decir('e0', 'Enlace no válido'); }
  history.replaceState(null, '', location.pathname + location.search);
}
const config = JSON.parse(localStorage.getItem(CLAVE) || '{}');
for (const c of ['auth', 'data', 'google']) $(c).value = config[c] || '';

function neon() {
  if (!config.auth || !config.data) throw new Error('Falta guardar la Auth URL y la Data API URL');
  cliente ??= createClient({ auth: { url: config.auth }, dataApi: { url: config.data } });
  return cliente;
}

function guardarConfig() {
  for (const c of ['auth', 'data', 'google']) config[c] = $(c).value.trim();
  localStorage.setItem(CLAVE, JSON.stringify(config));
  cliente = null;
  clienteToken = null;
  decir('e0', 'Configuración guardada');
}

async function paso(id, fn) {
  try {
    decir(id, 'Trabajando…');
    await fn();
  } catch (e) {
    decir(id, 'Falló: ' + mensaje(e));
  }
}

function revisar({ data, error }) {
  if (error) throw error;
  return data;
}

async function sesion() {
  const datos = revisar(await neon().auth.getSession());
  if (datos?.user) decir('e1', 'Entraste como ' + datos.user.email);
  else decir('e1', 'No has entrado');
}

async function ver() {
  const filas = revisar(await neon().from('prueba').select('titulo,creado').order('creado', { ascending: false }).limit(10));
  $('lista').replaceChildren(...filas.map((f) => {
    const li = document.createElement('li');
    li.textContent = f.titulo + ' (' + new Date(f.creado).toLocaleString('es') + ')';
    return li;
  }));
  decir('e2', 'Se leyeron ' + filas.length + ' recordatorios');
}

async function google(ruta, cuerpo) {
  const r = await fetch('https://www.googleapis.com/calendar/v3/' + ruta, {
    method: 'POST',
    headers: { Authorization: 'Bearer ' + tokenGoogle, 'Content-Type': 'application/json' },
    body: JSON.stringify(cuerpo),
  });
  const json = await r.json();
  if (!r.ok) {
    const e = new Error(r.status + ' ' + (json.error?.message || ''));
    e.status = r.status;
    throw e;
  }
  return json;
}

async function crearAviso() {
  if (!tokenGoogle) throw new Error('Primero toca «Conectar con Google»');
  const inicio = new Date(Date.now() + 3 * 60000);
  const evento = {
    summary: $('titulo').value.trim() || 'Recordatorio de prueba',
    start: { dateTime: inicio.toISOString() },
    end: { dateTime: new Date(inicio.getTime() + 15 * 60000).toISOString() },
    reminders: { useDefault: false, overrides: [{ method: 'popup', minutes: 0 }] },
  };
  const crearCalendario = async () => {
    const c = await google('calendars', { summary: 'Recordatorios (prueba)' });
    localStorage.setItem('prueba-calendario', c.id);
    return c.id;
  };
  let id = localStorage.getItem('prueba-calendario') || (await crearCalendario());
  const insertar = () => google('calendars/' + encodeURIComponent(id) + '/events', evento);
  try {
    await insertar();
  } catch (e) {
    if (e.status !== 404) throw e;
    id = await crearCalendario();
    await insertar();
  }
  decir('e3', 'Aviso creado para las ' + inicio.toLocaleTimeString('es'));
}

$('guardar').onclick = () => { guardarConfig(); paso('e1', sesion); };
$('enlace').onclick = async () => {
  guardarConfig();
  const enlace = location.origin + location.pathname + '#c=' + btoa(JSON.stringify(config));
  try {
    await navigator.clipboard.writeText(enlace);
    decir('e0', 'Enlace copiado');
  } catch {
    decir('e0', enlace);
  }
};
$('entrar').onclick = () => paso('e1', async () => {
  revisar(await neon().auth.signIn.social({ provider: 'google', callbackURL: location.origin + location.pathname }));
});
$('salir').onclick = () => paso('e1', async () => {
  revisar(await neon().auth.signOut());
  await sesion();
});
$('crear').onclick = () => paso('e2', async () => {
  const titulo = $('titulo').value.trim();
  if (!titulo) throw new Error('Escribe un título');
  revisar(await neon().from('prueba').insert({ titulo }));
  await ver();
});
$('ver').onclick = () => paso('e2', ver);
$('conectar').onclick = () => {
  // Sin esperas antes de abrir la ventana: Safari la bloquearía.
  try {
    if (!config.google) throw new Error('Falta guardar el ID de cliente de Google');
    if (!window.google?.accounts?.oauth2) throw new Error('No cargó el servicio de Google');
    clienteToken ??= window.google.accounts.oauth2.initTokenClient({
      client_id: config.google,
      scope: 'https://www.googleapis.com/auth/calendar.app.created',
      callback: (r) => {
        if (r.error) return decir('e3', 'Falló: ' + r.error);
        tokenGoogle = r.access_token;
        decir('e3', 'Conectado con Google');
      },
      error_callback: (e) => decir('e3', 'Falló: ' + mensaje(e)),
    });
    decir('e3', 'Abriendo Google…');
    clienteToken.requestAccessToken();
  } catch (e) {
    decir('e3', 'Falló: ' + mensaje(e));
  }
};
$('evento').onclick = () => paso('e3', crearAviso);
$('copiar').onclick = async () => {
  const instalada = matchMedia('(display-mode: standalone)').matches || navigator.standalone === true;
  const texto = [
    'Equipo: ' + navigator.userAgent,
    'Abierta desde pantalla de inicio: ' + (instalada ? 'sí' : 'no'),
    'Paso 1: ' + (resultado.e1 || 'sin probar'),
    'Paso 2: ' + (resultado.e2 || 'sin probar'),
    'Paso 3: ' + (resultado.e3 || 'sin probar'),
  ].join('\n');
  try {
    await navigator.clipboard.writeText(texto);
    decir('e4', 'Resultado copiado');
  } catch {
    decir('e4', texto);
  }
};

if (config.auth && config.data) paso('e1', sesion);
