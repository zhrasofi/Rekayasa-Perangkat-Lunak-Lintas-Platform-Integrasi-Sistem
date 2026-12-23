
import { useState, useEffect } from 'react';
import axios from 'axios';
import StatusCard from './components/StatusCard';
import LightControlCard from './components/LightControlCard';
import './index.css';

const API_URL = 'http://localhost:3000';

function App() {
  // Status jaringan
  const [isOnline, setIsOnline] = useState(navigator.onLine);

  // Data sensor
  const [sensors, setSensors] = useState([]);
  const [loading, setLoading] = useState(true);
  const [errorMessage, setErrorMessage] = useState('');

  // Data lampu dari backend
  const [isLightOn, setIsLightOn] = useState(false);
  const [brightness, setBrightness] = useState(0);
  const [lightLoading, setLightLoading] = useState(false);
  const [lightError, setLightError] = useState('');

  // 1. Deteksi status jaringan
  useEffect(() => {
    const handleOnline = () => setIsOnline(true);
    const handleOffline = () => setIsOnline(false);

    window.addEventListener('online', handleOnline);
    window.addEventListener('offline', handleOffline);

    return () => {
      window.removeEventListener('online', handleOnline);
      window.removeEventListener('offline', handleOffline);
    };
  }, []);

  // 2. Mengambil data sensor dari backend
  useEffect(() => {
    const fetchSensorData = async () => {
      try {
        const token = localStorage.getItem('access_token');

        if (!token) {
          throw new Error(
            'Token JWT tidak ditemukan. Silakan login terlebih dahulu.'
          );
        }

        const response = await axios.get(
          `${API_URL}/sensor/web/analytics`,
          {
            headers: {
              Authorization: `Bearer ${token}`,
            },
          }
        );

        const sensorData = Array.isArray(response.data)
          ? response.data
          : response.data.data;

        if (!Array.isArray(sensorData)) {
          throw new Error('Format data sensor tidak sesuai.');
        }

        setSensors(sensorData);
        setErrorMessage('');
      } catch (error) {
        console.error('Gagal mengambil data sensor:', error);

        if (error.response?.status === 401) {
          setErrorMessage(
            'Akses ditolak. Token JWT tidak valid atau sudah kedaluwarsa.'
          );
        } else {
          setErrorMessage(
            error.message || 'Gagal terhubung ke backend NestJS.'
          );
        }
      } finally {
        setLoading(false);
      }
    };

    fetchSensorData();
  }, []);

  // 3. Mengambil status lampu dari backend
  useEffect(() => {
    const fetchLightStatus = async () => {
      try {
        const response = await axios.get(
          `${API_URL}/light-control/web`
        );

        setIsLightOn(response.data.isOn);
        setBrightness(response.data.brightness);
        setLightError('');
      } catch (error) {
        console.error('Gagal mengambil status lampu:', error);
        setLightError('Gagal mengambil status lampu dari backend.');
      }
    };

    // Ambil status saat dashboard pertama dibuka
    fetchLightStatus();

    // Periksa kembali setiap 3 detik agar perubahan dari
    // aplikasi lain, termasuk Flutter, dapat terlihat.
    const interval = setInterval(fetchLightStatus, 3000);

    return () => clearInterval(interval);
  }, []);

  // 4. Mengubah status lampu melalui backend
  const handleLightToggle = async () => {
    if (lightLoading) return;

    try {
      setLightLoading(true);
      setLightError('');

      const response = await axios.post(
        `${API_URL}/light-control/toggle`
      );

      setIsLightOn(response.data.isOn);
      setBrightness(response.data.brightness);
    } catch (error) {
      console.error('Gagal mengubah status lampu:', error);
      setLightError('Gagal mengubah status lampu. Periksa koneksi backend.');
    } finally {
      setLightLoading(false);
    }
  };

  // 5. Tampilan Loading
  if (loading) {
    return (
      <div className="min-h-screen bg-tech-bg flex items-center justify-center font-bold">
        Menghubungkan ke BFF Node.js...
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-tech-bg p-safe-area font-sans text-slate-900">

      {/* Notifikasi Offline */}
      {!isOnline && (
        <div className="fixed top-0 left-0 right-0 bg-red-600 text-white p-2 text-center z-50">
          Anda sedang offline.
        </div>
      )}

      {/* Header */}
      <header className="max-w-5xl mx-auto mb-8">
        <div className="flex items-center gap-3">
          <div className="relative flex h-3 w-3">
            <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-green-400 opacity-75"></span>
            <span className="relative inline-flex rounded-full h-3 w-3 bg-green-500"></span>
          </div>

          <div>
            <h1 className="text-xl font-black uppercase tracking-tighter">
              SensorNodes{' '}
              <span className="text-tech-primary">Controller</span>
            </h1>

            <p className="text-slate-500 text-[10px] font-bold tracking-widest uppercase">
              BFF Connected & Active
            </p>
          </div>
        </div>
      </header>

      {/* Pesan Error Sensor */}
      {errorMessage && (
        <div className="max-w-5xl mx-auto mb-6 p-4 rounded-lg bg-red-100 text-red-700">
          <p className="font-bold">Gagal memuat dashboard</p>
          <p className="text-sm">{errorMessage}</p>
        </div>
      )}

      {/* Grid Dashboard */}
      <main className="max-w-5xl mx-auto grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">

        {/* Kartu Sensor */}
        {sensors.map((sensor) => (
          <StatusCard
            key={sensor.id}
            label={sensor.deviceName}
            value={sensor.reading?.current ?? sensor.value ?? '-'}
            unit={sensor.reading?.unit ?? sensor.unit ?? ''}
            status={
              sensor.reading?.isOptimal === true ||
              sensor.isNormal === true
                ? 'OK'
                : 'DANGER'
            }
            isCompact={false}
          />
        ))}

        {/* Kartu Kontrol Lampu */}
        <LightControlCard
          isOn={isLightOn}
          brightness={brightness}
          onToggle={handleLightToggle}
        />

        {lightLoading && (
          <p className="col-span-full text-sm text-blue-600">
            Memperbarui status lampu...
          </p>
        )}

        {lightError && (
          <p className="col-span-full text-sm text-red-600">
            {lightError}
          </p>
        )}

        {/* Pesan jika sensor kosong */}
        {!errorMessage && sensors.length === 0 && (
          <p className="col-span-full text-center text-gray-500 py-8">
            Belum ada data sensor yang tersedia.
          </p>
        )}

      </main>

      {/* Footer */}
      <footer className="max-w-5xl mx-auto mt-12 opacity-50 text-center">
        <p className="text-[10px] font-medium italic">
          BFF Node.js Connected • System Version 2.0.4
        </p>
      </footer>

    </div>
  );
}

export default App;