"use strict";

// Iconos de interfaz ligeros, dibujados localmente. No hay librerías externas.
const icons = {
  user:'<circle cx="12" cy="8" r="3"/><path d="M5 20v-2a7 7 0 0 1 14 0v2"/>',
  users:'<circle cx="9" cy="7" r="3"/><path d="M2 20v-2a7 7 0 0 1 14 0v2M16 4a3 3 0 0 1 0 6m2 3a5 5 0 0 1 4 5v2"/>',
  lock:'<rect x="5" y="10" width="14" height="11" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3m-4 4v3"/>',
  home:'<path d="m3 10 9-7 9 7v11h-7v-7h-4v7H3z"/>',
  calendar:'<rect x="3" y="5" width="18" height="16" rx="2"/><path d="M7 3v4m10-4v4M3 10h18m-14 4h2m4 0h2m-8 3h2m4 0h2"/>',
  briefcase:'<rect x="3" y="7" width="18" height="13" rx="2"/><path d="M8 7V4h8v3M3 12c5 3 13 3 18 0m-9 0v4"/>',
  folder:'<path d="M3 6h7l3 3h8v10a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>',
  bot:'<rect x="4" y="7" width="16" height="13" rx="4"/><path d="M12 7V3m-2 0h4M8 12h1m6 0h1m-7 5h6M2 12v4m20-4v4"/>',
  logout:'<path d="M10 4H4v16h6m4-13 5 5-5 5m-6-5h11"/>',
  search:'<circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 5 5"/>',
  plus:'<path d="M12 5v14M5 12h14"/>',
  edit:'<path d="m4 16 12-12 4 4L8 20H4zM14 6l4 4"/>',
  trash:'<path d="M3 6h18M9 6V3h6v3m-9 0 1 15h10l1-15M10 10v7m4-7v7"/>',
  "chevron-left":'<path d="m15 6-6 6 6 6"/>',
  "chevron-right":'<path d="m9 6 6 6-6 6"/>',
  refresh:'<path d="M20 7a9 9 0 1 0 1 9M20 3v5h-5"/>',
  upload:'<path d="M12 16V3m-5 5 5-5 5 5M4 15v6h16v-6"/>',
  file:'<path d="M5 3h9l5 5v13H5zM14 3v6h5M8 13h8m-8 4h6"/>',
  send:'<path d="m3 3 19 9-19 9 4-9zm4 9h15"/>',
  close:'<path d="m6 6 12 12M18 6 6 18"/>'
};
const $ = selector => document.querySelector(selector);
const $$ = selector => [...document.querySelectorAll(selector)];
const escapeHTML = value => String(value ?? "").replace(/[&<>"']/g, char => ({
  "&":"&amp;", "<":"&lt;", ">":"&gt;", '"':"&quot;", "'":"&#39;"
})[char]);
const normalize = value => String(value).normalize("NFD").replace(/[\u0300-\u036f]/g,"").toLowerCase().trim();
const matches = (query, ...values) => values.some(value => normalize(value).includes(normalize(query)));
const icon = name => '<span data-icon="' + name + '" aria-hidden="true"></span>';
function mountIcons(root = document) {
  root.querySelectorAll("[data-icon]").forEach(node => {
    node.setAttribute("aria-hidden", "true");
    if (icons[node.dataset.icon]) node.innerHTML = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" focusable="false">' + icons[node.dataset.icon] + '</svg>';
  });
}

// Siete vistas: tabs accesibles, navegación interna y enlaces desde el panel.
const tabs = $$('[role="tab"]');
const views = $$('[role="tabpanel"]');
function showView(id, focusTab = false) {
  const target = tabs.find(tab => tab.dataset.view === id);
  if (!target) return;
  tabs.forEach(tab => {
    const active = tab === target;
    tab.setAttribute("aria-selected", String(active));
    tab.tabIndex = active ? 0 : -1;
  });
  views.forEach(view => { view.hidden = view.id !== id; });
  if (focusTab) target.focus();
  target.scrollIntoView({block:"nearest", inline:"nearest", behavior:"auto"});
}
tabs.forEach((tab, index) => {
  tab.addEventListener("click", () => showView(tab.dataset.view));
  tab.addEventListener("keydown", event => {
    const next = ({ArrowRight:(index+1)%tabs.length, ArrowLeft:(index-1+tabs.length)%tabs.length, Home:0, End:tabs.length-1})[event.key];
    if (next === undefined) return;
    event.preventDefault();
    showView(tabs[next].dataset.view, true);
  });
});

