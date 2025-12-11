import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, LineChart, Line, Legend } from 'recharts';

const data = [
  { name: 'Jan', revenue: 4000, payouts: 2400 },
  { name: 'Feb', revenue: 3000, payouts: 1398 },
  { name: 'Mar', revenue: 2000, payouts: 9800 },
  { name: 'Apr', revenue: 2780, payouts: 3908 },
  { name: 'May', revenue: 1890, payouts: 4800 },
  { name: 'Jun', revenue: 2390, payouts: 3800 },
  { name: 'Jul', revenue: 3490, payouts: 4300 },
];

export default function FinancialsPage() {
    return (
        <div>
            <h1>Financial Reports</h1>
            
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(200px, 1fr))', gap: '20px', marginBottom: '40px' }}>
                <div className="card">
                    <h3>Total Revenue</h3>
                    <p style={{ fontSize: '2em', color: '#42b883' }}>$54,230</p>
                </div>
                 <div className="card">
                    <h3>Driver Payouts</h3>
                    <p style={{ fontSize: '2em', color: '#ff4444' }}>$32,450</p>
                </div>
                 <div className="card">
                    <h3>Net Profit</h3>
                    <p style={{ fontSize: '2em', color: '#646cff' }}>$21,780</p>
                </div>
            </div>

            <div className="card" style={{ height: '400px' }}>
                <h3>Revenue vs Payouts</h3>
                <ResponsiveContainer width="100%" height="100%">
                    <LineChart data={data}>
                        <CartesianGrid strokeDasharray="3 3" stroke="#444" />
                        <XAxis dataKey="name" stroke="#888" />
                        <YAxis stroke="#888" />
                        <Tooltip 
                             contentStyle={{ backgroundColor: '#333', border: 'none' }}
                             itemStyle={{ color: '#fff' }}
                        />
                        <Legend />
                        <Line type="monotone" dataKey="revenue" stroke="#42b883" strokeWidth={2} />
                        <Line type="monotone" dataKey="payouts" stroke="#ff4444" strokeWidth={2} />
                    </LineChart>
                </ResponsiveContainer>
            </div>
        </div>
    );
}
