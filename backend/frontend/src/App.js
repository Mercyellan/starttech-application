import React, { useState, useEffect } from 'react';
import axios from 'axios';
import './App.css';

const API_URL = process.env.REACT_APP_API_URL || 'http://localhost:8080';

function App() {
  const [items, setItems] = useState([]);
  const [newItem, setNewItem] = useState({ name: '', description: '' });
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  useEffect(() => {
    fetchItems();
  }, []);

  const fetchItems = async () => {
    try {
      setLoading(true);
      const response = await axios.get(`${API_URL}/api/items`);
      setItems(response.data || []);
      setError(null);
    } catch (err) {
      setError('Failed to fetch items');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  const createItem = async (e) => {
    e.preventDefault();
    try {
      setLoading(true);
      await axios.post(`${API_URL}/api/items`, newItem);
      setNewItem({ name: '', description: '' });
      fetchItems();
      setError(null);
    } catch (err) {
      setError('Failed to create item');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="App">
      <header className="App-header">
        <h1>StartTech Application</h1>
        <p>Full-Stack DevOps CI/CD Demo</p>
      </header>

      <main className="container">
        <section className="form-section">
          <h2>Create New Item</h2>
          <form onSubmit={createItem}>
            <input
              type="text"
              placeholder="Item Name"
              value={newItem.name}
              onChange={(e) => setNewItem({ ...newItem, name: e.target.value })}
              required
            />
            <input
              type="text"
              placeholder="Description"
              value={newItem.description}
              onChange={(e) => setNewItem({ ...newItem, description: e.target.value })}
              required
            />
            <button type="submit" disabled={loading}>
              {loading ? 'Creating...' : 'Create Item'}
            </button>
          </form>
        </section>

        {error && <div className="error">{error}</div>}

        <section className="items-section">
          <h2>Items List</h2>
          {loading && <p>Loading...</p>}
          {items.length === 0 && !loading && <p>No items yet. Create one above!</p>}
          <div className="items-grid">
            {items.map((item, index) => (
              <div key={index} className="item-card">
                <h3>{item.name}</h3>
                <p>{item.description}</p>
                <small>{new Date(item.created_at).toLocaleString()}</small>
              </div>
            ))}
          </div>
        </section>
      </main>
    </div>
  );
}

export default App;