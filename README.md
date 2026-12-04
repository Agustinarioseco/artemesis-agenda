# Artemesis Agenda

Herramienta interna de Artemesis Studio para organizar, visualizar y gestionar el contenido de los clientes.

Es una app web estática: un solo `index.html`, sin instalación ni paso de compilación.

## Qué incluye

- Panel con pendientes, próximas publicaciones, revisiones y avisos de entregas
- Marcas con logo propio, manuales y recursos
- Calendario mensual y semanal (se reprograma arrastrando)
- Visualizador de feed de Instagram (grilla de 3 columnas)
- Fichas de contenido con estados, copy, guion y enlaces a Figma
- Tablero de trabajos: branding, flyers, redes, entregas

## Probarla en tu computadora

Abrí `index.html` con doble clic. También podés usar la extensión Live Server de VS Code.

## Dónde se guardan los datos

En esta primera versión, los datos se guardan en el navegador (localStorage). Esto significa que:

- Cada navegador y cada dispositivo tiene sus propios datos.
- La dirección publicada y el archivo abierto desde tu compu guardan datos por separado.
- Si borrás los datos del navegador, se pierden.

El siguiente paso es conectar Notion o una base de datos para centralizar la información.

## Publicar en Cloudflare Pages

1. Entrá a dash.cloudflare.com, sección Workers & Pages, y elegí Create application, luego Pages, luego Connect to Git.
2. Autorizá GitHub y elegí el repositorio `artemesis-agenda`.
3. En la configuración de build:
   - Framework preset: None
   - Build command: dejalo vacío
   - Build output directory: `/`
4. Guardá con Save and Deploy.

Cada vez que hagas un cambio en GitHub, Cloudflare vuelve a publicar la app solo.

## Paleta

- Negro carbón `#24241F`
- Beige `#E9E1D2`
- Oliva `#737957`
- Blanco `#FFFFFF`
