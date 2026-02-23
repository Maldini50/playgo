# Roblox Points Reward Starter (Arabic)

هذا المشروع يعطيك بداية سريعة للعبة Roblox بنظام نقاط ومكافآت **داخل اللعبة** (Coins/Items/Boosts) بدون أي توزيع مباشر لـ Robux.

## ماذا يحتوي
- `roblox/ServerScriptService/Leaderstats.server.lua`: إنشاء نقاط اللاعب (Points + Coins).
- `roblox/Workspace/CoinPickup.server.lua`: جزء (Part) يزيد النقاط عند لمسه.
- `roblox/ServerScriptService/RewardService.server.lua`: تحويل النقاط إلى Coins عند بلوغ عتبات.
- `roblox/ReplicatedStorage/Remotes/BuyItem.remote.txt`: شرح RemoteEvent للشراء.
- `roblox/ServerScriptService/ShopHandler.server.lua`: معالجة شراء عناصر داخل اللعبة باستخدام Coins.

## طريقة التركيب في Roblox Studio
1. افتح لعبتك في Roblox Studio.
2. أنشئ Script داخل `ServerScriptService` وانسخ محتوى:
   - `Leaderstats.server.lua`
   - `RewardService.server.lua`
   - `ShopHandler.server.lua`
3. أنشئ Part داخل Workspace باسم `CoinPart` ثم أضف داخله Script وانسخ `CoinPickup.server.lua`.
4. أنشئ `RemoteEvent` داخل `ReplicatedStorage` باسم `BuyItem`.
5. أضف LocalScript لواجهة المتجر يستدعي `BuyItem:FireServer("SpeedBoost")` مثلًا.

## ملاحظات مهمة
- هذا النظام لا يعطي Robux مباشرة للاعب.
- أي “مكافأة Robux تلقائية مقابل النقاط” غير مدعومة رسميًا بهذا الشكل.
- استخدم دائمًا أنظمة Roblox الرسمية إذا أردت بناء اقتصاد قانوني داخل اللعبة.
