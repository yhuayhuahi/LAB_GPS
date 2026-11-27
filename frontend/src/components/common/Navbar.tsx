import React, { useEffect, useState } from 'react';
import { useAuth } from '../../context/AuthContext';
import { api } from '../../services/api';
import {
  BookOpen,
  Building2,
  ClipboardList,
  Layers,
  LogOut,
  Menu,
  Receipt,
  ShoppingCart,
  Truck,
  UserCircle,
  X
} from 'lucide-react';
import { NotificationBell } from './NotificationBell';

export type NavTab = 'branches' | 'products' | 'inventory' | 'consignments' | 'replenishments' | 'liquidations' | 'sales';

interface NavbarProps {
  currentTab: NavTab;
  onSelectTab: (tab: NavTab) => void;
  onOpenReplenishment: (requestId: string | null) => void;
}

interface NavItemConfig {
  id: NavTab;
  label: string;
  icon: React.FC<{ className?: string }>;
  badgeCount?: number;
}

export const Navbar: React.FC<NavbarProps> = ({ currentTab, onSelectTab, onOpenReplenishment }) => {
  const { user, logout } = useAuth();
  const [criticalCount, setCriticalCount] = useState<number>(0);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);

  useEffect(() => {
    api.inventory
      .getCriticalAlerts()
      .then((alerts) => setCriticalCount(alerts.length))
      .catch(() => {});
  }, [currentTab]);

  const handleSelectTab = (tab: NavTab) => {
    onSelectTab(tab);
    setMobileMenuOpen(false);
  };

  const getRoleBadge = (role?: string) => {
    switch (role) {
      case 'ADMIN':
        return (
          <span className="bg-purple-100 text-purple-800 text-xs px-2.5 py-0.5 rounded-full font-semibold border border-purple-200">
            Administrador
          </span>
        );
      case 'LOGISTICS':
        return (
          <span className="bg-blue-100 text-blue-800 text-xs px-2.5 py-0.5 rounded-full font-semibold border border-blue-200">
            Logística
          </span>
        );
      case 'DISTRIBUTOR':
        return (
          <span className="bg-emerald-100 text-emerald-800 text-xs px-2.5 py-0.5 rounded-full font-semibold border border-emerald-200">
            Distribuidor
          </span>
        );
      default:
        return null;
    }
  };

  const isManagement = user?.role === 'ADMIN' || user?.role === 'LOGISTICS';

  const navItems: NavItemConfig[] = isManagement
    ? [
        { id: 'branches', label: 'Distribuidoras', icon: Building2 },
        { id: 'products', label: 'Catálogo', icon: BookOpen },
        { id: 'inventory', label: 'Inventario', icon: Layers, badgeCount: criticalCount },
        { id: 'consignments', label: 'Despachos', icon: Truck },
        { id: 'replenishments', label: 'Reposición', icon: ClipboardList },
        { id: 'liquidations', label: 'Liquidaciones', icon: Receipt }
      ]
    : [
        { id: 'sales', label: 'Vender', icon: ShoppingCart },
        { id: 'inventory', label: 'Inventario', icon: Layers, badgeCount: criticalCount },
        { id: 'consignments', label: 'Despachos', icon: Truck },
        { id: 'replenishments', label: 'Reposición', icon: ClipboardList }
      ];

  return (
    <header className="bg-white border-b-2 border-slate-200 shadow-xs sticky top-0 z-40">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex justify-between h-16 items-center gap-3">
          {/* Logo y Marca */}
          <div className="flex items-center gap-3 shrink-0">
            <div className="w-10 h-10 rounded-xl bg-indigo-600 flex items-center justify-center text-white font-bold text-xl shadow-sm">
              Q
            </div>
            <div>
              <h1 className="text-lg font-bold text-slate-900 tracking-tight leading-none">Editorial QSY</h1>
              <p className="text-xs text-slate-500 font-medium">Gestión Comercial & Stock</p>
            </div>
          </div>

          {/* Navegación central escritorio */}
          <nav className="hidden lg:flex items-center space-x-1 xl:space-x-2">
            {navItems.map((item) => {
              const Icon = item.icon;
              const isActive = currentTab === item.id;
              return (
                <button
                  key={item.id}
                  onClick={() => handleSelectTab(item.id)}
                  className={`relative flex items-center gap-1.5 px-3 py-2 rounded-lg text-sm font-medium transition-all cursor-pointer ${
                    isActive
                      ? 'bg-indigo-50 text-indigo-700 font-semibold'
                      : 'text-slate-600 hover:text-slate-900 hover:bg-slate-50'
                  }`}
                >
                  <Icon className="w-4 h-4 shrink-0" />
                  <span>{item.label}</span>
                  {item.badgeCount && item.badgeCount > 0 ? (
                    <span
                      title={`${item.badgeCount} alertas de stock crítico activas`}
                      className="bg-rose-500 text-white text-2xs px-1.5 py-0.5 rounded-full font-bold ml-1 animate-pulse"
                    >
                      {item.badgeCount}
                    </span>
                  ) : null}
                </button>
              );
            })}
          </nav>

          {/* Acciones derecha: Notificaciones + Perfil/Logout (Desktop) + Menú Hamburguesa (Móvil/Tablet) */}
          <div className="flex items-center gap-2 sm:gap-3">
            <NotificationBell onOpenReplenishment={onOpenReplenishment} />

            <div className="hidden lg:flex items-center gap-3">
              <div className="flex flex-col items-end">
                <span className="text-sm font-semibold text-slate-800 leading-tight">{user?.full_name}</span>
                <div className="mt-0.5">{getRoleBadge(user?.role)}</div>
              </div>
              <button
                onClick={logout}
                title="Cerrar sesión"
                className="p-2 text-slate-500 hover:text-rose-600 hover:bg-rose-50 rounded-lg transition-colors cursor-pointer"
              >
                <LogOut className="w-5 h-5" />
              </button>
            </div>

            <button
              type="button"
              onClick={() => setMobileMenuOpen((prev) => !prev)}
              aria-label={mobileMenuOpen ? 'Cerrar menú de navegación' : 'Abrir menú de navegación'}
              aria-expanded={mobileMenuOpen}
              className="flex lg:hidden items-center justify-center p-2 rounded-lg border border-slate-200 text-slate-700 hover:bg-slate-100 hover:text-slate-900 transition-colors cursor-pointer"
            >
              {mobileMenuOpen ? <X className="w-6 h-6" /> : <Menu className="w-6 h-6" />}
            </button>
          </div>
        </div>
      </div>

      {/* Menú desplegable flotante móvil / tablet */}
      {mobileMenuOpen && (
        <>
          {/* Overlay para cerrar al tocar fuera sin desplazar el contenido */}
          <div
            className="fixed inset-0 top-16 bg-slate-900/20 backdrop-blur-[1px] z-40 lg:hidden"
            onClick={() => setMobileMenuOpen(false)}
            aria-hidden="true"
          />
          <div className="lg:hidden absolute top-full left-0 right-0 z-50 border-t-2 border-b-2 border-slate-300 bg-white shadow-2xl">
            <nav className="px-4 py-3 space-y-1">
              {navItems.map((item) => {
                const Icon = item.icon;
                const isActive = currentTab === item.id;
                return (
                  <button
                    key={item.id}
                    onClick={() => handleSelectTab(item.id)}
                    className={`w-full flex items-center justify-between px-3.5 py-2.5 rounded-xl text-sm font-medium transition-all cursor-pointer ${
                      isActive
                        ? 'bg-indigo-50 text-indigo-700 font-semibold border border-indigo-200'
                        : 'text-slate-700 hover:text-slate-900 hover:bg-slate-50'
                    }`}
                  >
                    <span className="flex items-center gap-3">
                      <Icon className="w-5 h-5 shrink-0" />
                      <span>{item.label}</span>
                    </span>
                    {item.badgeCount && item.badgeCount > 0 ? (
                      <span className="bg-rose-500 text-white text-2xs px-2 py-0.5 rounded-full font-bold">
                        {item.badgeCount}
                      </span>
                    ) : null}
                  </button>
                );
              })}
            </nav>

            {/* Bloque de usuario y cierre de sesión */}
            <div className="border-t-2 border-slate-200 bg-slate-50 px-4 py-3 flex items-center justify-between gap-3">
              <div className="flex items-center gap-3 min-w-0">
                <UserCircle className="w-9 h-9 text-slate-500 shrink-0" />
                <div className="min-w-0">
                  <p className="text-sm font-semibold text-slate-900 truncate">{user?.full_name}</p>
                  <div className="flex flex-wrap items-center gap-1.5 mt-0.5">
                    {getRoleBadge(user?.role)}
                    {user?.branch_name && (
                      <span className="text-xs text-slate-500 truncate">{user.branch_name}</span>
                    )}
                  </div>
                </div>
              </div>

              <button
                type="button"
                onClick={() => {
                  setMobileMenuOpen(false);
                  logout();
                }}
                className="flex items-center gap-1.5 px-3 py-2 rounded-lg text-sm font-semibold text-rose-600 bg-rose-50 hover:bg-rose-100 border border-rose-200 transition-colors cursor-pointer shrink-0"
              >
                <LogOut className="w-4 h-4" />
                <span>Salir</span>
              </button>
            </div>
          </div>
        </>
      )}
    </header>
  );
};
