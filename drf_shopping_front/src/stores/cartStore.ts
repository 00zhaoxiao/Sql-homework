import { create } from 'zustand';
import type { CartItem } from '../types/cart';

interface CartState {
  items: CartItem[];
  selectedIds: number[];
  setCartItems: (items: CartItem[]) => void;
  toggleSelect: (id: number) => void;
  selectAll: (selected: boolean) => void;
  clearSelected: () => void;
  getTotalAmount: () => number;
}

export const useCartStore = create<CartState>((set, get) => ({
  items: [],
  selectedIds: [],
  setCartItems: (items) => set({ items }),
  toggleSelect: (id) => {
    const { selectedIds } = get();
    const newSelectedIds = selectedIds.includes(id)
      ? selectedIds.filter((item) => item !== id)
      : [...selectedIds, id];
    set({ selectedIds: newSelectedIds });
  },
  selectAll: (selected) => {
    const { items } = get();
    set({ selectedIds: selected ? items.map((item) => item.id) : [] });
  },
  clearSelected: () => set({ selectedIds: [] }),
  getTotalAmount: () => {
    const { items, selectedIds } = get();
    return items
      .filter((item) => selectedIds.includes(item.id))
      .reduce((sum, item) => sum + parseFloat(item.subtotal as any || 0), 0);
  },
}));