// Cabeceras de las vistas 3-7, con hueco del logotipo y sesión de demostración.
$$(".internal-topbar").forEach(header => {
  header.innerHTML = '<div class="topbar-brand"><div class="institution-logo" role="img" aria-label="Logotipo CPIFP Bajo Aragón - Alcañiz, Teruel"><span class="logo-mark">CPIFP</span><span class="logo-name">Bajo Aragón</span></div><span>' + escapeHTML(header.dataset.module) + '</span></div><div class="account"><span class="avatar">AP</span><span class="account-name">Ana Pérez</span><button class="icon-btn" data-go="login" aria-label="Cerrar sesión" title="Cerrar sesión">' + icon("logout") + '</button></div>';
});
document.addEventListener("click", event => {
  const control = event.target.closest("[data-go]");
  if (control) showView(control.dataset.go, true);
});

// Diálogo nativo: cierre con Escape y retorno al control que lo abrió.
const modal = $("#modal");
let modalTrigger = null;
function openModal(title, html) {
  modalTrigger = document.activeElement;
  $("#modal-title").textContent = title;
  $("#modal-body").innerHTML = html;
  mountIcons(modal);
  modal.showModal();
}
$("#close-modal").addEventListener("click", () => modal.close());
modal.addEventListener("click", event => {
  if (event.target === modal) {
    const rect = modal.getBoundingClientRect();
    if (event.clientX < rect.left || event.clientX > rect.right || event.clientY < rect.top || event.clientY > rect.bottom) modal.close();
  }
  if (event.target.closest("[data-close-modal]")) modal.close();
});
modal.addEventListener("close", () => {
  if (modalTrigger?.isConnected && !modalTrigger.closest("[hidden]")) modalTrigger.focus();
});
let noticeTimer;
function notify(message) {
  clearTimeout(noticeTimer);
  const notice = $("#notice");
  notice.textContent = message;
  notice.hidden = false;
  noticeTimer = setTimeout(() => { notice.hidden = true; }, 5000);
}
const closeButton = '<button type="button" class="btn secondary" data-close-modal>Cancelar</button>';

// 1. Login exclusivamente simulado: no se almacenan ni envían credenciales.
$("#login-form").addEventListener("submit", event => {
  event.preventDefault();
  $("#password").value = "";
  showView("dashboard", true);
});
$("#forgot-password").addEventListener("click", () => openModal("Recuperar contraseña", '<p>Esta es una demostración. En la plataforma real, la recuperación se gestionará a través del servicio institucional.</p><div class="modal-footer"><button class="btn primary" data-close-modal>Cerrar</button></div>'));

