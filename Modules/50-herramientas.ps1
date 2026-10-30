# Scripts personales de produccion, multimedia, organizacion.
# --- PRODUCCIÓN ---
function new-project { python "$Drive\Proyectos\biglexj\Scripts\creacion\new_project.py" @args }
function Initialize-ProjectDocs { python "$Drive\Proyectos\biglexj\Scripts\creacion\init_project_docs.py" @args }

# --- Organización ---
function Clonar-Estructura { python "$Drive\Proyectos\biglexj\Scripts\organizacion\clonar_estructura.py" @args }
function Crear-Subcarpetas { python "$Drive\Proyectos\biglexj\Scripts\organizacion\crear_subcarpetas_estandar.py" @args }
function Undo-Org { python "$Drive\Proyectos\biglexj\Scripts\organizacion\undo_organization.py" @args }

# --- Gestión ---
function Renombrar-It { python "$Drive\Proyectos\biglexj\Scripts\gestion\renombrar_archivos_carpetas.py" @args }

# --- Multimedia ---
function SFX-Gen { powershell "$Drive\Proyectos\biglexj\Scripts\multimedia\estructura_sfx.ps1" @args }
function Wav2Flac { python "$Drive\Proyectos\biglexj\Scripts\multimedia\wav_a_flac.py" @args }

# --- Antiguos / Otros ---
function Setup-ScreamingArch { & "$Drive\Proyectos\biglexj\Scripts\Estructure\setup-screaming-architecture.ps1" }

# --- Multimedia Adicional ---
function Extract-Metadata { python "$Drive\Proyectos\biglexj\Scripts\multimedia\extract_metadata_to_json.py" @args }
function Merge-Metadata { python "$Drive\Proyectos\biglexj\Scripts\multimedia\merge_json_metadata.py" @args }
function Sync-Metadata { python "$Drive\Proyectos\biglexj\Scripts\multimedia\sync_json_to_flac.py" @args }

# --- Estructura Proyectos ---
function Crear-Estructura-Python { & "$Drive\Proyectos\biglexj\Scripts\Estructure\crear_estructura.ps1" }
function Crear-Estructura-HTML { & "$Drive\Proyectos\biglexj\Scripts\Estructure\crear_estructura_html.ps1" }
function Crear-Estructura-Backend { & "$Drive\Proyectos\biglexj\Scripts\Estructure\backen.ps1" }

# --- YouTube & Notion ---
function Sync-YoutubeNotion { python "$Drive\Proyectos\biglexj\Scripts\YouTube-Subs\youtube_notion_sync.py" @args }

# --- ALIASES ---

# Compatibilidad con nombres antiguos
