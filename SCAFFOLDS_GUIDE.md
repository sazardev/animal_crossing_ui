# 🏗️ ACUI Scaffolds - Guía Completa

## ✨ ¿Qué son los Scaffolds?

Los **ACUIScaffolds** son plantillas de pantalla predefinidas que te permiten crear interfaces completas con solo unas líneas de código. ¡Como los planos que Tom Nook te da para construir tu casa! 🏠

## 🎨 Tipos de Scaffolds Disponibles

### 1. 📱 **Simple** - Lo Básico y Limpio

Layout simple con contenido scrolleable y app bar opcional.

**Cuándo usar:**
- Pantallas de bienvenida
- Páginas de información
- Vistas simples con contenido vertical

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.simple,
  title: '¡Mi Pantalla!',
  child: Column(
    children: [
      ACUICard(child: Text('Contenido aquí')),
      ACUIButton(
        onPressed: () {},
        child: Text('¡Acción!'),
      ),
    ],
  ),
)
```

**Características:**
- ✅ Responsive automático
- ✅ Padding configurable
- ✅ App bar opcional
- ✅ Scroll automático

---

### 2. 🗂️ **WithDrawer** - Navegación Lateral

Layout con drawer (menú lateral) deslizable.

**Cuándo usar:**
- Apps con muchas secciones
- Navegación principal
- Menús de configuración complejos

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.withDrawer,
  title: 'Mi App',
  drawer: ACUIDrawer(
    sections: [
      ACUIDrawerSection(
        title: 'Menú',
        items: [
          ACUIDrawerItem(
            title: 'Inicio',
            leading: Text('🏠', style: TextStyle(fontSize: 20)),
            onTap: () {},
          ),
          ACUIDrawerItem(
            title: 'Perfil',
            leading: Text('👤', style: TextStyle(fontSize: 20)),
            onTap: () {},
          ),
        ],
      ),
    ],
  ),
  children: [
    ACUICard(child: Text('Contenido principal')),
  ],
)
```

**Características:**
- ✅ Drawer animado
- ✅ Overlay oscuro automático
- ✅ Callback de estado del drawer
- ✅ Ancho del drawer configurable

---

### 3. 📊 **Dashboard** - Grid de Widgets

Layout tipo dashboard con grid de tarjetas.

**Cuándo usar:**
- Pantallas de resumen
- Métricas y estadísticas
- Colecciones de widgets

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.dashboard,
  title: 'Dashboard',
  dashboardColumns: 3, // Auto-ajustable
  dashboardSpacing: 16,
  children: [
    ACUICard(
      child: Column(
        children: [
          Text('💰', style: TextStyle(fontSize: 40)),
          Text('Bayas: 50,000'),
        ],
      ),
    ),
    ACUICard(
      child: Column(
        children: [
          Text('⭐', style: TextStyle(fontSize: 40)),
          Text('Rating: 5★'),
        ],
      ),
    ),
    // Más widgets...
  ],
)
```

**Responsive:**
- 📱 **Móvil**: 2 columnas
- 📲 **Tablet**: 3 columnas
- 🖥️ **Desktop**: 4 columnas

**Características:**
- ✅ Grid responsive automático
- ✅ Espaciado configurable
- ✅ Columnas personalizables

---

### 4. 📝 **Form** - Formularios Centrados

Layout centrado perfecto para formularios.

**Cuándo usar:**
- Login/Registro
- Formularios de contacto
- Edición de perfil
- Cualquier entrada de datos

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.form,
  title: 'Registro',
  formMaxWidth: 500,
  children: [
    ACUITextField(
      controller: nameController,
      placeholder: 'Nombre completo',
    ),
    SizedBox(height: 16),
    ACUITextField(
      controller: emailController,
      placeholder: 'Email',
    ),
    SizedBox(height: 16),
    ACUITextField(
      controller: passwordController,
      placeholder: 'Contraseña',
      obscureText: true,
    ),
    SizedBox(height: 24),
    ACUIButton(
      onPressed: () {},
      child: Text('Registrarse'),
    ),
  ],
)
```

**Características:**
- ✅ Centrado automático
- ✅ Ancho máximo configurable
- ✅ Card container incluido
- ✅ Scroll si el contenido es largo

---

### 5. 📋 **List** - Listas Completas

Layout optimizado para listas scrolleables.

