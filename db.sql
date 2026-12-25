-- Тёплый ряд — база данных системы оформления заказов
PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;

CREATE TABLE IF NOT EXISTS category (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS subcategory (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE CASCADE,
    UNIQUE(category_id, name)
);

CREATE TABLE IF NOT EXISTS factory (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS size (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    size TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS role (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS user (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    last_name TEXT NOT NULL,
    first_name TEXT NOT NULL,
    second_name TEXT,
    login TEXT NOT NULL UNIQUE,
    role_id INTEGER NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id)
);

CREATE TABLE IF NOT EXISTS product (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER NOT NULL,
    subcategory_id INTEGER NOT NULL,
    factory_id INTEGER NOT NULL,
    img TEXT,
    name TEXT NOT NULL,
    description TEXT,
    components TEXT,
    price REAL NOT NULL,
    FOREIGN KEY (category_id) REFERENCES category(id),
    FOREIGN KEY (subcategory_id) REFERENCES subcategory(id),
    FOREIGN KEY (factory_id) REFERENCES factory(id),
    UNIQUE(name, factory_id)
);

CREATE TABLE IF NOT EXISTS stock_item (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER NOT NULL,
    size_id INTEGER NOT NULL,
    available_count INTEGER NOT NULL DEFAULT 0 CHECK(available_count >= 0),
    FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE,
    FOREIGN KEY (size_id) REFERENCES size(id),
    UNIQUE(product_id, size_id)
);

CREATE TABLE IF NOT EXISTS "order" (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_date TEXT NOT NULL,
    user_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES user(id)
);

CREATE TABLE IF NOT EXISTS order_item (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    size_id INTEGER NOT NULL,
    count INTEGER NOT NULL CHECK(count > 0),
    price_per_unit REAL NOT NULL,
    FOREIGN KEY (order_id) REFERENCES "order"(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(id),
    FOREIGN KEY (size_id) REFERENCES size(id)
);

-- Categories
INSERT INTO category (name) VALUES ('Детская верхняя одежда');
INSERT INTO category (name) VALUES ('Женская верхняя одежда');
INSERT INTO category (name) VALUES ('Мужская верхняя одежда');

-- Subcategories
INSERT INTO subcategory (category_id, name) VALUES (1, 'Куртки');
INSERT INTO subcategory (category_id, name) VALUES (1, 'Парки');
INSERT INTO subcategory (category_id, name) VALUES (1, 'Плащи');
INSERT INTO subcategory (category_id, name) VALUES (1, 'Пуховики');
INSERT INTO subcategory (category_id, name) VALUES (2, 'Куртки');
INSERT INTO subcategory (category_id, name) VALUES (2, 'Пальто');
INSERT INTO subcategory (category_id, name) VALUES (2, 'Парки');
INSERT INTO subcategory (category_id, name) VALUES (2, 'Плащи');
INSERT INTO subcategory (category_id, name) VALUES (2, 'Пуховики');
INSERT INTO subcategory (category_id, name) VALUES (3, 'Куртки');
INSERT INTO subcategory (category_id, name) VALUES (3, 'Пальто');
INSERT INTO subcategory (category_id, name) VALUES (3, 'Парки');
INSERT INTO subcategory (category_id, name) VALUES (3, 'Плащи');
INSERT INTO subcategory (category_id, name) VALUES (3, 'Пуховики');

-- Factories
INSERT INTO factory (name) VALUES ('Верхний ветер');
INSERT INTO factory (name) VALUES ('Линия облаков');
INSERT INTO factory (name) VALUES ('Рябиновый цех');
INSERT INTO factory (name) VALUES ('Северная нить');
INSERT INTO factory (name) VALUES ('Тканый берег');
INSERT INTO factory (name) VALUES ('Яркий карман');
INSERT INTO factory (name) VALUES ('верхний ветер');

-- Sizes
INSERT INTO size (size) VALUES ('40');
INSERT INTO size (size) VALUES ('42');
INSERT INTO size (size) VALUES ('44');
INSERT INTO size (size) VALUES ('46');
INSERT INTO size (size) VALUES ('48');
INSERT INTO size (size) VALUES ('50');
INSERT INTO size (size) VALUES ('52');
INSERT INTO size (size) VALUES ('54');
INSERT INTO size (size) VALUES ('56');
INSERT INTO size (size) VALUES ('58');
INSERT INTO size (size) VALUES ('60');
INSERT INTO size (size) VALUES ('62');
INSERT INTO size (size) VALUES ('98');
INSERT INTO size (size) VALUES ('104');
INSERT INTO size (size) VALUES ('110');
INSERT INTO size (size) VALUES ('116');
INSERT INTO size (size) VALUES ('122');
INSERT INTO size (size) VALUES ('128');
INSERT INTO size (size) VALUES ('134');
INSERT INTO size (size) VALUES ('140');
INSERT INTO size (size) VALUES ('146');
INSERT INTO size (size) VALUES ('152');
INSERT INTO size (size) VALUES ('158');
INSERT INTO size (size) VALUES ('164');

-- Roles
INSERT INTO role (name) VALUES ('Авторизованный пользователь');
INSERT INTO role (name) VALUES ('Администратор');
INSERT INTO role (name) VALUES ('Менеджер');

-- Users
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Платонова', 'Марина', 'Евгеньевна', 'mplatonova', 2);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Корнеев', 'Арсений', 'Львович', 'akorneev', 2);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Синицына', 'Дарья', 'Андреевна', 'dsinitsyna', 2);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Рогов', 'Павел', 'Денисович', 'progov', 2);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Филатова', 'Кира', 'Сергеевна', 'kfilatova', 3);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Сафронов', 'Ярослав', 'Олегович', 'ysafronov', 3);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Маслова', 'Олеся', 'Викторовна', 'omaslova', 3);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Зорин', 'Денис', 'Аркадьевич', 'dzorin', 3);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Лапшина', 'Арина', 'Ильинична', 'alapshina', 3);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Буров', 'Леонид', 'Игоревич', 'lburov', 3);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Галкина', 'Нина', 'Алексеевна', 'ngalkina', 3);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Елизарова', 'Софья', 'Матвеевна', 'selizarova', 1);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Власов', 'Кирилл', 'Валерьевич', 'kvlasov', 1);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Мельникова', 'Полина', 'Степановна', 'pmelnikova', 1);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Лебедев', 'Роман', 'Григорьевич', 'rlebedev', 1);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Белова', 'Алиса', 'Ильинична', 'abelova', 1);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Юдина', 'Вероника', 'Максимовна', 'vyudina', 1);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Селиванов', 'Михаил', 'Дмитриевич', 'mselivanov', 1);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Барсукова', 'Инга', 'Романовна', 'ibarsukova', 1);
INSERT INTO user (last_name, first_name, second_name, login, role_id) VALUES ('Орехова', 'Алёна', 'Игоревна', 'aorekova', 1);

