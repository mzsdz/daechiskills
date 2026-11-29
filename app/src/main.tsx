import { StrictMode, useEffect } from 'react';
import { createRoot } from 'react-dom/client';
import { BrowserRouter, Route, Routes, useLocation } from 'react-router';
import { AuthProvider } from './lib/auth';
import { TabBar } from './ui';
import Home from './screens/Home';
import ExamList from './screens/ExamList';
import Browse from './screens/Browse';
import Problem from './screens/Problem';
import Mine from './screens/Mine';
import Me from './screens/Me';
import './styles.css';

function ScrollTop() {
  const { pathname } = useLocation();
  useEffect(() => window.scrollTo(0, 0), [pathname]);
  return null;
}

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <AuthProvider>
      <BrowserRouter basename="/app">
        <ScrollTop />
        <div className="shell">
          <Routes>
            <Route path="/" element={<Home />} />
            <Route path="/exams/:group" element={<ExamList />} />
            <Route path="/browse" element={<Browse />} />
            <Route path="/p/:id" element={<Problem />} />
            <Route path="/mine" element={<Mine />} />
            <Route path="/me" element={<Me />} />
            <Route path="*" element={<Home />} />
          </Routes>
        </div>
        <TabBar />
      </BrowserRouter>
    </AuthProvider>
  </StrictMode>,
);
