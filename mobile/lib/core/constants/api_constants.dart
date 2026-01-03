class ApiConstants {
  static const String baseUrl = 'http://localhost:8000/api';
  
  // Auth
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String me = '/auth/me';
  
  // Products
  static const String products = '/products';
  static const String lowStock = '/products/low-stock';
  
  // Inventory
  static const String inventory = '/inventory';
  static const String inventoryAdjust = '/inventory/adjust';
  static const String inventoryHistory = '/inventory/history';
  
  // Transactions
  static const String transactions = '/transactions';
  
  // Dashboard
  static const String dashboardSummary = '/dashboard/summary';
  
  // Reports
  static const String salesReport = '/reports/sales';
}
