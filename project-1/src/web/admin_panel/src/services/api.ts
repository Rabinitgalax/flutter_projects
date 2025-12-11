import axios from 'axios';

const api = axios.create({
    baseURL: 'http://localhost:5000/api', // WebAPI URL
    headers: {
        'Content-Type': 'application/json',
    },
});

export const getUsers = async () => {
    // Mock data for now until backend endpoint is confirmed/seeded
    return [
        { id: '1', name: 'John Doe', email: 'john@example.com', role: 'Passenger', status: 'Active' },
        { id: '2', name: 'Jane Driver', email: 'jane@example.com', role: 'Driver', status: 'Pending Approval' },
        { id: '3', name: 'Bob Smith', email: 'bob@example.com', role: 'Driver', status: 'Active' },
    ];
};

export const approveDriver = async (driverId: string) => {
    console.log(`Approving driver ${driverId}...`);
    // await api.post(`/drivers/${driverId}/approve`);
    return true;
};

export default api;