// 3. Usuarios: búsqueda, paginación y CRUD en memoria.
let users = [
  {id:1,name:"Ana Pérez",role:"Administración",active:true},
  {id:2,name:"Laura López",role:"Profesorado",active:true},
  {id:3,name:"Carlos García",role:"Profesorado",active:true},
  {id:4,name:"Eva Tomás",role:"Alumnado",active:true},
  {id:5,name:"Javier Ruiz",role:"Profesorado",active:true},
  {id:6,name:"Marta Gil",role:"Alumnado",active:false}
];
let nextUserId = 7, userPage = 1;
const pageSize = 4;
const initials = name => name.trim().split(/\s+/).slice(0,2).map(part => part[0] || "").join("").toUpperCase();
function renderUsers() {
  const filtered = users.filter(user => matches($("#user-search").value,user.name,user.role,user.active?"Activo":"Inactivo"));
  const pages = Math.max(1,Math.ceil(filtered.length/pageSize));
  userPage = Math.min(Math.max(1,userPage),pages);
  $("#user-rows").innerHTML = filtered.slice((userPage-1)*pageSize,userPage*pageSize).map(user => '<tr><td data-label="Nombre"><div class="user-name"><span class="avatar" aria-hidden="true">'+escapeHTML(initials(user.name))+'</span><span>'+escapeHTML(user.name)+'</span></div></td><td data-label="Rol">'+escapeHTML(user.role)+'</td><td data-label="Estado"><span class="badge '+(user.active?"":"inactive")+'">'+(user.active?"Activo":"Inactivo")+'</span></td><td data-label="Acciones"><div class="row-actions"><button class="icon-btn" data-edit-user="'+user.id+'" aria-label="Editar '+escapeHTML(user.name)+'" title="Editar usuario">'+icon("edit")+'</button><button class="icon-btn delete" data-delete-user="'+user.id+'" aria-label="Eliminar '+escapeHTML(user.name)+'" title="Eliminar usuario">'+icon("trash")+'</button></div></td></tr>').join("");
  $("#users-empty").hidden = filtered.length !== 0;
  $("#user-pagination").hidden = pages <= 1;
  $("#user-pagination").innerHTML = '<button data-page="'+(userPage-1)+'" aria-label="Página anterior" '+(userPage===1?"disabled":"")+'>‹</button>' +
  Array.from({length:pages},(_,i) => '<button data-page="'+(i+1)+'" aria-label="Página '+(i+1)+'" '+(userPage===i+1?'aria-current="page"':'')+'>'+(i+1)+'</button>').join("") +
  '<button data-page="'+(userPage+1)+'" aria-label="Página siguiente" '+(userPage===pages?"disabled":"")+'>›</button>';
  mountIcons($("#users"));
}
$("#user-search").addEventListener("input", () => { userPage=1; renderUsers(); });
$("#user-pagination").addEventListener("click", event => {
  const button = event.target.closest("[data-page]");
  if (!button || button.disabled) return;
  userPage=Number(button.dataset.page);
  renderUsers();
  $("#user-pagination [aria-current]").focus();
});
function userEditor(id) {
  const user = users.find(item => item.id === id);
  openModal(user?"Editar usuario":"Nuevo usuario", '<form id="user-form" class="form-stack"><label for="edit-name">Nombre</label><input id="edit-name" required maxlength="80" value="'+escapeHTML(user?.name)+'"><label for="edit-role">Rol</label><select id="edit-role">'+["Administración","Profesorado","Alumnado"].map(role => '<option '+(user?.role===role?"selected":"")+'>'+role+'</option>').join("")+'</select><label for="edit-status">Estado</label><select id="edit-status"><option value="true">Activo</option><option value="false" '+(user?.active===false?"selected":"")+'>Inactivo</option></select><div class="modal-footer">'+closeButton+'<button class="btn primary" type="submit">Guardar</button></div></form>');
  $("#user-form").addEventListener("submit", event => {
    event.preventDefault();
    const name=$("#edit-name").value.trim();
    if(!name) { $("#edit-name").setCustomValidity("Introduce un nombre."); $("#edit-name").reportValidity(); return; }
    const updated={id:user?.id??nextUserId++,name,role:$("#edit-role").value,active:$("#edit-status").value==="true"};
    if(user) users=users.map(item=>item.id===id?updated:item); else users.push(updated);
    $("#user-search").value="";
    userPage=user?userPage:Math.ceil(users.length/pageSize);
    renderUsers(); modal.close(); notify(user?"Usuario actualizado.":"Usuario creado.");
  });
  $("#edit-name").addEventListener("input", event => event.target.setCustomValidity(""));
}
$("#add-user").addEventListener("click", () => userEditor());
$("#user-rows").addEventListener("click", event => {
  const edit = event.target.closest("[data-edit-user]"), del=event.target.closest("[data-delete-user]");
  if(edit) userEditor(Number(edit.dataset.editUser));
  if(del) {
    const user = users.find(item=>item.id===Number(del.dataset.deleteUser));
    if(!user) return;
    openModal("Eliminar usuario",'<p>¿Quieres eliminar a <strong>'+escapeHTML(user.name)+'</strong> del listado de demostración?</p><div class="modal-footer">'+closeButton+'<button class="btn danger" id="confirm-delete">Eliminar</button></div>');
    $("#confirm-delete").addEventListener("click", () => { users=users.filter(item=>item.id!==user.id); renderUsers(); modal.close(); notify("Usuario eliminado."); $("#add-user").focus(); });
  }
});

