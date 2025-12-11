import React from 'react'
import ReactDOM from 'react-dom/client'
import { BrowserRouter, Routes, Route } from 'react-router-dom'
import Layout from './Layout'
import Dashboard from './pages/Dashboard'
import UsersPage from './pages/Users'
import FinancialsPage from './pages/Financials'
import './index.css'

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <BrowserRouter>
        <Routes>
            <Route path="/" element={<Layout />}>
                <Route index element={<Dashboard />} />
                <Route path="users" element={<UsersPage />} />
                <Route path="rides" element={<h1>Ride Management</h1>} />
                <Route path="financials" element={<FinancialsPage />} />
            </Route>
        </Routes>
    </BrowserRouter>
  </React.StrictMode>,
)
