import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer } from 'recharts';

const data = [
  { name: 'Mon', rides: 400 },
  { name: 'Tue', rides: 300 },
  { name: 'Wed', rides: 550 },
  { name: 'Thu', rides: 450 },
  { name: 'Fri', rides: 700 },
  { name: 'Sat', rides: 900 },
  { name: 'Sun', rides: 800 },
];

export default function Dashboard() {
    return (
        <div>
            <h1>Dashboard</h1>
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(250px, 1fr))', gap: '20px', marginBottom: '40px' }}>
                <div className="card">
                    <h3>Total Rides</h3>
                    <p style={{ fontSize: '2em', fontWeight: 'bold' }}>3,450</p>
                </div>
                <div className="card">
                    <h3>Active Drivers</h3>
                    <p style={{ fontSize: '2em', fontWeight: 'bold' }}>124</p>
                </div>
                <div className="card">
                    <h3>Revenue (Today)</h3>
                    <p style={{ fontSize: '2em', fontWeight: 'bold' }}>$4,250</p>
                </div>
            </div>

            <div className="card" style={{ height: '400px' }}>
                <h3>Weekly Rides</h3>
                <ResponsiveContainer width="100%" height="100%">
                    <BarChart data={data}>
                        <CartesianGrid strokeDasharray="3 3" stroke="#444" />
                        <XAxis dataKey="name" stroke="#888" />
                        <YAxis stroke="#888" />
                        <Tooltip 
                            contentStyle={{ backgroundColor: '#333', border: 'none' }}
                            itemStyle={{ color: '#fff' }}
                        />
                        <Bar dataKey="rides" fill="#646cff" radius={[4, 4, 0, 0]} />
                    </BarChart>
                </ResponsiveContainer>
            </div>
        </div>
    );
}