// 4. Calendario mensual (días laborables) y detalle de ausencias.
let calendarYear=2026, calendarMonth=9, selectedDate=null;
const calendarEvents={
  "2026-10-02":[{type:"duty",name:"Guardia",time:"09:00–10:00"}],
  "2026-10-06":[{type:"duty",name:"Guardia",time:"10:00–11:00"},{type:"absence",name:"Laura López",time:"10:00–11:00"}],
  "2026-10-08":[{type:"duty",name:"Guardia",time:"11:00–12:00"}],
  "2026-10-09":[{type:"duty",name:"Guardia",time:"12:00–13:00"}],
  "2026-10-14":[{type:"absence",name:"Carlos García",time:"09:00–10:00"},{type:"duty",name:"Guardia",time:"09:00–10:00"}],
  "2026-10-19":[{type:"duty",name:"Guardia",time:"08:00–09:00"}],
  "2026-10-22":[{type:"absence",name:"Marta Gil",time:"11:00–12:00"}],
  "2026-10-27":[{type:"duty",name:"Guardia",time:"10:00–11:00"}]
};
const dateKey=(y,m,d)=>y+"-"+String(m+1).padStart(2,"0")+"-"+String(d).padStart(2,"0");
const monthFormat=new Intl.DateTimeFormat("es-ES",{month:"long",year:"numeric"});
const dayFormat=new Intl.DateTimeFormat("es-ES",{day:"numeric",month:"long"});
function renderCalendar() {
  const first=new Date(calendarYear,calendarMonth,1), last=new Date(calendarYear,calendarMonth+1,0);
  $("#month-label").textContent=monthFormat.format(first);
  let html=["L","M","X","J","V"].map(day=>'<div class="weekday">'+day+'</div>').join("");
  const start=new Date(first); start.setDate(1-((first.getDay()+6)%7));
  const now=new Date(), nowKey=dateKey(now.getFullYear(),now.getMonth(),now.getDate());
  while(start<=last) {
    for(let i=0;i<5;i++){
      const day=new Date(start); day.setDate(start.getDate()+i);
      if(day.getMonth()!==calendarMonth){html+='<div class="day blank" aria-hidden="true"></div>';continue;}
      const key=dateKey(calendarYear,calendarMonth,day.getDate());
      const events=calendarEvents[key]||[];
      const description=dayFormat.format(day)+(events.length?", "+events.map(item=>item.type==="duty"?"Guardia":"Ausencia").join(", "):"");
      html+='<button class="day '+(key===nowKey?"is-today":"")+'" type="button" data-date="'+key+'" aria-label="'+escapeHTML(description)+'" aria-pressed="'+(key===selectedDate)+'"><span class="day-number">'+day.getDate()+'</span>'+events.map(item=>'<span class="event '+item.type+'">'+(item.type==="duty"?"Guardia":"Ausencia")+'</span>').join("")+'</button>';
    }
    start.setDate(start.getDate()+7);
  }
  $("#calendar-grid").innerHTML=html;
  renderAbsences();
}
function renderAbsences() {
  const prefix=dateKey(calendarYear,calendarMonth,1).slice(0,7);
  const entries=Object.entries(calendarEvents).filter(([date])=>selectedDate?date===selectedDate:date.startsWith(prefix)).flatMap(([date,events])=>events.filter(item=>item.type==="absence").map(item=>({...item,date})));
  $("#absence-date").textContent=selectedDate?dayFormat.format(new Date(selectedDate+"T12:00:00")):"Este mes";
  $("#absence-list").innerHTML=entries.length?entries.map(item=>'<div class="absence-entry"><i class="dot absence-dot" aria-hidden="true"></i><div><strong>'+escapeHTML(item.name)+'</strong><p class="meta">'+escapeHTML(dayFormat.format(new Date(item.date+"T12:00:00")))+'</p><p class="meta">'+escapeHTML(item.time)+'</p></div></div>').join(""):'<p class="meta">No hay ausencias registradas.</p>';
}
$("#calendar-grid").addEventListener("click",event=>{
  const button=event.target.closest("[data-date]");
  if(!button)return;
  selectedDate=selectedDate===button.dataset.date?null:button.dataset.date;
  $("#calendar-grid").querySelectorAll("[data-date]").forEach(day=>day.setAttribute("aria-pressed",String(day.dataset.date===selectedDate)));
  renderAbsences();
});
function stepMonth(delta) {
  const date=new Date(calendarYear,calendarMonth+delta,1);
  calendarYear=date.getFullYear(); calendarMonth=date.getMonth(); selectedDate=null; renderCalendar();
}
$("#prev-month").addEventListener("click",()=>stepMonth(-1));
$("#next-month").addEventListener("click",()=>stepMonth(1));

