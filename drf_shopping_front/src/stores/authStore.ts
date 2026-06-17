import { create } from 'zustand';
import { persist, createJSONStorage } from 'zustand/middleware';
import type { User } from '../types/user';

interface AuthState {
  token: string | null;
  user: User | null;
  _hydrated: boolean;
  setAuth: (token: string, user?: User) => void;
  logout: () => void;
  setHydrated: () => void;
}

export const useAuthStore = create<AuthState>()(
  persist(
    (set) => ({
      token: null,
      user: null,
      _hydrated: false,
      setAuth: (token, user) => {
        set({ token, user });
      },
      logout: () => {
        set({ token: null, user: null });
      },
      setHydrated: () => {
        set({ _hydrated: true });
      },
    }),
    {
      name: 'auth-storage',
      storage: createJSONStorage(() => localStorage),
      // 只持久化 token 和 user，_hydrated 不写入 localStorage
      partialize: (state) => ({ token: state.token, user: state.user }),
      // 水合完成后触发回调
      onRehydrateStorage: () => (state) => {
        state?.setHydrated();
      },
    }
  )
);