-- Products
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (1, 2, 9, 4, 'IMG_W01.png', 'Пуховик «Зимний сад»', 'Молочный удлинённый пуховик с высоким воротником и съёмным капюшоном.', 'Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.', 16990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (2, 2, 9, 1, 'IMG_W02.png', 'Пуховик «Тихий снег»', 'Графитовый стёганый пуховик до колена со скрытой двусторонней молнией.', 'Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.', 15490.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (3, 2, 9, 3, 'IMG_W03.png', 'Пуховик «Морошка»', 'Терракотовый укороченный пуховик с объёмным воротником и боковыми карманами.', 'Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.', 13490.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (4, 2, 6, 5, 'IMG_W04.png', 'Пальто «Старая набережная»', 'Песочное двубортное пальто длины миди с лацканами и поясом.', 'Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.', 17990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (5, 2, 6, 2, 'IMG_W05.png', 'Пальто «Синий туман»', 'Пальто василькового цвета прямого кроя с потайной застёжкой.', 'Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.', 14990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (6, 2, 6, 3, 'IMG_W06.png', 'Пальто «Каштан»', 'Шоколадное пальто-халат со спущенным плечом и широким поясом.', 'Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.', 15990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (7, 2, 8, 5, 'IMG_W07.png', 'Тренч «Апрельский ветер»', 'Бежевый тренч с двойным рядом пуговиц, поясом и отлетной кокеткой.', 'Верх: хлопок 65%, полиэстер 35%. Подкладка: полиэстер 100%.', 10990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (8, 2, 8, 2, 'IMG_W08.png', 'Плащ «Мелкий дождь»', 'Серо-голубой плащ с капюшоном и проклеенными швами на плечах.', 'Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.', 8990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (9, 2, 7, 4, 'IMG_W09.png', 'Парка «Сосновый бор»', 'Тёмно-зелёная утеплённая парка с кулиской на талии и клапанами карманов.', 'Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.', 12990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (10, 2, 7, 1, 'IMG_W10.png', 'Парка «Дальний склон»', 'Удлинённая парка лилового цвета с ветрозащитной планкой и трикотажными манжетами.', 'Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.', 13990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (11, 2, 5, 3, 'IMG_W11.png', 'Куртка «Первый иней»', 'Светло-серая стёганая куртка с воротником-стойкой и тонким утеплителем.', 'Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.', 7990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (12, 2, 5, 5, 'IMG_W12.png', 'Куртка «Переулок»', 'Индиговая куртка из плотного хлопка с накладными нагрудными карманами.', 'Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.', 7490.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (13, 2, 5, 2, '', 'Куртка «Белая чайка»', 'Молочная лёгкая куртка с резинкой по низу и карманами на молнии.', 'Верх: полиэстер 100%. Подкладка: полиэстер 100%.', 6490.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (14, 3, 14, 4, 'IMG_M01.png', 'Пуховик «Полярная станция»', 'Чёрный удлинённый пуховик с регулируемым капюшоном и крупными карманами.', 'Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.', 18990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (15, 3, 14, 1, 'IMG_M02.png', 'Пуховик «Тёмный лёд»', 'Тёмно-синий пуховик прямого кроя с высоким воротником и эластичными манжетами.', 'Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.', 16490.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (16, 3, 11, 5, 'IMG_M03.png', 'Пальто «Старый мост»', 'Графитовое однобортное пальто с отложным воротником и шлицей сзади.', 'Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.', 16990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (17, 3, 11, 3, 'IMG_M04.png', 'Пальто «Охра»', 'Короткое двубортное пальто тёплого коричневого цвета с широкими лацканами.', 'Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.', 15490.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (18, 3, 12, 4, 'IMG_M05.png', 'Парка «Таёжный тракт»', 'Оливковая зимняя парка с регулируемой талией и четырьмя карманами.', 'Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.', 14990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (19, 3, 12, 7, 'IMG_M06.png', 'Парка «Дальний рейс»', 'Тёмно-серая утеплённая парка с удлинённой спинкой и съёмным капюшоном.', 'Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.', 14490.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (20, 3, 13, 2, 'IMG_M07.png', 'Плащ «Городской дождь»', 'Тёмно-синий плащ до колена с закрытой молнией и глубоким капюшоном.', 'Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.', 9990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (21, 3, 10, 5, 'IMG_M08.png', 'Куртка «Гавань»', 'Коричневая хлопковая куртка с отложным воротником и внутренним карманом.', 'Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.', 8290.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (22, 3, 10, 1, 'IMG_M09.png', 'Куртка «Встречный ветер»', 'Графитовая лёгкая куртка на молнии со стойкой и регулировкой низа.', 'Верх: полиэстер 100%. Подкладка: полиэстер 100%.', 6990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (23, 1, 4, 6, 'IMG_K01.png', 'Пуховик «Снежный фонарь»', 'Жёлтый пуховик со съёмным капюшоном и светоотражателями на рукавах.', 'Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.', 8490.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (24, 1, 4, 4, 'IMG_K02.png', 'Пуховик «Черничный лёд»', 'Фиолетовый удлинённый пуховик с трикотажными манжетами и высоким воротником.', 'Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.', 8990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (25, 1, 2, 6, 'IMG_K03.png', 'Парка «Лесная тропа»', 'Зелёная утеплённая парка с кулиской и карманами на кнопках.', 'Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.', 7290.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (26, 1, 2, 3, 'IMG_K04.png', 'Парка «Красный клён»', 'Бордовая парка с капюшоном и светоотражающей полосой на спинке.', 'Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.', 7690.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (27, 1, 3, 6, 'IMG_K05.png', 'Дождевик «Лужи»', 'Ярко-синий непромокаемый плащ с капюшоном, кнопками и клапаном на спинке.', 'Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.', 3990.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (28, 1, 3, 2, 'IMG_K06.png', 'Дождевик «Капля»', 'Мятный непромокаемый плащ с удлинённой спинкой и карманами под клапанами.', 'Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.', 4290.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (29, 1, 1, 6, 'IMG_K07.png', 'Куртка «Бумажный змей»', 'Лёгкая двухцветная куртка с бирюзовым верхом, серым низом и капюшоном.', 'Верх: полиэстер 100%. Подкладка: полиэстер 100%.', 4590.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (30, 1, 1, 3, 'IMG_K08.png', 'Куртка «Рыжий ёж»', 'Оранжевая стёганая куртка с тонким утеплителем и молнией до подбородка.', 'Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.', 5590.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (31, 1, 1, 2, '', 'Куртка «Синяя птица»', 'Лёгкая куртка небесно-голубого цвета с эластичными манжетами.', 'Верх: полиэстер 100%. Подкладка: полиэстер 100%.', 4890.0);
INSERT INTO product (id, category_id, subcategory_id, factory_id, img, name, description, components, price) VALUES (32, 3, 12, 4, '', 'Парка «Старый кордон»', '', '', 0);

-- Stock items
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (1, 2, 5);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (1, 3, 8);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (1, 4, 7);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (1, 5, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (2, 3, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (2, 4, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (2, 5, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (3, 1, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (3, 2, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (3, 3, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (4, 2, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (4, 3, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (4, 4, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (5, 3, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (5, 4, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (5, 5, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (6, 4, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (6, 5, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (7, 3, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (7, 4, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (8, 4, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (8, 5, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (9, 3, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (9, 4, 9);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (9, 5, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (9, 6, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (10, 4, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (10, 5, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (10, 6, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (11, 2, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (11, 3, 12);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (11, 4, 8);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (12, 3, 7);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (12, 4, 8);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (12, 5, 5);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (13, 2, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (13, 3, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (13, 4, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (14, 6, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (14, 7, 7);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (14, 8, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (14, 9, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (15, 5, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (15, 6, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (15, 7, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (16, 5, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (16, 6, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (32, 7, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (16, 7, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (17, 6, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (17, 7, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (17, 8, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (18, 6, 7);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (18, 7, 9);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (18, 8, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (19, 9, 5);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (19, 10, 8);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (19, 11, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (20, 5, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (20, 6, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (21, 4, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (21, 5, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (21, 6, 7);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (22, 5, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (19, 12, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (22, 6, 10);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (22, 7, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (23, 14, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (23, 15, 7);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (23, 16, 9);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (23, 17, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (24, 17, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (24, 18, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (24, 19, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (25, 15, 5);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (25, 16, 7);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (25, 17, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (26, 19, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (26, 20, 2);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (27, 13, 4);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (27, 14, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (27, 15, 8);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (28, 18, 5);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (28, 19, 9);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (28, 20, 6);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (29, 16, 5);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (29, 17, 9);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (29, 18, 7);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (30, 21, 3);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (30, 22, 8);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (30, 23, 5);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (31, 22, 0);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (31, 23, 1);
INSERT INTO stock_item (product_id, size_id, available_count) VALUES (31, 24, 2);

-- Orders
INSERT INTO "order" (id, order_date, user_id) VALUES (1001, '2027-03-05', 12);
INSERT INTO "order" (id, order_date, user_id) VALUES (1002, '2027-03-18', 13);
INSERT INTO "order" (id, order_date, user_id) VALUES (1003, '2027-03-31', 14);
INSERT INTO "order" (id, order_date, user_id) VALUES (1004, '2027-04-01', 15);
INSERT INTO "order" (id, order_date, user_id) VALUES (1005, '2027-04-07', 16);
INSERT INTO "order" (id, order_date, user_id) VALUES (1006, '2027-04-14', 17);
INSERT INTO "order" (id, order_date, user_id) VALUES (1007, '2027-04-23', 13);
INSERT INTO "order" (id, order_date, user_id) VALUES (1008, '2027-04-30', 18);
INSERT INTO "order" (id, order_date, user_id) VALUES (1009, '2027-05-01', 19);
INSERT INTO "order" (id, order_date, user_id) VALUES (1010, '2027-05-08', 14);
INSERT INTO "order" (id, order_date, user_id) VALUES (1011, '2027-05-12', 20);

-- Order items
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (1, 1001, 1, 3, 1, 12742.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (2, 1001, 7, 4, 1, 8242.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (3, 1001, 23, 15, 2, 6367.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (4, 1002, 14, 7, 1, 14242.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (5, 1002, 27, 14, 1, 2992.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (6, 1002, 12, 4, 1, 5617.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (7, 1003, 4, 3, 1, 13492.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (8, 1003, 2, 5, 1, 11617.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (9, 1003, 25, 16, 1, 5467.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (10, 1004, 14, 8, 1, 18990.0);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (11, 1004, 16, 6, 1, 12742.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (12, 1004, 24, 18, 1, 6742.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (13, 1005, 5, 4, 1, 11242.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (14, 1005, 11, 3, 2, 5992.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (15, 1005, 28, 19, 1, 3217.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (16, 1005, 5, 8, 1, 11242.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (17, 1006, 8, 4, 1, 6742.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (18, 1006, 27, 15, 1, 3990.0);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (19, 1006, 1, 5, 1, 16990.0);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (20, 1007, 19, 10, 1, 10867.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (21, 1007, 17, 7, 1, 11617.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (22, 1007, 23, 16, 2, 8490.0);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (23, 1007, 23, 16, 2, 8490.0);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (24, 1008, 22, 6, 1, 5242.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (25, 1008, 21, 4, 1, 6217.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (26, 1008, 30, 22, 1, 4192.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (27, 1009, 5, 5, 1, 14990.0);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (28, 1009, 31, 23, 1, 3667.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (29, 1009, 3, 2, 1, 10117.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (30, 1009, 32, 7, 1, 9742.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (31, 1010, 4, 2, 2, 13492.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (32, 1010, 13, 3, 1, 4867.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (33, 1010, 25, 15, 1, 5467.5);
INSERT INTO order_item (id, order_id, product_id, size_id, count, price_per_unit) VALUES (34, 1011, 29, 17, 1, 3442.5);

COMMIT;