// 5. Empleo: ofertas ficticias, búsqueda, detalle y creación en memoria.
let jobs=[
  {id:1,title:"Desarrollador/a web",company:"Tecno Aragón",date:"2026-09-28",description:"Desarrollo y mantenimiento de aplicaciones web. Conocimientos de HTML, CSS y JavaScript."},
  {id:2,title:"Técnico/a en sistemas",company:"Servicios Digitales",date:"2026-09-25",description:"Soporte técnico, instalación de equipos y administración de redes."},
  {id:3,title:"Administrativo/a",company:"Gestión Bajo Aragón",date:"2026-09-22",description:"Gestión documental, atención al público y apoyo administrativo."}
];
let nextJobId=4;
const formatDate=date=>new Intl.DateTimeFormat("es-ES",{day:"2-digit",month:"2-digit",year:"numeric"}).format(new Date(date+"T12:00:00"));
function renderJobs(){
  const filtered=jobs.filter(job=>matches($("#job-search").value,job.title,job.company,job.description));
  $("#job-list").innerHTML=filtered.length?filtered.map(job=>'<article class="card job-item"><span class="job-icon">'+icon("briefcase")+'</span><div class="job-info"><h5>'+escapeHTML(job.title)+'</h5><p>'+escapeHTML(job.company)+'</p><p class="meta">Publicado: '+formatDate(job.date)+'</p></div><button class="btn primary small" data-job="'+job.id+'" aria-label="Ver más: '+escapeHTML(job.title)+'">Ver más</button></article>').join(""):'<div class="card empty">No se han encontrado ofertas.</div>';
  mountIcons($("#job-list"));
}
$("#job-search").addEventListener("input",renderJobs);
$("#job-list").addEventListener("click",event=>{
  const button=event.target.closest("[data-job]");
  if(!button)return;
  const job=jobs.find(item=>item.id===Number(button.dataset.job));
  openModal(job.title,'<p><strong>'+escapeHTML(job.company)+'</strong></p><p class="meta">Publicado: '+formatDate(job.date)+'</p><p>'+escapeHTML(job.description)+'</p><div class="modal-footer"><button class="btn primary" data-close-modal>Cerrar</button></div>');
});
$("#add-job").addEventListener("click",()=>{
  openModal("Nueva oferta",'<form id="job-form" class="form-stack"><label for="job-title">Puesto</label><input id="job-title" required maxlength="100"><label for="job-company">Empresa</label><input id="job-company" required maxlength="100"><label for="job-description">Descripción</label><textarea id="job-description" required maxlength="800"></textarea><div class="modal-footer">'+closeButton+'<button class="btn primary" type="submit">Publicar</button></div></form>');
  $("#job-form").addEventListener("submit",event=>{
    event.preventDefault();const title=$("#job-title").value.trim(),company=$("#job-company").value.trim(),description=$("#job-description").value.trim();
    if(!title||!company||!description){notify("Completa todos los campos.");return;}
    const now=new Date();jobs.unshift({id:nextJobId++,title,company,date:dateKey(now.getFullYear(),now.getMonth(),now.getDate()),description});
    $("#job-search").value="";renderJobs();modal.close();notify("Oferta publicada en la demostración.");
  });
});

