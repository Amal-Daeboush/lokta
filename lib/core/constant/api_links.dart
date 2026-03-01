import 'const_data.dart';

class ApiLinks {
  static const String server = "https://lokta.sy/api//api";

  // ================================= Images ================================== //
  static const String imagesStatic = "http://lokta.sy/api/";
  // ================================= Auth ================================== //
  static const String register = "$server/register";
  static const String login = "$server/login";
  static const String forgetpassword = "$server/forget-password";
  static const String resetpassword = "$server/reset-password";
  // ================================= category ================================== //
  static const String category = "$server/subcategories-with-products";
    static const String categoryhome = "$server/categories/get_all";
  static const String getCategory = "$server/subcategories";
    static const String getSubCategoryByCat = "$server/categories/get_sub_category_by_category";
  // ================================= brand ================================== //
  static const String getbrands = "$server/brands/by_sub_category";

  // ================================= offers ================================== //
  static const String getPayment = "$server/paymentways/get_all";
  // ================================= payment ================================== //
  static const String getOffers = "$server/offers/fillter";
  // ================================= product ================================== //
  static const String product = "$server/products/subcategories";
  static const String addProduct = "$server/products";
  static const String getMyProduct = "$server/my-products";
  // ================================= user ================================== //
  static const String changePassword = "$server/user/change-password";
  static const String updateProfile = "$server/user";
  static const String postImage = "$server/upload";
  // ================================= chat ================================== //
  static const String sendMessage = "$server/SendTo";
  static const String getConversation = "$server/getConversation";
  static const String getConversations = "$server/getInteractedUsers";
  static const String new_chat = "$server/possible-chat-user";

  Map<String, String> getHeader() {
    Map<String, String> mainHeader = {'Accept': 'application/json'};

    return mainHeader;
  }

  Map<String, String> getHeaderWithToken() {
    Map<String, String> mainHeader = {
      'Accept': 'application/json',
      "Authorization": "Bearer ${ConstData.token}",
    };
    return mainHeader;
  }
}