**Cuándo usar:**
- Listas de items
- Mensajes
- Historial
- Catálogos

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.list,
  title: 'Mis Items',
  children: List.generate(50, (index) {
    return ACUIListTile(
      leading: Text('🎁', style: TextStyle(fontSize: 24)),
      title: 'Item ${index + 1}',
      subtitle: 'Descripción del item',
      trailing: Text('→', style: TextStyle(fontSize: 20)),
      onTap: () {},
    );
  }),
)
```

**Características:**
- ✅ Separadores automáticos
- ✅ Scroll optimizado
- ✅ Soporte para listas largas

---

### 6. 🎮 **Split** - Dos Columnas

Layout con sidebar y contenido principal (ideal para desktop).

**Cuándo usar:**
- Apps de desktop
- Pantallas de configuración con categorías
- Interfaces tipo "maestro-detalle"

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.split,
  title: 'Configuración',
  sidebarWidth: 300,
  sidebarContent: Column(
    children: [
      ACUICard(child: Text('General')),
      ACUICard(child: Text('Cuenta')),
      ACUICard(child: Text('Privacidad')),
    ],
  ),
  children: [
    ACUICard(
      child: Text('Contenido de la sección seleccionada'),
    ),
  ],
)
```

**Responsive:**
- 📱 **Móvil**: Solo contenido principal
- 🖥️ **Desktop/Tablet**: Sidebar + Contenido

**Características:**
- ✅ Sidebar de ancho fijo
- ✅ Responsive automático
- ✅ Oculta sidebar en móvil

---

### 7. 🖼️ **Gallery** - Grid de Imágenes

Layout tipo galería para imágenes o items visuales.

**Cuándo usar:**
- Galerías de fotos
- Catálogos de productos
- Colecciones de items

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.gallery,
  title: 'Galería',
  galleryColumns: 4,
  gallerySpacing: 8,
  galleryAspectRatio: 1.0,
  children: List.generate(50, (index) {
    return ACUICard(
      child: Center(
        child: Text('🖼️', style: TextStyle(fontSize: 40)),
      ),
    );
  }),
)
```

**Responsive:**
- 📱 **Móvil**: 3 columnas
- 📲 **Tablet**: 4 columnas
- 🖥️ **Desktop**: 5 columnas

**Características:**
- ✅ Aspect ratio configurable
- ✅ Espaciado personalizable
- ✅ Grid optimizado

---

### 8. 💬 **Chat** - Interfaz de Chat

Layout estilo aplicación de mensajería.

**Cuándo usar:**
- Apps de chat
- Mensajería
- Comentarios
- Soporte en vivo

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.chat,
  title: 'Chat con Isabelle',
  chatInputBuilder: () => Container(
    padding: EdgeInsets.all(16),
    child: Row(
      children: [
        Expanded(
          child: ACUITextField(
            controller: messageController,
            placeholder: 'Mensaje...',
          ),
        ),
        SizedBox(width: 8),
        ACUIButton(
          onPressed: sendMessage,
          child: Text('Enviar'),
        ),
      ],
    ),
  ),
  children: [
    ChatBubble(text: '¡Hola!', isMe: true),
    ChatBubble(text: '¡Hola! ¿Cómo estás?', isMe: false),
  ],
)
```

**Características:**
- ✅ Lista inversa (nuevos al final)
- ✅ Input builder personalizable
- ✅ Header opcional
- ✅ Auto-scroll

---

### 9. 📰 **Feed** - Redes Sociales

Layout tipo feed de redes sociales.

**Cuándo usar:**
- Feeds sociales
- Noticias
- Actualizaciones
- Timelines

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.feed,
  title: 'Feed',
  feedLoadMoreCallback: () async {
    // Cargar más posts
    await loadMorePosts();
  },
  children: [
    PostCard(author: 'Tom Nook', content: '¡Nueva tienda!'),
    PostCard(author: 'Isabelle', content: 'Buen día a todos'),
    PostCard(author: 'K.K. Slider', content: '🎸 Nuevo concierto'),
  ],
)
```

**Características:**
- ✅ Load more automático
- ✅ Separadores entre posts
- ✅ Optimizado para listas largas

---

### 10. ⚙️ **Settings** - Configuración

Layout para páginas de configuración con secciones.

**Cuándo usar:**
- Pantallas de ajustes
- Preferencias
- Configuración de app

**Ejemplo:**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.settings,
  title: 'Configuración',
  children: [
    ACUISection(
      title: 'General',
      content: Column(
        children: [
          ACUIListTile(
            title: 'Notificaciones',
            trailing: ACUISwitch(value: true, onChanged: (v) {}),
          ),
          ACUIListTile(
            title: 'Sonido',
            trailing: ACUISwitch(value: false, onChanged: (v) {}),
          ),
        ],
      ),
    ),
    ACUISection(
      title: 'Cuenta',
      content: Column(
        children: [
          ACUIListTile(title: 'Editar perfil', onTap: () {}),
          ACUIListTile(title: 'Cambiar contraseña', onTap: () {}),
        ],
      ),
    ),
  ],
)
```

