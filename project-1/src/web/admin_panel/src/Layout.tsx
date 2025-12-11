import { Outlet, Link, useLocation } from 'react-router-dom';
import { LayoutDashboard, Users, Car, DollarSign } from 'lucide-react';

export default function Layout() {
    const location = useLocation();
    
    const isActive = (path: string) => location.pathname === path ? 'nav-link active' : 'nav-link';

    return (
        <div className="layout">
            <aside className="sidebar">
                <h2>RideShare Admin</h2>
                <nav style={{ marginTop: '40px' }}>
                    <Link to="/" className={isActive('/')}>
                        <div style={{ display: 'flex', gap: '10px', alignItems: 'center' }}>
                            <LayoutDashboard size={20} /> Dashboard
                        </div>
                    </Link>
                    <Link to="/users" className={isActive('/users')}>
                        <div style={{ display: 'flex', gap: '10px', alignItems: 'center' }}>
                            <Users size={20} /> Users & Drivers
                        </div>
                    </Link>
                    <Link to="/rides" className={isActive('/rides')}>
                        <div style={{ display: 'flex', gap: '10px', alignItems: 'center' }}>
                            <Car size={20} /> Rides
                        </div>
                    </Link>
                    <Link to="/financials" className={isActive('/financials')}>
                        <div style={{ display: 'flex', gap: '10px', alignItems: 'center' }}>
                            <DollarSign size={20} /> Financials
                        </div>
                    </Link>
                </nav>
            </aside>
            <main className="content">
                <Outlet />
            </main>
        </div>
    );
}
