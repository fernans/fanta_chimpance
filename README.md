# Fanta Zero — El Polígrafo (Flash / Adobe AIR)

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

An interactive "polygraph" kiosk experience for the Fanta Zero campaign. The ActionScript 3 / Adobe AIR application plays a sequence of video clips, asks the visitor to answer true/false questions and picks the matching reaction clip, resetting automatically after three minutes of inactivity. The repository includes the AS3 source, the Flash authoring file, the published SWF, AIR descriptors, video renditions, 3ds Max scenes and textures.

For security reasons, some parts of the project may have been edited or removed. Signing material, device identifiers and files over 100 MB are not stored here; see **Large assets** and **Excluded material** below.

## Requirements / How to run

- ActionScript 3 with Adobe Flash Professional/Animate to edit `dev/fanta.fla`, or Flash Player 11 or later to run the published `dev/fanta.swf`.
- Adobe AIR 4.0 SDK/runtime for `dev/fanta-app.xml` (`dev/win_fanta-app.xml` targets AIR 2.6). `dev/fanta.app/` is the packaged AIR build with its bundled Adobe AIR runtime; `dev/fanta.app/fanta.exe` is the Windows launcher.
- GreenSock TweenLite (`dev/greensock.swc`), imported as `com.greensock.TweenLite` by `dev/Fanta.as`.
- Entry point: `dev/Fanta.as` (class `Fanta extends MovieClip`), driven by the MovieClip frames in `dev/fanta.fla`. The clip paths referenced in the code (for example `media/intro.mp4`, `media/vv1.mp4`) must sit in a `media/` folder next to the SWF; sources are in `dev/media/`, `rendersFinales2/` and `dev/fanta.app/media/`.
- Autodesk 3ds Max 2010 or a compatible tool to open the `.max` scenes in `anims/`, `docs/`, `toRender/` and `to_diego_2010/`.
- Windows for the packaged build; the iPad/iOS artifacts are kept as historical reference only. Third-party notices (Adobe AIR / WebKit LGPL) are preserved as found.

## Large assets

> **Large files / multimedia assets**: files larger than 100 MB are not stored in this repository due to size. Download `fanta_chimpance-assets.zip` from the **Releases** tab and extract it into the project root, preserving the folder structure.

The archive contains `dev/media/wetransfer-2071e8.zip`, `rendersFinales2/wetransfer-2071e8.zip` and `guion/Fanta_Zero_Demo_Intro_y_Mono.mov`. The 330 MB signed `dev/fanta.ipa` is deliberately not published because it embeds an iOS provisioning profile.

## Excluded material

> The following files are intentionally excluded from the repository and from the assets archive: `dev/CertDeveloper.p12` (developer certificate / private key), `dev/FantaTodos.mobileprovision` and `dev/FantaTestiPadt27.mobileprovision` (iOS signing profiles), `dev/fanta.app/META-INF/signatures.xml` (AIR package signature with an embedded X.509 certificate), `dev/fanta.ipa` and `dev/test.ipa` (signed app bundles embedding a provisioning profile), and `docs/UDID_test.txt` / `docs/UDID_todos.txt` (device UDIDs, i.e. device serial identifiers).

## Disclaimer

The software is provided "as is", without warranty of any kind. No liability is accepted for any errors or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

## License

This repository is licensed under Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0). See `LICENSE`.

---

# Fanta Zero — El Polígrafo (Flash / Adobe AIR)

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Una experiencia interactiva de "polígrafo" para la campaña Fanta Zero. La aplicación en ActionScript 3 / Adobe AIR reproduce una secuencia de vídeos, pregunta al visitante si las respuestas son verdaderas o falsas, elige el clip de reacción correspondiente y se reinicia automáticamente tras tres minutos de inactividad. El repositorio incluye el código AS3, el archivo de autoría de Flash, el SWF publicado, los descriptores AIR, las copias de vídeo, las escenas de 3ds Max y las texturas.

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas. El material de firma, los identificadores de dispositivo y los archivos de más de 100 MB no se almacenan aquí; consulta **Archivos grandes** y **Material excluido** más abajo.

## Requisitos / Cómo ejecutar

- ActionScript 3 con Adobe Flash Professional/Animate para editar `dev/fanta.fla`, o Flash Player 11 o posterior para ejecutar el `dev/fanta.swf` publicado.
- Adobe AIR 4.0 SDK/runtime para `dev/fanta-app.xml` (`dev/win_fanta-app.xml` apunta a AIR 2.6). `dev/fanta.app/` es la compilación AIR empaquetada con su runtime de Adobe AIR incluido; `dev/fanta.app/fanta.exe` es el ejecutable de Windows.
- GreenSock TweenLite (`dev/greensock.swc`), importado como `com.greensock.TweenLite` por `dev/Fanta.as`.
- Punto de entrada: `dev/Fanta.as` (clase `Fanta extends MovieClip`), controlado por los fotogramas del MovieClip en `dev/fanta.fla`. Las rutas de vídeo usadas en el código (p. ej. `media/intro.mp4`, `media/vv1.mp4`) deben estar en una carpeta `media/` junto al SWF; las fuentes están en `dev/media/`, `rendersFinales2/` y `dev/fanta.app/media/`.
- Autodesk 3ds Max 2010 o una herramienta compatible para abrir las escenas `.max` en `anims/`, `docs/`, `toRender/` y `to_diego_2010/`.
- Windows para la compilación empaquetada; los artefactos de iPad/iOS se conservan solo como referencia histórica. Los avisos de terceros (Adobe AIR / LGPL de WebKit) se mantienen tal cual.

## Archivos grandes

> **Archivos grandes / recursos multimedia**: los archivos de más de 100 MB no se incluyen en este repositorio por su tamaño. Descarga `fanta_chimpance-assets.zip` desde la pestaña **Releases** y extráelo en la raíz del proyecto, manteniendo la estructura de carpetas.

El archivo contiene `dev/media/wetransfer-2071e8.zip`, `rendersFinales2/wetransfer-2071e8.zip` y `guion/Fanta_Zero_Demo_Intro_y_Mono.mov`. El `dev/fanta.ipa` firmado (330 MB) no se publica deliberadamente porque incorpora un perfil de aprovisionamiento de iOS.

## Material excluido

> Los siguientes archivos se excluyen expresamente del repositorio y del archivo de recursos: `dev/CertDeveloper.p12` (certificado de desarrollador / clave privada), `dev/FantaTodos.mobileprovision` y `dev/FantaTestiPadt27.mobileprovision` (perfiles de firma de iOS), `dev/fanta.app/META-INF/signatures.xml` (firma del paquete AIR con un certificado X.509 incrustado), `dev/fanta.ipa` y `dev/test.ipa` (paquetes firmados que incorporan un perfil de aprovisionamiento), y `docs/UDID_test.txt` / `docs/UDID_todos.txt` (UDID de dispositivos, es decir, identificadores de serie de dispositivo).

## Aviso

El software se proporciona «tal cual», sin ningún tipo de garantía. No se acepta responsabilidad alguna por los errores o daños que puedan producir como consecuencia de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).

## Licencia

Este repositorio se publica con licencia Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0). Consulta el archivo `LICENSE`.
