
const LightControlCard = ({ isOn, brightness, onToggle }) => {

  // Indikator visual berdasarkan kondisi lampu
  const lightStyle = isOn
    ? 'bg-tech-warning border-tech-warning text-amber-700'
    : 'bg-gray-100 border-gray-300 text-gray-500';

  return (
    <div className="p-safe-area rounded-xl border-l-8 shadow-sm bg-white border-gray-200">

      {/* Judul */}
      <h2 className="text-sm font-bold uppercase tracking-widest mb-4">
        Light Control
      </h2>

      {/* Indikator Lampu */}
      <div className={`rounded-xl border p-5 text-center ${lightStyle}`}>

        <div className="text-4xl mb-2">
          {isOn ? '💡' : '🔅'}
        </div>

        <p className="text-lg font-black">
          {isOn ? 'LIGHT ON' : 'LIGHT OFF'}
        </p>

        <p className="text-sm font-medium mt-1">
          Brightness: {isOn ? brightness : 0}%
        </p>

      </div>

      {/* Tombol Toggle */}
      <button
        type="button"
        onClick={onToggle}
        className={`w-full mt-4 py-3 rounded-lg font-bold text-white transition-all ${
          isOn
            ? 'bg-gray-600 hover:bg-gray-700'
            : 'bg-tech-primary hover:bg-blue-700'
        }`}
      >
        {isOn ? 'TURN OFF' : 'TURN ON'}
      </button>

    </div>
  );
};

export default LightControlCard;