**Características:**
- ✅ Secciones agrupadas
- ✅ Espaciado consistente
- ✅ Scroll automático

---

## 🎨 Personalización Global

Todas las propiedades comunes disponibles para todos los scaffolds:

```dart
ACUIScaffold(
  type: ACUIScaffoldType.simple,
  
  // App Bar
  title: 'Mi Pantalla',
  showAppBar: true,
  centerTitle: true,
  leading: BackButton(),
  actions: [
    IconButton(...),
  ],
  
  // Contenido
  child: ..., // Widget único
  children: [...], // Lista de widgets
  
  // Estilo
  backgroundColor: Colors.blue,
  padding: EdgeInsets.all(24),
  
  // Navegación
  drawer: ACUIDrawer(...),
  bottomNavigationBar: ACUIBottomNavigationBar(...),
  floatingActionButton: ACUIButton(...),
  
  // Callbacks
  onDrawerChanged: (isOpen) {
    print('Drawer: $isOpen');
  },
)
```

---

## 🚀 Tips de Uso

### 1. **Combina con otros componentes ACUI**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.dashboard,
  children: [
    ACUIBellCounter(amount: 50000),
    ACUIStarRating(rating: 5),
    ACUIProgressTracker(current: 10, total: 20),
  ],
)
```

### 2. **Responsive automático**
No te preocupes por el tamaño de pantalla, los scaffolds se adaptan:
- Dashboard ajusta columnas
- Gallery ajusta grid
- Split oculta sidebar en móvil
- Form limita ancho máximo

### 3. **Usa con navegación**
```dart
// Navegar a un scaffold
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ACUIScaffold(
      type: ACUIScaffoldType.form,
      title: 'Nuevo Item',
      children: [...],
    ),
  ),
);
```

### 4. **Extiende con custom builders**
```dart
ACUIScaffold(
  type: ACUIScaffoldType.chat,
  chatInputBuilder: () => MyCustomChatInput(),
  chatHeaderBuilder: () => MyCustomHeader(),
  children: messages,
)
```

---

## ✨ Ejemplos Completos

### App de E-Commerce
```dart
ACUIScaffold(
  type: ACUIScaffoldType.gallery,
  title: 'Tienda de Nook',
  galleryColumns: 3,
  children: products.map((product) {
    return ACUICatalogCard(
      name: product.name,
      price: product.price,
      onTap: () => viewProduct(product),
    );
  }).toList(),
)
```

### App de Redes Sociales
```dart
ACUIScaffold(
  type: ACUIScaffoldType.feed,
  title: 'IslandBook',
  feedLoadMoreCallback: loadMorePosts,
  children: posts.map((post) {
    return ACUICard(
      child: Column(
        children: [
          UserHeader(post.author),
          Text(post.content),
          PostActions(post),
        ],
      ),
    );
  }).toList(),
)
```

### App de Productividad
```dart
ACUIScaffold(
  type: ACUIScaffoldType.split,
  title: 'Task Manager',
  sidebarWidth: 250,
  sidebarContent: ProjectList(),
  children: [
    TaskList(project: selectedProject),
  ],
)
```

---

## 🎉 ¡Listo para Construir!

Con ACUIScaffolds puedes crear pantallas completas en minutos. ¡Como Tom Nook dice: "Construir tu app nunca fue tan fácil!" 🦝✨

**¿Necesitas ayuda?**
- Revisa los ejemplos en `example/lib/pages/scaffolds_page.dart`
- Experimenta con diferentes tipos
- Combina scaffolds con otros componentes ACUI

¡Happy coding! 🏝️🎮