// 6. Documentos: carpetas, búsqueda y archivos locales durante la sesión.
const folders=[
  {id:"procedimientos",name:"Procedimientos"},
  {id:"calidad",name:"Calidad",nested:true},
  {id:"dio",name:"DIO",nested:true},
  {id:"manual",name:"Manual",nested:true}
];
const files=[
  {id:1,folder:"procedimientos",name:"Manual_Calidad.pdf"},
  {id:2,folder:"procedimientos",name:"Procedimiento_P1.pdf"},
  {id:3,folder:"procedimientos",name:"Procedimiento_C0.pdf"},
  {id:4,folder:"calidad",name:"Politica_Calidad.pdf"},
  {id:5,folder:"dio",name:"Documento_DIO.pdf"},
  {id:6,folder:"manual",name:"Manual_Organizacion.pdf"}
];
let selectedFolder="procedimientos", nextFileId=7;
function renderDocs(){
  $("#folder-tree").innerHTML=folders.map(folder=>'<button class="folder-btn '+(folder.nested?"nested":"")+'" data-folder="'+folder.id+'" '+(folder.id===selectedFolder?'aria-current="true"':'')+'>'+icon("folder")+'<span>'+escapeHTML(folder.name)+'</span></button>').join("");
  $("#folder-title").textContent=folders.find(folder=>folder.id===selectedFolder).name;
  const filtered=files.filter(file=>file.folder===selectedFolder&&matches($("#document-search").value,file.name));
  $("#file-list").innerHTML=filtered.length?filtered.map(file=>'<button class="file-row" data-file="'+file.id+'">'+icon("file")+'<span>'+escapeHTML(file.name)+'</span>'+icon("chevron-right")+'</button>').join(""):'<p class="empty">No se han encontrado documentos.</p>';
  mountIcons($("#documents"));
}
$("#folder-tree").addEventListener("click",event=>{
  const button=event.target.closest("[data-folder]");if(!button)return;
  selectedFolder=button.dataset.folder;$("#document-search").value="";renderDocs();
  $("#folder-tree [aria-current]").focus();
});
$("#document-search").addEventListener("input",renderDocs);
$("#refresh-docs").addEventListener("click",()=>{renderDocs();notify("Listado actualizado.");});
$("#upload-doc").addEventListener("click",()=>$("#file-input").click());
$("#file-input").addEventListener("change",event=>{
  const file=event.target.files[0];if(!file)return;
  files.push({id:nextFileId++,folder:selectedFolder,name:file.name,blob:file});
  event.target.value="";$("#document-search").value="";renderDocs();notify("Documento añadido durante esta sesión.");
});
$("#file-list").addEventListener("click",event=>{
  const button=event.target.closest("[data-file]");if(!button)return;
  const file=files.find(item=>item.id===Number(button.dataset.file));
  openModal(file.name,file.blob?'<p>Archivo local añadido en esta sesión. Puedes volver a descargarlo.</p><div class="modal-footer"><button class="btn secondary" data-close-modal>Cerrar</button><button class="btn primary" id="download-doc">Descargar</button></div>':'<p>Documento de ejemplo. El archivo definitivo deberá conectarse al repositorio documental del centro.</p><div class="modal-footer"><button class="btn primary" data-close-modal>Cerrar</button></div>');
  if(file.blob) $("#download-doc").addEventListener("click",()=>{
    const url=URL.createObjectURL(file.blob),link=document.createElement("a");
    link.href=url;link.download=file.name;link.click();setTimeout(()=>URL.revokeObjectURL(url),1000);
  });
});

// 7. Chat de demostración: respuestas predefinidas, sin IA ni conexión.
function addMessage(text,fromUser){
  const row=document.createElement("div");row.className="message "+(fromUser?"user-message":"bot-message");
  if(!fromUser){const avatar=document.createElement("span");avatar.className="bot-avatar";avatar.dataset.icon="bot";row.append(avatar);mountIcons(row);}
  const bubble=document.createElement("p");bubble.textContent=text;row.append(bubble);
  $("#messages").append(row);$("#messages").scrollTop=$("#messages").scrollHeight;
}
function chatAnswer(question){
  const query=normalize(question);
  if(/guardia|ausencia|horario/.test(query))return "En Horarios y guardias puedes consultar el calendario, seleccionar un día y revisar las ausencias registradas.";
  if(/empleo|trabajo|oferta/.test(query))return "En Bolsa de empleo encontrarás las ofertas de demostración, con su puesto, empresa y detalles.";
  if(/calidad|documento|archivo|carpeta/.test(query))return "En Calidad documental puedes navegar por las carpetas, buscar documentos y añadir un archivo local.";
  if(/usuario|perfil|cuenta/.test(query))return "En Gestión de usuarios puedes buscar, crear, editar o eliminar usuarios de demostración.";
  return "Soy un asistente de demostración, con respuestas predefinidas. Puedes preguntarme por guardias, empleo, usuarios o calidad documental.";
}
function sendChat(question){
  const text=question.trim();if(!text)return;
  addMessage(text,true);addMessage(chatAnswer(text),false);$("#chat-input").value="";$("#chat-input").focus();
}
$("#chat-form").addEventListener("submit",event=>{event.preventDefault();sendChat($("#chat-input").value);});
$$("[data-prompt]").forEach(button=>button.addEventListener("click",()=>sendChat(button.dataset.prompt)));

mountIcons();
renderUsers();
renderCalendar();
renderJobs();
renderDocs();
