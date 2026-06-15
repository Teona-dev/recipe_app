# Recipe App

Flutter-приложение для публикации рецептов и кулинарных постов.
Учебный проект по дисциплине Flutter.

## Описание

Приложение позволяет:

- просматривать рецепты из внешнего API;
- публиковать собственные рецепты;
- добавлять фотографии блюд;
- редактировать профиль пользователя;
- сохранять данные локально;
- хранить посты в Firebase Firestore.

## Технологии

- Flutter
- flutter_bloc
- HTTP
- SharedPreferences
- Firebase Firestore
- Image Picker
- JSON Serialization / Deserialization
- Material Design 3

## Выполненные требования

- Bloc архитектура
- HTTP запросы к Spoonacular API
- Локальное сохранение данных (SharedPreferences)
- Firebase Firestore
- Работа с фотографиями пользователя
- Нижняя навигационная панель
- Дополнительные экраны
- Модальные окна
- Сериализация и десериализация JSON
- Собственная иконка приложения

## Запуск

flutter pub get

flutter run

## Структура проекта

lib/

├── blocs/

├── models/

├── screens/

├── services/

└── main.dart

## Использование Firebase

Посты пользователей сохраняются в Firebase Firestore и отображаются в ленте в режиме реального времени.

## Использование API

Рецепты загружаются через HTTP из Spoonacular API.
При отсутствии API-ключа используются тестовые данные.
