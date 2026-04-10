import 'package:flutter/material.dart';

void main() {
  runApp(const PetTrackerApp());
}

class PetTrackerApp extends StatelessWidget {
  const PetTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '寵物定位器',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

// 主頁面 - 底部導航
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MapScreen(),
    const GameScreen(),
    const CommunityScreen(),
    const ShopScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.map), label: '定位'),
          BottomNavigationBarItem(icon: Icon(Icons.games), label: '遊戲'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: '社區'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: '商城'),
        ],
      ),
    );
  }
}

// 1. 定位頁面
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('寵物定位'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          // 模擬地圖背景
          Container(
            color: Colors.grey[200],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 100, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text('地圖區域', style: TextStyle(color: Colors.grey[600])),
                  const SizedBox(height: 8),
                  Text('寵物位置: 澳門氹仔', style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            ),
          ),
          // 寵物位置標記
          Positioned(
            top: 200,
            left: 200,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.pets, color: Colors.white, size: 30),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('小白', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ],
            ),
          ),
          // 底部信息卡
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Card(
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.orange,
                          child: Icon(Icons.pets, color: Colors.white, size: 30),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('小白', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                              Text('最後更新: 剛剛', style: TextStyle(color: Colors.grey[600])),
                              Text('電量: 85%', style: TextStyle(color: Colors.grey[600])),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.green[100],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text('安全', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildActionButton(Icons.navigation, '導航', Colors.blue),
                        _buildActionButton(Icons.volume_up, '播放聲音', Colors.orange, () {
                          _showPlaySoundDialog(context);
                        }),
                        _buildActionButton(Icons.fence, '圍欄', Colors.green),
                        _buildActionButton(Icons.history, '軌跡', Colors.purple),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color, [VoidCallback? onPressed]) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(icon, color: color),
            onPressed: onPressed,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  void _showPlaySoundDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('播放聲音'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('硬件將播放您錄製的聲音來吸引寵物：'),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.mic, color: Colors.orange[700]),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text('錄音功能（需要硬件支持）'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.volume_up, color: Colors.blue[700]),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text('播放錄音'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '注意：此功能需要硬件設備支持揚聲器',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('關閉'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // TODO: 實際播放聲音功能
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('播放'),
            ),
          ],
        );
      },
    );
  }
}

