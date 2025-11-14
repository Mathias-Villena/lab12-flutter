import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MyApp());
}

/* ============================================
                APP ROOT
============================================ */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'Productos App',
      home: LoginPage(),
    );
  }
}

/* ============================================
              PALETA DE COLORES
============================================ */

class AppColors {
  static const Color blueLight = Color(0xFFD8EFFF); // fondo
  static const Color blueSoft = Color(0xFFB4DAF7); // degradado
  static const Color blueAccent = Color(0xFF3D8BFF); // botón
  static const Color blueChip = Color(0xFF8BBEE8);

  static const Color textPrimary = Color(0xFF1C2834);
  static const Color textSecondary = Color(0xFF5A6B7D);
  static const Color textPlaceholder = Color(0xFF9AADBF);
}

/* ============================================
              MODELO DE PRODUCTO
============================================ */

class Product {
  final String name;
  final double price;
  final String category;
  final int stock;

  Product({
    required this.name,
    required this.price,
    required this.category,
    required this.stock,
  });
}

// Lista global de productos
final List<Product> products = [];

/* ============================================
                  LOGIN PAGE
============================================ */

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  void _doLogin() async {
    setState(() => loading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => loading = false);

    Navigator.pushReplacement(
      context,
      CupertinoPageRoute(builder: (_) => const MenuPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.blueLight,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.blueLight, AppColors.blueSoft],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                const Text(
                  "LOGIN",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.4,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Ingresa para gestionar tus productos",
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 26),
                Expanded(
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      constraints: const BoxConstraints(maxWidth: 420),
                      decoration: BoxDecoration(
                        color: CupertinoColors.white.withOpacity(0.94),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color:
                                CupertinoColors.black.withOpacity(0.12),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.blueChip.withOpacity(0.22),
                            ),
                            child: const Icon(
                              CupertinoIcons.cube_box_fill,
                              size: 32,
                              color: AppColors.blueAccent,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Productos App",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "Control simple y rápido de productos.",
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 18),
                          _loginInput(
                            controller: emailCtrl,
                            placeholder: "Email",
                            icon: CupertinoIcons.envelope,
                          ),
                          const SizedBox(height: 12),
                          _loginInput(
                            controller: passCtrl,
                            placeholder: "Password",
                            icon: CupertinoIcons.lock,
                            obscure: true,
                          ),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            child: CupertinoButton.filled(
                              borderRadius: BorderRadius.circular(18),
                              onPressed: loading ? null : _doLogin,
                              child: loading
                                  ? const CupertinoActivityIndicator()
                                  : const Text("Ingresar"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    "Demo · Flutter + Cupertino",
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary.withOpacity(0.7),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginInput({
    required TextEditingController controller,
    required String placeholder,
    required IconData icon,
    bool obscure = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey6,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Icon(icon, color: AppColors.textSecondary, size: 20),
          const SizedBox(width: 6),
          Expanded(
            child: CupertinoTextField(
              controller: controller,
              obscureText: obscure,
              placeholder: placeholder,
              decoration: const BoxDecoration(
                color: CupertinoColors.transparent,
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

/* ============================================
                  MENU PAGE
============================================ */

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.blueLight,
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Menú",
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _HeaderUser(),
              const SizedBox(height: 18),
              const SectionTitle(text: "Opciones"),
              const SizedBox(height: 10),
              MenuCard(
                icon: CupertinoIcons.cube_box_fill,
                title: "Listado de productos",
                subtitle: "Ver todos los productos registrados",
                onTap: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(
                      builder: (_) => const ProductsListPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              MenuCard(
                icon: CupertinoIcons.add_circled_solid,
                title: "Registrar producto",
                subtitle: "Agregar un nuevo producto",
                onTap: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(
                      builder: (_) => const ProductFormPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              MenuCard(
                icon: CupertinoIcons.person_crop_circle_fill,
                title: "Perfil",
                subtitle: "Datos básicos del usuario",
                onTap: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(
                      builder: (_) => const ProfilePage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              MenuCard(
                icon: CupertinoIcons.gear_solid,
                title: "Configuración",
                subtitle: "Preferencias de la app",
                onTap: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(
                      builder: (_) => const SettingsPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              MenuCard(
                icon: CupertinoIcons.info_circle_fill,
                title: "Acerca de",
                subtitle: "Información de la aplicación",
                onTap: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(
                      builder: (_) => const AboutPage(),
                    ),
                  );
                },
              ),
              const Spacer(),
              Center(
                child: CupertinoButton(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 6),
                  child: const Text(
                    "Cerrar sesión",
                    style: TextStyle(color: CupertinoColors.systemRed),
                  ),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      CupertinoPageRoute(
                          builder: (_) => const LoginPage()),
                      (route) => false,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* HEADER DE USUARIO */

class _HeaderUser extends StatelessWidget {
  const _HeaderUser();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.blueChip.withOpacity(0.22),
            ),
            child: const Icon(
              CupertinoIcons.cube_box_fill,
              size: 24,
              color: AppColors.blueAccent,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Bienvenido, Mathias 👋",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Gestión básica de productos (demo)",
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* TÍTULO DE SECCIÓN */

class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      ),
    );
  }
}

/* CARD PARA OPCIONES DEL MENÚ */

class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const MenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: CupertinoColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.blueChip.withOpacity(0.2),
              ),
              child: Icon(
                icon,
                size: 22,
                color: AppColors.blueAccent,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              CupertinoIcons.chevron_right,
              size: 18,
              color: CupertinoColors.systemGrey,
            ),
          ],
        ),
      ),
    );
  }
}

/* ============================================
            LISTADO DE PRODUCTOS
============================================ */

class ProductsListPage extends StatelessWidget {
  const ProductsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.blueLight,
      navigationBar: const CupertinoNavigationBar(
        previousPageTitle: "Menú",
        middle: Text(
          "Productos",
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
      child: SafeArea(
        child: products.isEmpty
            ? const _EmptyProducts()
            : ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                itemCount: products.length,
                itemBuilder: (_, i) => ProductCard(product: products[i]),
              ),
      ),
    );
  }
}

class _EmptyProducts extends StatelessWidget {
  const _EmptyProducts();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            CupertinoIcons.cube_box,
            size: 40,
            color: AppColors.textSecondary.withOpacity(0.7),
          ),
          const SizedBox(height: 8),
          Text(
            "Aún no hay productos registrados",
            style: TextStyle(
              color: AppColors.textSecondary.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Ve a \"Registrar producto\" para crear uno.",
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

/* CARD REDONDA PARA PRODUCTO */

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.blueChip.withOpacity(0.2),
            ),
            child: const Icon(
              CupertinoIcons.cube_box,
              size: 22,
              color: AppColors.blueAccent,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  product.category,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "S/ ${product.price.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "Stock: ${product.stock}",
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/* ============================================
   REGISTRO DE PRODUCTOS (CON ANIMACIÓN)
============================================ */

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController priceCtrl = TextEditingController();
  final TextEditingController categoryCtrl = TextEditingController();
  final TextEditingController stockCtrl = TextEditingController();

  late AnimationController _animCtrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      duration: const Duration(milliseconds: 450),
      vsync: this,
    );
    _fade = CurvedAnimation(
      parent: _animCtrl,
      curve: Curves.easeOut,
    );
    _slide = Tween(begin: const Offset(0, 0.05), end: Offset.zero).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic),
    );
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    nameCtrl.dispose();
    priceCtrl.dispose();
    categoryCtrl.dispose();
    stockCtrl.dispose();
    super.dispose();
  }

  Widget _field(
    TextEditingController ctrl,
    String placeholder, {
    TextInputType type = TextInputType.text,
  }) {
    return CupertinoTextField(
      controller: ctrl,
      placeholder: placeholder,
      keyboardType: type,
      placeholderStyle: const TextStyle(
        color: AppColors.textPlaceholder,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: CupertinoColors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFB7C9E2),
          width: 0.9,
        ),
      ),
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 15,
      ),
    );
  }

  void _showError(String msg) {
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text("Datos inválidos"),
        content: Text(msg),
        actions: [
          CupertinoDialogAction(
            child: const Text("OK"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _save() {
    final name = nameCtrl.text.trim();
    final priceText = priceCtrl.text.trim().replaceAll(",", ".");
    final category = categoryCtrl.text.trim();
    final stockText = stockCtrl.text.trim();

    if (name.isEmpty ||
        priceText.isEmpty ||
        category.isEmpty ||
        stockText.isEmpty) {
      _showError("Completa todos los campos.");
      return;
    }

    final price = double.tryParse(priceText);
    final stock = int.tryParse(stockText);

    if (price == null || price <= 0) {
      _showError("Ingresa un precio válido.");
      return;
    }
    if (stock == null || stock < 0) {
      _showError("Ingresa un stock válido.");
      return;
    }

    products.add(
      Product(
        name: name,
        price: price,
        category: category,
        stock: stock,
      ),
    );

    showCupertinoDialog(
      context: context,
      builder: (_) => const CupertinoAlertDialog(
        title: Text("¡Registro exitoso!"),
        content: Text("El producto se guardó correctamente."),
        actions: [
          CupertinoDialogAction(
            child: Text("OK"),
          ),
        ],
      ),
    );

    Future.delayed(const Duration(milliseconds: 350), () {
      Navigator.pop(context); // cierra dialog
      Navigator.pop(context); // vuelve atrás
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.blueLight,
      navigationBar: const CupertinoNavigationBar(
        previousPageTitle: "Menú",
        middle: Text(
          "Registrar producto",
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
      child: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: SlideTransition(
            position: _slide,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle(text: "Datos del producto"),
                  const SizedBox(height: 14),
                  _field(nameCtrl, "Nombre del producto"),
                  const SizedBox(height: 12),
                  _field(
                    priceCtrl,
                    "Precio (ej: 49.90)",
                    type: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _field(
                    categoryCtrl,
                    "Categoría (ej: Ropa, Accesorios)",
                  ),
                  const SizedBox(height: 12),
                  _field(
                    stockCtrl,
                    "Stock (unidades)",
                    type: TextInputType.number,
                  ),
                  const SizedBox(height: 26),
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.blueAccent.withOpacity(0.18),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: CupertinoButton(
                        borderRadius: BorderRadius.circular(18),
                        color: AppColors.blueAccent,
                        onPressed: _save,
                        child: const Text(
                          "Guardar",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: CupertinoColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ============================================
                 PROFILE PAGE
============================================ */

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.blueLight,
      navigationBar: const CupertinoNavigationBar(
        previousPageTitle: "Menú",
        middle: Text(
          "Perfil",
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: CupertinoColors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: CupertinoColors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  CupertinoIcons.person_crop_circle_fill,
                  size: 56,
                  color: AppColors.blueAccent,
                ),
                SizedBox(height: 8),
                Text(
                  "Mathias Villena",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Estudiante de Diseño y Desarrollo de Software\n5to ciclo",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ============================================
                SETTINGS PAGE
============================================ */

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifications = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.blueLight,
      navigationBar: const CupertinoNavigationBar(
        previousPageTitle: "Menú",
        middle: Text(
          "Configuración",
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
          children: [
            const SectionTitle(text: "Preferencias"),
            const SizedBox(height: 10),
            _tile(
              icon: CupertinoIcons.bell_solid,
              title: "Notificaciones",
              value: notifications,
              onChanged: (v) => setState(() => notifications = v),
            ),
            const SizedBox(height: 8),
            _tile(
              icon: CupertinoIcons.moon_fill,
              title: "Modo oscuro (solo demo visual)",
              value: darkMode,
              onChanged: (v) => setState(() => darkMode = v),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.blueAccent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          CupertinoSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

/* ============================================
                  ABOUT PAGE
============================================ */

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.blueLight,
      navigationBar: const CupertinoNavigationBar(
        previousPageTitle: "Menú",
        middle: Text(
          "Acerca de",
          style: TextStyle(color: AppColors.textPrimary),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionTitle(text: "Información"),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color:
                          CupertinoColors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Productos App (Demo)",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Aplicación de ejemplo con Flutter y widgets Cupertino. Sirve para demostrar un flujo simple de login, menú, registro y listado de productos.",
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Pensada para cursos como Aplicaciones Móviles Multiplataforma, enfocándose en diseño tipo iOS.",
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


