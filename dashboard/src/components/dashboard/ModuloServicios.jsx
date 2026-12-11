import { useState } from 'react';
import Tabs from '../ui/Tabs';
import CrudServicios from './CrudServicios';
import CrudServicioCategorias from './CrudServicioCategorias';

const TABS = [
  { id: 'servicios', label: 'Servicios', icono: 'catalogo' },
  { id: 'categorias', label: 'Categorías', icono: 'categoria' },
];

export default function ModuloServicios() {
  const [tab, setTab] = useState('servicios');

  return (
    <div className="space-y-4">
      <Tabs tabs={TABS} activa={tab} onChange={setTab} />
      <div>
        {tab === 'servicios' ? <CrudServicios /> : null}
        {tab === 'categorias' ? <CrudServicioCategorias /> : null}
      </div>
    </div>
  );
}