// 2. 遊戲頁面
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with SingleTickerProviderStateMixin {
  late AnimationController _petAnimationController;
  bool _isPetHappy = true;
  String _petMood = '開心';
  
  // 寵物裝扮
  String _petAvatar = '🐕';
  String _petAccessory = '';
  String _petOutfit = '';
  
  // 用戶數據
  int _coins = 1280;
  
  // 已擁有的物品
  List<String> _ownedAvatars = ['🐕'];
  List<String> _ownedAccessories = [''];
  List<String> _ownedOutfits = [''];
  
  // 可用的裝扮選項（帶價格）
  final List<Map<String, dynamic>> _avatars = [
    {'emoji': '🐕', 'name': '小白', 'price': 0, 'owned': true},
    {'emoji': '🐩', 'name': '貴賓', 'price': 100, 'owned': false},
    {'emoji': '🐕‍🦺', 'name': '導盲犬', 'price': 150, 'owned': false},
    {'emoji': '🦮', 'name': '哈士奇', 'price': 200, 'owned': false},
    {'emoji': '🐕‍🦺', 'name': '金毛', 'price': 180, 'owned': false},
    {'emoji': '🐕', 'name': '柯基', 'price': 220, 'owned': false},
  ];
  
  final List<Map<String, dynamic>> _accessories = [
    {'emoji': '', 'name': '無', 'price': 0, 'owned': true},
    {'emoji': '🎀', 'name': '蝴蝶結', 'price': 50, 'owned': false},
    {'emoji': '🎩', 'name': '禮帽', 'price': 80, 'owned': false},
    {'emoji': '👑', 'name': '皇冠', 'price': 150, 'owned': false},
    {'emoji': '🕶️', 'name': '墨鏡', 'price': 60, 'owned': false},
    {'emoji': '🌸', 'name': '花朵', 'price': 40, 'owned': false},
    {'emoji': '🎀', 'name': '紅領巾', 'price': 30, 'owned': false},
    {'emoji': '👒', 'name': '草帽', 'price': 70, 'owned': false},
  ];
  
  final List<Map<String, dynamic>> _outfits = [
    {'emoji': '', 'name': '無', 'price': 0, 'owned': true},
    {'emoji': '🧣', 'name': '圍巾', 'price': 60, 'owned': false},
    {'emoji': '🎽', 'name': '運動服', 'price': 100, 'owned': false},
    {'emoji': '👔', 'name': '領帶', 'price': 80, 'owned': false},
    {'emoji': '🦺', 'name': '背心', 'price': 90, 'owned': false},
    {'emoji': '🧥', 'name': '外套', 'price': 120, 'owned': false},
    {'emoji': '👕', 'name': 'T恤', 'price': 50, 'owned': false},
  ];

  @override
  void initState() {
    super.initState();
    _petAnimationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _petAnimationController.dispose();
    super.dispose();
  }

  void _interactWithPet() {
    setState(() {
      _isPetHappy = !_isPetHappy;
      _petMood = _isPetHappy ? '超開心！' : '興奮！';
    });
    
    // 顯示互動提示
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('小白${_petMood} ❤️'),
        duration: const Duration(seconds: 1),
        backgroundColor: Colors.orange,
      ),
    );
  }
  
  void _showDressUpDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.8,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple[700]!, Colors.blue[600]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  // 頂部標題 + 幣數
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.shopping_bag, color: Colors.white, size: 20),
                              SizedBox(width: 8),
                              Text(
                                '瀏覽商品',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.amber,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.currency_bitcoin, size: 18, color: Colors.white),
                              const SizedBox(width: 4),
                              Text(
                                '$_coins',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 分類標籤
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildCategoryTab(Icons.pets, '寵物', 0, setModalState),
                        _buildCategoryTab(Icons.face, '表情', 1, setModalState),
                        _buildCategoryTab(Icons.checkroom, '衣服', 2, setModalState),
                        _buildCategoryTab(Icons.emoji_emotions, '配飾', 3, setModalState),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // 商品區域
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 分類標題
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.yellow, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                _selectedCategory == 0 ? '可愛寵物' :
                                _selectedCategory == 1 ? '表情動作' :
                                _selectedCategory == 2 ? '時尚衣服' : '精緻配飾',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // 商品列表
                          Expanded(
                            child: _selectedCategory == 0 ? _buildGameShopGrid(_avatars, 'avatar', setModalState) :
                                   _selectedCategory == 1 ? _buildGameShopGrid(_accessories, 'accessory', setModalState) :
                                   _selectedCategory == 2 ? _buildGameShopGrid(_outfits, 'outfit', setModalState) :
                                   _buildGameShopGrid(_accessories, 'accessory', setModalState),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // 底部按鈕
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close, color: Colors.white),
                          label: const Text('返回', style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red[400],
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            // 試穿/購買邏輯
                          },
                          icon: const Icon(Icons.shopping_cart, color: Colors.white),
                          label: const Text('購買', style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
  
  int _selectedCategory = 0;
  
  Widget _buildCategoryTab(IconData icon, String label, int index, StateSetter setModalState) {
    final isSelected = _selectedCategory == index;
    return GestureDetector(
      onTap: () {
        setModalState(() {
          _selectedCategory = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: isSelected ? Colors.purple[700] : Colors.white),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.purple[700] : Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  void _buyItem(Map<String, dynamic> item, String type, StateSetter setModalState) {
    if (_coins >= item['price']) {
      setState(() {
        _coins -= item['price'] as int;
        item['owned'] = true;
        if (type == 'avatar') {
          _ownedAvatars.add(item['emoji'] as String);
          _petAvatar = item['emoji'] as String;
        } else if (type == 'accessory') {
          _ownedAccessories.add(item['emoji'] as String);
          _petAccessory = item['emoji'] as String;
        } else {
          _ownedOutfits.add(item['emoji'] as String);
          _petOutfit = item['emoji'] as String;
        }
      });
      setModalState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('購買成功！🎉'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 1),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('寵物幣不足 😢'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }
  
  void _equipItem(String emoji, String type, StateSetter setModalState) {
    setState(() {
      if (type == 'avatar') {
        _petAvatar = emoji;
      } else if (type == 'accessory') {
        _petAccessory = emoji;
      } else {
        _petOutfit = emoji;
      }
    });
    setModalState(() {});
  }
  
  Widget _buildGameShopGrid(List<Map<String, dynamic>> items, String type, StateSetter setModalState) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isOwned = item['owned'] as bool;
        final isSelected = type == 'avatar' 
            ? _petAvatar == item['emoji']
            : type == 'accessory'
                ? _petAccessory == item['emoji']
                : _petOutfit == item['emoji'];
        
        return GestureDetector(
          onTap: () {
            if (isOwned) {
              _equipItem(item['emoji'] as String, type, setModalState);
            } else {
              _buyItem(item, type, setModalState);
            }
          },
          child: Container(
            width: 100,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue[400] : Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: isSelected 
                  ? Border.all(color: Colors.yellow, width: 3)
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 已擁有標記
                if (isOwned && !isSelected)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    margin: const EdgeInsets.only(bottom: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '已擁有',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                if (isSelected)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    margin: const EdgeInsets.only(bottom: 4),
                    decoration: BoxDecoration(
                      color: Colors.yellow,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '使用中',
                      style: TextStyle(
                        color: Colors.purple[800],
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                Text(
                  (item['emoji'] as String).isEmpty ? '❌' : item['emoji'] as String,
                  style: const TextStyle(fontSize: 36),
                ),
                const SizedBox(height: 4),
                Text(
                  item['name'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    color: isSelected ? Colors.white : Colors.white.withOpacity(0.8),
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                if (!isOwned)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _coins >= (item['price'] as int) ? Colors.amber : Colors.grey[600],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.currency_bitcoin, size: 12, color: Colors.white),
                        const SizedBox(width: 2),
                        Text(
                          '${item['price']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Text(
                    '點擊裝備',
                    style: TextStyle(
                      color: Colors.green[300],
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('遛狗遊戲'),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // AI 虛擬寵物夥伴
            GestureDetector(
              onTap: _interactWithPet,
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.orange[100]!, Colors.pink[50]!],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.auto_awesome, size: 16, color: Colors.orange[700]),
                                const SizedBox(width: 4),
                                Text(
                                  'AI 寵物夥伴',
                                  style: TextStyle(
                                    color: Colors.orange[700],
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // 虛擬寵物形象
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedBuilder(
                            animation: _petAnimationController,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _petAnimationController.value * -8),
                                child: Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.orange.withOpacity(0.3),
                                        blurRadius: 20,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        // 配飾
                                        if (_petAccessory.isNotEmpty)
                                          Text(_petAccessory, style: const TextStyle(fontSize: 24)),
                                        // 寵物
                                        Text(_petAvatar, style: const TextStyle(fontSize: 50)),
                                        // 衣服
                                        if (_petOutfit.isNotEmpty)
                                          Text(_petOutfit, style: const TextStyle(fontSize: 24)),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          // 換裝按鈕
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: GestureDetector(
                              onTap: _showDressUpDialog,
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 5,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.checkroom,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '小白',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange[800],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '心情: $_petMood',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildPetStat(Icons.favorite, '親密度', '85%', Colors.red),
                          const SizedBox(width: 24),
                          _buildPetStat(Icons.bolt, '活力', '92%', Colors.yellow[700]!),
                          const SizedBox(width: 24),
                          _buildPetStat(Icons.star, '等級', 'Lv.5', Colors.amber),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '點擊寵物互動 👆',
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: _showDressUpDialog,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.pink[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.checkroom, size: 14, color: Colors.pink[700]),
                                  const SizedBox(width: 4),
                                  Text(
                                    '換裝',
                                    style: TextStyle(
                                      color: Colors.pink[700],
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 今日數據 + 寵物幣餘額
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: Colors.orange[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.currency_bitcoin, color: Colors.orange[700], size: 28),
                              const SizedBox(width: 8),
                              const Text('寵物幣', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('$_coins', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.orange)),
                          Text('今日 +50', style: TextStyle(color: Colors.green[600], fontSize: 14)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // 步數等數據
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem('步數', '3,245', Icons.directions_walk),
                    _buildStatItem('距離', '2.1 km', Icons.map),
                    _buildStatItem('時間', '35 分鐘', Icons.timer),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 今日任務
            const Text('今日任務', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildTaskItem('遛狗30分鐘', '已完成', 1.0, Colors.green, '+50'),
                    const SizedBox(height: 12),
                    _buildTaskItem('探索3個新地點', '進行中 1/3', 0.33, Colors.orange, '+20'),
                    const SizedBox(height: 12),
                    _buildTaskItem('與5個寵物相遇', '進行中 2/5', 0.4, Colors.blue, '+10'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // 成就系統
            const Text('我的成就', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAchievement('🏃', '散步達人', '連續7天'),
                _buildAchievement('🗺️', '探索家', '10個地點'),
                _buildAchievement('🤝', '社交王', '5個寵友'),
              ],
            ),
            const SizedBox(height: 16),
            // 排行榜
            Card(
              child: Column(
                children: [
                  const ListTile(
                    title: Text('本週排行榜', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    trailing: Text('查看全部', style: TextStyle(color: Colors.orange)),
                  ),
                  _buildRankItem(1, '小明', '25.6km', '🥇', Colors.amber),
                  _buildRankItem(2, '阿華', '22.3km', '🥈', Colors.grey),
                  _buildRankItem(3, '你', '18.5km', '🥉', Colors.brown),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Colors.orange),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildTaskItem(String title, String status, double progress, Color color, String reward) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.amber[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.currency_bitcoin, size: 14, color: Colors.amber[700]),
                        const SizedBox(width: 2),
                        Text(reward, style: TextStyle(color: Colors.amber[700], fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ],
    );
  }

  Widget _buildAchievement(String emoji, String title, String desc) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 40)),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(desc, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
      ],
    );
  }

  Widget _buildRankItem(int rank, String name, String distance, String medal, Color color) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.2),
        child: Text('$rank', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
      ),
      title: Text(name),
      subtitle: Text('走了 $distance'),
      trailing: Text(medal, style: const TextStyle(fontSize: 24)),
    );
  }

  Widget _buildPetStat(IconData icon, String label, String value, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

// 3. 社區頁面
class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('寵物社區'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add_box), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          // 附近寵友
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('附近寵友', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildNearbyPet('小白', '🐕', '50m'),
                      _buildNearbyPet('咪咪', '🐈', '120m'),
                      _buildNearbyPet('豆豆', '🐕', '200m'),
                      _buildNearbyPet('球球', '🐈', '350m'),
                      _buildNearbyPet('花花', '🐕', '500m'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          // 動態列表
          _buildPost(
            '小明',
            'assets/pet1.jpg',
            '今天帶小白去公園玩，遇到好多朋友！大家都玩得很開心 🎉 #遛狗日記 #寵物社交',
            '2小時前',
            23,
            5,
          ),
          _buildPost(
            '阿華',
            'assets/pet2.jpg',
            '咪咪終於學會握手了，太開心了！訓練了一個月，終於有成果 🐱 #貓咪訓練 #成就感',
            '5小時前',
            56,
            12,
          ),
          _buildPost(
            '小紅',
            'assets/pet3.jpg',
            '推薦這個定位器，真的太好用了！昨天狗狗差點走失，還好有它 🙏 #寵物安全 #推薦',
            '1天前',
            128,
            23,
          ),
        ],
      ),
    );
  }

  Widget _buildNearbyPet(String name, String emoji, String distance) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.orange[100],
            child: Text(emoji, style: const TextStyle(fontSize: 30)),
          ),
          const SizedBox(height: 4),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(distance, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildPost(String author, String image, String content, String time, int likes, int comments) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(child: Icon(Icons.person)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(author, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(time, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
              ],
            ),
            const SizedBox(height: 12),
            Text(content),
            const SizedBox(height: 12),
            Container(
              height: 200,
              color: Colors.grey[200],
              child: const Center(child: Icon(Icons.image, size: 50, color: Colors.grey)),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.favorite, color: Colors.red[300], size: 20),
                const SizedBox(width: 4),
                Text('$likes'),
                const SizedBox(width: 16),
                Icon(Icons.comment, color: Colors.grey[600], size: 20),
                const SizedBox(width: 4),
                Text('$comments'),
                const Spacer(),
                Icon(Icons.share, color: Colors.grey[600], size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// 4. 商城頁面
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('寵物商城'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.shopping_cart), onPressed: () {}),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        childAspectRatio: 0.7,
        children: [
          _buildProductItem('GPS定位器', '¥199', '定位精準，續航7天', Colors.blue),
          _buildProductItem('智能項圈', '¥99', '防水設計，舒適佩戴', Colors.orange),
          _buildProductItem('寵物零食大禮包', '¥59', '健康美味，訓練必備', Colors.green),
          _buildProductItem('反光遛狗繩', '¥49', '夜間安全，長度可調', Colors.purple),
          _buildProductItem('自動餵食器', '¥299', '定時定量，遠程控制', Colors.teal),
          _buildProductItem('寵物背包', '¥129', '透氣舒適，外出必備', Colors.pink),
        ],
      ),
    );
  }

  Widget _buildProductItem(String name, String price, String desc, Color color) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              color: color.withOpacity(0.1),
              child: Center(
                child: Icon(Icons.shopping_bag, size: 60, color: color),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(desc, style: TextStyle(color: Colors.grey[600], fontSize: 12), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(price, style: TextStyle(color: Colors.orange[700], fontSize: 18, fontWeight: FontWeight.bold)),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        child: const Text('購買'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
