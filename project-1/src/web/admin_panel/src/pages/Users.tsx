import { useEffect, useState } from 'react';
import { getUsers, approveDriver } from '../services/api';

interface User {
    id: string;
    name: string;
    email: string;
    role: string;
    status: string;
}

export default function UsersPage() {
    const [users, setUsers] = useState<User[]>([]);

    useEffect(() => {
        loadUsers();
    }, []);

    const loadUsers = async () => {
        const data = await getUsers();
        setUsers(data);
    };

    const handleApprove = async (id: string) => {
        await approveDriver(id);
        alert(`Driver ${id} approved!`);
        // Refresh or update local state
        setUsers(users.map(u => u.id === id ? { ...u, status: 'Active' } : u));
    };

    return (
        <div>
            <h1>User & Driver Management</h1>
            <div className="card" style={{ overflowX: 'auto' }}>
                <table style={{ width: '100%', borderCollapse: 'collapse', textAlign: 'left' }}>
                    <thead>
                        <tr style={{ borderBottom: '1px solid var(--border)' }}>
                            <th style={{ padding: '12px' }}>Name</th>
                            <th style={{ padding: '12px' }}>Email</th>
                            <th style={{ padding: '12px' }}>Role</th>
                            <th style={{ padding: '12px' }}>Status</th>
                            <th style={{ padding: '12px' }}>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        {users.map(user => (
                            <tr key={user.id} style={{ borderBottom: '1px solid var(--border)' }}>
                                <td style={{ padding: '12px' }}>{user.name}</td>
                                <td style={{ padding: '12px' }}>{user.email}</td>
                                <td style={{ padding: '12px' }}>
                                    <span style={{ 
                                        padding: '4px 8px', 
                                        borderRadius: '4px', 
                                        background: user.role === 'Driver' ? '#646cff20' : '#42b88320',
                                        color: user.role === 'Driver' ? '#646cff' : '#42b883'
                                    }}>
                                        {user.role}
                                    </span>
                                </td>
                                <td style={{ padding: '12px' }}>{user.status}</td>
                                <td style={{ padding: '12px' }}>
                                    {user.role === 'Driver' && user.status !== 'Active' && (
                                        <button onClick={() => handleApprove(user.id)}>Approve</button>
                                    )}
                                </td>
                            </tr>
                        ))}
                    </tbody>
                </table>
            </div>
        </div>
    );
}
