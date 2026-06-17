// 购物车相关类型

export interface CartItem {
  id: number;
  user: number;
  product: {
    id: number;
    name: string;
    price: number;
    final_price: number;
    image: string;
  };
  quantity: number;
  selected: boolean;
  subtotal: number;
}

export interface AddToCartRequest {
  product: number;
  quantity: number;
}

// 收藏夹相关类型
export interface Favorite {
  id: number;
  product: {
    id: number;
    name: string;
    price: number;
  };
  created_time: string;
}

export interface ToggleFavoriteRequest {
  product: number;
}

export interface ToggleFavoriteResponse {
  id?: number;
  product?: any;
  detail: string;
  is_favorited: boolean;
}
